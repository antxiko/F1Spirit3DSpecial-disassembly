# lanza_foto.ps1 -dir work/cotejo -n 6 -cada 7 [-maquina Panasonic_FS-A1GT] [-lin 0x878E] [-pon 0x87FD]
# El disco 1 solo (la demostracion; lin y pon del cargador 1); tools/omsx_foto.tcl vuelca n cuadros
# de carrera, uno cada `cada` segundos emulados. Ventana normal: minimizada, openMSX no repinta.
param([string]$dir = "work/cotejo", [string]$n = "6", [string]$cada = "7", [string]$maquina = "Panasonic_FS-A1GT", [string]$lin = "0x878E", [string]$pon = "0x87FD")
New-Item -ItemType Directory -Force $dir | Out-Null
$env:FOTO_DIR = $dir; $env:FOTO_N = $n; $env:FOTO_CADA = $cada; $env:FOTO_LIN = $lin; $env:FOTO_PON = $pon
$args_ = @("-machine", $maquina, "-diska", "work/run/disco1.dsk", "-script", "tools/omsx_foto.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -WorkingDirectory (Get-Location) -Wait -WindowStyle Normal
