# Gola V: porteiro dos acabamentos. Rodar ANTES de mostrar qualquer mockup; so mostra se sair "OK vies".
#   conferir-vies.ps1 -Mockup "...psd"                      confere desenho e cor (preto)
#   conferir-vies.ps1 -Mockup "...psd" -Cor 255,192,14      confere a cor que o dono pediu
#   ... -Corrigir   devolve as camadas originais da base, pinta os oito e refaz o JPG
param([Parameter(Mandatory)][string]$Mockup, [int[]]$Cor = @(0, 0, 0), [switch]$Corrigir,
  [string]$Base, [int[]]$Detalhe)  # -Detalhe R,G,B: cor so do vies da gola (frente e costas)
$ErrorActionPreference = 'Stop'
if (-not $Base) {
  $raiz = $Mockup.Substring(0, $Mockup.IndexOf('\ARTES\'))
  $Base = "$raiz\DESENHO\BASE MOCKUPS\MODELO V.psd"
}
$ps = New-Object -ComObject Photoshop.Application
$conf = [IO.File]::ReadAllText("$PSScriptRoot\conferir-vies.jsx", [Text.Encoding]::UTF8)
function Test-Vies($modo) { $ps.DoJavaScript($conf, [object[]]@($Mockup, $Cor[0], $Cor[1], $Cor[2], $modo, $Base), 1) }
if ($Corrigir) {
  [void](Test-Vies 'corrigir')
  $pinta = [IO.File]::ReadAllText("$PSScriptRoot\acabamentos-gola-v.jsx", [Text.Encoding]::UTF8)
  $cores = @($Mockup, $Cor[0], $Cor[1], $Cor[2])
  if ($Detalhe) { $cores += $Detalhe[0], $Detalhe[1], $Detalhe[2] }
  [void]$ps.DoJavaScript($pinta, [object[]]$cores, 1)
}
$r = Test-Vies 'conferir'
if ($Corrigir) {
  $jpg = $Mockup -replace '\.psd$', '.jpg'
  $js = "app.displayDialogs=DialogModes.NO; var d=app.open(new File(arguments[0])); var c=d.duplicate('r',true); c.changeMode(ChangeMode.RGB); var o=new JPEGSaveOptions(); o.quality=12; c.saveAs(new File(arguments[1]),o,true); c.close(SaveOptions.DONOTSAVECHANGES); d.close(SaveOptions.DONOTSAVECHANGES); 'ok'"
  [void]$ps.DoJavaScript($js, [object[]]@($Mockup, $jpg), 1)
}
$r
if ($r -notmatch '^OK') { exit 1 }
