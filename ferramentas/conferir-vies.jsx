// Gola V: compara os oito acabamentos do mockup com os da BASE (desenho e cor); com "corrigir", devolve
// as camadas originais da base. A cor e pintada depois por acabamentos-gola-v.jsx.
// arguments: [0] mockup .psd  [1..3] cor esperada R,G,B  [4] "corrigir" ou "conferir"  [5] MODELO V.psd
app.displayDialogs = DialogModes.NO;
var s = stringIDToTypeID, c = charIDToTypeID;
var R = Number(arguments[1]), G = Number(arguments[2]), B = Number(arguments[3]), corrigir = arguments[4] == 'corrigir';
var base = app.open(new File(arguments[5]));
var d = app.open(new File(arguments[0]));
var NOME = /^(gola|vi.s gola|vi.s manga|vi.s barra)( copiar)?$/i;
function listar(doc) {
  app.activeDocument = doc;
  var m = [];
  function andar(g) {
    for (var i = 0; i < g.layers.length; i++) {
      var l = g.layers[i];
      if (l.typename == 'LayerSet') andar(l); else if (NOME.test(l.name)) m.push(l);
    }
  }
  andar(doc.layerSets.getByName('ARTE CAMISETA'));
  return m;
}
function achar(doc, nome) { var m = listar(doc); for (var i = 0; i < m.length; i++) if (m[i].name == nome) return m[i]; return null; }
function info(id) { var r = new ActionReference(); r.putIdentifier(c('Lyr '), id); return executeActionGet(r); }
function selecionar(l) { var r = new ActionReference(); r.putIdentifier(c('Lyr '), l.id); var a = new ActionDescriptor(); a.putReference(c('null'), r); a.putBoolean(c('MkVs'), false); executeAction(c('slct'), a, DialogModes.NO); }
function carregar(qual) { var r = new ActionReference(); r.putProperty(c('Chnl'), c('fsel')); var a = new ActionDescriptor(); a.putReference(c('null'), r); var t = new ActionReference(); t.putEnumerated(c('Chnl'), c('Chnl'), c(qual)); a.putReference(c('T   '), t); executeAction(c('setd'), a, DialogModes.NO); }
function guardar(doc) { var ch = doc.channels.add(); doc.selection.store(ch); doc.activeChannels = doc.componentChannels; return ch; }
// area que aparece da camada (pixels dela dentro da mascara)
function area(doc, l) {
  app.activeDocument = doc; selecionar(l); var v;
  if (info(l.id).getBoolean(s('hasUserMask'))) { carregar('Msk '); var m = guardar(doc); selecionar(l); carregar('Trsp'); doc.selection.load(m, SelectionType.INTERSECT); v = guardar(doc); m.remove(); doc.activeChannels = doc.componentChannels; }
  else { carregar('Trsp'); v = guardar(doc); }
  doc.selection.deselect(); doc.activeChannels = [v]; var h = v.histogram, total = 0;
  for (var i = 1; i < 256; i++) total += h[i] * i / 255;
  doc.activeChannels = doc.componentChannels; v.remove(); doc.activeChannels = doc.componentChannels;
  return total;
}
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
var nomes = [], erros = [], notas = [], i;
var originais = listar(base);
for (i = 0; i < originais.length; i++) nomes.push(originais[i].name);
if (corrigir) {
  for (i = 0; i < nomes.length; i++) {
    var velha = achar(d, nomes[i]);
    if (!velha) continue;
    var origem = achar(base, nomes[i]);
    var nova = origem.duplicate(velha, ElementPlacement.PLACEBEFORE);
    app.activeDocument = d; velha.remove();
  }
  var postas = listar(d); for (i = 0; i < postas.length; i++) postas[i].visible = true;
  notas.push('camadas originais da base devolvidas'); d.save();
}
for (i = 0; i < nomes.length; i++) {
  var ab = area(base, achar(base, nomes[i]));
  var l = achar(d, nomes[i]);
  if (!l) { erros.push('FALTA ' + nomes[i]); continue; }
  if (!l.visible) erros.push('ESCONDIDO: ' + nomes[i]);
  var a = area(d, l);
  if (Math.abs(a - ab) > ab * 0.1) erros.push('DESENHO TROCADO em ' + nomes[i] + ': ' + Math.round(a) + ' px, base ' + Math.round(ab) + ' px');
  var k = cor(l.id), detalhe = /^vi.s gola/i.test(nomes[i]);
  if (!k) erros.push('SEM COR: ' + nomes[i]);
  else if (Math.abs(k[0] - R) + Math.abs(k[1] - G) + Math.abs(k[2] - B) > 12) (detalhe ? notas : erros).push('COR ' + k.join(',') + ' em ' + nomes[i]);
}
app.activeDocument = d; d.close(SaveOptions.DONOTSAVECHANGES);
app.activeDocument = base; base.close(SaveOptions.DONOTSAVECHANGES);
(erros.length ? erros.join('\n') : 'OK vies') + '\n(' + notas.join('; ') + ')';
