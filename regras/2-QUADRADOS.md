# Etapa 2: quadrados (arte, posições, número, contorno, cores)

## REGRA: listras do calção (dono, 18/12/2026, FAMA: "eu sempre faço a diferença de 1 centímetro")
Listras laterais no estilo Adidas: TRÊS, uma do lado da outra, com o ESPAÇO ENTRE ELAS IGUAL À LARGURA
da listra ("a distância tem que ser a mesma"). Padrão: listra 1 cm, espaço 1 cm, listra 1 cm, espaço 1 cm,
listra 1 cm.
Vale sempre que pedirem as 3 listras, para qualquer cliente, loja (Atibaia, Mirassol, Jaraguá) e conversa.
Cores e posição vêm da arte do cliente.

## REGRA: pedir o ok antes do molde (dono, 18/12/2026)
Depois de desmembrar e deixar a arte no retângulo, PERGUNTAR ao dono "está certo?" e esperar o ok.
Só com o ok vai para o molde de costura.

## Barra branca na arte do catálogo (dono, 10/12/2026, Adega MS)

A parte de baixo da camisa **nunca fica branca** quando o fundo é escuro: a arte do Aimari pode trazer um
fundo branco por baixo de tudo, que aparece na barra. Pintar de preto no `.ai`/EPS e **ampliar a barra da
frente e das costas** antes de mostrar (na prévia pequena não dá para ver).

## Símbolo grande e personagem (dono, 10/12/2026, Adega MS)
- O símbolo das costas nunca cobre o rosto do personagem: descer o personagem (e o símbolo, se preciso).

## Lugar e tamanho do escudo e do logo da LED (dono, 10/12/2026): copiar da base, NUNCA no olho
- Antes de montar, abrir o objeto inteligente da FRENTE da própria base do modelo e copiar centro e tamanho
  do logo da LED e do escudo que já estão lá. Nas costas, o logo da LED tem o MESMO TAMANHO do da frente (dono,
  16/12/2026): se a base trouxer maior (Malta Atibaia: 167 px contra 120 px), reduzir pelo centro, sem mudar de lugar.
- LED ou escudo sumindo no fundo: contorno grosso na COR DO FUNDO da camisa (tom escuro da arte atrás do logo; preto só se o fundo for preto), sem mudar o lugar.
- Contorno do LED: GROSSO e na cor do fundo da camisa (dono, 11/12/2026; antes era sempre preto). Na peça Illustrator em tamanho de tela (595 mm = 830,88 pt), traço de 10,5 pt
  atrás do logo branco (na Adega MS, 10/12/2026, o fundo era preto); nas costas, mesma espessura aparente.
- Medidas já conferidas (px da tela da frente, 1154x1456):

| Base | LED centro / largura | Escudo centro / altura |
|---|---|---|
| `MODELO V.psd` | (359, 294) / 100 | (813, 296) / 173 |
| `MODELO CITY.psd` | (364, 327) / 122 | (793, 318) / 170 |

- Modelo novo na tabela: medir uma vez na base e acrescentar a linha.

- Mirassol, prova nos QUADRADOS primeiro (dono, 15/12/2026, MB Infinity): mostrar as peças planas ao dono e parar;

  mockup só depois do ok dele.

## Outra cor da mesma camisa
- Mesma montagem, posições e elementos (patch, escudos, logos), mudando só o fundo, em cópia; a
  versão aprovada fica intacta.
- Camisa branca: fundo todo branco, textura em marca d'água bem clarinha (a mesma em todas as peças,
  linha do mesmo tamanho), contorno branco esfumaçado em volta dos elementos e textos em dourado.
  Contorno verde escondido na arte original aparece no branco: trocar por branco.
- Mudança pedida só para aquele cliente (ex.: manga sem listra nem estrela) vai no STATUS.md dele,
  não vira regra geral.

## Escudo, nome e número
- Sempre procurar o escudo, logo ou patch EM VETOR antes de usar imagem: pasta
  `DESENHO\BANCO DE DADOS\AIMARI`, o banco de dados da loja e o site Brands of the World. Vetor fica
  mais definido na camisa. Só vetorizar ou redesenhar se não achar. Baixar arquivo só com o ok do
  dono; termo de site quem aceita é o dono.
