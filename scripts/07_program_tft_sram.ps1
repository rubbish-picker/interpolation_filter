. (Join-Path $PSScriptRoot "00_common.ps1")

$bit = Join-Path $script:FpgaDir "interpolation_filter_tft_top.bit"
if (!(Test-Path -LiteralPath $bit)) {
    throw "Bitstream not found: $bit`nRun .\scripts\05_build_tft_bitstream.ps1 first."
}

$item = Get-Item -LiteralPath $bit
$hash = (Get-FileHash -LiteralPath $bit -Algorithm SHA256).Hash
Write-Host "Ready to program main-branch bitstream:" -ForegroundColor Yellow
Write-Host $item.FullName
Write-Host "Generated: $($item.LastWriteTime)"
Write-Host "SHA256: $hash"

& (Join-Path $script:FpgaDir "program_tft_sram.ps1")
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}
