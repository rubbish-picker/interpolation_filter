$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '00_common.ps1')

$tcl = Join-Path $script:RepoRoot 'shared_cascade_version\fpga\run_core_synth.tcl'
Write-Step 'Synthesize shared-cascade FIR core'
Invoke-VivadoTcl -TclPath $tcl
Write-Host "Reports: $(Join-Path $script:RepoRoot 'shared_cascade_version\reports\shared_cascade_core')" -ForegroundColor Green
