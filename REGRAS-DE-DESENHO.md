# Regras de desenho da LED SPORTS (valem sempre, sem o dono repetir)

Quando o dono corrigir algo que vale para outros pedidos, acrescente a regra AQUI.

## GOLA V: ACABAMENTOS (ler SEMPRE, dono, 10/12/2026)
A Gola V tem QUATRO acabamentos. Todos aparecem no mockup e todos são pintados de PRETO liso (outra cor
só se o dono pedir):
1. `gola`
2. `viés gola` (o detalhe da gola; na frente vem desligado na base: LIGAR)
3. `viés manga`
4. `viés barra`
- "Gola preta com detalhe amarelo" = `gola` preta e `viés gola` amarelo; manga e barra seguem pretas.
- Frente e costas. Nenhum fica escondido e nenhum fica na cor da base (é do cliente anterior).
- NUNCA trocar o conteúdo dessas camadas (retângulo cheio deforma o desenho) e NUNCA inventar listra:
  rodar `ferramentas\acabamentos-gola-v.jsx` no mockup, que só pinta o desenho original.
- Gola V não tem punho (quem tem é o City).
- Antes de mostrar: ampliar a gola, a manga e a barra e contar os quatro, frente e costas.
- TRAVA: cada mockup só é mostrado com `ferramentas\conferir-vies.ps1 -Mockup <psd> -Cor R,G,B -Corrigir`
  saindo `OK vies`. Rodar em TODOS (cada modelo e cada cliente); acabamento não se herda do anterior.
- O viés é um FRISO FINO e curvo, como na base `MODELO V.psd`. Faixa grossa e reta na manga ou na barra
  é o desenho trocado (tarja), mesmo na cor certa: devolver as camadas da base (`-Corrigir`).
- Mockup novo nasce da BASE, nunca da cópia do mockup de outro cliente ou modelo.

## Antes de montar qualquer arte (conferir item por item, sem o dono cobrar)
- Imagem ou elemento em BAIXA QUALIDADE (foto, taça, mascote, selo recortado de referência): passar
  OBRIGATORIAMENTE pelo Firefly na web (modelo Gemini 3.1 / Nano Banana 2, resolução 4K, com a
  imagem de referência e o pedido de aumentar a qualidade mantendo a mesma arte). O aprimorador do
  Photoshop sozinho NÃO substitui. Baixar o resultado com o ok do dono.
- Escudo, logo, patch: procurar em vetor primeiro.
- Logo da LED: vetor inteiro, no lugar padrão do molde/mockup, conferido ampliado.

## Ordem do trabalho
- Fila por ordem de chegada (dono, 07/12/2026): quem pediu primeiro é atendido primeiro, até atender todos.
  Pedido de hoje não passa na frente de quem espera há dias.
1. Ler o PEDIDO e o STATUS.md da pasta do cliente.
   - Cliente mandou foto de camisa pronta feita pela LED: NÃO redesenhar. Primeiro localizar na pasta
     PRODUÇÃO do Nextcloud (procurar em todas as lojas: Atibaia, Cajamar, Mirassol, Jaraguá etc.).
     Achou, reaproveitar. É SÓ CONSULTA: nunca gravar, mover ou apagar lá; trabalhar em cópia no
     Drive. Quem não tem acesso ao Nextcloud pede essa pesquisa ao dono antes de desenhar.
   - Dono mandou a imagem e quer a camisa dela: é IDÊNTICA, não parecida. Não trocar taça, selo,
     letreiro ou enfeite por outro gerado ou desenhado do zero. Aumentar a qualidade da própria
     imagem (Photoshop > Imagem > Aprimoramento generativo, modelo Firefly Upscaler) e recortar
     cada elemento solto dela; textos em fonte viva, a mais parecida; escudos com o original em alta
     quando existir.
2. Mockup novo (Madrid, Isin, Liverpool, Apollo Nova): molde de costura primeiro, mockup montado a
   partir dele; todo ajuste entra no molde antes, sem o dono pedir. Mockup antigo: direto no Photoshop
   (ver "Corel primeiro ou direto no Photoshop").
