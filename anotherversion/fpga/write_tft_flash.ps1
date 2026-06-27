$ErrorActionPreference = "Stop"

$vivado = "D:\vivado\Vivado\2018.1\bin\vivado.bat"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$tcl = Join-Path $scriptDir "write_tft_flash.tcl"

Write-Host ""
Write-Host "POWER ON the board now, keep the JTAG cable connected, then press Enter."
Write-Host "This erases and writes QSPI Flash. Do not power off until Vivado finishes."
Read-Host | Out-Null

& $vivado -mode batch -source $tcl
$code = $LASTEXITCODE

Write-Host ""
Write-Host "Flash step finished. If it succeeded, power-cycle the board to test autostart."
exit $code
