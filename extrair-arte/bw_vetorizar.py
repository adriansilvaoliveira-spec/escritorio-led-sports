"""Vetoriza uma folha preto-e-branco feita pelo Gemini (varios desenhos numa imagem).
Uso: python -I bw_vetorizar.py folha.jpg saida_dir COLUNAS LINHAS nome1,nome2,...
Cada celula da grade vira um SVG (forma preta, curvas suaves, poucos pontos): saida_dir/<nome>.svg
e limites.json com o tamanho do recorte (px, na escala da folha). O Illustrator converte em .ai (svg2ai.jsx).
Metodo aprovado pelo dono (11/12/2026): Gemini P&B -> VTracer spline -> degrade/cor no Corel."""
import sys, os, json
import numpy as np, cv2, vtracer
from PIL import Image

ESC = 3  # ampliacao antes de vetorizar: curva mais suave


def vetorizar(mascara, saida):
    m = cv2.resize(mascara, None, fx=ESC, fy=ESC, interpolation=cv2.INTER_CUBIC)
    m = cv2.GaussianBlur(m, (0, 0), 3)
    m = np.where(m > 127, 0, 255).astype('uint8')          # forma = preto
    tmp = saida + '.png'
    Image.fromarray(m).convert('RGB').save(tmp)
    cfg = vtracer.Config(clustering='binary', hierarchical='stacked', mode='spline', filter_speckle=40,
                         corner_threshold=100, length_threshold=10.0, max_iterations=10,
                         splice_threshold=45, path_precision=2)
    cfg.convert_file(tmp, saida)
    os.remove(tmp)


def main():
    img, out, cols, rows, nomes = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), sys.argv[5].split(',')
    os.makedirs(out, exist_ok=True)
    g = np.array(Image.open(img).convert('L'))
    H, W = g.shape
    forma = (g < 128).astype('uint8') * 255                 # preto = desenho
    n, lab, st, cen = cv2.connectedComponentsWithStats(forma, connectivity=8)
    celulas = {}
    for i in range(1, n):
        if st[i, 4] < 60:
            continue                                         # ruido
        c = min(cols - 1, int(cen[i][0] * cols / W)); r = min(rows - 1, int(cen[i][1] * rows / H))
        celulas.setdefault((r, c), []).append(i)
    ordem = sorted(celulas)
    rel = {}
    for k, (r, c) in enumerate(ordem):
        if k >= len(nomes):
            break
        m = np.isin(lab, celulas[(r, c)]).astype('uint8') * 255
        ys, xs = np.where(m > 0)
        pad = 12
        x0, x1, y0, y1 = max(0, xs.min() - pad), min(W, xs.max() + pad), max(0, ys.min() - pad), min(H, ys.max() + pad)
        vetorizar(m[y0:y1, x0:x1], os.path.join(out, nomes[k] + '.svg'))
        rel[nomes[k]] = {'x': int(x0), 'y': int(y0), 'w': int(x1 - x0), 'h': int(y1 - y0), 'celula': [r, c]}
        print(nomes[k], rel[nomes[k]])
    json.dump(rel, open(os.path.join(out, 'limites-folha.json'), 'w'), indent=1)


if __name__ == '__main__':
    main()
