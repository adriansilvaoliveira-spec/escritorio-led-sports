# MEMORIA_REGRAS — escritório (método ANTIGO, LED SPORTS ATIBAIA)

Ler ANTES de agir. Curto e imperativo. Regra nova que contradiz antiga: SUBSTITUIR a antiga, nunca deixar duas.
Detalhes: `REGRAS-DE-DESENHO.md` e skill `mockup-led`. O programa NOVO (Extrair arte) é outra pasta: `Desktop\extrair-arte-programa`; regras de lá não valem aqui. O dono pode mandar fazer o programa nesta conversa (15/12): aí mexe lá sem abrir sessão nova.
Repositório público: nada de segredo, chave nem dado de cliente aqui.

## SEMPRE fazer
- Responder curto, em português simples (dono usa o celular, fala por voz).
- Depois de mudar arquivo do projeto: `git add`, commit em português, `git push`.
- Mostrar o resultado e dizer o que NÃO foi verificado.
- Antes de qualquer desenho: skill `mockup-led` + ler `REGRAS-DE-DESENHO.md`.
- Molde de costura é padrão: arte entra por cima do molde base, em PowerClip, em cópia na pasta do cliente.
- Número, escudo e logo da LED no lugar fixo da base (copiar da base, nunca no olho). Escudo do peito 85 mm, mangas 80 mm.
- LOGO LED DAS COSTAS = MESMO TAMANHO DO DA FRENTE (padrão, ~50 mm na camisa). A camada das costas de algumas bases vem maior (Malta Atibaia: 167 px contra 120 px da frente): reduzir pelo centro e conferir antes de mostrar (dono, 16/12/2026).
- Contorno do logo da LED: grosso e na COR DO FUNDO da camisa (preto só se o fundo for preto). Contorno padrão: cópia de baixo grossa, cópia de cima sem contorno.
- Mockups novos (Madrid, Isin, Liverpool, Apollo Nova): molde no Corel primeiro e as DUAS versões de calção. Mockups antigos (Polo, Dupla): direto no Photoshop.
- Gola V: os 4 acabamentos pretos; rodar `conferir-vies.ps1` em cada mockup antes de mostrar.
- Tudo desmembrado; texto vivo, fonte nunca em curva. Só cores da paleta Corel (`Desktop\CORES COREL.xml`).
- Fonte de número/nome sem escolha do cliente: Liverpool, Flamengo ou Adidas; avisar qual usou.
- COSTAS SEMPRE com NOME DO TIME + NÚMERO (dono, 16/12, Vilas: "isso é padrão"), mesmo que a referência não mostre: nome do time no lugar NOME DO TIME da base, número (ex.: 10) no lugar NUMERO. Nome de jogador só se a arte/ficha trouxer. TAMANHO PADRÃO (dono, 16/12, Vilas: "número muito pequeno… calção bem menor"): costas = LED em cima, nome do time ~55 mm na fonte do número, número GRANDE ~270 mm (200 ficou pequeno); calção = número ~125 mm e LED ~70 mm em cima (72 mm da base ficou pequeno). Nome do time escrito como o dono falou (ex.: "VILAS F.C.", com pontos).
- Uma conversa por cliente; ler `PEDIDO*.txt` e `STATUS.md` antes; atualizar o `STATUS.md` ao fechar.
- Confirmar entrega no `C:\LED-atendente\servidor.log` antes de dizer que foi enviado; mensagem manual por `fetch` em node (UTF-8).
- "Salva isso na memória" ou erro repetido: gravar aqui na hora e mostrar o que ficou escrito.
- Mockup no Photoshop por script: ler antes `APRENDIZADOS-PARA-PROGRAMA-NOVO.md` (COM, travas, tamanhos, armadilhas).
- Arte de referência em foto: refazer em vetor tracejando a própria imagem (Image Trace), nunca formas inventadas.
- Logo/imagem em baixa: ampliar no Gemini (Chrome) antes; Firefly só se não der.
- SEMPRE VETOR (dono, 15/12): logo, escudo e patrocínio vão em vetor pelo método aprovado (Gemini preto e branco → traçado no Illustrator → pintar, degradês no Illustrator, contorno). Só se não der vetor: aumentar a qualidade no Firefly ou no Gemini e usar a imagem. Pedido entendido = já fazer, sem perguntar.
- O que NÃO dá para vetorizar (dono, 15/12; ex.: Lima Construção e Reformas, 3D/dourado/foto): não vetorizar; só AUMENTAR A QUALIDADE (Gemini/Firefly) e TIRAR O FUNDO (PNG transparente). Pronto.
- Logo LED do mockup vazio (SO 0x0): dar conteúdo branco; conferir que o logo apareceu.
- Mockup (dono, 15/12): SÓ colar a arte como camada NOVA por cima, dentro dos objetos FRENTE, COSTAS e MANGAS. Única exceção: pedido "só camisa" = olho ligado em ARTE CAMISETA e desligado em ARTE UNIFORME (sem mexer em cadeado). Não travar, não destravar, não esconder/mostrar mais nada nem mudar nada da base sem ele pedir. TÍTULO É PADRÃO (dono, 15/12): sempre trocar o texto "NOME DO TIME" da tarja de cima pelo nome do time do cliente (texto vivo, mesma fonte/cor, diminuir se não couber). Gola só quando ele pedir: na Malta a cor da gola é a Sobreposição de Cor DENTRO das camadas de controle do topo GOLA (gola) e REVEL (o Y), não o preenchimento; título = camada de texto NOME DO TIME. Antes de mostrar, comparar todas as camadas (cadeado, visível, posição) com a base: tem de dar igual. Script: abrir o objeto, esperar ~8 s em chamada separada, colar, salvar, fechar.

