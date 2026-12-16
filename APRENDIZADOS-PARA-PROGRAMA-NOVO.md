# Aprendizados para o programa novo (mockup de camisa por script)

Resumo do que foi descoberto montando um mockup Malta a partir de uma arte de cliente.
Sem dados de cliente e sem segredos. Não versionar no git público sem revisar.

## 1. Fluxo que funcionou
1. Arte de referência do cliente (foto) -> refazer em vetor no Illustrator (Image Trace) -> peças FRENTE, COSTAS, MANGA DIR, MANGA ESQ.
2. Logo/imagem de baixa qualidade: ampliar com Gemini (via Chrome) antes de usar; poupa o Firefly.
3. Copiar o modelo (PSD) para a pasta do cliente e trocar só o conteúdo dos objetos inteligentes (SO).
4. Exportar prévia JPG, conferir, enviar ao dono. Nada vai ao cliente sem ordem dele.

## 2. Regras de ouro do mockup
- NUNCA mexer na perspectiva/malha do mockup: só trocar o conteúdo do objeto inteligente. Nada de Transform, resize ou translate nas camadas externas.
- Quadros de detalhe (LOGO, DETALHE GOLA, MANGAS) são padrão: não tocar.
- Logo da LED fica no lugar do molde (peito esquerdo de quem olha, costas abaixo da gola), em branco.
- Tudo desmembrado (cada elemento solto), fonte nunca em curva, só cores da paleta.
- Qualquer mudança no mockup é conferida na prévia antes de mostrar.

## 3. Photoshop por COM (PowerShell)
- `New-Object -ComObject Photoshop.Application`; scripts JSX via `DoJavaScriptFile`.
- `placedLayerEditContents` só abre o PSB DEPOIS que o script termina: rodar o script, `Start-Sleep 6-7`, rodar um segundo script.
- Trocar conteúdo: `placedLayerReplaceContents` com `desc.putPath(charIDToTypeID('null'), File)`.
- O conteúdo novo entra no tamanho próprio em pixels e centralizado. Um .ai com prancheta em pt vira px x 200/72 num doc de 200 dpi. Então a prancheta do .ai = pixels alvo x 0,36.
- Dentro do PSB, depois de trocar, `translate(-left,-top)` leva a peça ao 0,0 (isso é dentro do PSB, não mexe no mockup).
- Grupos "ARTE ... NÃO MEXER" e a camada "AREA DE IMPRESSÃO" vêm travados: `allLocked=false` para editar e `allLocked=true` depois. Sem isso: erro "Transformar/Substituir/Editar conteúdo não disponível".
- Clones ("copiar") compartilham o conteúdo: trocar um troca todos.
- Camadas de LOGO LED vazias (0,0,0,0) precisam de conteúdo: abrir o SO, tornar visível a camada COR e aplicar cor sólida branca (Color Overlay) para ficar branco.
- Logo com caixa preta (JPG): modo Screen. Chave de transparência por brilho deixou halo branco: não usar.
- Salvar o PSD externo no fim (o saveAs JPG não salva o PSD). Fechar os PSBs com `save()` + `close(DONOTSAVECHANGES)`.
- Pegar documento pelo nome: `app.documents.getByName(...)`; PSBs abertos aparecem como "Objeto Inteligente de Vetor2.psb" etc. (o número muda).
- Reportar resultado de scripts escrevendo em arquivo txt (`File.open('w')`) e lendo no PowerShell.

## 3b. Estrutura do modelo Malta (3000x2911, 200 dpi)
- Corpo frente SO 4687x5787; corpo costas 4690x5990; cada manga 3890x3439.
- Dentro de cada PSB: AREA DE IMPRESSÃO (trocar), LOGO (escudo do cliente, só na frente), FUNDO. Nas costas, NUMERO e NOME DO TIME (esconder se a arte não traz).
- Título do topo é texto vivo (`textItem.contents`). Rodapé e gola ainda precisam ser trocados à parte (gola azul -> preto por PSD liso; rodapé = telefone/Instagram da loja).

