# Etapa 4: mockup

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

## Gola V não é City (dono, 10/12/2026, Adega MS)
- Gola V: acabamento em VIÉS, SEM punho (`MODELO V.psd`).
- City: TEM punho (`MODELO CITY.psd`).
- Antes de montar, conferir qual dos dois é. Cliente sem punho com gola V = base `MODELO V`.

## O que trocar no mockup (dono, 10/12/2026)
- Pedido "só camisa": mostrar só `ARTE CAMISETA`.
- Decidir programa e peças por estas regras, sem perguntar ao dono (passo a passo em `.claude/skills/mockup-led`).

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