- Escudo do cliente tem de ficar 100% igual ao original, em vetor e com qualidade. Conferir lado a
  lado antes de usar. Se a foto cortar uma ponta, completar o desenho.
- Escudo escuro em camisa escura: contorno branco (peito e calções).
- COSTAS SEMPRE COM NOME DO TIME E NÚMERO (dono, 16/12/2026, Vilas FC: "isso é padrão"): em todo
  mockup/arte, as costas levam o nome do time (em cima, no lugar NOME DO TIME da base) e um número
  (exemplo 10, no lugar NUMERO da base), mesmo que a referência do cliente não mostre. Nome de jogador
  só se a arte ou a ficha trouxer. No calção o dono quer o número e a logo da LED.
  Tamanho padrão (dono, 16/12/2026, Vilas: "tá muito pequeno"): costas com LED em cima, nome do time
  ~55 mm na fonte do número e número 240 mm (dono, 18/12: "24 de altura, pra todos"); calção com número ~125 mm e LED ~70 mm em cima.
- ESPESSURA PADRÃO DO CONTORNO (dono, 16/12/2026, Vilas FC aprovado: "quando eu pedir contorno, já
  saber que é essa espessura"): traço centrado de 18 mm no número grande das costas, 12 mm no
  nome do time (48 mm), 10 mm no número do calção (105 mm), 5 mm no logo da LED. Um contorno só, na cor
  que ele pedir (Vilas: branco sobre camisa amarela); nunca acrescentar um segundo contorno por fora.
- FILTRAR O PEDIDO antes de desenhar (dono, 08/12/2026, Ferroviário: não quer repetir o que vai e o
  que não vai): conferir a conversa do cliente (`C:\LED-atendente\atendente\dados\conversas.json`) e
  pôr só o que ele pediu. A ficha de desenho pode estar errada; vale o que o cliente disse e mandou.
  Camisa de torcida não leva número, nome nem calção, a não ser que ele peça.
- Sem fonte escolhida pelo cliente: Liverpool, Flamengo ou Adidas (Liverpool primeiro). Avisar qual
  usou. Conferir se a fonte desenha os acentos e o Ç.
- Título do mockup (dono, 15/12/2026, Professor Monstrinho): PADRÃO em todo mockup, sem ele pedir,
  trocar o texto "NOME DO TIME" da tarja de cima (camada de texto `NOME DO TIME`) pelo nome do time do
  cliente. Texto vivo, mesma fonte e cor; se o nome for comprido, diminuir para caber na tarja.
- Nome do time, quando for nas costas, vai em cima do número.
- Padrão do nome do time nas costas (dono, 08/12/2026, Ferroviário; modelo: Brasinha): logo abaixo do
  logo LED (topo uns 13 cm abaixo da borda de cima), GRANDE (uns 28 cm), centralizado. "Futebol Clube"
  ou "Esporte Clube" vai pequeno embaixo, no canto direito do nome. Se o braço do manequim tapar uma
  letra, ajustar só no mockup, nunca encolher no molde.
- Nome e número NUNCA em curvas: ficam em texto vivo, na própria fonte, em todos os moldes (costas e
  calção), para quem for produzir ver qual é a fonte e poder redigitar. Efeito em arco, degradê ou
  contorno é aplicado no texto sem converter. Conferir no .cdr antes de entregar.

## Contorno grosso, na cor do fundo da camisa, em escritas, números e logo LED (padrão do dono, 01/12/2026, Pé de Rato; cor corrigida em 11/12/2026)

O dono gosta de contorno em tudo que é destaque ("deixa as coisas mais nítidas") e não quer repetir o pedido: **sempre** pôr contorno grosso na COR DO FUNDO da camisa (preto só se o fundo for preto), atrás do preenchimento (Outline.BehindFill, junta redonda), em nomes, número, slogan e logo da LED, nas camisas e no calção. Valores aprovados no Pé de Rato (traço centrado, metade aparece para fora): nome grande 16 mm, logo LED 50 mm 8 mm (16 ficou grande demais), número 12 mm, slogan 8 mm, texto pequeno (altura 15 mm) 4,8 mm. A cor do contorno acompanha o fundo da camisa, nunca preto fixo.

## Outras regras aprendidas no Pé de Rato (clientes com arte de IA como referência)

- Copiar a fonte da referência com a mais próxima instalada; o dono manda o que usar ("Marker Felt" para textos, número "Adidas 2018" com contorno interno). Texto do cliente em caixa mista: seguir a referência.
- Textura de camisa vinda do Firefly: reduzir a 3 cores da paleta e vetorizar com UM objeto por cor (preto/fundo, cinza, ouro). Calção: faixa central de 10 cm com a mesma textura; sem faixas laterais.
- Download do Firefly não precisa pedir: o dono liberou ("pode fazer").
- Slim: gola e punhos na cor do cliente; peça "Y" (40x41 no molde) e V do pescoço seguem a cor que o dono mandar; etiqueta do pescoço nas costas (id 2053 no calção normal, 1985 no novo) escondida.

## Referência: levar TODOS os detalhes (dono, 08/12/2026, Portuguesa de Quinta)
- Quando o cliente ou o dono escolhe um modelo (Aimari etc.), a camisa tem de ficar igual a ele: textura, faixas,
  laterais e barra. Textura "parecida" é recusada. Se não der para vetorizar sem perder detalhe, usar o painel
  original em imagem (alta resolução) e avisar.
- Faixas e filetes do desenho não encostam no escudo, no logo da LED nem no nome: subir ou afastar o filete.

## Dourado (dono, 08/12/2026)
- "O dourado que a gente usa" é o degradê de `DESENHO\BANCO DE DADOS\DOURADO.pdf`
  (B57E10 / F9DF7B / FFF3A6), nunca amarelo chapado.

- Faixas douradas do fundo (dono, 15/12/2026, Juventus): UM degradê só, na HORIZONTAL, passando por todas as faixas juntas (juntar as faixas num caminho composto e aplicar o degradê uma vez), nunca um degradê em cada faixa.
- Degradê dourado em texto ou número: UM degradê só sobre o conjunto (nome na horizontal, número na vertical), nunca um degradê por letra (dono, 09/12/2026, Portuguesa de Quinta).

- Script do Illustrator: espessura de traço é strokeWidth (strokeWeight é ignorado sem erro). Degradê vertical em objeto: girar 90, aplicar o degradê horizontal e girar -90 com changeFillGradients=true (GradientColor.angle não pega).

## Fonte: nunca converter em curva (dono, 09/12/2026)
- A produção precisa saber quais fontes foram usadas. NUNCA converter texto em curva nos arquivos de arte (.ai, .eps, .cdr): deixar o texto vivo com a fonte à mostra. Se o mockup exigir a cópia em curva (degradê em texto vivo sai preto no Photoshop), a cópia em curva fica só para o mockup e o texto vivo continua no arquivo, com a fonte anotada no STATUS.md. Portuguesa de Quinta foi aprovada assim (curvas para o mockup, texto vivo escondido no COSTAS.ai); daqui para frente, texto vivo visível.

- Toda pasta de cliente leva um arquivo FONTES USADAS.txt (fonte, tamanho e onde está o texto vivo), criado ou atualizado em toda arte que usar texto (dono, 09/12/2026). O Desenho e o Mockup mantêm esse arquivo junto com o STATUS.md.


## Centro da manga e patrocínio (dono, 11/12/2026)
- Centro da manga = centro da caixa da manga (esquerda e direita) **menos 15 mm para baixo**, porque a costura come esse trecho.
  Qualquer patrocínio da manga é centralizado nesse ponto, não no centro da caixa.
- Quadros prontos (Gola Dupla = Gola V = Careca, mesmo molde): `DESENHO\MOLDE DE COSTURA\QUADROS\QUADROS - GOLA DUPLA, GOLA V e CARECA.cdr`
  (frente 595x750, costas 595x765, mangas 285x543,8 mm; ponto verde na manga = centro já descido).
- Costas da Gola Dupla = Gola V = Careca (dono, 11/12/2026, aprovado só nestas guias): número com 240 mm de altura (dono, 18/12: igual para todos), topo 240 mm abaixo da borda
  de cima, centralizado; nome 260x35 mm, topo 160 mm, em cima do número. Guias rosa no arquivo dos quadros.


- **PATROCÍNIO NA MANGA VAI NA LATERAL (dono, 16/12/2026):** metade na frente e metade nas costas, em cima da costura lateral da manga (Raglan: x 250 do quadro da manga). Nas duas mangas.
