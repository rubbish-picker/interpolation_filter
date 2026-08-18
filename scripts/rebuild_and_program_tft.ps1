$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot 'build_tft.ps1')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& (Join-Path $PSScriptRoot 'program_tft.ps1')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
