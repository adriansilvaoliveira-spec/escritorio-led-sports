// Gola V: pinta de preto os quatro acabamentos (gola, vies da gola, vies da manga, vies da barra), frente e
// costas, sem trocar o conteudo das camadas (trocar por retangulo deforma o desenho do vies).
// arguments[0] = mockup .psd (copia do cliente, base MODELO V). Opcional: arguments[1..3] = R, G, B de todos;
// arguments[4..6] = R, G, B so do detalhe da gola (vies gola).
app.displayDialogs = DialogModes.NO;
var s = stringIDToTypeID;
var doc = app.open(new File(arguments[0]));
var R = arguments.length > 3 ? Number(arguments[1]) : 0, G = arguments.length > 3 ? Number(arguments[2]) : 0, B = arguments.length > 3 ? Number(arguments[3]) : 0;
var feitas = [], ARGS = arguments;
function pintar(camada) {
  doc.activeLayer = camada; camada.visible = true;
  var det = ARGS.length > 6 && /^vi.s gola/i.test(camada.name), a = ARGS;
  var cor = new ActionDescriptor(); cor.putDouble(charIDToTypeID('Rd  '), det ? Number(a[4]) : R); cor.putDouble(charIDToTypeID('Grn '), det ? Number(a[5]) : G); cor.putDouble(charIDToTypeID('Bl  '), det ? Number(a[6]) : B);
  var so = new ActionDescriptor(); so.putBoolean(s('enabled'), true); so.putEnumerated(s('mode'), s('blendMode'), s('normal'));
  so.putUnitDouble(s('opacity'), s('percentUnit'), 100); so.putObject(s('color'), s('RGBColor'), cor);
  var fx = new ActionDescriptor(); fx.putObject(s('solidFill'), s('solidFill'), so);
  var ref = new ActionReference(); ref.putProperty(s('property'), s('layerEffects')); ref.putEnumerated(s('layer'), s('ordinal'), s('targetEnum'));
  var set = new ActionDescriptor(); set.putReference(charIDToTypeID('null'), ref); set.putObject(charIDToTypeID('T   '), s('layerEffects'), fx);
  executeAction(charIDToTypeID('setd'), set, DialogModes.NO);
  feitas.push(camada.name);
}
function andar(grupo) {
  for (var i = 0; i < grupo.layers.length; i++) {
    var c = grupo.layers[i];
    if (c.typename == 'LayerSet') andar(c);
    else if (/^(gola|vi.s gola|vi.s manga|vi.s barra)( copiar)?$/i.test(c.name)) pintar(c);
  }
}
andar(doc.layerSets.getByName('ARTE CAMISETA'));
doc.save(); doc.close(SaveOptions.DONOTSAVECHANGES);
feitas.length + ' camadas: ' + feitas.join(', ');
