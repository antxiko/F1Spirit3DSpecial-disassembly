# lanza_musica.ps1 -lista work/musica/fm.txt -dir work/musica/wav [-esc]
# Graba con tools/omsx_musica.tcl las musicas de la lista (Panasonic FS-A1GT: MSX-MUSIC de serie).
# Con -esc se arranca con ESC pulsado: el juego lee la musica sin FM (son2). Fuera del sandbox.
param([string]$lista = "work/musica/fm.txt", [string]$dir = "work/musica/wav", [switch]$esc, [switch]$cotejo)
New-Item -ItemType Directory -Force $dir | Out-Null
$env:MUS_LISTA = (Resolve-Path $lista).Path; $env:MUS_DIR = (Resolve-Path $dir).Path
$env:MUS_DISCOS = (Resolve-Path "disk").Path
if ($esc) { $env:MUS_ESC = "1" } else { Remove-Item Env:MUS_ESC -ErrorAction SilentlyContinue }
if ($cotejo) { $env:MUS_COTEJO = "1" } else { Remove-Item Env:MUS_COTEJO -ErrorAction SilentlyContinue }
$args_ = @("-machine", "Panasonic_FS-A1GT", "-diska", "work/run/disco2.dsk", "-script", "tools/omsx_musica.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -WorkingDirectory (Get-Location) -Wait -WindowStyle Minimized