3. Nada vai ao cliente sem o dono mandar.
4. No fim, atualizar o STATUS.md (pronto / falta).

## Molde de costura
- É padrão e não muda. A arte do catálogo ou do cliente entra por cima do molde base da loja
  (DESENHO\MOLDE DE COSTURA\KITS), dentro de cada peça (PowerClip). Trabalhar em cópia na pasta
  do cliente. Nunca montar retângulos soltos.
- Tudo desmembrado: fundo, escritas, retrato, mascote, escudo soltos. Nada achatado.
- Número, escudo e logo da LED têm lugar fixo. Em dúvida, abrir um molde fechado do mesmo modelo e
  copiar as posições. No Madrid (mm): número das costas centro X=811, topo 632, altura 240; escudo
  do peito topo 645, centro X 222, altura 85; LED SPORTS no lugar do molde base, branca por cima.
- REGRA (dono, 08/12/2026, Ferroviário): o lugar e o tamanho do número NÃO mudam de forma nenhuma,
  em nenhum modelo, nem para caber a arte. Quem se ajusta é a arte (mascote vai para o lado, diminui).
  Costas: centralizado, topo uns 24 a 26 cm abaixo da borda de cima da peça, 20 a 24 cm de altura.
- Calção normal (Madrid): escudo centro (332,-662) numa perna; na outra, logo LED e número (centro
  X=808, topo -629, altura 80). Calção novo: escudo centro (+540,-473) da peça; número centro X +222,
  topo -438, logo LED acima (topo -421).
- Madrid, Apollo Nova (Red Bull), Isin e Liverpool: sempre as DUAS versões de calção (novo e normal).
- O círculo "LED" do modelo de catálogo é o lugar do escudo do cliente: trocar pelo escudo.
- O logo da LED NUNCA sai nem muda de lugar (frente, costas e calção): fica onde está no molde base.
  Se a arte de referência tiver outra marca ou símbolo nesse lugar (ex.: no alto das costas), tirar
  o dela e manter o da LED. Só muda se o dono mandar para aquele cliente.
- Calção não leva bolso (nem desenhado no mockup), mesmo que a referência mostre (dono, 08/12/2026).
  Bermuda (kit passeio) tem bolso: o mockup leva só a camisa polo, sem calção, e a bermuda vai em
  imagem separada, de base de bermuda. Na bermuda: escudo com cerca de 80 mm e logo LED com cerca
  de 55 mm, na mesma altura, a LED no lugar da base (dono aprovou, 08/12/2026, Stadium Soccer).
- Modelo slim: gola lisa, sem as linhas/listras da arte de referência.
- Tamanho de escudo e logos é padrão, NÃO copiar o tamanho da imagem de referência: escudo do peito
  85 mm de altura, mangas 80 mm; calção e logos LED como no molde fechado do mesmo modelo.

## Gola V não é City (dono, 10/12/2026, Adega MS)
- Gola V: acabamento em VIÉS, SEM punho (`MODELO V.psd`).
- City: TEM punho (`MODELO CITY.psd`).
- Antes de montar, conferir qual dos dois é. Cliente sem punho com gola V = base `MODELO V`.

## Barra branca na arte do catálogo (dono, 10/12/2026, Adega MS)

A parte de baixo da camisa **nunca fica branca** quando o fundo é escuro: a arte do Aimari pode trazer um
fundo branco por baixo de tudo, que aparece na barra. Pintar de preto no `.ai`/EPS e **ampliar a barra da
frente e das costas** antes de mostrar (na prévia pequena não dá para ver).

## Símbolo grande e personagem (dono, 10/12/2026, Adega MS)
- O símbolo das costas nunca cobre o rosto do personagem: descer o personagem (e o símbolo, se preciso).

## O que trocar no mockup (dono, 10/12/2026)
- Pedido "só camisa": mostrar só `ARTE CAMISETA`.
- Decidir programa e peças por estas regras, sem perguntar ao dono (passo a passo em `.claude/skills/mockup-led`).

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

