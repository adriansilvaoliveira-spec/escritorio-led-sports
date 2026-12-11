#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""Vetoriza uma arte (PNG/JPG) em 3 etapas: pre-tratamento, VTracer (spline), limpeza do SVG.
Uso:  python vetorizar.py entrada.png saida.svg --preset letra [--escala 4] [--tirar-fundo]
Presets: logo | letra | ilustracao | foto
"""
import argparse, re, subprocess, sys, tempfile, os
import cv2, numpy as np, vtracer

PRESETS = {
    #            speckle cor  camada canto  compr  splice  suaviza(sp, sr)  cores
    'logo':       dict(filter_speckle=8, color_precision=5, layer_difference=24, corner_threshold=60, length_threshold=4.0, splice_threshold=45, sp=10, sr=22, cores=8),
    'letra':      dict(filter_speckle=6, color_precision=6, layer_difference=20, corner_threshold=90, length_threshold=3.5, splice_threshold=45, sp=12, sr=26, cores=10),
    'ilustracao': dict(filter_speckle=4, color_precision=6, layer_difference=16, corner_threshold=60, length_threshold=4.0, splice_threshold=45, sp=8,  sr=18, cores=14),
    'foto':       dict(filter_speckle=2, color_precision=8, layer_difference=8,  corner_threshold=60, length_threshold=4.0, splice_threshold=45, sp=4,  sr=10, cores=24),
}


def quantizar(img, k):
    """paleta enxuta: k-means em poucas cores (evita dezenas de tons repetidos)"""
    h, w = img.shape[:2]
    amostra = cv2.resize(img, None, fx=min(1, 400.0 / w), fy=min(1, 400.0 / w), interpolation=cv2.INTER_AREA).reshape(-1, 3).astype(np.float32)
    crit = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 30, 0.5)
    _, _, centros = cv2.kmeans(amostra, k, None, crit, 3, cv2.KMEANS_PP_CENTERS)
    dist = ((img.reshape(-1, 1, 3).astype(np.float32) - centros.reshape(1, k, 3)) ** 2).sum(axis=2)
    return centros[dist.argmin(axis=1)].reshape(h, w, 3).astype(np.uint8)


def pre_tratar(img, escala, p):
    """1) amplia, tira ruido preservando borda e achata as cores (para o trace nao copiar a serrilha)."""
    img = cv2.resize(img, None, fx=escala, fy=escala, interpolation=cv2.INTER_LANCZOS4)
    img = cv2.bilateralFilter(img, 9, 40, 9)
    img = cv2.pyrMeanShiftFiltering(img, p['sp'], p['sr'])
    return quantizar(img, p['cores'])


def eh_fundo(hexcor):
    r, g, b = (int(hexcor[i:i + 2], 16) for i in (1, 3, 5))
    return max(r, g, b) < 150 and r > g * 2.2      # vermelho escuro do fundo


def limpar_svg(svg, tirar_fundo):
    """3) tira caminhos de fundo/vazios, junta o que da, deixa so o essencial."""
    caminhos = re.findall(r'<path[^>]*/>', svg)
    manter = []
    for c in caminhos:
        m = re.search(r'fill="(#[0-9a-fA-F]{6})"', c)
        if not m:
            continue
        if tirar_fundo and eh_fundo(m.group(1)):
            continue
        d = re.search(r' d="([^"]*)"', c)
        if not d or len(d.group(1)) < 12:
            continue
        manter.append(c)
    cab = re.search(r'<svg[^>]*>', svg).group(0)
    return cab + '\n' + '\n'.join(manter) + '\n</svg>\n', len(caminhos), len(manter)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('entrada'); ap.add_argument('saida')
    ap.add_argument('--preset', default='letra', choices=PRESETS.keys())
    ap.add_argument('--escala', type=float, default=4)
    ap.add_argument('--tirar-fundo', action='store_true')
    ap.add_argument('--cores', type=int, default=0)
    a = ap.parse_args()
    p = dict(PRESETS[a.preset])
    if a.cores: p['cores'] = a.cores
    img = cv2.imread(a.entrada, cv2.IMREAD_COLOR)
    if img is None:
        sys.exit('nao consegui abrir ' + a.entrada)
    img = pre_tratar(img, a.escala, p)
    tmp = os.path.join(tempfile.gettempdir(), 'vet_pre.png')
    cv2.imwrite(tmp, img)
    bruto = a.saida + '.bruto.svg'
    cfg = vtracer.Config(hierarchical='stacked', mode='spline',
                         filter_speckle=p['filter_speckle'], color_precision=p['color_precision'],
                         layer_difference=p['layer_difference'], corner_threshold=p['corner_threshold'],
                         length_threshold=p['length_threshold'], max_iterations=10,
                         splice_threshold=p['splice_threshold'], path_precision=2)
    cfg.convert_file(tmp, bruto)
    svg = open(bruto, encoding='utf-8').read()
    svg, antes, depois = limpar_svg(svg, a.tirar_fundo)
    limpo = a.saida + '.limpo.svg'
    open(limpo, 'w', encoding='utf-8').write(svg)
    scour = os.path.join(os.path.dirname(sys.executable), 'Scripts', 'scour.exe')
    subprocess.run([scour, '-i', limpo, '-o', a.saida, '--enable-viewboxing', '--remove-metadata', '--set-precision=3',
                    '--shorten-ids', '--enable-id-stripping', '--strip-xml-prolog', '--quiet'], check=True)
    os.remove(bruto); os.remove(limpo)
    final = open(a.saida, encoding='utf-8').read()
    nos = len(re.findall(r'[CcLlSsQq]', ' '.join(re.findall(r' d="([^"]*)"', final))))
    print(f'caminhos: {antes} -> {depois}; comandos de curva: {nos}; cores: {len(set(re.findall(r"fill=.(#[0-9a-fA-F]+)", final)))}; {os.path.getsize(a.saida)//1024} KB')


if __name__ == '__main__':
    main()
