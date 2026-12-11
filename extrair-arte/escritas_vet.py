#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""Vetoriza as escritas da arte do cliente (SOLIDARIO, EM PROL DAS, CRIANCAS) a partir de um recorte ampliado.
Uso: python escritas_vet.py recorte-x4.png pasta_saida"""
import os, re, sys, cv2, numpy as np, vtracer

def vet(mask, saida):
    cv2.imwrite(saida + '.png', 255 - mask)
    cfg = vtracer.Config(clustering='binary', hierarchical='stacked', mode='spline', filter_speckle=20, corner_threshold=80,
                         length_threshold=5.0, max_iterations=10, splice_threshold=45, path_precision=2)
    cfg.convert_file(saida + '.png', saida); os.remove(saida + '.png')
    return len(re.findall('<path', open(saida, encoding='utf-8').read()))

def limpa(m, sigma, minimo):
    m = (cv2.GaussianBlur(m, (0, 0), sigma) > 127).astype(np.uint8) * 255
    n, lab, st, _ = cv2.connectedComponentsWithStats(m, 8)
    out = np.zeros_like(m)
    for i in range(1, n):
        cw, ch = st[i, 2], st[i, 3]
        if st[i, 4] >= minimo and max(cw, ch) / max(1, min(cw, ch)) < 6:
            out[lab == i] = 255   # tira filetes finos
    return out

src, out = sys.argv[1], sys.argv[2]
os.makedirs(out, exist_ok=True)
img = cv2.imread(src, cv2.IMREAD_COLOR)
img = cv2.bilateralFilter(img, 9, 40, 9)
h, w = img.shape[:2]
hsv = cv2.cvtColor(img, cv2.COLOR_BGR2HSV); H, S, V = hsv[..., 0], hsv[..., 1], hsv[..., 2]
branco = ((S < 70) & (V > 185)).astype(np.uint8) * 255
ouro = ((H >= 12) & (H <= 34) & (S > 110) & (V > 150)).astype(np.uint8) * 255
def caixa(m, x1, y1, x2, y2):
    r = np.zeros_like(m); r[y1:y2, x1:x2] = m[y1:y2, x1:x2]; return r
sol = limpa(caixa(branco, 340, 50, 1410, 380), 1.5, 150)
emp = limpa(caixa(branco, 530, 415, 1270, 520), 1.5, 80)
cri = limpa(caixa(ouro, 420, 520, 1350, 745), 1.5, 150)
for nome, m in (('v-solid.svg', sol), ('v-emprol.svg', emp), ('v-criancas.svg', cri)):
    print(nome, vet(m, os.path.join(out, nome)), 'caminhos')
