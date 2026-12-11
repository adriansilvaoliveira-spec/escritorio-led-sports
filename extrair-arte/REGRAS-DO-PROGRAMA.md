# Extrair arte — regras que o programa segue sozinho (sem conversa)

O operador só escolhe o modelo e manda a arte do cliente. O resto sai daqui. Regra nova do dono vai para este arquivo
e para o script que a executa, nunca só para a conversa.

## Modelo Gola V = Gola Dupla = Careca
Arquivo de quadros: `DESENHO\MOLDE DE COSTURA\QUADROS\QUADROS - GOLA DUPLA, GOLA V e CARECA.cdr` (mm, tamanho real).
- FRENTE 595 x 750, COSTAS 595 x 765, MANGA DIREITA e MANGA ESQUERDA 285 x 543,8.
- **Prévia do molde completo sempre em escala real** (mesmo px/mm nas quatro peças; frente 15 mm mais baixa que as costas).
- **Mangas em pé.** A barra é uma faixa VERTICAL na lateral: manga DIREITA = barra no lado ESQUERDO do quadro; manga ESQUERDA =
  barra no lado DIREITO. Nunca embaixo. Largura da barra: ~70% da primeira versão (22 / 15 / 32 mm: ponta branca, vermelho fino,
  branco largo, de fora para dentro, ajustar às cores da arte).
- **Centro da manga** = centro do quadro menos 15 mm para baixo (patrocínio/floco).
- **Logo da LED branco por cima**, no lugar fixo, na FRENTE (`LED`) e nas COSTAS (`LED COM NÚMERO`). `montar-quadro.ps1` já faz
  (move da camada dos quadros). Se a arte encostar nele, a arte sai do lugar.
- Costas: número 177x220 mm (topo 240 mm), nome 260x35 mm (topo 160 mm), só se a arte/ficha trouxer.
- **Escudo do time: padrão 85 mm de altura**, centrado no ponto fixo do peito (o script redimensiona sozinho). Sem estrela em cima do escudo/logo.
- **Costas: tudo centralizado no eixo do logo da LED** (passo centralizar no JSON). **Logo da LED com contorno vermelho** (padrão: cópia vermelha grossa atrás, 7 mm para 50 mm de largura; o script faz).
- Escudo do cliente vai ao ponto fixo da frente; nada de retângulo solto, tudo desmembrado (um objeto por elemento).

## Como reproduzir a arte do cliente
1. Marcar as peças (extrair.ps1): fundo, escudo, mascote, textos, desenhos.
2. **Chapado (floco, silhueta, título, logo): Gemini P&B -> VTracer -> cor/degradê no Corel** (`bw_vetorizar.py`, `titulo_gemini.py`).
   Se a cena for grande e o Gemini inventar elementos, usar o contorno da própria arte (máscara do alfa).
3. **Sombreado (Papai Noel, presentes, neve, fundo): fica imagem**, recortada e solta.
4. **Escritas:** texto vivo em fonte parecida (a que achar mais parecida; avisar qual), nunca em curva; texto em curva do desenho
   (faixa) usa `curva` (3 pontos) no `montar-quadro.ps1`.
5. **Cores só da paleta Corel** (`CORES COREL.xml`); degradês podem usar tons próximos aos da arte.
6. Montar com `montar-quadro.ps1` (tipos: imagem, `texto`, `titulo`, `vetor`, `faixa`, `arco`), gerar prévia e conferir:
   logo da LED aparece, nada em cima dele, escala real, nada vazando do quadro.

## O que ainda NÃO é automático (depende do Claude/operador)
- Pedir ao Gemini (Chrome) o preto e branco de cada folha e baixar a imagem.
- Escolher a fonte, o degradê e a posição de cada elemento (JSON de montagem feito à mão).
- Posição da barra e do floco nas mangas a partir da arte do cliente.
- Painel PATROCINADORES e estrela ainda são imagem.
- Conferência final olhando a prévia (e abrir no Corel).
