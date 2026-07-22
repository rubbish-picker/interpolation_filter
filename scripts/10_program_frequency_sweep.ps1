. (Join-Path $PSScriptRoot "common.ps1")

$bit = Join-Path $script:FpgaDir "interpolation_filter_tft_frequency_sweep.bit"
$tcl = Join-Path $script:FpgaDir "program_tft_frequency_sweep_bit.tcl"

if (!(Test-Path -LiteralPath $bit)) {
    throw "Sweep bitstream not found: $bit`nRun .\scripts\09_build_frequency_sweep.ps1 first."
}

$item = Get-Item -LiteralPath $bit
$hash = (Get-FileHash -LiteralPath $bit -Algorithm SHA256).Hash
Write-Host "Ready to program frequency-response sweep bitstream:" -ForegroundColor Yellow
Write-Host $item.FullName
Write-Host "Generated: $($item.LastWriteTime)"
Write-Host "SHA256: $hash"
Write-Host ""
Write-Host "POWER ON the board now, keep JTAG connected, then press Enter."
Write-Host "This programs FPGA SRAM only and is lost after power-off."
Read-Host | Out-Null

Invoke-VivadoTcl -TclPath $tcl
