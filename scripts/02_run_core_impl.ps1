. (Join-Path $PSScriptRoot "00_common.ps1")

$tcl = Join-Path $script:PostSimDir "run_core_impl.tcl"
$cases = @(
    @{ Fs = "44k1"; Mode = 4 },
    @{ Fs = "44k1"; Mode = 8 },
    @{ Fs = "44k1"; Mode = 128 },
    @{ Fs = "48k"; Mode = 4 },
    @{ Fs = "48k"; Mode = 8 },
    @{ Fs = "48k"; Mode = 128 }
)

foreach ($case in $cases) {
    Write-Step "Core implementation: $($case.Fs) $($case.Mode)x"
    Invoke-VivadoTcl -TclPath $tcl -TclArguments @("FS_TAG=$($case.Fs)", "MODE=$($case.Mode)")
}

Write-Host ""
Write-Host "Six core utilization/timing reports and timing netlists are ready in:" -ForegroundColor Green
Write-Host $script:PostSimDir
