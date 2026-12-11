# MEMORIA_REGRAS — caderno de regras do dono (LED SPORTS ATIBAIA)

Ler ANTES de agir. Curto e imperativo. Regra nova que contradiz antiga: SUBSTITUIR a antiga, nunca deixar duas.
Detalhes de desenho: `REGRAS-DE-DESENHO.md`. Extrair arte: `extrair-arte/REGRAS-DO-PROGRAMA.md`.
Repositório público: nada de segredo, chave nem dado de cliente aqui.

## SEMPRE fazer
- Responder curto, em português simples (dono usa o celular, fala por voz).
- Depois de mudar arquivo do projeto: `git add`, commit em português, `git push`.
- Mostrar o resultado (prévia/imagem) ao dono e dizer o que NÃO foi verificado (ex.: "só olhei a prévia, não abri no Corel").
- Confirmar entrega no `C:\LED-atendente\servidor.log` antes de dizer que algo foi enviado.
- Enviar mensagem manual por `fetch` em node (UTF-8).
- Usar só cores da paleta Corel (`Desktop\CORES COREL.xml`); nunca pedir a paleta ao dono.
- Tudo desmembrado: cada elemento da arte solto, nunca agrupado nem achatado. Texto vivo, fonte nunca em curva.
- Molde completo (frente, costas, mangas) sempre mostrado em ESCALA REAL (mesmo px/mm).
- Logo da LED branco por cima, na frente e nas costas, com contorno vinho (R108 G0 B31) grosso (7 mm para 50 mm de largura); lugar fixo do molde.
- Escudo do time: padrão 85 mm de altura, no ponto fixo do peito.
- Costas: tudo centralizado no eixo do logo da LED.
- Mangas em pé: barra vertical na lateral, em lados OPOSTOS (manga direita = barra à esquerda do quadro; manga esquerda = à direita). Nunca embaixo.
- Arte que termina em borda (neve, chão, fundo) passa da borda do quadro (sangria); o corte é feito no molde de costura.
- Método novo de vetor: chapado = Gemini preto e branco → VTracer → Corel; sombreado fica imagem.
- Uma conversa por cliente; ler `PEDIDO*.txt` e `STATUS.md` da pasta do cliente antes de mexer; atualizar o `STATUS.md` ao fechar.
- Dono pediu para decidir sozinho no programa Extrair arte: escolher e mostrar o resultado, sem dialogar.
- Quando o dono disser "Salva isso na memória" ou corrigir erro repetido: gravar aqui na hora e mostrar o que ficou escrito.

## NUNCA fazer
- Mandar qualquer coisa ao cliente sem o dono mandar. Arte só seg–sex, 8h–17h.
- Dizer que leu ou salvou algo sem ter lido/escrito o arquivo de fato.
- Pôr segredo, chave, `.env` ou dado de cliente no git (repo público). Nunca mostrar conteúdo do `.env`.
- Mexer nos quadros de detalhe do mockup (LOGO, GOLA, MANGAS) nem na perspectiva.
- Mudar lugar ou tamanho de número, escudo e logo da LED para caber a arte; a arte é que se ajusta.
- Inventar nome/número/escudo que o cliente não mandou.
- Usar faixa reta "chapada" atrás da arte (dono não gostou da tarja marrom); usar mancha esfumada.
- Usar PowerShell/curl com texto acentuado inline para mensagens; usar `\n` literal em string PS que vira arquivo Python.
- Desligar o Remote Control.
- Citar o assunto sigiloso das segundas (só se o próprio dono abrir).

## Correções recentes
- 2026-12-11: prévia do molde tem de ser em escala real (manga não pode parecer maior que a frente).
- 2026-12-11: barra da manga é fina (~22/15/32 mm) e em lados opostos (direita à esquerda, esquerda à direita).
- 2026-12-11: logo da LED esquecido na frente e nas costas → é regra do modelo novo; vem na camada dos quadros, tem de ir para cima da arte.
- 2026-12-11: o programa roda sem conversa; toda correção vira regra em arquivo que o script lê, não só na conversa.
- 2026-12-11: contorno do logo da LED é vinho (não vermelho); paisagem das costas com contorno vinho grosso (7 mm) esfumado, também nas colinas.
- 2026-12-11: arte das costas não pode parar no meio: chão/neve vai até as laterais e embaixo, com sangria.
- 2026-12-11: sem estrela nas costas; DIRETORIA e o filete dourado ficam perto do logo da LED.
- 2026-12-11: tamanhos e posições ficam em extrair-arte/padroes-modelo-novo.json (o script lê) + skill padroes-led; dono não repete medida.
