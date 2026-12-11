# Separa cada peça marcada: recorta, amplia e tira o fundo no Photoshop; vetoriza no Illustrator.
# Uso: extrair.ps1 -Lista "<pasta>\pecas.json"   (imprime "PECA <n> OK|ERRO" a cada peça)
param([Parameter(Mandatory = $true)][string]$Lista)
$ErrorActionPreference = 'Stop'
$t = [IO.File]::ReadAllText($Lista, [Text.Encoding]::UTF8) | ConvertFrom-Json
$ps = New-Object -ComObject Photoshop.Application
$ai = New-Object -ComObject Illustrator.Application

$jsPs = @'
app.displayDialogs = DialogModes.NO;
var antes = app.preferences.rulerUnits; app.preferences.rulerUnits = Units.PIXELS;
var doc = app.open(new File(arguments[0]));
var info = 'inteira';
try {
  doc.changeMode(ChangeMode.RGB);
} catch (e) {}
doc.flatten();
var w = doc.width.value, h = doc.height.value;
var x1 = arguments[2] * w / 1000, y1 = arguments[3] * h / 1000, x2 = arguments[4] * w / 1000, y2 = arguments[5] * h / 1000;
var mx = (x2 - x1) * 0.06, my = (y2 - y1) * 0.06;
doc.crop([Math.max(0, x1 - mx), Math.max(0, y1 - my), Math.min(w, x2 + mx), Math.min(h, y2 + my)]);
var maior = Math.max(doc.width.value, doc.height.value);
if (maior < 2000) {
  var f = 2000 / maior;
  doc.resizeImage(UnitValue(Math.round(doc.width.value * f), 'px'), null, 300, ResampleMethod.PRESERVEDETAILS);
}
// texto e patrocinio ficam sobre cor lisa: apaga a cor dos quatro cantos
if (arguments[6] == 'cor') {
  try {
    doc.activeLayer.isBackgroundLayer = false;
    var W = doc.width.value, H = doc.height.value;
    var cantos = [[2, 2], [W - 3, 2], [2, H - 3], [W - 3, H - 3]];
    for (var k = 0; k < 4; k++) {
      var m = new ActionDescriptor(), r = new ActionReference();
      r.putProperty(charIDToTypeID('Chnl'), charIDToTypeID('fsel'));
      m.putReference(charIDToTypeID('null'), r);
      var pt = new ActionDescriptor();
      pt.putUnitDouble(charIDToTypeID('Hrzn'), charIDToTypeID('#Pxl'), cantos[k][0]);
      pt.putUnitDouble(charIDToTypeID('Vrtc'), charIDToTypeID('#Pxl'), cantos[k][1]);
      m.putObject(charIDToTypeID('T   '), charIDToTypeID('Pnt '), pt);
      m.putInteger(charIDToTypeID('Tlrn'), 60);
      m.putBoolean(charIDToTypeID('Cntg'), false);
      m.putBoolean(charIDToTypeID('AntA'), true);
      executeAction(k == 0 ? charIDToTypeID('setd') : charIDToTypeID('AddT'), m, DialogModes.NO);
    }
    doc.selection.clear(); doc.selection.deselect();
    info = 'sem fundo';
  } catch (e) { info = 'com fundo'; }
}
if (arguments[6] == 'sim') {
  try {
    doc.activeLayer.isBackgroundLayer = false;
    var d = new ActionDescriptor(); d.putBoolean(stringIDToTypeID('sampleAllLayers'), false);
    executeAction(stringIDToTypeID('autoCutout'), d, DialogModes.NO);
    doc.selection.invert(); doc.selection.clear(); doc.selection.deselect();
    info = 'sem fundo';
  } catch (e) { info = 'com fundo'; }
}
var o = new PNGSaveOptions();
doc.saveAs(new File(arguments[1]), o, true, Extension.LOWERCASE);
doc.close(SaveOptions.DONOTSAVECHANGES);
app.preferences.rulerUnits = antes;
info;
'@

$jsAi = @'
app.userInteractionLevel = UserInteractionLevel.DONTDISPLAYALERTS;
var doc = app.documents.add(DocumentColorSpace.RGB, 2000, 2000);
var p = doc.placedItems.add(); p.file = new File(arguments[0]);
var grupo = p.trace().tracing;
var o = grupo.tracingOptions;
o.tracingMode = TracingModeType.TRACINGMODECOLOR;
o.maxColors = Number(arguments[2]);
o.pathFidelity = 60; o.cornerFidelity = 60; o.noiseFidelity = 8;
o.fills = true; o.strokes = false; o.ignoreWhite = false;
app.redraw();
grupo.expandTracing();
var b = doc.visibleBounds; doc.artboards[0].artboardRect = b;
doc.saveAs(new File(arguments[1]), new IllustratorSaveOptions());
doc.close(SaveOptions.DONOTSAVECHANGES);
'ok';
'@

$n = 0
foreach ($p in $t.pecas) {
  $nome = '{0:D2} {1}' -f ($n + 1), $p.nome
  $png = Join-Path $t.saida "$nome.png"
  try {
    $semFundo = switch ($p.tipo) { 'foto' { 'nao' } 'grafismo' { 'nao' } 'escudo' { 'sim' } 'mascote' { 'sim' } default { 'cor' } }
    $arg = [object[]]@(($t.imagem -replace '\\', '/'), ($png -replace '\\', '/'), $p.caixa[0], $p.caixa[1], $p.caixa[2], $p.caixa[3], $semFundo)
    $info = $ps.DoJavaScript($jsPs, $arg, 1)
    # foto realista nao vira vetor
    if ($p.tipo -ne 'foto') {
      $cores = if ($p.tipo -eq 'texto' -or $p.tipo -eq 'numero') { 4 } else { 16 }
      $vet = Join-Path $t.saida "$nome.ai"
      [void]$ai.DoJavaScript($jsAi, [object[]]@(($png -replace '\\', '/'), ($vet -replace '\\', '/'), $cores), 1)
      $info += ' + vetor'
    }
    Write-Output "PECA $n OK $info"
  }
  catch {
    Write-Output "PECA $n ERRO $($_.Exception.Message -replace '\s+', ' ')"
  }
  [Console]::Out.Flush()
  $n++
}

# tudo junto num arquivo do Corel
try { & (Join-Path $PSScriptRoot 'corel.ps1') -Pasta $t.saida }
catch { Write-Output "COREL ERRO $($_.Exception.Message -replace '\s+', ' ')" }
