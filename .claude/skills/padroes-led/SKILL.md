---
name: padroes-led
description: Tamanhos, posições e acabamentos padrão da LED SPORTS (escudo, logo da LED, costas, mangas, contorno, sangria, escala da prévia). Usar SEMPRE antes de montar molde, arte ou prévia, para não perguntar medida que o dono já passou.
---

# Padrões LED — não perguntar, aplicar

1. Leia `MEMORIA_REGRAS.md` (raiz) e `extrair-arte/padroes-modelo-novo.json` com a ferramenta Read.
   O JSON é a fonte única das medidas em mm. O `extrair-arte/montar-quadro.ps1` já lê dele.
2. Aplique sem perguntar:
   - Escudo do time 85 mm de altura (mangas 80), no ponto fixo do peito.
   - Logo da LED branco por cima, na frente e nas costas, com contorno vinho R108 G0 B31, 7 mm para 50 mm de largura.
   - Costas: tudo centralizado no eixo do logo da LED; sem estrela; número 177x220 (topo 240), nome 260x35 (topo 160) só se a arte trouxer.
   - Mangas em pé, barra vertical em lados opostos (direita = barra à esquerda do quadro), 22/15/32 mm, centro 15 mm para baixo.
   - Arte que termina em borda passa 20 mm da borda (sangria); o corte é no molde.
   - Prévia do molde completo sempre em escala real (mesmo px/mm nas quatro peças).
   - Só cores da paleta Corel; texto vivo; tudo desmembrado.
3. Dono corrigiu uma medida? No mesmo turno: mude o JSON e o `MEMORIA_REGRAS.md` (substituindo a antiga), commit e push, e mostre o que ficou escrito.
4. Em desenho de mockup antigo (Polo, Dupla), siga também a skill `mockup-led` e `REGRAS-DE-DESENHO.md`.