## MÉTODO MIRASSOL (mockup da loja de Mirassol) — dono, 15/12
Vale quando o mockup é da loja de Mirassol. Não confundir com o método de Atibaia (molde no Corel, `BASE MOCKUPS\2027`).
- Base: `Nextcloud2\LedSports\MOCKUPS 2026\<MODELO>.psd` (só leitura). Copiar para `G:\Meu Drive\LED SPORTS MIRASSOL\<CLIENTE>\MOCKUP <MODELO>\`.
- PROVA NOS QUADRADOS PRIMEIRO (dono, 15/12, MB Infinity: "quero tudo no quadrado pra provar, aí sim você põe no mockup"): mostrar ao dono os QUADRADOS (todas as peças planas lado a lado) e PARAR. Só depois do ok dele montar o mockup. Nunca pular direto para o mockup.
- ESTAMPA DA REFERÊNCIA = VETOR DO GEMINI + DEGRADÊ (dono, 15/12, MB Infinity): ampliar a referência no Gemini, pedir a estampa plana, vetorizar por cima numa peça só e aplicar degradê de verdade (como nos patrocínios). Não redesenhar a olho nem fazer degradê em faixas chapadas.
- O MAIS PRÓXIMO POSSÍVEL DO QUE O CLIENTE PEDIU (dono, 15/12, MB Infinity: "a gente tem que tentar trabalhar o mais próximo possível do que o cliente pedir"): a referência do cliente é o modelo; ampliar e conferir cada detalhe (estrelas, estampa, direção das setas) antes de mostrar, sem inventar efeito que ela não tem.
- Escudo do cliente com fundo quadrado/dividido (dono, 15/12, MB Infinity): tirar o quadrado e fazer o escudo numa cor só (ali, branco), resumido; não usar o fundo do logo como parte do escudo.
- Arte em QUADRADOS (peças planas, como no Aimari), não em molde de costura: um `.ai` por peça no Illustrator (`<CLIENTE>\QUADRADOS`), elementos soltos, no tamanho/proporção do objeto do mockup. Manga raglan: faixa no punho, parte da gola lisa (casar a costura).
- No mockup: SÓ colar cada `.ai` como camada nova por cima, dentro do objeto de controle do topo (FRENTE, COSTAS, MANGAS, CALÇÃO, MEIÃO...). Perspectiva, cadeados, olhos e camadas da base ficam iguais.
- Sempre (padrão, 15/12): título = nome do time do cliente na tarja de cima (camada de texto NOME DO TIME).
- Programa de desenho Mirassol (dono, 15/12): `Desktop\programa-desenho-mirassol` (GitHub privado `programa-desenho-mirassol`). Ler o `PASSO-A-PASSO.md` e usar os scripts de lá (quadros, mockup em um comando, mapa dos modelos, vetor, fundo Aimari, envio ao dono), sem refazer do zero nem perguntar.
- Pedidos chegam pelo WhatsApp da loja Mirassol (final 0842, "Led Sports Mirassol"), que está na lista de não atender: o atendente NÃO guarda essas mensagens. Ler pelo WhatsApp Web da loja (Chrome), só leitura. Uma linha de ❌ separa um pedido do outro. Tudo que ela manda é desenho; pergunta de preço do cliente final não é comigo. Fila em `G:\Meu Drive\LED SPORTS MIRASSOL\FILA.md` (dono, 15/12: valer do Real Aliança para baixo; MB Infinity e anteriores ficam fora).
- Conversa Mirassol (dono, 15/12): TODOS os clientes de Mirassol são atendidos na conversa "Conversa Mirassol" (exceção à "uma conversa por cliente"). Não abrir sessão nova para cliente de Mirassol; cada cliente continua com PEDIDO.txt + STATUS.md na pasta dele.
- Só com pedido do dono: gola (Sobreposição de Cor dentro de GOLA/REVEL), "só camisa" (olho em ARTE CAMISETA, desligado em ARTE UNIFORME). "Uniforme completo" = deixa como a base.
- Antes de mostrar: comparar todas as camadas com a base (cadeado, olho, posição). Na pasta do mockup fica só o arquivo final (PSD + JPG).
- Pronto/aprovado (dono, 15/12): quando ele pedir, copiar SÓ PSD + JPG de cada cliente para `Nextcloud2\LedSports\ARTES\LED MIRASSOL\<CLIENTE>` (uma pasta por cliente). ALTERAÇÃO = SALVAR EM CIMA (dono, 16/12: "sempre que for alteração, salva em cima"): o arquivo novo substitui o antigo no Nextcloud, para a produção não ter dúvida; a versão antiga fica só no Drive. Arte nova (não alteração) não substitui nada. Trabalho em andamento continua no Drive.
- Primeiro feito: Gonçales Motos, Malta (15/12). Segundo: Gola Dupla, uniforme completo.
- Logo de patrocínio (dono, 15/12, Juventus): preto e branco é só um passo para vetorizar mais fácil. Logo simples (ex.: Vitinho Cortes) pode ficar em uma cor; logo com muita cor (ex.: Lava Truck) NÃO vira preto e branco: só aumentar a qualidade (Gemini) mantendo as cores originais.
- Gola Dupla Mirassol (dono, 15/12, Juventus): os dois círculos da gola são LOGO (não botão) = escudo do cliente no lugar do LED (camadas LOGO dentro do objeto GOLA DUPLA). LED das costas: não deixar alto demais (cy 78 mm ficou alto; ~93 mm).
- Dourado é SEMPRE o degradê dourado (DOURADO.pdf), em tudo: logo, faixas, GOLA e PUNHO. Nunca dourado liso (dono, 15/12, Professor Monstrinho). Liverpool: gola/punho têm acabamento (viés) próprio; pintar na cor que o dono pedir (Professor Monstrinho: vinho 108,0,31 da paleta).
- DEGRADÊ É SEMPRE UM OBJETO SÓ (padrão do dono, 15/12, vale toda vez que pedirem degradê): logo da LED, nome, frase, número, faixas — UM degradê sobre a peça inteira, nunca letra por letra. Texto: retângulo do degradê recortado pelo texto vivo (máscara, `ouroTexto`); logo: unir num caminho composto e pintar uma vez. Calção: SEMPRE o logo da LED em cima do número. Escudo do calção não pode ficar pequeno (Gola Dupla: ~100 mm de altura).
- Dourado claro demais / detalhe sumindo (dono, 15/12, coroa do Real Aliança): não mexer nem inverter o DOURADO; pôr um tom mais escuro POR CIMA da peça (sombra + linhas em dourado escuro). Escudo do cliente = o mais próximo possível do original, sempre em VETOR: degradês com as cores dele (coroa e estrelas com o seu). NUNCA a imagem dele ampliada por baixo do vetor: fica pixelado (reprovado 15/12).
- Efeito de fundo (dono, 15/12): o MESMO efeito em todas as peças da camisa (frente, costas, mangas). Nunca um efeito na frente e outro nas costas. Procurar no Aimari; se não tiver, usar o mesmo efeito gerado em todas. Calção só leva o efeito se o dono quiser (Real Aliança, 16/12: calção todo preto, sem o efeito da camisa).
- Efeito transparente (camuflado etc.) tem de APARECER no mockup (dono, 16/12, Real Aliança: 5%/3% sumiram; 14%/9% ficou visível). Conferir na prévia do mockup, não só no quadro.

## NUNCA fazer
- Mandar algo ao cliente sem o dono mandar. Arte só seg–sex, 8h–17h.
- Dizer que leu ou salvou sem ter lido/escrito o arquivo de fato.
- Pôr segredo, `.env` ou dado de cliente no git; mostrar o `.env`.
- Mexer nos quadros do mockup (LOGO, DETALHE GOLA, MANGAS) nem na perspectiva.
- Mudar lugar ou tamanho de número, escudo e logo da LED para caber a arte; a arte se ajusta.
- Inventar escudo ou nome de jogador que o cliente não mandou (nome do time + número nas costas são padrão).
- Dizer que calção é tactel (calção e camisa são dry fit; tactel só bermuda).
- Curl com texto acentuado inline; `\n` literal em string PowerShell que vira arquivo Python.
- Desligar o Remote Control.
- Citar o assunto sigiloso das segundas (só se o próprio dono abrir).
- Abrir sessão nova sem o dono pedir quando ele já disse para continuar aqui.
- Personalizar meião: NUNCA escudo, desenho, logo ou número no meião. Meião é liso, na cor do kit (dono, 15/12, Real Aliança: "é regra, a gente não faz meião personalizado").

## Correções recentes
- 2026-12-16 (dono: "olha o logo que o cliente mandou e olha como você tá colocando na camiseta, tá errado"): a perspectiva do mockup (KITE JOGADOR/City) aperta o logo uns 11% na largura, então na camisa ele sai diferente do original. SEMPRE medir o logo NA PRÉVIA (proporção largura/altura do branco) e comparar com o original; se diferir, compensar dentro do objeto (largura igual, altura menor) até bater. Nunca mexer na perspectiva.
- 2026-12-16 (dono, logo de patrocínio de Atibaia: "faltou os recortes das letras… tá tudo errado, as escritas"; no fim: "faz só o vetor, coloca um do lado do outro"):
  - Causa real: o trace por script tapava os buracos das letras (O, A, P, D, Q). Usar o modo de traçado ABUTTING (`tracingMethod=TRACINGMETHODABUTTING`) e pintar todos os subpaths dos compostos.
  - Gemini só quando o logo original for pequeno ou ruim. Ele desvia as letras.
  - Logo original bom: traçar dele mesmo, ampliado 2,5x.
  - Conferir sempre sobrepondo o vetor ao original; a diferença tem de ficar abaixo de 1%.
  - Mostrar ao dono o original e o vetor lado a lado.
- 2026-12-16 (dono, quando eu mandei a prévia pelo WhatsApp: "Não é pra mandar pra ninguém não"): a prévia NÃO vai pelo WhatsApp, nem ao dono, nem a ninguém, a não ser que ele peça na hora. Mostrar só aqui na conversa (SendUserFile). Isso vale mesmo que o brief da sessão mande usar o `manda-dono.js`.
- 2026-12-16 (dono, cliente de Atibaia com patrocínio: "o patrocínio vai aonde tá [o nome do time]"; depois: "coloca também na frente, no lugar do [nome] na frente"): o patrocínio SUBSTITUI o nome do time no mesmo lugar e na mesma largura, nas costas E na frente, e o nome sai. Eu tinha posto o patrocínio embaixo do número, mantendo o nome. Isso é exceção à regra "costas com nome do time + número" e só vale quando ele disser. Na dúvida sobre onde vai o patrocínio, perguntar.
- 2026-12-16 (dono, Amizade/Gonçales): "como é alteração, você pode salvar em cima… sempre que for alteração, salva em cima" — alteração substitui o arquivo no Nextcloud (substituiu "nunca substituir arquivo que já está lá"). Aprovou e mandou enviar à loja.
- 2026-12-16 (dono, Amizade amarelo com preto: "tem um amarelo ouro aí, nesse amarelo normal, que tá com algum problema"): versão de cor pedida ("amarelo com preto", "azul com preto") = SÓ essas cores. Tom intermediário que vem do efeito (brilho ouro 253,208,0 dentro dos raios) vira a cor do fundo. Conferir na prévia se não sobrou terceira cor.
- 2026-12-16 (dono, Real Aliança goleiro: "essas alterações são feitas, manda lá pra ela"): arte de Mirassol aprovada + ordem dele = EU mando à loja pelo WhatsApp Web Business (Chrome, conversa "Led Sports Mirassol"), como ele faz: a imagem COMO FOTO com legenda "<TIME> - <MODELO>" e depois a linha ❌❌❌❌❌❌❌. Só com a ordem dele, só a arte (nada de conversa/resposta), seg–sex 8h–17h. Antes: Nextcloud.
- 2026-12-16 (dono, MB Infinity): patrocínio da manga vai na LATERAL, metade na frente e metade nas costas (eu tinha posto só na frente). Regra em REGRAS-DE-DESENHO.md.
- 2026-12-16 (dono, MB Infinity patrocínio da manga): "o recorte tá muito feio… já te ensinei como melhora… tem que tirar esse fundo branco" — eu só tirei o branco da foto que a loja mandou. TODO logo que chega (mesmo grande) passa pelo Gemini: recriar igual em alta sobre fundo LISO de uma cor que não existe no logo (ex.: ciano #00FFFF num logo verde/preto/branco) e tirar esse fundo. Nunca recortar direto da foto com fundo branco/brilho.
- 2026-12-16 (dono, Vilas FC): pôs contorno amarelo-ouro nas escritas/números/LED e eu acrescentei um contorno preto por fora para o amarelo aparecer sobre a camisa amarela → "não gostei, tira esse último contorno preto". Não inventar contorno duplo: só o contorno que ele pediu.
- 2026-12-16 (dono, Vilas FC): número das costas e do calção e LED do calção muito pequenos → tamanho padrão grande (costas número ~270 mm, nome ~55 mm; calção número ~125, LED ~70). "VILAS F.C." com pontos; fonte do número Flamengo (Flamengo2024).
- 2026-12-16 (dono, Vilas FC): "o nome do time, o número, faltou… isso é padrão, já marque como regra" — costas sempre com nome do time + número (substituiu 'nome e número só se a arte trouxer').
- 2026-12-16 (dono, Vilas FC, APROVADO: "quando eu pedir contorno, já saber que é essa espessura"): ESPESSURA PADRÃO DO CONTORNO no gerador Mirassol (traço centrado, em mm): número grande das costas (270 mm) → 18; nome do time (48 mm) → 12; número do calção (105 mm) → 10; logo da LED (55–65 mm de largura) → 5. Escritas pequenas (13–22 mm) → 5,5–8 (Amizade). Substituiu a regra dos "35% da altura".
- 2026-12-16 (dono, Real Aliança): camuflado da camisa quase sumia no mockup (5%/3%) → 14%/9%; calção todo preto, sem o efeito da camisa (substituiu 'mesmo efeito também no calção').
- 2026-12-15 (dono, Real Aliança): meião NUNCA vai com escudo nem desenho, é regra: a LED não faz meião personalizado. Meião liso na cor do kit.
- 2026-12-15 (dono): P&B do Gemini não precisa do Vectorizer: vetorizar o P&B no Illustrator e pintar lá, com o DOURADO padrão das letras.
- 2026-12-15 (dono, escudo Professor Monstrinho): o do Vectorizer melhorou mas ainda está quebrado no degradê → preto e branco + degradês nossos. E o recorte saiu torto: anel dourado de cima mais fino que o de baixo e o vinho de cima sumiu. Escudo redondo = tamanho real, quadrado, círculo centralizado e anéis com a mesma espessura em volta toda.
- 2026-12-15 (dono, dica dele): logo com degradê/cores = Gemini em alta qualidade só PRETO E BRANCO → vetorizar → cores e degradês postos no Illustrator. Não vetorizar a imagem colorida (o desenho quebra nas cores).
- 2026-12-15 (dono): logo vetorizado pelo trace ficou "craquelado, muitos pontos" (escudo do Professor Monstrinho). Método novo: vetorizar logo/escudo no Vectorizer.AI (conta logada no Chrome), EPS "Edição fácil". Ver REGRAS-DE-DESENHO.
- 2026-12-15 (dono, Real Aliança): sou responsável SÓ pelo número da loja Mirassol (0842), como desenhista, NUNCA como atendente: não respondo nada a eles; vejo o que é para fazer e monto tudo certinho como pediram. Dúvida = pergunto ao dono. O que o dono mandou para eles (as artes prontas) é descartado da fila.
- 2026-12-15 (dono, Real Aliança): logo com degradê (ex.: MI Baterias, amarelo→vermelho) NÃO pode sair do trace em faixas: refazer o degradê de verdade no vetor (um degradê só). Logo vetorizado com muito ponto/poluído (GM Construções) e escudo tremido (Real Aliança) foram reprovados: redesenhar limpo, poucos pontos, fiel ao original.
- 2026-12-15: dono: "pode começar a dar importância a partir do Aliança, do Aliança pra baixo" — fila de Mirassol começa no Real Aliança (depois Amizade e Vilas); MB Infinity fica fora.
- 2026-12-15: dono: "no GitHub coloca como programa de desenho Mirassol; vamos usar essa conversa para atender os clientes de Mirassol" — ferramentas foram para `Desktop\programa-desenho-mirassol` (repo próprio) e a conversa virou "Conversa Mirassol".
- 2026-12-11: método novo e antigo foram separados. Regras do programa Extrair arte saíram daqui e vivem em `Desktop\extrair-arte-programa` (repo `extrair-arte-programa`); aqui vale só o método antigo.
- 2026-12-11: contorno do logo da LED NÃO é sempre preto: acompanha a cor do fundo da camisa (substituiu a regra do contorno preto).
- 2026-12-15: dono: "vamos continuar tudo por aqui" — o programa de desenho é feito nesta conversa, sem sessão nova (substituiu "programa novo só em conversa própria").
- 2026-12-15: dono: "não quero que você altere nada, só a frente na frente, as costas nas costas e as mangas nas mangas" — tirou a regra de trocar gola/título e religar travas antes da prévia (substituída pela regra de só colar).
- 2026-12-15: dono (Juventus): dourado das faixas do fundo = UM degradê horizontal sobre todas as faixas juntas, nunca um por faixa (gravado em REGRAS-DE-DESENHO.md, seção Dourado).
- 2026-12-15: dono (Juventus): logo colorido não vira preto e branco, só ganha qualidade; mesmo efeito de fundo na frente e nas costas (frente usa o efeito das costas).
- 2026-12-15: dono (Juventus modelo 2): "não tem nada a ver" — referência de modelo é para COPIAR o desenho (mesmas faixas, lâminas, filetes, nos mesmos lugares e proporções), nunca criar uma versão "inspirada". Ampliar a referência, medir cada elemento e comparar lado a lado antes de mostrar.
- 2026-12-15: dono (Professor Monstrinho, Liverpool): "eu quero esse dourado em degradê" — gola e punho saíram em dourado liso (218,160,65) e ele recusou. Dourado = sempre degradê; acabamentos da gola/punho em vinho.
- 2026-12-15: dono (Professor Monstrinho): "não gostei desse contorno preto" — textos da camisa SEM contorno preto nesse cliente; a regra "contorno preto em tudo" cede quando ele pedir sem. Lugar do nome nas costas = texto "NOME" (cada jogador o seu), em degradê dourado.
- 2026-12-15: dono: "o degradê sempre faz um objeto só, não vai fazendo por letra" — virou padrão para todo degradê (substituiu a regra que falava só do LED).
- 2026-12-15: dono (Professor Monstrinho): "onde tá o nome do time, você vai colocar o nome do time ali em cima, na tarja azul. Isso aí é padrão" — título do mockup sempre com o nome do time (substituiu "título só quando ele pedir").
- 2026-12-15: dono: "todos esses serviços, coloca cada um na sua pasta dentro do Nextcloud, na loja LED Mirassol; só PSD e JPEG" — Mirassol pronto vai para `ARTES\LED MIRASSOL\<CLIENTE>` (substituiu "Mirassol nunca no Nextcloud").
- 2026-12-15: aprendizados do mockup Malta por script gravados em `APRENDIZADOS-PARA-PROGRAMA-NOVO.md`; regras principais acima.
- 2026-12-11: o contorno do logo do patrocinador sobre arte também segue a cor do fundo da camisa, igual ao da LED.
- 2026-12-17 (dono, caso Igor/Os Bodin: a IA do WhatsApp disse que o Juninho ia confirmar o valor): O ATENDENTE RESOLVE SOZINHO, SEM ESPERAR O DONO. Arte de outra gráfica, complexa ou com marca de terceiros NÃO muda nada: responder modelo, preço (total pela ferramenta orcamento) e prazo na hora; a arte é refeita depois pela equipe. Nunca dizer ao cliente que o Juninho vai confirmar valor, modelo ou prazo. Só chamar o dono no que a lista de CHAME O DONO do egras.js manda (desconto, frete, reclamação, pedido em andamento, tirar logo, dúvida que as regras não cobrem). FÉRIAS DA LOJA: de 24/12/2026 até 03/01/2027 (volta dia 4 de janeiro): catalogo.json -> egras.ferias, bloco locoFerias em tendente\src\regras.js, some sozinho no dia 4; o atendente continua atendendo e diz que a arte começa na volta. Dono trabalha até 23/12. Backups egras.bak-20261217-sem-duvida.js e catalogo.bak-20261217-ferias.json. Atendente reiniciado às 09:49.
- 2026-12-17 (dono, Nayara/Ferro Velho JN, 10 camisas com foto): UMA ARTE SÓ por pedido: mesma arte e mesma foto em todas as peças; só o nome (e número) muda de peça para peça. Foto diferente em cada camisa NÃO se faz. Já está no egras.js do atendente (bloco UMA ARTE SÓ).
