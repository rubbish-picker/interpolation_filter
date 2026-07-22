. (Join-Path $PSScriptRoot "common.ps1")

$tcl = Join-Path $script:FpgaDir "run_tft_impl.tcl"
$bit = Join-Path $script:FpgaDir "interpolation_filter_tft_frequency_sweep.bit"

Write-Step "Build frequency-response sweep bitstream"
Invoke-VivadoTcl -TclPath $tcl -TclArguments @("WRITE_BITSTREAM=1", "FREQUENCY_SWEEP=1")

if (!(Test-Path -LiteralPath $bit)) {
    throw "Vivado completed but the sweep bitstream was not created: $bit"
}

$item = Get-Item -LiteralPath $bit
$hash = (Get-FileHash -LiteralPath $bit -Algorithm SHA256).Hash
Write-Host "Sweep bitstream: $($item.FullName)" -ForegroundColor Green
Write-Host "Generated: $($item.LastWriteTime)"
Write-Host "SHA256: $hash"
