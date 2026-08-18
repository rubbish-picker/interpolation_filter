param(
    [switch]$GenerateNetlists
)

. (Join-Path $PSScriptRoot "00_common.ps1")

if ($GenerateNetlists) {
    & (Join-Path $PSScriptRoot "02_run_core_impl.ps1")
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }
}

$required = @(
    "interp_44k1_4x_fir_timesim.v", "interp_44k1_4x_fir_timesim.sdf",
    "interp_44k1_8x_fir_timesim.v", "interp_44k1_8x_fir_timesim.sdf",
    "interp_44k1_128x_fir_timesim.v", "interp_44k1_128x_fir_timesim.sdf",
    "interp_48k_4x_fir_timesim.v", "interp_48k_4x_fir_timesim.sdf",
    "interp_48k_8x_fir_timesim.v", "interp_48k_8x_fir_timesim.sdf",
    "interp_48k_128x_fir_timesim.v", "interp_48k_128x_fir_timesim.sdf"
)
$missing = @($required | Where-Object { !(Test-Path -LiteralPath (Join-Path $script:PostSimDir $_)) })
if ($missing.Count -gt 0) {
    throw "Timing netlists are missing. Run .\scripts\02_run_core_impl.ps1 first, or use -GenerateNetlists.`n$($missing -join "`n")"
}

$python = Resolve-Executable -Name "python.exe" -EnvironmentVariable "PYTHON_EXE"
$runner = Join-Path $script:RepoRoot "anotherversion\tools\run_postsim_regression.py"
Write-Step "ModelSim SDF regression: all six modes"
Invoke-Checked -FilePath $python -Arguments @($runner, "--compile", "--run")

Write-Host "Post-implementation summary:" -ForegroundColor Green
Write-Host (Join-Path $script:PostSimDir "postsim_regression_summary.csv")
