# Um .ai colocado direto num objeto inteligente deformado do mockup PERDE a curva da peca.
# Esta ferramenta embrulha cada .ai num .psb com o mesmo tamanho e resolucao do conteudo original da base
# e troca no mockup. Duplo clique abre o .psb e, nele, o .ai no Illustrator.
# Uso: powershell -File ferramentas\ligar-ai-sem-perder-perspectiva.ps1 -Base base.psd -Mockup mockup.psd -Vetores pasta_dos_ai -Saida novo.psd
param([Parameter(Mandatory=$true)][string]$Base, [Parameter(Mandatory=$true)][string]$Mockup,
      [Parameter(Mandatory=$true)][string]$Vetores, [Parameter(Mandatory=$true)][string]$Saida)
$ErrorActionPreference = 'Stop'
$tmp = Join-Path $env:TEMP ("so-psb-" + [guid]::NewGuid().ToString('N').Substring(0,8))
New-Item -ItemType Directory -Force "$tmp\ai", "$tmp\psb" | Out-Null

$comum = @'
app.displayDialogs = DialogModes.NO;
var s = stringIDToTypeID;
function dados(id) { var r = new ActionReference(); r.putIdentifier(charIDToTypeID('Lyr '), id); return executeActionGet(r); }
function camadas(p, r) { for (var i = 0; i < p.layers.length; i++) { var c = p.layers[i]; if (c.typename == 'LayerSet') camadas(c, r); else r.push(c.id); } return r; }
'@

# 1) quais objetos tem .ai direto, e o tamanho/resolucao que a base usa em cada um
$listar = $comum + @'
var base = app.open(new File(arguments[0]));
var orig = {}, ids = camadas(base, []);
for (var i = 0; i < ids.length; i++) {
  var d = dados(ids[i]); if (!d.hasKey(s('smartObjectMore'))) continue;
  var m = d.getObjectValue(s('smartObjectMore')); if (!m.hasKey(s('size'))) continue;
  var t = m.getObjectValue(s('size'));
  orig[ids[i]] = [Math.round(t.getDouble(s('width'))), Math.round(t.getDouble(s('height'))), m.getUnitDoubleValue(s('resolution'))];
}
base.close(SaveOptions.DONOTSAVECHANGES);
var doc = app.open(new File(arguments[1]));
var vistos = {}, r = [];
ids = camadas(doc, []);
for (var i = 0; i < ids.length; i++) {
  var d = dados(ids[i]); if (!d.hasKey(s('smartObject'))) continue;
  var so = d.getObjectValue(s('smartObject')); var nome = so.getString(s('fileReference'));
  if (!/\.(ai|psb)$/i.test(nome) || !orig[ids[i]]) continue;
  nome = nome.replace(/\.psb$/i, '.ai');  // peca ja embrulhada: refaz a partir do .ai atualizado
  var chave = d.getObjectValue(s('smartObjectMore')).getString(s('ID'));
  if (vistos[chave]) continue; vistos[chave] = 1;
  r.push([ids[i], nome, orig[ids[i]][0], orig[ids[i]][1], orig[ids[i]][2]].join('|'));
}
doc.close(SaveOptions.DONOTSAVECHANGES);
r.join('\n');
'@

# 2) .ai no tamanho fisico do original
$escalar = @'
app.userInteractionLevel = UserInteractionLevel.DONTDISPLAYALERTS;
var d = app.open(new File(arguments[0]));
var ab = d.artboards[0].artboardRect, x0 = ab[0], y0 = ab[1];
var fx = Number(arguments[2]) / (ab[2] - x0), fy = Number(arguments[3]) / (y0 - ab[3]);
var itens = [], escondidas = [];
for (var l = 0; l < d.layers.length; l++) {
  var ly = d.layers[l]; ly.locked = false; if (!ly.visible) { escondidas.push(ly); ly.visible = true; }
  for (var k = 0; k < ly.pageItems.length; k++) if (ly.pageItems[k].parent == ly) itens.push(ly.pageItems[k]);
}
for (var j = 0; j < itens.length; j++) {
  var it = itens[j]; var lk = it.locked, hd = it.hidden; it.locked = false; it.hidden = false;
  var p = [it.position[0], it.position[1]];
  it.resize(fx * 100, fy * 100, true, true, true, true, Math.min(fx, fy) * 100, Transformation.TOPLEFT);
  it.position = [x0 + (p[0] - x0) * fx, y0 + (p[1] - y0) * fy];
  it.hidden = hd; it.locked = lk;
}
for (var h = 0; h < escondidas.length; h++) escondidas[h].visible = false;
d.artboards[0].artboardRect = [x0, y0, x0 + Number(arguments[2]), y0 - Number(arguments[3])];
var o = new IllustratorSaveOptions(); o.pdfCompatible = true;
d.saveAs(new File(arguments[1]), o);
d.close(SaveOptions.DONOTSAVECHANGES);
'ok';
'@

