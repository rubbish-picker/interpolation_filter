$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot '12_build_tft_bitstream.ps1')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
