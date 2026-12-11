# MEMORIA_REGRAS — escritório (método ANTIGO, LED SPORTS ATIBAIA)

Ler ANTES de agir. Curto e imperativo. Regra nova que contradiz antiga: SUBSTITUIR a antiga, nunca deixar duas.
Detalhes: `REGRAS-DE-DESENHO.md` e skill `mockup-led`. O programa NOVO (Extrair arte) é outra pasta/conversa: `Desktop\extrair-arte-programa`. Não misturar.
Repositório público: nada de segredo, chave nem dado de cliente aqui.

## SEMPRE fazer
- Responder curto, em português simples (dono usa o celular, fala por voz).
- Depois de mudar arquivo do projeto: `git add`, commit em português, `git push`.
- Mostrar o resultado e dizer o que NÃO foi verificado.
- Antes de qualquer desenho: skill `mockup-led` + ler `REGRAS-DE-DESENHO.md`.
- Molde de costura é padrão: arte entra por cima do molde base, em PowerClip, em cópia na pasta do cliente.
- Número, escudo e logo da LED no lugar fixo da base (copiar da base, nunca no olho). Escudo do peito 85 mm, mangas 80 mm.
- Contorno do logo da LED: grosso e na COR DO FUNDO da camisa (preto só se o fundo for preto). Contorno padrão: cópia de baixo grossa, cópia de cima sem contorno.
- Mockups novos (Madrid, Isin, Liverpool, Apollo Nova): molde no Corel primeiro e as DUAS versões de calção. Mockups antigos (Polo, Dupla): direto no Photoshop.
- Gola V: os 4 acabamentos pretos; rodar `conferir-vies.ps1` em cada mockup antes de mostrar.
- Tudo desmembrado; texto vivo, fonte nunca em curva. Só cores da paleta Corel (`Desktop\CORES COREL.xml`).
- Fonte de número/nome sem escolha do cliente: Liverpool, Flamengo ou Adidas; avisar qual usou.
- Uma conversa por cliente; ler `PEDIDO*.txt` e `STATUS.md` antes; atualizar o `STATUS.md` ao fechar.
- Confirmar entrega no `C:\LED-atendente\servidor.log` antes de dizer que foi enviado; mensagem manual por `fetch` em node (UTF-8).
- "Salva isso na memória" ou erro repetido: gravar aqui na hora e mostrar o que ficou escrito.

## NUNCA fazer
- Mandar algo ao cliente sem o dono mandar. Arte só seg–sex, 8h–17h.
- Dizer que leu ou salvou sem ter lido/escrito o arquivo de fato.
- Pôr segredo, `.env` ou dado de cliente no git; mostrar o `.env`.
- Mexer nos quadros do mockup (LOGO, DETALHE GOLA, MANGAS) nem na perspectiva.
- Mudar lugar ou tamanho de número, escudo e logo da LED para caber a arte; a arte se ajusta.
- Inventar nome, número ou escudo que o cliente não mandou.
- Dizer que calção é tactel (calção e camisa são dry fit; tactel só bermuda).
- Curl com texto acentuado inline; `\n` literal em string PowerShell que vira arquivo Python.
- Desligar o Remote Control.
- Citar o assunto sigiloso das segundas (só se o próprio dono abrir).
- Mexer em `extrair-arte/` (é do programa novo, conversa própria).

## Correções recentes
- 2026-12-11: método novo e antigo foram separados. Regras do programa Extrair arte saíram daqui e vivem em `Desktop\extrair-arte-programa` (repo `extrair-arte-programa`); aqui vale só o método antigo.
- 2026-12-11: contorno do logo da LED NÃO é sempre preto: acompanha a cor do fundo da camisa (substituiu a regra do contorno preto).
- 2026-12-11: o contorno do logo do patrocinador sobre arte também segue a cor do fundo da camisa, igual ao da LED.
