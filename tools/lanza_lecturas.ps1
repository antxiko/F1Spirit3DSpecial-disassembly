# lanza_lecturas.ps1 -salida work/lec.txt -seg 60 [-maquina Sony_HB-F900] [-teclas "t fila bit ..."] [-discos "t n ..."] [-disco 1]
param([string]$salida, [string]$seg = "60", [string]$maquina = "Sony_HB-F900", [string]$teclas = "", [string]$discos = "", [string]$disco = "1")
$env:LEC_TECLAS = $teclas
$env:LEC_DISCOS = $discos
$env:LEC_SALIDA = $salida
$env:LEC_SEG = $seg
$args_ = @("-machine", $maquina, "-diska", "work/run/disco$disco.dsk", "-script", "tools/omsx_lecturas.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -WorkingDirectory (Get-Location) -Wait -WindowStyle Minimized
