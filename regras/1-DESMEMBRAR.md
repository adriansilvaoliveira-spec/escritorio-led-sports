# Etapa 1: desmembrar (logos, escudo, vetor)

## REGRA: vetorizar no padrão de Mirassol, em todas as conversas e lojas (dono, 18/12/2026)
Antes de vetorizar, ler e seguir `Desktop\programa-desenho-mirassol\PASSO-A-PASSO.md`, seção 2:
linhas "Escudo/logo/patrocínio em vetor" e "Logo com degradê", com os scripts `imagem\pintar-por-regiao.ps1`,
`illustrator\pintar-pb.ps1` / `pintar-pb-cores.ps1` / `pintar-pb-exemplo.jsx`. Só o jeito e os scripts: os
arquivos do cliente ficam na pasta da loja dele. Se um passo não puder ser feito, dizer ao dono antes.

## REGRA: símbolo do time 100% igual (dono, 18/12/2026, FAMA)
Mesma letra, mesmas cores, mesmas formas do original. Nada de fonte "parecida": fonte idêntica ou letra
traçada do próprio original (no símbolo, isso vale mais que "texto vivo"). Só muda o que o dono pedir.
Antes de mostrar, sobrepor o vetor ao original e conferir letra por letra e cor por cor.

## REGRA: estrela e contornos limpos, em TODAS as lojas (dono, 18/12/2026: "até pra loja do Jaraguá")
Estrela e contornos do escudo são redesenhados em curvas limpas, com poucos pontos, mesma espessura em toda
a volta e simétricos (desenhar um lado e espelhar), sem serrilhado nem falha. Nunca traçado automático neles.
Ampliar a estrela e as bordas e conferir antes de mostrar.

## Antes de montar qualquer arte (conferir item por item, sem o dono cobrar)
- Imagem ou elemento em BAIXA QUALIDADE (foto, taça, mascote, selo recortado de referência): passar
  OBRIGATORIAMENTE pelo Firefly na web (modelo Gemini 3.1 / Nano Banana 2, resolução 4K, com a
  imagem de referência e o pedido de aumentar a qualidade mantendo a mesma arte). O aprimorador do
  Photoshop sozinho NÃO substitui. Baixar o resultado com o ok do dono.
- Escudo, logo, patch: procurar em vetor primeiro.
- Logo da LED: vetor inteiro, no lugar padrão do molde/mockup, conferido ampliado.

- VETORIZAR LOGO/ESCUDO/PATROCÍNIO = MÉTODO DO DONO (17/12/2026: "essa forma que a gente bolou ficou bem melhor; descarta
  o Vectorizer, a gente não vai usar"). NUNCA usar o Vectorizer.AI. Passo a passo, sempre:
  1) Gemini (Chrome): AUMENTAR A QUALIDADE do logo e pedir em PRETO E BRANCO (mesmo desenho e enquadramento, preto chapado
     no fundo branco, sem cinza nem degradê).
  2) Conferir o P&B com o original, letra por letra (buracos das letras abertos: O, A, P, D, Q; nada inventado). Se o
     Gemini mudar o desenho, usar o original nessa parte.
  3) Vetorizar esse P&B no ILLUSTRATOR (traçado preto e branco, sem ignorar o branco; por script, modo ABUTTING, senão
     os buracos das letras somem): sai limpo, com poucos pontos.
  4) Só então pôr as cores no Illustrator, área por área (paleta Corel), e os degradês de verdade (DOURADO = um objeto só).
  5) Comparar o vetor colorido com o original lado a lado antes de pôr na camisa.
- ESCUDO REDONDO, TAMANHO E ENQUADRAMENTO (dono, 15/12/2026, Professor Monstrinho): o escudo tem de ficar no tamanho real
  e quadrado (ex.: 1500x1500 px), com o círculo enquadrado certinho, centralizado. Os anéis de contorno (dourado, vinho)
  têm de ter a MESMA espessura em cima, embaixo e dos lados; nunca recortar torto a ponto de o anel de cima sair mais
  fino ou sumir. Se a imagem do cliente vier cortada, refazer o anel inteiro, proporcional. Conferir medindo as bordas.
  Escudo do Professor Monstrinho feito pelo método do dono (Gemini P&B → Illustrator → cores): 4.299 pontos, anéis
  iguais nos 4 lados.

- Efeito/estampa da referência do cliente (dono, 15/12/2026, MB Infinity: "faz igual a imagem... só faz o vetor em cima dela"): não redesenhar a olho. Ampliar a referência no Gemini, pedir a estampa PLANA (sem camisa, dobra ou sombra), vetorizar por cima no Illustrator (traço preto e branco, método ABUTTING para manter os vãos) numa peça só, e pôr degradê de verdade, como nos patrocínios (começa transparente e desce até a cor forte). Nada de faixas chapadas nem bolinhas que a referência não pede.
- Patrocínio com preto sobre fundo marinho (dono, 15/12/2026, MB Infinity, WB Pinturas): NÃO trocar as cores do logo (preto virando branco e tarja virando marinho ficou feio, o dono mandou voltar). Manter o original e pôr um CONTORNO BRANCO em volta (imagem\esfumado.ps1 -Cor 255,255,255 -Forca 0 -Raio 1 -Cheio 22).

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

## Logo em vetor: o jeito aprovado (dono, 08/12/2026, F&R Salgados) - fazer TODOS assim
- Procure o vetor pronto antes. Sem ele, no Illustrator: letras de destaque e manuscritos traçados em cima do
  original, textos comuns redigitados em fonte parecida, desenhos e ícones redesenhados em curvas limpas.
  Nunca entregar só imagem ampliada ou traçado automático tremido. Salvar .ai e .eps no BANCO DE DADOSSCUDOS.
- LED na camisa: 50 mm de largura, na posição do molde de costura; escudo do peito com 85 mm de altura.
  Rascunho plano também é feito em tamanho real, com essas medidas.
