$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '00_common.ps1')

$tcl = Join-Path $script:RepoRoot 'shared_cascade_version\fpga\run_ad_da_impl.tcl'
Write-Step 'Implement external AD/DA top and write bitstream'
Invoke-VivadoTcl -TclPath $tcl
Write-Host "Reports: $(Join-Path $script:RepoRoot 'shared_cascade_version\reports\ad_da_top')" -ForegroundColor Green
