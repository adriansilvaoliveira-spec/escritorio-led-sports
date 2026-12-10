// Gola V: confere (e corrige a barra) os quatro acabamentos, frente e costas, medindo no proprio .psd.
// arguments: [0] mockup .psd  [1..3] cor esperada R,G,B  [4] "corrigir" para afinar a barra das costas
// Saida: uma linha por problema; "OK ..." quando passa. Nao troca conteudo de camada (regra do dono).
app.displayDialogs = DialogModes.NO;
var s = stringIDToTypeID, c = charIDToTypeID;
var d = app.open(new File(arguments[0]));
var R = Number(arguments[1]), G = Number(arguments[2]), B = Number(arguments[3]), corrigir = arguments[4] == 'corrigir';
var lista = [], erros = [], notas = [];
function andar(g) {
  for (var i = 0; i < g.layers.length; i++) {
    var l = g.layers[i];
    if (l.typename == 'LayerSet') andar(l);
    else if (/^(gola|vi.s gola|vi.s manga|vi.s barra)( copiar)?$/i.test(l.name)) lista.push(l);
  }
}
andar(d.layerSets.getByName('ARTE CAMISETA'));
function info(id) { var r = new ActionReference(); r.putIdentifier(c('Lyr '), id); return executeActionGet(r); }
function cor(id) {
  var g = info(id);
  if (!g.hasKey(s('layerEffects'))) return null;
  if (g.hasKey(s('layerFXVisible')) && !g.getBoolean(s('layerFXVisible'))) return null;
  var fx = g.getObjectValue(s('layerEffects'));
  if (!fx.hasKey(s('solidFill'))) return null;
  var so = fx.getObjectValue(s('solidFill'));
  if (!so.getBoolean(s('enabled'))) return null;
  var k = so.getObjectValue(s('color'));
  if (!k.hasKey(c('Rd  '))) return null;
  return [Math.round(k.getDouble(c('Rd  '))), Math.round(k.getDouble(c('Grn '))), Math.round(k.getDouble(c('Bl  ')))];
}
function selecionar(l) { var r = new ActionReference(); r.putIdentifier(c('Lyr '), l.id); var a = new ActionDescriptor(); a.putReference(c('null'), r); a.putBoolean(c('MkVs'), false); executeAction(c('slct'), a, DialogModes.NO); }
function carregar(qual) { var r = new ActionReference(); r.putProperty(c('Chnl'), c('fsel')); var a = new ActionDescriptor(); a.putReference(c('null'), r); var t = new ActionReference(); t.putEnumerated(c('Chnl'), c('Chnl'), c(qual)); a.putReference(c('T   '), t); executeAction(c('setd'), a, DialogModes.NO); }
function guardar() { var ch = d.channels.add(); d.selection.store(ch); d.activeChannels = d.componentChannels; return ch; }
// o que aparece da camada (pixels dela dentro da mascara) vira um canal
function visivel(l) {
  selecionar(l);
  if (info(l.id).getBoolean(s('hasUserMask'))) { carregar('Msk '); var m = guardar(); selecionar(l); carregar('Trsp'); d.selection.load(m, SelectionType.INTERSECT); var v = guardar(); m.remove(); d.activeChannels = d.componentChannels; return v; }
  carregar('Trsp'); return guardar();
}
// espessura media = area visivel / largura
function espessura(l) {
  var v = visivel(l); d.selection.load(v); var b = d.selection.bounds; d.selection.deselect(); d.activeChannels = [v]; var h = v.histogram, area = 0;
  for (var i = 1; i < 256; i++) area += h[i] * i / 255;
  d.selection.deselect(); v.remove(); d.activeChannels = d.componentChannels;
  return area / (b[2].value - b[0].value);
}
function afinar(l, px) {
  var v = visivel(l); d.selection.load(v);
  d.selection.translateBoundary(0, new UnitValue(-px, 'px')); var acima = guardar();
  d.selection.load(v); d.selection.load(acima, SelectionType.DIMINISH);
  selecionar(l);
  if (info(l.id).getBoolean(s('hasUserMask'))) {
    d.selection.invert();
    var rm = new ActionReference(); rm.putEnumerated(c('Chnl'), c('Chnl'), c('Msk ')); var sm = new ActionDescriptor(); sm.putReference(c('null'), rm); sm.putBoolean(c('MkVs'), false); executeAction(c('slct'), sm, DialogModes.NO);
    var fl = new ActionDescriptor(); fl.putEnumerated(c('Usng'), c('FlCn'), c('Blck')); executeAction(c('Fl  '), fl, DialogModes.NO);
  } else {
    var a = new ActionDescriptor(); a.putClass(c('Nw  '), c('Chnl')); var r = new ActionReference(); r.putEnumerated(c('Chnl'), c('Chnl'), c('Msk ')); a.putReference(c('At  '), r); a.putEnumerated(c('Usng'), c('UsrM'), c('RvlS')); executeAction(c('Mk  '), a, DialogModes.NO);
  }
  d.selection.deselect(); v.remove(); acima.remove(); d.activeChannels = d.componentChannels;
}
var frente = null, costas = null;
if (lista.length < 8) erros.push('FALTA acabamento: achei so ' + lista.length + ' das 8 camadas');
for (var i = 0; i < lista.length; i++) {
  var l = lista[i], nome = l.name;
  if (!l.visible) erros.push('ESCONDIDO: ' + nome);
  var k = cor(l.id), detalhe = /^vi.s gola/i.test(nome);
  if (!k) erros.push('SEM COR (mostra a cor da base): ' + nome);
  else if (Math.abs(k[0] - R) + Math.abs(k[1] - G) + Math.abs(k[2] - B) > 12) (detalhe ? notas : erros).push('COR ' + k.join(',') + ' em ' + nome);
  if (/^vi.s barra$/i.test(nome)) frente = l;
  if (/^vi.s barra copiar$/i.test(nome)) costas = l;
}
if (frente && costas) {
  var ef = espessura(frente), ec = espessura(costas);
  if (ec > ef * 1.6 && corrigir) { afinar(costas, Math.round(ef)); ec = espessura(costas); notas.push('barra das costas afinada'); d.save(); }
  if (ec > ef * 1.6) erros.push('TARJA: barra das costas ' + Math.round(ec) + ' px, frente ' + Math.round(ef) + ' px');
  notas.push('barra frente ' + Math.round(ef) + ' px, costas ' + Math.round(ec) + ' px');
}
d.close(SaveOptions.DONOTSAVECHANGES);
(erros.length ? erros.join('\n') : 'OK vies') + '\n(' + notas.join('; ') + ')';
