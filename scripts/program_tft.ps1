[CmdletBinding()]
param([switch]$CheckOnly)

$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot '14_program_tft.ps1') -CheckOnly:$CheckOnly
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