## Corel primeiro ou direto no Photoshop: depende do mockup (dono, 07/12/2026)
- Mockups NOVOS (Madrid, Isin, Liverpool, Apollo Nova = gola Red Bull): montar no CorelDRAW primeiro (molde de
  costura) e depois no Photoshop.
- Mockups ANTIGOS (todos os outros: Polo, Gola Dupla, Malta etc.): montar tudo DIRETO no Photoshop, na base de
  mockup do modelo, sem molde de costura no Corel.
- Mantenha tudo vetorizado: camadas de forma e objetos inteligentes vetoriais, escudo e logos em vetor,
  textos vivos. Nada de imagem raster achatada. Continuam valendo: paleta, contorno grosso, tudo desmembrado,
  LED no lugar de sempre e nada ao cliente sem o ok do dono.
- O molde de costura só entra se o dono pedir. Nos mockups antigos o molde de produção é feito pela produção:
  entregue só as peças planas (os "quadrados") em vetor (dono, 08/12/2026).

## Objeto inteligente do mockup abre no Illustrator (dono, 07/12/2026, COHAB)
- REGRA FIXA, reforçada pelo dono em 08/12/2026: vale em TODO mockup, sem ele pedir. Antes de entregar,
  conferir peça por peça que o duplo clique abre no Illustrator.
- Vale para arte feita no Illustrator, direto no Photoshop ou vinda do molde do Corel: ao clicar no objeto
  inteligente da peça (frente, costas, manga...), tem de abrir no ILLUSTRATOR, nunca no navegador.
- Então o conteúdo do objeto inteligente é sempre um arquivo `.ai` (salvo com compatibilidade PDF), com a
  prancheta no tamanho da peça. Nunca `.pdf` (abre no navegador).
- Dentro do `.ai` cada elemento fica solto, em camada própria (FOTO, ESCRITA, FRASE, patrocínio, LOGO LED),
  com os vetores em vetor. Nunca a peça achatada numa imagem só.
- Logo ou patrocínio vetorizado automático com borda tremida: redesenhar em curvas limpas antes de entregar.
- VETORIZAR LOGO/ESCUDO (método do dono, 15/12/2026): usar o **Vectorizer.AI** (pt.vectorizer.ai, conta da loja já logada
  no Chrome), não o trace do Illustrator. Subir a imagem (de preferência ampliada no Gemini), conferir a prévia e baixar em
  EPS, opção "Edição fácil" (formas empilhadas por cor). Escudo do Professor Monstrinho: o trace tinha 41.714 pontos
  ("craquelado"); o Vectorizer deu 4.553, com bordas lisas. Guardar o EPS em `GERADO` com "(vectorizer)" no nome.
- MÉTODO DO DONO PARA LOGO COLORIDO/COM DEGRADÊ (15/12/2026): 1) pedir ao Gemini o logo do cliente em ALTA QUALIDADE,
  porém só em PRETO E BRANCO (mesmo desenho, preto chapado no fundo branco, sem degradê); 2) vetorizar esse preto e branco
  (Vectorizer.AI); 3) no Illustrator, pôr as cores e os degradês de verdade em cada parte. Assim o desenho não sai quebrado
  nas cores. Vetorizar direto a imagem colorida só quando ela for chapada e já limpa.
- ESCUDO REDONDO, TAMANHO E ENQUADRAMENTO (dono, 15/12/2026, Professor Monstrinho): o escudo tem de ficar no tamanho real
  e quadrado (ex.: 1500x1500 px), com o círculo enquadrado certinho, centralizado. Os anéis de contorno (dourado, vinho)
  têm de ter a MESMA espessura em cima, embaixo e dos lados; nunca recortar torto a ponto de o anel de cima sair mais
  fino ou sumir. Se a imagem do cliente vier cortada, refazer o anel inteiro, proporcional. Conferir medindo as bordas.
  Mesmo pelo Vectorizer.AI, escudo colorido com degradê ainda sai quebrado: usar o método do preto e branco abaixo.
