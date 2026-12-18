# Envio ao cliente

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
