#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""Vetoriza o titulo 'Acao de Natal Solidario' por camadas (ouro, faixa, 'Acao de'), com poucos pontos.
Pre-tratamento (ampliar, tirar ruido, achatar cores) -> mascara por camada (suavizada) -> VTracer spline.
Uso: python titulo_vet.py recorte.png pasta_saida [--sem-coracao]
Saida: v-ouro.svg, v-faixa.svg, v-acaode.svg (preto, quem pinta e o Corel com degrade)."""
import argparse, os, re
import cv2, numpy as np, vtracer

ESC = 6


def un(w, h, x1, y1, x2, y2):
    """caixa em milesimos -> mascara booleana"""
    m = np.zeros((h, w), np.uint8)
    m[int(y1 * h / 1000):int(y2 * h / 1000), int(x1 * w / 1000):int(x2 * w / 1000)] = 255
    return m


def poligono(w, h, pts):
    m = np.zeros((h, w), np.uint8)
    cv2.fillPoly(m, [np.array([[x * w / 1000, y * h / 1000] for x, y in pts], np.int32)], 255)
    return m


def suavizar(m, sigma, limiar=127):
    f = cv2.GaussianBlur(m, (0, 0), sigma)
    return (f > limiar).astype(np.uint8) * 255


def tirar_pequenos(m, minimo):
    n, lab, st, _ = cv2.connectedComponentsWithStats(m, 8)
    out = np.zeros_like(m)
    for i in range(1, n):
        if st[i, cv2.CC_STAT_AREA] >= minimo:
            out[lab == i] = 255
    return out


def vetorizar(mascara, saida, speckle=40, corner=100, length=6.0):
    cv2.imwrite(saida + '.png', 255 - mascara)           # preto = forma
    cfg = vtracer.Config(clustering='binary', hierarchical='stacked', mode='spline', filter_speckle=speckle,
                         corner_threshold=corner, length_threshold=length, max_iterations=10,
                         splice_threshold=45, path_precision=2)
    cfg.convert_file(saida + '.png', saida)
    os.remove(saida + '.png')
    svg = open(saida, encoding='utf-8').read()
    nos = len(re.findall(r'[CcLl]', ' '.join(re.findall(r' d="([^"]*)"', svg))))
    return len(re.findall('<path', svg)), nos


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('entrada'); ap.add_argument('saida')
    ap.add_argument('--sem-coracao', action='store_true')
    ap.add_argument('--escala', type=float, default=6)
    a = ap.parse_args()
    os.makedirs(a.saida, exist_ok=True)
    img = cv2.imread(a.entrada, cv2.IMREAD_COLOR)
    img = cv2.resize(img, None, fx=a.escala, fy=a.escala, interpolation=cv2.INTER_LANCZOS4)
    img = cv2.bilateralFilter(img, 9, 40, 9)
    img = cv2.pyrMeanShiftFiltering(img, 12, 26)
    h, w = img.shape[:2]
    hsv = cv2.cvtColor(img, cv2.COLOR_BGR2HSV)
    H, S, V = hsv[..., 0], hsv[..., 1], hsv[..., 2]
    faixa0 = poligono(w, h, [(86, 764), (207, 696), (460, 632), (766, 571), (837, 595), (832, 810), (797, 820), (613, 785),
                             (383, 818), (230, 850), (115, 930), (139, 825)])
    # ouro: letras Natal + bordas da faixa + coracao
    ouro = ((H >= 10) & (H <= 34) & (S > 110) & (V > 120)).astype(np.uint8) * 255
    ouro[un(w, h, 0, 0, 1000, 90) > 0] = 0
    ouro[un(w, h, 0, 0, 75, 330) > 0] = 0
    ouro[un(w, h, 0, 865, 1000, 1000) > 0] = 0 if False else ouro[un(w, h, 0, 865, 1000, 1000) > 0]
    cutoff = un(w, h, 200, 865, 800, 1000)
    ouro[cutoff > 0] = 0
    if a.sem_coracao:
        ouro[un(w, h, 848, 500, 1000, 1000) > 0] = 0
    ouro = tirar_pequenos(suavizar(ouro, 3), int(w * h * 0.0006))
    k = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (31, 31))
    anel = cv2.dilate(faixa0, k) & ~cv2.erode(faixa0, cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (15, 15)))
    anel[un(w, h, 775, 0, 1000, 1000) > 0] = 0      # ponta direita: a faixa passa atras do coracao
    ouro |= anel
    ouro = suavizar(ouro, 4)
    # 'Acao de' (branco)
    branco = ((S < 55) & (V > 175)).astype(np.uint8) * 255
    branco &= un(w, h, 290, 40, 770, 250)
    branco[un(w, h, 590, 0, 660, 125) > 0] = 0
    branco = tirar_pequenos(suavizar(branco, 3), int(w * h * 0.0004))
    # faixa vermelha (poligono sob as bordas douradas)
    faixa = poligono(w, h, [(86, 764), (207, 696), (460, 632), (766, 571), (837, 595), (832, 810), (797, 820), (613, 785),
                            (383, 818), (230, 850), (115, 930), (139, 825)])
    faixa = suavizar(faixa, 4)
    rel = []
    for nome, m in (('v-ouro.svg', ouro), ('v-faixa.svg', faixa), ('v-acaode.svg', branco)):
        cam, nos = vetorizar(m, os.path.join(a.saida, nome))
        rel.append(f'{nome}: {cam} caminhos, {nos} comandos de curva')
    print(' | '.join(rel))
    cv2.imwrite(os.path.join(a.saida, 'previa-masc.png'), cv2.resize(np.dstack([faixa, ouro, branco]), None, fx=0.3, fy=0.3))


if __name__ == '__main__':
    main()
