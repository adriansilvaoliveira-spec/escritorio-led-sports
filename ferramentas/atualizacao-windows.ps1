# Bloqueia a atualizacao automatica do Windows (pedido do dono, 11/12/2026): o Windows so avisa,
# nao baixa, nao instala e nao reinicia sozinho. Rodar como administrador.
# Desfazer: powershell -File atualizacao-windows.ps1 -Desfazer
param([switch]$Desfazer)
$ErrorActionPreference = 'Stop'
$chave = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'
if ($Desfazer) {
  Remove-ItemProperty $chave -Name AUOptions, NoAutoRebootWithLoggedOnUsers -ErrorAction SilentlyContinue
} else {
  New-Item $chave -Force | Out-Null
  Set-ItemProperty $chave -Name AUOptions -Value 2 -Type DWord                      # avisar antes de baixar
  Set-ItemProperty $chave -Name NoAutoRebootWithLoggedOnUsers -Value 1 -Type DWord  # nao reiniciar sozinho
}
gpupdate /target:computer /force | Out-Null
