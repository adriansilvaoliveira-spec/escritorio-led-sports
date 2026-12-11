' Reabre o app Claude se ele estiver fechado (ex.: depois de o Windows atualizar e reiniciar
' de madrugada), para o Remote Control nao cair. Roda pela tarefa agendada
' "LED - Manter Claude aberto", a cada 5 minutos.
' Desligar: schtasks /delete /tn "LED - Manter Claude aberto" /f
Set wmi = GetObject("winmgmts:\\.\root\cimv2")
' So o app de mesa: o claude.exe dos funcionarios do escritorio fica em outra pasta.
Set app = wmi.ExecQuery("SELECT ProcessId FROM Win32_Process WHERE Name='claude.exe' AND ExecutablePath LIKE '%\\WindowsApps\\Claude[_]%'")
If app.Count = 0 Then
  CreateObject("WScript.Shell").Run "explorer.exe shell:AppsFolder\Claude_pzs8sxrjxfjjc!Claude", 1, False
End If
