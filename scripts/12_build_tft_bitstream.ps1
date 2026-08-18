$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '00_common.ps1')

$fpgaDir = Join-Path $script:RepoRoot 'shared_cascade_version\fpga'
$tcl = Join-Path $fpgaDir 'run_tft_impl.tcl'
$bit = Join-Path $fpgaDir 'shared_cascade_tft_top.bit'

Write-Step 'Implement unified TFT/DAC/Ethernet top and write bitstream'
Invoke-VivadoTcl -TclPath $tcl
if (!(Test-Path -LiteralPath $bit)) { throw "Bitstream was not generated: $bit" }
$item = Get-Item -LiteralPath $bit
$hash = (Get-FileHash -LiteralPath $bit -Algorithm SHA256).Hash
Write-Host "Bitstream: $($item.FullName)" -ForegroundColor Green
Write-Host "Generated: $($item.LastWriteTime)"
Write-Host "Size:     $($item.Length) bytes"
Write-Host "SHA256:   $hash"
Write-Host "Reports:  $(Join-Path $script:RepoRoot 'shared_cascade_version\reports\tft_top')"