# 3) .psb com o .ai dentro
$psb = $comum + @'
app.preferences.rulerUnits = Units.PIXELS;
var w = Number(arguments[1]), h = Number(arguments[2]);
var d = app.documents.add(new UnitValue(w, 'px'), new UnitValue(h, 'px'), Number(arguments[3]), 'peca', NewDocumentMode.RGB, DocumentFill.TRANSPARENT);
var a = new ActionDescriptor(); a.putPath(charIDToTypeID('null'), new File(arguments[0]));
a.putEnumerated(charIDToTypeID('FTcs'), charIDToTypeID('QCSt'), charIDToTypeID('Qcsa'));
executeAction(charIDToTypeID('Plc '), a, DialogModes.NO);
var r = new ActionReference(); r.putEnumerated(charIDToTypeID('Lyr '), charIDToTypeID('Ordn'), charIDToTypeID('Trgt'));
function quad() { return executeActionGet(r).getObjectValue(s('smartObjectMore')).getList(s('transform')); }
var q = quad(), qw = q.getDouble(2) - q.getDouble(0), qh = q.getDouble(5) - q.getDouble(1);
if (Math.abs(qw - w) > 0.5 || Math.abs(qh - h) > 0.5) d.activeLayer.resize(w / qw * 100, h / qh * 100, AnchorPosition.MIDDLECENTER);
q = quad(); if (Math.abs(q.getDouble(0)) > 0.3 || Math.abs(q.getDouble(1)) > 0.3) d.activeLayer.translate(-q.getDouble(0), -q.getDouble(1));
var o = new ActionDescriptor(), f = new ActionDescriptor(); f.putBoolean(s('maximizeCompatibility'), true);
o.putObject(charIDToTypeID('As  '), charIDToTypeID('Pht8'), f);
o.putPath(charIDToTypeID('In  '), new File(arguments[4]));
executeAction(charIDToTypeID('save'), o, DialogModes.NO);
d.close(SaveOptions.DONOTSAVECHANGES);
'ok';
'@

# 4) trocar no mockup
$trocar = $comum + @'
var doc = app.open(new File(arguments[0]));
var itens = arguments[1].split(';');
for (var i = 0; i < itens.length; i++) {
  var p = itens[i].split('|');
  var r = new ActionReference(); r.putIdentifier(charIDToTypeID('Lyr '), Number(p[0]));
  var sel = new ActionDescriptor(); sel.putReference(charIDToTypeID('null'), r); sel.putBoolean(charIDToTypeID('MkVs'), false);
  executeAction(charIDToTypeID('slct'), sel, DialogModes.NO);
  var vis = doc.activeLayer.visible, nome = doc.activeLayer.name;
  var a = new ActionDescriptor(); a.putPath(charIDToTypeID('null'), new File(p[1]));
  executeAction(s('placedLayerReplaceContents'), a, DialogModes.NO);
  doc.activeLayer.name = nome; doc.activeLayer.visible = vis;
}
var o = new PhotoshopSaveOptions(); o.layers = true;
doc.saveAs(new File(arguments[2]), o, true);
doc.close(SaveOptions.DONOTSAVECHANGES);
'ok';
'@

$ps = New-Object -ComObject Photoshop.Application
$ai = New-Object -ComObject Illustrator.Application
$lista = $ps.DoJavaScript($listar, @((Resolve-Path -LiteralPath $Base).Path, (Resolve-Path -LiteralPath $Mockup).Path)) -split "`n" | Where-Object { $_ }
if (-not $lista) { "nenhum objeto com .ai direto"; return }
$trocas = @()
foreach ($linha in $lista) {
  $id, $nome, $w, $h, $res = $linha -split '\|'
  $origem = Join-Path $Vetores $nome
  if (-not (Test-Path -LiteralPath $origem)) { "SEM VETOR: $nome (camada $id)"; continue }
  $limpo = "$id " + [IO.Path]::GetFileNameWithoutExtension($nome)
  $copia = "$tmp\$limpo.ai"; Copy-Item -LiteralPath $origem $copia -Force
  $fisico = "$tmp\ai\$nome"
  [void]$ai.DoJavaScript($escalar, @($copia, $fisico, ([double]$w * 72 / [double]$res), ([double]$h * 72 / [double]$res)))
  $arqPsb = "$tmp\psb\" + [IO.Path]::GetFileNameWithoutExtension($nome) + ".psb"
  if (Test-Path -LiteralPath $arqPsb) { $arqPsb = "$tmp\psb\$limpo.psb" }
  [void]$ps.DoJavaScript($psb, @($fisico, $w, $h, $res, $arqPsb))
  Copy-Item -LiteralPath $arqPsb (Join-Path $Vetores (Split-Path $arqPsb -Leaf)) -Force
  $trocas += "$id|$($arqPsb -replace '\\','/')"
  "$nome  ${w}x$h @ $res"
}
[void]$ps.DoJavaScript($trocar, @((Resolve-Path -LiteralPath $Mockup).Path, ($trocas -join ';'), $Saida))
"salvo: $Saida"