- Preto e branco do Gemini NÃO passa pelo Vectorizer (dono, 15/12/2026): vetorizar o P&B direto no Illustrator
  (traçado preto e branco, sem cor, sai limpo), pintar cada área no Illustrator e usar o DOURADO padrão (o mesmo das
  letras) num objeto só. Escudo Professor Monstrinho assim: 4.299 pontos, anéis iguais nos 4 lados.
- Mirassol, prova nos QUADRADOS primeiro (dono, 15/12/2026, MB Infinity): mostrar as peças planas ao dono e parar;
- Efeito/estampa da referência do cliente (dono, 15/12/2026, MB Infinity: "faz igual a imagem... só faz o vetor em cima dela"): não redesenhar a olho. Ampliar a referência no Gemini, pedir a estampa PLANA (sem camisa, dobra ou sombra), vetorizar por cima no Illustrator (traço preto e branco, método ABUTTING para manter os vãos) numa peça só, e pôr degradê de verdade, como nos patrocínios (começa transparente e desce até a cor forte). Nada de faixas chapadas nem bolinhas que a referência não pede.
- Patrocínio com preto sobre fundo marinho (dono, 15/12/2026, MB Infinity, WB Pinturas): NÃO trocar as cores do logo (preto virando branco e tarja virando marinho ficou feio, o dono mandou voltar). Manter o original e pôr um CONTORNO BRANCO em volta (imagem\esfumado.ps1 -Cor 255,255,255 -Forca 0 -Raio 1 -Cheio 22).
  mockup só depois do ok dele.
- Escudo com fundo quadrado ou dividido em duas cores (dono, 15/12/2026, MB Infinity): sem o quadrado, numa cor só
  (ex.: todo branco), resumido.
- Logo que NÃO dá para vetorizar (dono, 15/12/2026, Lima Construção e Reformas: 3D, metal, foto): não vetorizar.
  Só aumentar a qualidade (Gemini ou Firefly) e tirar o fundo (PNG transparente). O resto continua sempre em vetor.
- Coroa ou detalhe todo em dourado (dono, 15/12/2026, Real Aliança): o DOURADO não muda. Quando a peça some (tom claro
  demais, detalhes perdidos), pôr um tom MAIS ESCURO POR CIMA dela (sombra escura transparente + linhas internas em
  dourado escuro), sem mexer nem inverter o degradê. Ferramenta: `pintar-pb.ps1 -Escurecer x0,y0,x1,y1`.
- Escudo do CLIENTE com dourado (dono, 15/12/2026, Real Aliança): pode ganhar um degradê NOVO, parecido com o do próprio
  logo dele (medir as cores do dourado dele; ex.: claro em cima escurecendo para baixo), um objeto só. O DOURADO padrão
  continua para letras, número, faixas e logo LED. Ferramenta: `pintar-pb.ps1 -Degrade "pos,R,G,B;..."`.
  Peça com brilho próprio no logo dele (coroa, cada estrela) ganha o SEU degradê, medido no original (coroa e estrelas
  amarelo-ouro vivo, claras em cima), em vez de pegar um pedaço do degradê geral: `-Partes` (polígono/caixas).
- ESCUDO DO CLIENTE: o mais próximo possível do original (dono, 15/12/2026), MAS TUDO EM VETOR. O dourado do original
  ampliado por baixo do vetor (`-Textura`) foi REPROVADO: fica pixelado. Usar degradês em vetor com as cores dele
  (geral + coroa e cada estrela com o seu, `-Partes`). Escrita, bola e borda também com as cores MEDIDAS dele.
  Coroa (e o que fica em cima do escudo) vai PARA TRÁS do escudo: a borda do escudo passa por cima (`"atras":true`).
  Contorno do escudo dourado: todas as linhas no dourado escuro da coroa (150,98,12), não da mesma cor do dourado (`-CorContorno`).
