# Envio ao cliente

## Prévia no WhatsApp do dono (dono, 18/12/2026)
- MOCKUP final pronto e conferido: mandar ao dono sem ele pedir, por `POST 3300/painel/api/arte-para-aprovar
  {id, arquivos:[JPGs], texto}`. Ele responde "aprovado <time>" (aí vai ao cliente) ou o que mudar.
- SÓ o mockup final: o "aprovado" dessa rota manda ao cliente. Retângulos e molde continuam sendo mostrados
  na conversa, nunca por essa rota.
- A rota exige pedido de desenho no atendente. Se recusar, ou se o dono não escreve na assessoria há +24h,
  mostrar na conversa e dizer que não chegou no WhatsApp.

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
