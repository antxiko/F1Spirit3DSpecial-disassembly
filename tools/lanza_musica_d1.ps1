# lanza_musica_d1.ps1 -dir work/musica/wav -cuadros 1874 : la musica del disco de apertura (tools/omsx_musica_d1.tcl)
param([string]$dir = "work/musica/wav", [string]$cuadros = "1874")
New-Item -ItemType Directory -Force $dir | Out-Null
$env:MUS_DIR = (Resolve-Path $dir).Path; $env:MUS_CUADROS = $cuadros
$args_ = @("-machine", "Panasonic_FS-A1GT", "-diska", "work/run/disco1.dsk", "-script", "tools/omsx_musica_d1.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -WorkingDirectory (Get-Location) -Wait -WindowStyle Minimized