- Logo com degradê (dono, 15/12/2026, MI Baterias amarelo→vermelho): o trace quebra o degradê em faixas. Refazer com um
  degradê de verdade no vetor (um objeto só). Trace com muito ponto, "poluído" (GM Construções), e escudo tremido
  (Real Aliança) foram reprovados: redesenhar limpo e fiel ao original.

## Forma de trabalhar com referência: extrair tudo, peça por peça (dono, 07/12/2026)
Padrão do desenho DIRETO NO PHOTOSHOP (mockups antigos) com foto ou arte de referência, sem o dono pedir e
sem perguntar se é para fazer.
O dono mostrou o extrator do subliai.com: é esse resultado que ele quer, em alta qualidade, com as nossas
ferramentas (Photoshop, Firefly, Illustrator, Corel).
1. Separar cada elemento da referência num arquivo próprio: logos, escudo, textos, mascote ou personagem,
   objetos (ex.: ônibus), fundo (céu, prédios, chão) e grafismos (pinceladas, listras). Nada junto.
2. O que fica escondido atrás de outro elemento é completado (Firefly / preenchimento generativo), para o
   fundo existir inteiro sem o que estava na frente.
3. Logo, escudo, texto e grafismo: VETOR BOM, curvas limpas e poucos pontos. Traçado automático tremido não
   vale: redesenhar. Antes, procurar o vetor pronto (Aimari, Brands of the World).
4. Foto e imagem realista (ônibus, céu, retrato): não viram vetor com qualidade. Ficam recortadas, em camada
   própria, ampliadas em 4K, borda do recorte conferida ampliada. Dizer isso ao dono, sem prometer vetor.
5. Entrega: pasta `ELEMENTOS` do cliente (vetor em `.ai`/`.eps`, imagem em PNG transparente) e a peça `.ai`
   montada com uma camada por elemento.
6. Conferir cada elemento ampliado antes de mostrar, e mandar ao dono a folha com os elementos separados.
7. Objeto principal (ônibus etc.) aparece INTEIRO: se a referência corta, completar o que falta. Vários iguais
   ficam um atrás do outro, nenhum decepado pela borda da peça (dono, 07/12/2026, COHAB).
8. Escritas grandes têm de aparecer inteiras NO MOCKUP: reduzir até sobrar folga nas laterais do corpo.
9. Conferir letra por letra, ampliado: letra com defeito não passa.
10. Contorno também no logo do patrocinador sobre arte (ex.: G1), junto do logo da LED, na cor do fundo da camisa (preto só se o fundo for preto; dono, 11/12/2026).

## Corel nos mockups novos. Exceção: "estilo do Fábio"
- Nos mockups novos o padrão é o CorelDRAW: molde de costura no Corel primeiro, depois o mockup.
- Quando o dono pedir um desenho "estilo do Fábio" (ou "para o Fábio"): fazer em Illustrator +
  Photoshop, porque o Fábio não sabe mexer em Corel e não conseguiria editar. Não precisa o dono
  explicar de novo.
- Sem o dono dizer isso, é Corel.

## Estilo do Fábio (Illustrator + Photoshop)
1. Cada peça (frente, costas, mangas, gola, punho) é montada no Illustrator: vetor, textos vivos,
   elementos soltos e com nome, arte limpa e leve, nas cores da paleta.
2. Salvar em VETORES na pasta do cliente (.ai e .eps por peça), com escudos e logos soltos em EPS.
   Reabrir para conferir e dizer ao dono o que ficou como imagem (ex.: foto de taça).
3. No mockup, cada peça entra como objeto inteligente de vetor (o .ai), no tamanho exato: duplo
   clique abre no Illustrator. Sem PSD achatado nessas peças.
4. Se o dono limpar ou ajustar a arte, o dele é o que vale: tirar a arte de dentro do mockup dele
   e partir dela, nunca da versão antiga.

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
  ~55 mm na fonte do número e número ~270 mm; calção com número ~125 mm e LED ~70 mm em cima.
