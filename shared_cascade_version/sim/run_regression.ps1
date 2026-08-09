$ErrorActionPreference = 'Stop'

$simDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$versionDir = Split-Path -Parent $simDir
$rtlDir = Join-Path $versionDir 'rtl'
$buildDir = Join-Path $simDir 'build'
$reportDir = Join-Path $versionDir 'reports'
$iverilog = if ($env:IVERILOG_EXE) { $env:IVERILOG_EXE } else { 'C:\iverilog\bin\iverilog.exe' }
$vvp = if ($env:VVP_EXE) { $env:VVP_EXE } else { 'C:\iverilog\bin\vvp.exe' }

New-Item -ItemType Directory -Path $buildDir -Force | Out-Null
New-Item -ItemType Directory -Path $reportDir -Force | Out-Null

$sources = @(
    (Join-Path $rtlDir 'shared_cascade_coeff_rom.v'),
    (Join-Path $rtlDir 'shared_cascade_interp_fir.v')
)

Push-Location $versionDir
try {
    $rows = foreach ($mode in 0..5) {
        $functionalVvp = Join-Path $buildDir "functional_mode$mode.vvp"
        $functionalSources = $sources + (Join-Path $simDir 'tb_shared_cascade_interp_fir.v')
        & $iverilog -g2005 "-DTEST_MODE=$mode" -s tb_shared_cascade_interp_fir -o $functionalVvp $functionalSources
        if ($LASTEXITCODE -ne 0) {
            throw "Functional compile failed for mode $mode"
        }
        $functionalOutput = (& $vvp $functionalVvp) -join "`n"
        if ($LASTEXITCODE -ne 0 -or $functionalOutput -notmatch 'PASS mode=(\d+) inputs=(\d+) outputs=(\d+) cycles=(\d+) errors=0') {
            throw "Functional simulation failed for mode $mode`n$functionalOutput"
        }
        $inputs = [int]$Matches[2]
        $outputs = [int]$Matches[3]
        $functionalCycles = [int]$Matches[4]

        $throughputVvp = Join-Path $buildDir "throughput_mode$mode.vvp"
        $throughputSources = $sources + (Join-Path $simDir 'tb_shared_cascade_interp_fir_throughput.v')
        & $iverilog -g2005 "-DTEST_MODE=$mode" -s tb_shared_cascade_interp_fir_throughput -o $throughputVvp $throughputSources
        if ($LASTEXITCODE -ne 0) {
            throw "Throughput compile failed for mode $mode"
        }
        $throughputOutput = (& $vvp $throughputVvp) -join "`n"
        if ($LASTEXITCODE -ne 0 -or $throughputOutput -notmatch 'PASS mode=(\d+) ratio=(\d+) busy_cycles=(\d+) available_cycles=(\d+) margin=(\d+) outputs=(\d+)') {
            throw "Throughput simulation failed for mode $mode`n$throughputOutput"
        }

        [pscustomobject]@{
            ModeId = $mode
            FsInHz = if ($mode -le 2) { 44100 } else { 48000 }
            Ratio = [int]$Matches[2]
            InputsCompared = $inputs
            OutputsCompared = $outputs
            FunctionalCycles = $functionalCycles
            BusyCyclesPerInput = [int]$Matches[3]
            AvailableCyclesPerInput = [int]$Matches[4]
            MarginCycles = [int]$Matches[5]
            ExactFixedReferenceMatch = $true
        }
    }
} finally {
    Pop-Location
}

$csvPath = Join-Path $reportDir 'rtl_regression.csv'
$rows | Export-Csv -NoTypeInformation -Encoding ascii -Path $csvPath
$rows | Format-Table -AutoSize
Write-Host "Regression report: $csvPath"

$prefixRows = foreach ($fsGroup in 0..1) {
    $prefixVvp = Join-Path $buildDir "prefix_fs_group$fsGroup.vvp"
    $prefixSources = $sources + (Join-Path $simDir 'tb_prefix_sharing.v')
    & $iverilog -g2005 "-DTEST_FS_GROUP=$fsGroup" -s tb_prefix_sharing -o $prefixVvp $prefixSources
    if ($LASTEXITCODE -ne 0) {
        throw "Prefix-sharing compile failed for fs group $fsGroup"
    }
    $prefixOutput = (& $vvp $prefixVvp) -join "`n"
    if ($LASTEXITCODE -ne 0 -or $prefixOutput -notmatch 'PASS prefix fs_group=(\d+) stage2=(\d+) stage3=(\d+) errors=0') {
        throw "Prefix-sharing simulation failed for fs group $fsGroup`n$prefixOutput"
    }
    [pscustomobject]@{
        FsInHz = if ($fsGroup -eq 0) { 44100 } else { 48000 }
        SharedStage2Samples = [int]$Matches[2]
        SharedStage3Samples = [int]$Matches[3]
        ExactPrefixMatch = $true
    }
}

$prefixCsvPath = Join-Path $reportDir 'prefix_reuse_proof.csv'
$prefixRows | Export-Csv -NoTypeInformation -Encoding ascii -Path $prefixCsvPath
$prefixRows | Format-Table -AutoSize
Write-Host "Prefix proof report: $prefixCsvPath"
