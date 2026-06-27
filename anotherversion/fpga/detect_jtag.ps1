$ErrorActionPreference = "Stop"

$vivado = "D:\vivado\Vivado\2018.1\bin\vivado.bat"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$tcl = Join-Path $scriptDir "detect_jtag.tcl"

Write-Host ""
Write-Host "POWER ON the board now, keep the JTAG cable connected, then press Enter."
Read-Host | Out-Null

& $vivado -mode batch -source $tcl
$code = $LASTEXITCODE

Write-Host ""
Write-Host "You may POWER OFF the board now if you only wanted to detect JTAG."
exit $code
