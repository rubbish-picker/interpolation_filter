[CmdletBinding()]
param([switch]$BuildAdDa, [switch]$Program)

$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot '10_run_shared_sim.ps1')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& (Join-Path $PSScriptRoot '11_synthesize_shared_core.ps1')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& (Join-Path $PSScriptRoot '12_build_tft_bitstream.ps1')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
if ($BuildAdDa) {
    & (Join-Path $PSScriptRoot '13_build_ad_da_bitstream.ps1')
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
if ($Program) {
    & (Join-Path $PSScriptRoot '14_program_tft.ps1')
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
