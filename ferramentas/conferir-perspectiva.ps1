# Compara um mockup com a base: transformacao, deformacao, tamanho e resolucao de cada objeto inteligente,
# e camadas apagadas ou movidas. So leitura: abre, mede e fecha sem salvar.
# Uso: powershell -File ferramentas\conferir-perspectiva.ps1 -Base "...\MODELO PARIS.psd" -Mockup "...\X - MOCKUP.psd"
param([Parameter(Mandatory=$true)][string]$Base, [Parameter(Mandatory=$true)][string]$Mockup)

$jsx = @'
var alvo = new File(arguments[0]);
app.displayDialogs = DialogModes.NO;
var jaAberto = null;
for (var i = 0; i < app.documents.length; i++) { try { if (app.documents[i].fullName.fsName == alvo.fsName) jaAberto = app.documents[i]; } catch (e) {} }
var doc = jaAberto ? jaAberto : app.open(alvo);
var s = stringIDToTypeID;
function lista(d, k) { if (!d.hasKey(s(k))) return ''; var l = d.getList(s(k)), r = []; for (var i = 0; i < l.count; i++) r.push(Math.round(l.getDouble(i))); return r.join(','); }
var saida = [];
function andar(pai, caminho) {
  for (var i = 0; i < pai.layers.length; i++) {
    var c = pai.layers[i], nome = caminho + '/' + c.name;
    if (c.typename == 'LayerSet') { andar(c, nome); continue; }
    var ref = new ActionReference(); ref.putIdentifier(charIDToTypeID('Lyr '), c.id);
    var d = executeActionGet(ref);
    var b = c.bounds, caixa = [Math.round(b[0].as('px')), Math.round(b[1].as('px')), Math.round(b[2].as('px')), Math.round(b[3].as('px'))].join(',');
    if (d.hasKey(s('smartObjectMore'))) {
      var m = d.getObjectValue(s('smartObjectMore'));
      var tam = '', res = '';
      if (m.hasKey(s('size'))) { var t = m.getObjectValue(s('size')); tam = Math.round(t.getDouble(s('width'))) + 'x' + Math.round(t.getDouble(s('height'))); }
      if (m.hasKey(s('resolution'))) res = Math.round(m.getUnitDoubleValue(s('resolution')));
      saida.push(['SO', c.id, nome, lista(m, 'transform'), lista(m, 'nonAffineTransform'), tam, res].join('|'));
    } else {
      saida.push(['PX', c.id, nome, caixa].join('|'));
    }
  }
}
andar(doc, '');
if (!jaAberto) doc.close(SaveOptions.DONOTSAVECHANGES);
saida.join('\n');
'@

$ps = New-Object -ComObject Photoshop.Application
function Get-Camadas($arquivo) {
  $r = @{}
  foreach ($linha in ($ps.DoJavaScript($jsx, @($arquivo)) -split "`n")) {
    $p = $linha -split '\|'
    if ($p.Count -gt 2) { $r[$p[1]] = $p }
  }
  return $r
}
$b = Get-Camadas (Resolve-Path -LiteralPath $Base).Path
$m = Get-Camadas (Resolve-Path -LiteralPath $Mockup).Path

function Diferente($x, $y) {
  $a = "$x" -split ','; $c = "$y" -split ','
  if ($a.Count -ne $c.Count) { return $true }
  for ($i = 0; $i -lt $a.Count; $i++) { if ([Math]::Abs([double]("0" + $a[$i]).Replace('0-', '-') - [double]("0" + $c[$i]).Replace('0-', '-')) -gt 3) { return $true } }
  return $false
}

$erros = 0
foreach ($id in $b.Keys) {
  $x = $b[$id]
  $y = $m[$id]
  # camada devolvida da base (conferir-vies) ganha id novo: vale a de mesmo caminho
  if (-not $y) { $y = $m.Values | Where-Object { $_[2] -eq $x[2] } | Select-Object -First 1 }
  if (-not $y) { "APAGADA/TROCADA: $($x[2])"; $erros++; continue }
  if ($x[0] -eq 'SO') {
    if ($y[0] -ne 'SO') { "DEIXOU DE SER OBJETO INTELIGENTE: $($x[2])"; $erros++; continue }
    $motivos = @()
    if (Diferente $x[3] $y[3]) { $motivos += "posicao/perspectiva" }
    if (Diferente $x[4] $y[4]) { $motivos += "deformacao" }
    if ($x[5] -ne $y[5]) { $motivos += "tamanho $($x[5]) -> $($y[5])" }
    if ($x[6] -ne $y[6]) { $motivos += "resolucao $($x[6]) -> $($y[6])" }
    if ($motivos.Count) { "ALTERADO: $($x[2]) : $($motivos -join '; ')"; $erros++ }
  }
}
"objetos inteligentes na base: $(@($b.Values | Where-Object { $_[0] -eq 'SO' }).Count); problemas: $erros"
