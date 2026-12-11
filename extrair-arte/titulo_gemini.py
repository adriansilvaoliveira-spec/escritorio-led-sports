#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""Divide o titulo P&B do Gemini em camadas (ouro, faixa, 'Acao de') e vetoriza cada uma com VTracer.
Uso: python titulo_gemini.py gemini-bw.jpg pasta_saida"""
import os, re, sys, cv2, numpy as np, vtracer

def vet(mask, saida):
    cv2.imwrite(saida + '.png', 255 - mask)
    cfg = vtracer.Config(clustering='binary', hierarchical='stacked', mode='spline', filter_speckle=30, corner_threshold=90,
                         length_threshold=6.0, max_iterations=10, splice_threshold=45, path_precision=2)
    cfg.convert_file(saida + '.png', saida); os.remove(saida + '.png')
    svg = open(saida, encoding='utf-8').read()
    return len(re.findall('<path', svg))

src, out = sys.argv[1], sys.argv[2]
sem_coracao = len(sys.argv) > 3 and sys.argv[3] == '--sem-coracao'
os.makedirs(out, exist_ok=True)
g = cv2.GaussianBlur(cv2.imread(src, 0), (0, 0), 1.2)
_, b = cv2.threshold(g, 128, 255, cv2.THRESH_BINARY_INV)
n, lab, st, cen = cv2.connectedComponentsWithStats(b, 8)
corpo = max(range(1, n), key=lambda i: st[i, 4])           # corpo da faixa (maior area)
ouro = np.zeros_like(b); branco = np.zeros_like(b); faixa = np.zeros_like(b)
cnt, _ = cv2.findContours((lab == corpo).astype(np.uint8) * 255, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_NONE)
cheio = np.zeros_like(b); cv2.drawContours(cheio, cnt, -1, 255, -1)
for i in range(1, n):
    if i == corpo: continue
    m = (lab == i).astype(np.uint8) * 255
    if st[i, 4] < 60: continue
    if st[i, 4] < 20000 and cheio[int(cen[i][1]), int(cen[i][0])] > 0: continue   # miolo de letra dentro da faixa (o texto vivo cobre)
    if cen[i][1] < 470 and st[i, 0] >= 690 and st[i, 4] < 40000: branco |= m
    else: ouro |= m
cnt, _ = cv2.findContours((lab == corpo).astype(np.uint8) * 255, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_NONE)
cv2.drawContours(faixa, cnt, -1, 255, -1)                   # tampa os furos do texto
if sem_coracao:
    ouro[850:1380, 1890:] = 0      # coracao do lado direito (nas costas nao tem)
faixa = cv2.dilate(faixa, cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (21, 21)))
for nome, m in (('v-ouro.svg', ouro), ('v-faixa.svg', faixa), ('v-acaode.svg', branco)):
    print(nome, vet(m, os.path.join(out, nome)), 'caminhos')
