$ErrorActionPreference = "Stop"

$vivado = "D:\vivado\Vivado\2018.1\bin\vivado.bat"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$tcl = Join-Path $scriptDir "program_tft_bit.tcl"

Write-Host ""
Write-Host "POWER ON the board now, keep the JTAG cable connected, then press Enter."
Write-Host "This programs FPGA SRAM only. It is lost after power-off."
Read-Host | Out-Null

& $vivado -mode batch -source $tcl
$code = $LASTEXITCODE

Write-Host ""
Write-Host "Done. Check the TFT and buzzer now. You may POWER OFF when finished."
exit $code