- ESPESSURA PADRÃO DO CONTORNO (dono, 16/12/2026, Vilas FC aprovado: "quando eu pedir contorno, já
  saber que é essa espessura"): traço centrado de 18 mm no número grande das costas (270 mm), 12 mm no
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

## Cores
- Arte de torcida ou time do PALMEIRAS: preto é proibido em tudo (fundo, contorno, sombra, filete,
  título do mockup). Para escurecer usar só verde escuro.
- Só as cores da paleta Corel da empresa (`Desktop\CORES COREL.xml`, paleta "CORES COREL").
  É obrigatório e não se pergunta a paleta ao dono: ela já está no computador.
- Cor pedida que não existe na paleta: usar a mais próxima e dizer qual foi (RGB). Ex.: azul bebê =
  R0 G180 B232; azul marinho = R0 G33 B69.
- Vale para TODAS as peças e detalhes, também quando a arte é "igual à imagem" ou vem do Firefly:
  trocar pela cor da paleta, nunca copiar o RGB da referência. Antes de mostrar o molde, conferir os
  preenchimentos e contornos no próprio .cdr e a cor que sai no JPG.
- Escudo e logos de patrocinadores mantêm as cores deles.
- Única outra exceção: quando o dono pedir uma cor fora da paleta.

## Mockup
- MEIÃO NÃO É PERSONALIZADO (dono, 15/12/2026, Real Aliança: "é regra"): nunca escudo, desenho, logo, número
  nem camuflado no meião. Fica liso, na cor do kit.
- Base em DESENHO\BASE MOCKUPS\2027. Nunca alterar a base: copiar para a pasta do cliente.
- NUNCA mexer nos quadros LOGO, DETALHE GOLA, M. DIREITA e M. ESQUERDA: são padrão e mostram ao
  cliente o que vai na manga e na gola. Não esconder camadas nem colar recortes neles.
- O PNG que substitui o conteúdo de um objeto inteligente de controle precisa ter o mesmo tamanho em
  pixels e a mesma resolução (300 dpi) do conteúdo original, senão o quadro sai ampliado.
- Conferir cada JPG antes de mandar ao dono: sem sobra de cor da base, nada cortado.
- Nome escrito na lateral da bermuda: na vista de FRENTE do mockup pode alargar a faixa para o nome ser
  lido (costas e molde ficam na largura real). A LED e o escudo nunca saem do lugar da base (dono,
  08/12/2026, bermuda do Ferroviário).

- Modelo novo de camisa (gola, punho, recorte): fazer numa cópia da base, DENTRO dos objetos
  inteligentes branco e preto (para pegar a mesma luz), e abrir as máscaras da gola antiga. A gola tem
  de ficar IGUAL à foto e ao molde de costura, não parecida; curvas discretas como no molde.
- Modelo Roma: a redinha lateral NÃO é a curva grande da slim. É uma faixa estreita e reta que sai
  debaixo da manga, igual na frente e nas costas.
- Modelo Milan: gola careca (redonda), pala em arco na frente e nas costas, manga normal (costura
  reta, que sobe da axila até o alto do ombro sem inclinar para a gola, nunca em V nem raglan), lateral lisa sem redinha, listra no punho.
- No mockup do modelo Milan o dono pediu para tirar o logo LED das costas (o da frente fica) e deixar
  a gola das costas limpa.
- Mockup de modelo novo: marcas de costura bem discretas, nunca linhas fortes.
- Gola vista de trás: ribana redonda acompanhando o pescoço, emendando nas costuras do ombro; nunca
  uma faixa alta lisa com linha reta atravessando.
- Pedido de melhorar um detalhe: mexer só nele; não redesenhar o que o dono já aprovou (ex.: a gola da
  frente). O Firefly redesenha a gola e as costuras, não serve para ajuste fino de modelo.
- Bases de modelos novos ficam em pasta própria em `DESENHO\BASE MOCKUPS\` (ex.: `MODELO ROMA`); a
  pasta 2027 não é alterada.

## Banco de dados (guardar todo logo)
- Todo logo que fizermos, recebermos, recuperarmos ou criarmos do zero é salvo em
  `DESENHO\BANCO DE DADOS`, na pasta certa: `ESCUDOS` (times e instituições), `MASCOTES`,
  `PATROCINIOS`. Salvar o original do cliente e a versão em vetor.
- Nome do arquivo com o nome do time ou da marca, para achar na pesquisa. Ex.: `SIBI (vetor).cdr`,
  `SIBI (original cliente).ai`.
- Salvar assim que o logo ficar pronto, e sempre antes de apagar qualquer coisa da pasta do cliente.

## Pasta do cliente
- Pedido fechado e limpeza: ficam o molde de costura (.cdr), o mockup (.psd) e o JPG do mockup. O
  resto pode ser apagado quando o dono pedir (guardando antes os logos no banco).

## Arte para o cliente
- Imagem de arte para o cliente vai SEM legenda e sem texto quando o dono disser "só a imagem". A
  rota `arte-cliente` do atendente coloca o nome do arquivo como legenda: nesse caso enviar direto
  pelo cliente WhatsApp, sem legenda (script `manda-fernando-sem-legenda.js` do cliente Maria Alvim).
  Só mandar o que o dono pediu (ex.: "só o calção novo").
- Mensagem a cliente que nunca respondeu (ou +24h sem responder) é barrada pela Meta: conferir
  `servidor.log` (`Entrega: delivered` / `ENTREGA FALHOU`) antes de dizer que chegou.
- Antes de qualquer envio, perguntar ao dono no WhatsApp ("posso mandar?") e só mandar com o ok.
- Com as duas versões de calção, mandar as duas imagens juntas e explicar que a camisa é a mesma, o
  que muda é o calção, com o preço do kit de cada opção (tabela oficial em
  `C:\LED-atendente\TABELA_PRECOS_OFICIAL_2026.txt`; calção novo é adicional por peça).

## Economia
- Uma conversa por cliente. Poucas prévias, pequenas. Não reabrir imagem já vista.
- Se o Google Drive (G:) estiver fora, salvar em Área de Trabalho\escritório\DESENHO\<CLIENTE> e
  copiar para o Drive quando voltar.

## Contorno grosso, na cor do fundo da camisa, em escritas, números e logo LED (padrão do dono, 01/12/2026, Pé de Rato; cor corrigida em 11/12/2026)

O dono gosta de contorno em tudo que é destaque ("deixa as coisas mais nítidas") e não quer repetir o pedido: **sempre** pôr contorno grosso na COR DO FUNDO da camisa (preto só se o fundo for preto), atrás do preenchimento (Outline.BehindFill, junta redonda), em nomes, número, slogan e logo da LED, nas camisas e no calção. Valores aprovados no Pé de Rato (traço centrado, metade aparece para fora): nome grande 16 mm, logo LED 50 mm 8 mm (16 ficou grande demais), número 12 mm, slogan 8 mm, texto pequeno (altura 15 mm) 4,8 mm. A cor do contorno acompanha o fundo da camisa, nunca preto fixo.

## Outras regras aprendidas no Pé de Rato (clientes com arte de IA como referência)

- Copiar a fonte da referência com a mais próxima instalada; o dono manda o que usar ("Marker Felt" para textos, número "Adidas 2018" com contorno interno). Texto do cliente em caixa mista: seguir a referência.
- Textura de camisa vinda do Firefly: reduzir a 3 cores da paleta e vetorizar com UM objeto por cor (preto/fundo, cinza, ouro). Calção: faixa central de 10 cm com a mesma textura; sem faixas laterais.
- Download do Firefly não precisa pedir: o dono liberou ("pode fazer").
- Slim: gola e punhos na cor do cliente; peça "Y" (40x41 no molde) e V do pescoço seguem a cor que o dono mandar; etiqueta do pescoço nas costas (id 2053 no calção normal, 1985 no novo) escondida.

## Computador leve (dono, 08/12/2026)
- Salvou, fecha o arquivo. Trabalhe com um documento aberto por vez.
- **Terminou um serviço, feche tudo dele antes de começar o outro** (dono repetiu em 10/12/2026: PC pesado
  trava o Illustrator). Só fica aberto o que o dono pediu para ver.
- Elemento da arte **nunca cortado nem picotado** (dono, 10/12/2026, Colégio Novo Mundo): mundo, número, faixa
  e onda inteiros, passando da borda. **Melhor sobrar do que faltar**; a produção corta depois.
- Ao terminar a rodada, feche o Photoshop, o Illustrator e o CorelDRAW. Arquivo que não é do seu trabalho
  e está sem salvar não se fecha sem o ok do dono.

## Malta: sem punho (dono, 08/12/2026, Atlântico V.D.A)
- O Malta não tem punho: não pintar a barra da manga em outra cor, senão o cliente acha que tem punho.

## Paris também não tem punho (dono, 08/12/2026, Portuguesa de Quinta)
- Antes de pintar a barra da manga, confira o molde de costura do modelo: sem peça de punho, sem faixa na barra.

## Perspectiva do mockup: NUNCA mexer (dono, 08/12/2026)
- Não alterar perspectiva, deformação, tamanho, posição nem máscara das peças da base. Trocar só o CONTEÚDO do
  objeto inteligente (mesmo tamanho e 300 dpi), desenhando reto na peça aberta: quem dá a curva é o objeto.
- Só mexer quando o dono pedir, e só naquele pedido (ex.: faixa na frente da bermuda do Ferroviário).

## Como ligar o .ai sem perder a curva da peça (descoberto em 08/12/2026, Paris e F&R)
- NUNCA colocar o `.ai` direto num objeto inteligente deformado da base: o Photoshop mantém os números da
  transformação mas desenha a peça RETA (manga sem curva). Foi isso que o dono viu várias vezes.
- Use `ferramentas\ligar-ai-sem-perder-perspectiva.ps1`: embrulha cada `.ai` num `.psb` no mesmo tamanho e
  resolução do conteúdo da base (duplo clique abre o .psb e nele o .ai). O dono aceitou esse caminho no Atlântico
  ("se tiver assim, tá bom"); direto ao Illustrator ele prefere, mas só onde não deforma.
- Antes de mostrar QUALQUER mockup, rode `ferramentas\conferir-perspectiva.ps1 -Base ... -Mockup ...`: tem de dar
  0 problemas (diferença só de tamanho do LOGO LED, quando ajustado a 50 mm, é aceitável) e compare a olho com a base.

## Símbolo na gola (dono, 08/12/2026, F&R Gola Dupla)
- Onde a base mostra o escudo do cliente na gola (ex.: Gola Dupla, nos dois lados), o do cliente tem de ir ali,
  na mesma posição e inclinação. Nunca trocar por botão liso nem deixar sem.

## Logo em vetor: o jeito aprovado (dono, 08/12/2026, F&R Salgados) - fazer TODOS assim
- Procure o vetor pronto antes. Sem ele, no Illustrator: letras de destaque e manuscritos traçados em cima do
  original, textos comuns redigitados em fonte parecida, desenhos e ícones redesenhados em curvas limpas.
  Nunca entregar só imagem ampliada ou traçado automático tremido. Salvar .ai e .eps no BANCO DE DADOSSCUDOS.
- LED na camisa: 50 mm de largura, na posição do molde de costura; escudo do peito com 85 mm de altura.
  Rascunho plano também é feito em tamanho real, com essas medidas.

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
- Costas da Gola Dupla = Gola V = Careca (dono, 11/12/2026, aprovado só nestas guias): número 177x220 mm, topo 240 mm abaixo da borda
  de cima, centralizado; nome 260x35 mm, topo 160 mm, em cima do número. Guias rosa no arquivo dos quadros.


- **PATROCÍNIO NA MANGA VAI NA LATERAL (dono, 16/12/2026):** metade na frente e metade nas costas, em cima da costura lateral da manga (Raglan: x 250 do quadro da manga). Nas duas mangas.
