---
name: mockup-led
description: Passo a passo obrigatório da LED SPORTS para montar mockup ou arte de camisa. Usar SEMPRE, antes de abrir qualquer programa, quando o pedido for desenho, arte, molde, mockup ou alteração de camisa, calção ou uniforme.
---

# Antes de abrir qualquer programa

Leia `REGRAS-DE-DESENHO.md` (índice), o `regras\0-GERAL.md`, o arquivo da etapa em `regras\` e a
`regras\CONFERENCIA.md`, e decida, sem perguntar ao dono. Ordem (dono, 18/12): desmembrar, quadrados
aprovados, molde (modelos novos), mockup:

1. **Programa pelo modelo.** Madrid, Isin, Liverpool, Apollo Nova (gola Red Bull): molde no Corel primeiro.
   Todos os outros (Gola V, Polo, Gola Dupla, Malta...): direto no Photoshop, sem molde.
2. **Peças do pedido.** "Só camisa": mostrar só `ARTE CAMISETA`; sem calção, meião, número ou nome.
3. **Acabamentos:** Gola V = os QUATRO (gola, viés da gola, da manga e da barra) visíveis, pretos ou na
   cor pedida (ver TRAVA DO VIÉS abaixo). Nunca trocar o conteúdo deles. City tem punho.
4. **O que nunca mexer:** quadros de detalhe e perspectiva. Nunca inventar linha ou detalhe.
5. **Fixos:** logo da LED na frente e nas costas, no lugar padrão. Escudo pequeno no peito. O lugar e o
   tamanho vêm da própria base: veja a tabela "Lugar e tamanho do escudo e do logo da LED" em
   `regras\2-QUADRADOS.md` (modelo fora dela: medir na base e acrescentar). Compare a prévia com a base
   lado a lado.
   Foto de catálogo de outro modelo (ex.: regata NBA) serve só pela arte: faixa lateral, filete e punho
   são do modelo e não vão para outra camisa.
6. **Arte:** link ou referência do dono é o que vale (Aimari: baixar o vetor). Tudo desmembrado, em `.ai`.

# TRAVA DO VIÉS (Gola V) — sem isto o mockup não é mostrado

O dono já repetiu mais de 20 vezes. Vale para TODO mockup, TODO cliente e TODO modelo novo, mesmo que o
anterior esteja certo: **nada do viés se herda de um arquivo para outro**.

1. **Cor:** preto, ou a cor que o dono pediu para ESTE cliente (anotada no `STATUS.md` da pasta; leia antes).
2. Depois de montar, rodar em CADA mockup (um por um, nunca só no primeiro):
   `ferramentas\conferir-vies.ps1 -Mockup "<psd>" -Cor R,G,B -Corrigir`
   Ele devolve os oito frisos ORIGINAIS da base (finos e curvos), pinta, salva e refaz o JPG. Compara o
   desenho com a base, não só a cor: viés grosso, reto ou em faixa é erro (`DESENHO TROCADO`).
3. Só mostre ou envie o mockup cujo resultado saiu **`OK vies`**. Qualquer outra linha = consertar antes.
   Mexeu no mockup depois? Rodar de novo.
4. Mesmo com `OK vies`, ampliar gola, mangas e as duas barras e olhar.

# Antes de mostrar

Abra a prévia e confira os seis itens acima e a trava do viés, um por um. Só então mostre ao dono.
Nada vai ao cliente sem ele mandar.
