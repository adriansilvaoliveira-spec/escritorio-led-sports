param(
  [Parameter(Mandatory)][string]$Quadros,   # .cdr com os quadros (QUADROS - GOLA DUPLA, GOLA V e CARECA.cdr)
  [Parameter(Mandatory)][string]$Peca,      # FRENTE | COSTAS | MANGA DIREITA | MANGA ESQUERDA
  [Parameter(Mandatory)][string]$Fundo,     # PNG do fundo limpo (preenche o quadro inteiro)
  [Parameter(Mandatory)][string]$PecasJson, # pecas.json da extracao
  [Parameter(Mandatory)][string]$PecasDir,  # pasta PECAS (NN NOME.png)
  [Parameter(Mandatory)][string]$Saida,     # .cdr de saida (copia do arquivo de quadros)
  [string]$Previa = '',                     # PDF de previa (opcional)
  [switch]$MoverEscudo                      # leva o escudo ao ponto fixo da loja (padrao: fica onde a arte do cliente pos)
)
# pecas.json: cada item {nome,tipo,caixa:[x1,y1,x2,y2 em 0..1000]}; opcional "pular":true (nao usa a imagem) ou
# "texto","fonte","rgb":[r,g,b],"italico" (cria texto vivo no lugar).
# Encaixa a arte extraida dentro do quadro de UMA peca do molde. Tudo solto, nada agrupado.
# O escudo vai para o PONTO DO ESCUDO (lugar fixo) e o logo da LED fica branco por cima.
$ErrorActionPreference = 'Stop'
# medidas padrao da loja (fonte unica): padroes-modelo-novo.json
$pad = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot 'padroes-modelo-novo.json') | ConvertFrom-Json
$escudoMm = [double]$pad.escudo_time.altura_mm
$ledCor = $pad.logo_led.contorno_rgb; $ledMm50 = [double]$pad.logo_led.contorno_mm_para_50mm_de_largura
$c = New-Object -ComObject CorelDRAW.Application
Copy-Item -LiteralPath $Quadros -Destination $Saida -Force
$d = $c.OpenDocument($Saida); $d.Unit = 3
try {
  $q = $null
  foreach ($sh in $d.ActivePage.Shapes) { if ($sh.Name -eq "QUADRO $Peca") { $q = $sh } }
  if (-not $q) { throw "quadro $Peca nao achado" }
  $L = [double]$q.LeftX; $T = [double]$q.TopY; $W = [double]$q.SizeWidth; $H = [double]$q.SizeHeight

  function Poe($arq, $nome, $u1, $v1, $u2, $v2) {
    $d.ActiveLayer.ImportEx($arq, 802, $c.CreateStructImportOptions()).Finish()
    $s = $d.ActiveShape
    $s.Name = $nome
    $s.SetSize([double]($W * ($u2 - $u1) / 1000), [double]($H * ($v2 - $v1) / 1000))
    $s.CenterX = [double]($L + $W * ($u1 + $u2) / 2000)
    $s.CenterY = [double]($T - $H * ($v1 + $v2) / 2000)
    return $s
  }

  if ($Fundo -ne 'nenhum') { $fd = Poe $Fundo 'FUNDO' 0 0 1000 1000; $fd.OrderToBack() }   # 'nenhum' = fundo em faixas de cor (vetor)

  $pecas = Get-Content -Raw -Encoding UTF8 $PecasJson | ConvertFrom-Json
  if ($pecas -isnot [array]) { $pecas = $pecas.pecas }   # aceita lista pura ou {pecas:[...]}
  $ponto = $null
  foreach ($sh in $d.ActivePage.Shapes) { if ($sh.Name -eq 'PONTO DO ESCUDO') { $ponto = $sh } }
  $i = 0
  foreach ($x in $pecas) { $i++; $x | Add-Member -NotePropertyName idx -NotePropertyValue $i -Force }
  # imagens primeiro, textos vivos por ultimo (ficam por cima de qualquer recorte)
  $ordem = @($pecas | Where-Object { -not $_.texto }) + @($pecas | Where-Object { $_.texto })
  foreach ($p in $ordem) {
    $n = $p.idx
    if ($p.texto) {   # texto vivo (editavel): fonte parecida, no tamanho da caixa marcada
      $tx = $d.ActiveLayer.CreateArtisticText([double]10, [double]10, [string]$p.texto)
      $tx.Text.Story.Font = [string]$p.fonte
      $tx.Text.Story.Size = [double]72
      if ($p.italico) { $tx.Text.Story.Italic = $true }; if ($p.negrito) { $tx.Text.Story.Bold = $true }
      $tx.Fill.UniformColor.RGBAssign([int]$p.rgb[0], [int]$p.rgb[1], [int]$p.rgb[2])
      $tx.Name = $p.nome
      if ($p.curva) {   # texto em curva: arco por 3 pontos (milesimos do quadro), a linha de base do texto segue o arco
        $pts = @(); foreach ($q3 in $p.curva) { $pts += ,@(($L + $W * [double]$q3[0] / 1000), ($T - $H * [double]$q3[1] / 1000)) }
        $x1 = $pts[0][0]; $y1 = $pts[0][1]; $x2 = $pts[1][0]; $y2 = $pts[1][1]; $x3 = $pts[2][0]; $y3 = $pts[2][1]
        $dd = 2 * ($x1 * ($y2 - $y3) + $x2 * ($y3 - $y1) + $x3 * ($y1 - $y2))
        $ux = (($x1*$x1+$y1*$y1) * ($y2 - $y3) + ($x2*$x2+$y2*$y2) * ($y3 - $y1) + ($x3*$x3+$y3*$y3) * ($y1 - $y2)) / $dd
        $uy = (($x1*$x1+$y1*$y1) * ($x3 - $x2) + ($x2*$x2+$y2*$y2) * ($x1 - $x3) + ($x3*$x3+$y3*$y3) * ($x2 - $x1)) / $dd
        $rr = [math]::Sqrt(($x1 - $ux) * ($x1 - $ux) + ($y1 - $uy) * ($y1 - $uy))
        $a1 = [math]::Atan2($y1 - $uy, $x1 - $ux) * 180 / [math]::PI; $a3 = [math]::Atan2($y3 - $uy, $x3 - $ux) * 180 / [math]::PI
        if ($a1 -lt 0) { $a1 += 360 }; if ($a3 -lt 0) { $a3 += 360 }
        $ang = [math]::Abs($a1 - $a3); if ($ang -gt 180) { $ang = 360 - $ang }
        $arco = $d.ActiveLayer.CreateEllipse2([double]$ux, [double]$uy, [double]$rr, [double]$rr, [double](360 - $a1), [double](360 - $a3))
        $arco.Outline.Type = 0; $arco.Name = 'CURVA ' + $p.nome
        $k = ($rr * $ang * [math]::PI / 180) / [double]$tx.SizeWidth
        $tx.Text.Story.Size = [double](72 * $k)
        $ef = $tx.Text.FitToPath($arco)
        if ($p.outro_lado) { $ef.TextOnPath.PlaceOnOtherSide = $true }
      } else {
      $bw = $W * ([double]$p.caixa[2] - [double]$p.caixa[0]) / 1000
      $k = $bw / [double]$tx.SizeWidth
      $tx.SetSize([double]($tx.SizeWidth * $k), [double]($tx.SizeHeight * $k))
      }
      if ($p.esticar) { $tx.SetSize([double]$tx.SizeWidth, [double]($H * ([double]$p.caixa[3] - [double]$p.caixa[1]) / 1000 * [double]$p.esticar)) }   # altura = fracao da caixa
      if ($p.degrade) {
        $g1 = $c.CreateColor(); $g1.RGBAssign([int]$p.degrade.c1[0], [int]$p.degrade.c1[1], [int]$p.degrade.c1[2])
        $g2 = $c.CreateColor(); $g2.RGBAssign([int]$p.degrade.c2[0], [int]$p.degrade.c2[1], [int]$p.degrade.c2[2])
        [void]$tx.Fill.ApplyFountainFill($g1, $g2, 1, [double]270, 0, 0, 50)
      }
      if ($p.contorno) {
        $tx.Outline.Type = 1; $tx.Outline.Width = [double]$p.contorno.mm
        $tx.Outline.Color.RGBAssign([int]$p.contorno.rgb[0], [int]$p.contorno.rgb[1], [int]$p.contorno.rgb[2])
      }
      if (-not $p.curva) {
        $tx.CenterX = [double]($L + $W * ([double]$p.caixa[0] + [double]$p.caixa[2]) / 2000)
        $tx.CenterY = [double]($T - $H * ([double]$p.caixa[1] + [double]$p.caixa[3]) / 2000)
        if ($p.rot) { $tx.Rotate([double]$p.rot) }
      }
      "{0}: texto vivo '{1}' ({2}) {3:N0} x {4:N0} mm" -f $p.nome, $p.texto, $p.fonte, [double]$tx.SizeWidth, [double]$tx.SizeHeight
      continue
    }
    if ($p.tipo -eq 'centralizar' -or $p.tipo -eq 'chao_ao_redor') { continue }   # tratados depois de montar tudo
    if ($p.pular) { continue }
    if ($p.tipo -eq 'faixa') {   # retangulo de cor lisa (vetor), caixa em milesimos do quadro; cor da paleta
      $fx = $d.ActiveLayer.CreateRectangle2([double]($L + $W * [double]$p.caixa[0] / 1000), [double]($T - $H * [double]$p.caixa[3] / 1000), [double]($W * ([double]$p.caixa[2] - [double]$p.caixa[0]) / 1000), [double]($H * ([double]$p.caixa[3] - [double]$p.caixa[1]) / 1000))
      $fx.Fill.UniformColor.RGBAssign([int]$p.rgb[0], [int]$p.rgb[1], [int]$p.rgb[2]); $fx.Outline.Type = 0; $fx.Name = $p.nome
      "{0}: faixa {1:N0} x {2:N0} mm" -f $p.nome, [double]$fx.SizeWidth, [double]$fx.SizeHeight
      continue
    }
    if ($p.tipo -eq 'vetor') {   # .ai solto (arq), largura em mm, centro = ponto da manga (centro da caixa - 15 mm) ou centro da caixa; rgb = cor lisa
      $d.ActiveLayer.ImportEx([string]$p.arq, 0, $c.CreateStructImportOptions()).Finish()
      $sv = $d.ActiveShape; $sv.Name = $p.nome
      if ($p.larg_mm) { $kv = [double]$p.larg_mm / [double]$sv.SizeWidth }
      else { $kv = [math]::Min($W * ([double]$p.caixa[2] - [double]$p.caixa[0]) / 1000 / [double]$sv.SizeWidth, $H * ([double]$p.caixa[3] - [double]$p.caixa[1]) / 1000 / [double]$sv.SizeHeight) }   # sem largura: cabe na caixa
      $sv.SetSize([double]($sv.SizeWidth * $kv), [double]($sv.SizeHeight * $kv))
      $sv.CenterX = [double]($L + $W * ([double]$p.caixa[0] + [double]$p.caixa[2]) / 2000)
      $sv.CenterY = [double]($T - $H * ([double]$p.caixa[1] + [double]$p.caixa[3]) / 2000)
      if ($p.centro_manga) { $sv.CenterY = [double]($sv.CenterY - 15) }
      if ($p.rgb) { $sv.Fill.UniformColor.RGBAssign([int]$p.rgb[0], [int]$p.rgb[1], [int]$p.rgb[2]); $sv.Outline.Type = 0 }
      if ($p.degrade) {
        $g1 = $c.CreateColor(); $g1.RGBAssign([int]$p.degrade.c1[0], [int]$p.degrade.c1[1], [int]$p.degrade.c1[2])
        $g2 = $c.CreateColor(); $g2.RGBAssign([int]$p.degrade.c2[0], [int]$p.degrade.c2[1], [int]$p.degrade.c2[2])
        [void]$sv.Fill.ApplyFountainFill($g1, $g2, 1, [double]270, 0, 0, 50); $sv.Outline.Type = 0
      }
      if ($p.contorno_mm) {   # contorno: copia de baixo com traco grosso na cor 'contorno_rgb', a de cima fica como esta (padrao do contorno da loja)
        $cb = $sv.Duplicate(0, 0); $cb.Name = $p.nome + ' CONTORNO'
        $cr = $p.contorno_rgb; $cw = [double]$p.contorno_mm
        try { $cb.Fill.UniformColor.RGBAssign([int]$cr[0], [int]$cr[1], [int]$cr[2]) } catch {}
        try { $cb.Outline.Type = 1; $cb.Outline.Width = $cw; $cb.Outline.Color.RGBAssign([int]$cr[0], [int]$cr[1], [int]$cr[2]); $cb.Outline.LineJoin = 1 } catch {}
        try { foreach ($f in $cb.Shapes) { $f.Fill.UniformColor.RGBAssign([int]$cr[0], [int]$cr[1], [int]$cr[2]); $f.Outline.Type = 1; $f.Outline.Width = $cw; $f.Outline.Color.RGBAssign([int]$cr[0], [int]$cr[1], [int]$cr[2]); $f.Outline.LineJoin = 1 } } catch {}
        if ($p.esfumacar) {   # esfumaçado: sombra lisa, sem deslocamento, com desfoque grande na mesma cor (brilho em volta do contorno)
          $kc = $c.CreateColor(); $kc.RGBAssign([int]$cr[0], [int]$cr[1], [int]$cr[2])
          try { [void]$cb.CreateDropShadow(0, 100, [int]$p.esfumacar, [double]0, [double]0, $kc) } catch { "aviso: esfumacar falhou: $($_.Exception.Message)" }
        }
        $cb.OrderToFront(); $sv.OrderToFront()
      }
      "{0}: vetor {1:N0} x {2:N0} mm" -f $p.nome, [double]$sv.SizeWidth, [double]$sv.SizeHeight
      continue
    }
    if ($p.tipo -eq 'titulo') {   # titulo em vetor (.ai por camada) com degrade; caixa = area da imagem original recortada
      $tw = $W * ([double]$p.caixa[2] - [double]$p.caixa[0]) / 1000
      $th = $tw * [double]$p.proporcao      # altura/largura do recorte
      $tl = $L + $W * [double]$p.caixa[0] / 1000
      $tt = $T - $H * [double]$p.caixa[1] / 1000
      foreach ($cam in $p.camadas) {
        $d.ActiveLayer.ImportEx((Join-Path $p.dir $cam.arq), 0, $c.CreateStructImportOptions()).Finish()
        $sh = $d.ActiveShape
        $refw = 2610; if ($p.refw) { $refw = [double]$p.refw }
        $ks = $tw / $refw   # px do recorte -> mm
        $sh.SetSize([double]([double]$cam.w * $ks), [double]([double]$cam.h * $ks))
        $sh.LeftX = [double]($tl + [double]$cam.x * $ks); $sh.TopY = [double]($tt - [double]$cam.y * $ks)
        $sh.Name = $cam.nome
        if ($cam.c1) {
        $k1 = $c.CreateColor(); $k1.RGBAssign([int]$cam.c1[0], [int]$cam.c1[1], [int]$cam.c1[2])
        $k2 = $c.CreateColor(); $k2.RGBAssign([int]$cam.c2[0], [int]$cam.c2[1], [int]$cam.c2[2])
        [void]$sh.Fill.ApplyFountainFill($k1, $k2, 1, [double]270, 0, 0, 50) }
        if ($cam.meio) {
          $k3 = $c.CreateColor(); $k3.RGBAssign([int]$cam.meio[0], [int]$cam.meio[1], [int]$cam.meio[2])
          try { [void]$sh.Fill.Fountain.Colors.Add($k3, [double]45) } catch {}
        }
        $sh.Outline.Type = 0
        "{0}: vetor {1:N0} x {2:N0} mm" -f $cam.nome, [double]$sh.SizeWidth, [double]$sh.SizeHeight
      }
      continue
    }
    if ($p.tipo -eq 'arco') {   # filete em vetor: meia-lua com degrade (caixa = largura e altura do arco)
      $aw = $W * ([double]$p.caixa[2] - [double]$p.caixa[0]) / 1000
      $ah = $H * ([double]$p.caixa[3] - [double]$p.caixa[1]) / 1000
      $cx = $L + $W * ([double]$p.caixa[0] + [double]$p.caixa[2]) / 2000
      $topo = $T - $H * [double]$p.caixa[1] / 1000
      $esp = [double]$p.espessura
      $ea = $d.ActiveLayer.CreateEllipse2([double]$cx, [double]($topo - $ah), [double]($aw / 2), [double]$ah)
      $eb = $d.ActiveLayer.CreateEllipse2([double]$cx, [double]($topo - $ah - $esp), [double]($aw / 2), [double]$ah)
      $rr = $eb.Trim($ea, $false, $false)   # meia-lua: grossa no meio, pontas finas
      if ($rr) { $ea = $rr } else { $ea = $d.ActiveShape }      $c1 = $c.CreateColor(); $c1.RGBAssign([int]$p.rgb1[0], [int]$p.rgb1[1], [int]$p.rgb1[2])
      $c2 = $c.CreateColor(); $c2.RGBAssign([int]$p.rgb2[0], [int]$p.rgb2[1], [int]$p.rgb2[2])
      $ea.Fill.ApplyFountainFill($c1, $c2, 1, [double]90, 0, 0, 50)
      $ea.Outline.Type = 0
      $ea.Name = $p.nome
      "{0}: arco vetor degrade {1:N0} x {2:N1} mm" -f $p.nome, [double]$ea.SizeWidth, [double]$ea.SizeHeight
      continue
    }
    if ($p.png) { $png = Get-Item -LiteralPath ([string]$p.png) }   # PNG com caminho explicito (peca de outra extracao, ex.: neve do rodape da frente)
    else { $png = Get-ChildItem -LiteralPath $PecasDir -Filter ('{0:00} *.png' -f $n) | Select-Object -First 1 }
    if (-not $png) { "SEM PNG: $($p.nome)"; continue }
    $x1 = [double]$p.caixa[0]; $y1 = [double]$p.caixa[1]; $x2 = [double]$p.caixa[2]; $y2 = [double]$p.caixa[3]
    $mx = ($x2 - $x1) * 0.06; $my = ($y2 - $y1) * 0.06     # mesma margem do extrair.ps1
    $u1 = [math]::Max(0, $x1 - $mx); $v1 = [math]::Max(0, $y1 - $my)
    $u2 = [math]::Min(1000, $x2 + $mx); $v2 = [math]::Min(1000, $y2 + $my)
    $s = Poe $png.FullName $p.nome $u1 $v1 $u2 $v2
    if ($p.tipo -eq 'escudo') {
      if ($ponto -and $Peca -eq 'FRENTE') {   # PADRAO da loja: escudo do peito com 85 mm de altura, centrado no ponto fixo do molde
        $ke = ($escudoMm * 1.12) / [double]$s.SizeHeight   # a imagem tem 6% de margem de cada lado (1.12)
        $s.SetSize([double]($s.SizeWidth * $ke), [double]($s.SizeHeight * $ke))
        $s.CenterX = [double]$ponto.CenterX; $s.CenterY = [double]$ponto.CenterY
      }
      $s.OrderToFront()   # escudo sempre por cima do mascote
    }
    "{0}: {1:N0} x {2:N0} mm" -f $p.nome, [double]$s.SizeWidth, [double]$s.SizeHeight
  }

  # centralizar: {tipo:'centralizar', nomes:[...], seguir:[...]} -> o conjunto 'nomes' fica no centro do quadro (eixo do logo da LED);
  # 'seguir' anda junto (mesmo deslocamento). Tudo que e centrado nas costas segue o eixo do logo da LED.
  foreach ($g in @($pecas | Where-Object { $_.tipo -eq 'centralizar' })) {
    $alvos = @(); $seg = @()
    foreach ($sh in $d.ActivePage.Shapes) { if (@($g.nomes) -contains $sh.Name) { $alvos += $sh } elseif (@($g.seguir) -contains $sh.Name) { $seg += $sh } }
    if ($alvos.Count -eq 0) { "centralizar: nada achado em $($g.nomes -join ', ')"; continue }
    $ex0 = [double]::MaxValue; $ex1 = [double]::MinValue
    foreach ($sh in $alvos) { if ([double]$sh.LeftX -lt $ex0) { $ex0 = [double]$sh.LeftX }; if ([double]$sh.LeftX + [double]$sh.SizeWidth -gt $ex1) { $ex1 = [double]$sh.LeftX + [double]$sh.SizeWidth } }
    $dx = ($L + $W / 2) - ($ex0 + $ex1) / 2
    foreach ($sh in ($alvos + $seg)) { $sh.Move([double]$dx, [double]0) }
    "centralizado: {0} (deslocou {1:N1} mm)" -f ($g.nomes -join ' + '), $dx
  }

  # chao_ao_redor: a paisagem nao pode parar no meio da peca. Colinas brancas (elipses) ligam as pontas da paisagem as laterais e uma faixa
  # fecha embaixo; passam da borda do quadro (sangria) porque o corte e feito no molde de costura. {tipo:'chao_ao_redor', ref:'NOME', altura_mm, subida_mm, sangria_mm}
  foreach ($g in @($pecas | Where-Object { $_.tipo -eq 'chao_ao_redor' })) {
    $rf = $null; foreach ($sh in $d.ActivePage.Shapes) { if ($sh.Name -eq [string]$g.ref) { $rf = $sh } }
    if (-not $rf) { "chao_ao_redor: nao achei $($g.ref)"; continue }
    $bl = [double]$rf.LeftX; $br = $bl + [double]$rf.SizeWidth; $bb = [double]$rf.TopY - [double]$rf.SizeHeight
    $h1 = [double]$g.altura_mm; $h2 = [double]$g.subida_mm; $sg = [double]$g.sangria_mm
    $yq = $T - $H
    $partes = @()
    # esquerda e direita: elipse centrada na borda do quadro; no encontro com a paisagem ela tem a altura h1 e sobe ate h2 na borda
    $rat = [math]::Sqrt(1 - ($h1 / $h2) * ($h1 / $h2))
    $dl = $bl - $L; $rxl = $dl / $rat
    $dr = ($L + $W) - $br; $rxr = $dr / $rat
    $e1 = $d.ActiveLayer.CreateEllipse2([double]$L, [double]$bb, [double]$rxl, [double]$h2); $partes += $e1
    $e2 = $d.ActiveLayer.CreateEllipse2([double]($L + $W), [double]$bb, [double]$rxr, [double]$h2); $partes += $e2
    # embaixo: faixa do pe da paisagem ate depois da borda de baixo
    $e3 = $d.ActiveLayer.CreateRectangle2([double]($bl - 2), [double]($yq - $sg), [double]($br - $bl + 4), [double]($bb + 2 - ($yq - $sg))); $partes += $e3
    $k = 0
    foreach ($e in $partes) { $k++; $e.Fill.UniformColor.RGBAssign(255, 255, 255); $e.Outline.Type = 0; $e.Name = ('CHAO ' + $k) }
    if ($g.contorno_rgb) {   # o contorno esfumado tambem vale para o chao (colinas e faixa), atras da paisagem
      $cr = $g.contorno_rgb; $kc = $c.CreateColor(); $kc.RGBAssign([int]$cr[0], [int]$cr[1], [int]$cr[2])
      $alvo = $null; foreach ($sh in $d.ActivePage.Shapes) { if ($sh.Name -eq ([string]$g.ref + ' CONTORNO')) { $alvo = $sh } }
      foreach ($e in $partes) {
        $cc = $e.Duplicate(0, 0); $cc.Name = $e.Name + ' CONTORNO'
        $cc.Fill.UniformColor.RGBAssign([int]$cr[0], [int]$cr[1], [int]$cr[2])
        $cc.Outline.Type = 1; $cc.Outline.Width = [double]$g.contorno_mm; $cc.Outline.Color.RGBAssign([int]$cr[0], [int]$cr[1], [int]$cr[2]); $cc.Outline.LineJoin = 1
        try { [void]$cc.CreateDropShadow(0, 100, [int]$g.esfumacar, [double]0, [double]0, $kc) } catch { "aviso: esfumacar chao: $($_.Exception.Message)" }
        if ($alvo) { try { $cc.OrderBackOf($alvo) } catch { "aviso: ordem: $($_.Exception.Message)" } }
      }
    }
    if ($g.mancha_mm) {   # mancha bordo: elipse com transparencia radial atras de tudo da paisagem, escurece o fundo vazado (sem borda dura)
      $cr = $g.contorno_rgb; $mr = [double]$g.mancha_mm
      $mb = $d.ActiveLayer.CreateEllipse2([double]($L + $W / 2), [double]($yq + 10), [double]($W * 0.62), $mr)
      $mb.Name = 'MANCHA BORDO'; $mb.Fill.UniformColor.RGBAssign([int]$cr[0], [int]$cr[1], [int]$cr[2]); $mb.Outline.Type = 0
      try { [void]$mb.Transparency.ApplyFountainTransparency([int]$g.mancha_ini, [int]$g.mancha_fim, 2, [double]0, 0, 0, 50) } catch { "aviso: transparencia: $($_.Exception.Message)" }
      if ($alvo) { try { $mb.OrderBackOf($alvo) } catch {} }
    }
    "chao ao redor de $($g.ref): colinas $([int]$rxl) / $([int]$rxr) mm, altura $h1 -> $h2 mm"
  }

  # logo da LED branco por cima; guias e ponto saem do arquivo final
  $apagar = @()
  $todos = @(); foreach ($sh in $d.ActivePage.Shapes) { $todos += $sh }   # lista fixa: o loop cria copias do logo
  foreach ($sh in $todos) {
    if ($sh.Name -like 'LED*') {   # o logo mora na camada dos quadros (por baixo da arte): traz para a camada da arte, branco e por cima de tudo
      $sh.MoveToLayer($d.ActiveLayer)
      try { $sh.Fill.UniformColor.RGBAssign(255, 255, 255) } catch {}
      try { foreach ($f in $sh.Shapes) { $f.Fill.UniformColor.RGBAssign(255, 255, 255) } } catch {}
      # PADRAO DE CONTORNO (dono): copia de baixo com contorno grosso na cor (vinho, R108 G0 B31 da paleta), copia de cima branca sem contorno; 7 mm para 50 mm de largura
      $bx = $sh.Duplicate(0, 0)
      $ew = $ledMm50 * [double]$sh.SizeWidth / 50
      $bx.Name = 'CONTORNO ' + $sh.Name
      try { $bx.Fill.UniformColor.RGBAssign([int]$ledCor[0], [int]$ledCor[1], [int]$ledCor[2]) } catch {}
      try { $bx.Outline.Type = 1; $bx.Outline.Width = [double]$ew; $bx.Outline.Color.RGBAssign([int]$ledCor[0], [int]$ledCor[1], [int]$ledCor[2]); $bx.Outline.LineJoin = 1 } catch {}
      try { foreach ($f in $bx.Shapes) { $f.Fill.UniformColor.RGBAssign([int]$ledCor[0], [int]$ledCor[1], [int]$ledCor[2]); $f.Outline.Type = 1; $f.Outline.Width = [double]$ew; $f.Outline.Color.RGBAssign([int]$ledCor[0], [int]$ledCor[1], [int]$ledCor[2]); $f.Outline.LineJoin = 1 } } catch {}
      $bx.OrderToFront()
      $sh.OrderToFront()
    }
    elseif ($sh.Name -like 'GUIA *' -or $sh.Name -like 'CENTRO DA MANGA*' -or $sh.Name -eq 'PONTO DO ESCUDO') { $apagar += $sh }
  }
  foreach ($sh in $apagar) { $sh.Delete() }
  $d.Save()
  if ($Previa) { $d.PDFSettings.PublishRange = 1; $d.PublishToPDF($Previa) }
} catch {
  "ERRO linha $($_.InvocationInfo.ScriptLineNumber): $($_.Exception.Message)"; throw
} finally {
  $d.Dirty = $false; $d.Close()
}
'OK montagem'
