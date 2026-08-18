param(
    [switch]$KeepConsoleOutput
)

. (Join-Path $PSScriptRoot "00_common.ps1")

$iverilog = Resolve-Executable -Name "iverilog.exe" -EnvironmentVariable "IVERILOG_EXE" -Candidates @("C:\iverilog\bin\iverilog.exe")
$vvp = Resolve-Executable -Name "vvp.exe" -EnvironmentVariable "VVP_EXE" -Candidates @("C:\iverilog\bin\vvp.exe")
New-Item -ItemType Directory -Force -Path $script:SimDir | Out-Null

$cases = @(
    @{ Tag = "44k1_4x"; Mode = 4 },
    @{ Tag = "44k1_8x"; Mode = 8 },
    @{ Tag = "44k1_128x"; Mode = 128 },
    @{ Tag = "48k_4x"; Mode = 4 },
    @{ Tag = "48k_8x"; Mode = 8 },
    @{ Tag = "48k_128x"; Mode = 128 }
)

$failures = @()
foreach ($case in $cases) {
    $top = "interp_$($case.Tag)_fir"
    $rtl = Join-Path $script:RtlDir "$top.v"
    $tb = Join-Path $script:RtlDir "${top}_tb.v"
    $compiled = Join-Path $script:SimDir "$top.vvp"
    $log = Join-Path $script:SimDir "$top.log"

    Write-Step "RTL simulation: $($case.Tag)"
    Invoke-Checked -FilePath $iverilog -Arguments @("-g2012", "-s", "${top}_tb", "-o", $compiled, $rtl, $tb)

    $output = & $vvp $compiled 2>&1
    $exitCode = $LASTEXITCODE
    $output | Out-File -LiteralPath $log -Encoding utf8
    if ($KeepConsoleOutput) {
        $output | ForEach-Object { Write-Host $_ }
    }
    if ($exitCode -ne 0) {
        $failures += "$($case.Tag): vvp exit code $exitCode"
        continue
    }

    $text = $output -join "`n"
    $matches = [regex]::Matches($text, "outputs=(\d+)")
    if ($matches.Count -eq 0) {
        $failures += "$($case.Tag): summary not found"
        continue
    }

    $actual = [int]$matches[$matches.Count - 1].Groups[1].Value
    $expected = 13 * [int]$case.Mode
    if ($actual -ne $expected) {
        $failures += "$($case.Tag): expected $expected outputs, got $actual"
        continue
    }

    Write-Host "PASS: $actual outputs; log: $log" -ForegroundColor Green
}

if ($failures.Count -gt 0) {
    throw "RTL regression failed:`n$($failures -join "`n")"
}

Write-Host ""
Write-Host "All six main-branch RTL simulations passed." -ForegroundColor Green