## 4. Illustrator por COM
- `New-Object -ComObject Illustrator.Application`; `DoJavaScriptFile`.
- Trace: `placedItem.trace()`, `tracing.tracingOptions.loadFromPreset('16 cores')` (nome em pt-BR), `expandTracing()`.
- Para recriar riscado/pincelada: tracejar a referência e DELETAR preenchimentos pouco saturados (preto/cinza) para tirar sombreado da camisa. Mascarar (pintar de preto) áreas de logo, moto, gola e manga antes de tracejar.
- Exportar prévia com `ExportOptionsPNG24` (`new ExportOptions()` não existe). Nomes com espaço viram hífen.
- Peça final: tracejado em primeiro plano ajustado à prancheta inteira; logo e moto por cima em modo Screen.
- Armadilha vivida: stripes tracejados cobriram logo e moto nas costas; consertar limitando o traço às bordas e limpando ANTES de redimensionar.

## 5. Gemini para ampliar imagem (Claude in Chrome)
- Subir arquivo via `file_upload` no input oculto, pedir ampliação, baixar; arquivo cai em Downloads como `Gemini_Generated_Image_*`.
- Ganho real: logo 1254 px -> 2400 px, moto -> 2236 px.

## 6. Organização e entrega
- Cliente de Mirassol: salvar no Google Drive (`G:\Meu Drive\LED SPORTS MIRASSOL\<CLIENTE>`), nunca no Nextcloud (Nextcloud só como fonte do modelo, leitura).
- Nextcloud: copiar com `[IO.File]::Copy` depois de conceder o diretório.
- Pasta do cliente: REFERENCIA, PECAS, MOCKUP, STATUS.md.
- Arte ao cliente só seg-sex 8h-17h, sempre com ok do dono.
- Mensagens manuais por `fetch` em node (UTF-8), nunca curl com acento.
- Fechar Photoshop/Illustrator/Corel ao terminar (PC com pouca memória).

## 7. Erros a evitar (cada um já custou retrabalho)
1. Redimensionar/mover SO do mockup em vez de trocar o conteúdo interno.
2. Esquecer o logo da LED (SOs vazios no modelo).
3. Arte com formas geométricas inventadas em vez de tracejar a referência.
4. Esquecer de salvar o PSD externo depois de religar travas.
5. Mandar prévia com gola/título/rodapé do modelo ainda errados.

## 7b. Trocar as cores de um mockup antigo da loja (16/12/2026)
- Cliente pede a mesma arte em outras cores (ex.: branco/azul → preto/amarelo): copiar o PSD antigo e trocar só as cores, sem mover nada.
- As cores ficam na Sobreposição de Cor (solidFill) das camadas: em gola, punho, calção, meião e mangas, basta trocar a cor do efeito.
- Pinceladas em vetor com "furos" brancos sobre fundo branco: a sobreposição de cor tapa os furos. Usar Mapa de Degradê (por luminosidade) acima das pinceladas e da base: azul vira amarelo e branco vira preto, num passo só.
- Texto em duas cores no mesmo vetor (uma palavra preta, outra azul): Mapa de Degradê preso (Grup=true) à camada. Preto vira branco e azul vira amarelo, e o texto continua vivo.
- Os clones de gola, viés e LOGO LED dentro dos grupos ARTE UNIFORME têm sobreposição de cor PRÓPRIA, por fora do objeto: trocar ali também, senão a gola continua na cor antiga.
- Abrir um objeto por script e selecionar a camada (`activeLayer`) torna visíveis as camadas escondidas: guardar `visible` antes e devolver depois.
- No PowerShell, `$G` e `$g` são a MESMA variável (não diferencia maiúscula): não usar `$g` para Graphics quando `$G` é uma pasta.

## 8. Ideias para automatizar no programa novo
- Receita única: entrada = 4 imagens (frente, costas, manga D/E) + escudo + nome + telefone/Instagram; saída = PSD + JPG.
- Config por modelo (JSON): tamanhos dos SOs, caminhos das camadas, posição do escudo e do logo da LED, camada da gola e do rodapé.
- Checagem automática pós-montagem: comparar prévia com base, ver se bounds das camadas externas não mudaram.
- Passo de gola e rodapé incluído (ainda manual hoje).
