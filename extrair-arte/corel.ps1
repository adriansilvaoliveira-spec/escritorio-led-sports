# Junta as peças de uma pasta num único PECAS.cdr: uma ao lado da outra, soltas e com nome.
# Usa o .ai (vetor) de cada peça; quem não tem vetor (foto) entra como PNG.
param([Parameter(Mandatory = $true)][string]$Pasta)
$ErrorActionPreference = 'Stop'
$corel = New-Object -ComObject CorelDRAW.Application
$doc = $corel.CreateDocument()
$doc.Unit = 3   # milimetros
try {
$i = 0
foreach ($png in Get-ChildItem -LiteralPath $Pasta -Filter *.png | Sort-Object Name) {
  $ai = [IO.Path]::ChangeExtension($png.FullName, '.ai')
  $arquivo = if (Test-Path -LiteralPath $ai) { $ai } else { $png.FullName }
  $doc.Activate()
  $doc.ClearSelection()
  $doc.ActiveLayer.ImportEx($arquivo, 0, $corel.CreateStructImportOptions()).Finish()
  $faixa = $doc.SelectionRange
  if ($faixa.Count -eq 0) { continue }
  $peca = if ($faixa.Count -gt 1) { $faixa.Group() } else { $faixa.Item(1) }
  $peca.Name = $png.BaseName
  $escala = 250 / [Math]::Max($peca.SizeWidth, $peca.SizeHeight)
  $peca.SetSize([double]($peca.SizeWidth * $escala), [double]($peca.SizeHeight * $escala))
  $peca.CenterX = [double](($i % 4) * 300)
  $peca.CenterY = [double](-[Math]::Floor($i / 4) * 300)
  $i++
}
$cdr = Join-Path $Pasta 'PECAS.cdr'
$doc.SaveAs([string]$cdr, $corel.CreateStructSaveAsOptions())
Write-Output "COREL $i"
} finally { $doc.Dirty = $false; $doc.Close() }
