$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '00_common.ps1')

$versionDir = Join-Path $script:RepoRoot 'shared_cascade_version'
$iverilog = Resolve-Executable -Name 'iverilog.exe' -EnvironmentVariable 'IVERILOG_EXE' -Candidates @('C:\iverilog\bin\iverilog.exe')
$vvp = Resolve-Executable -Name 'vvp.exe' -EnvironmentVariable 'VVP_EXE' -Candidates @('C:\iverilog\bin\vvp.exe')
$python = Resolve-Executable -Name 'python.exe' -EnvironmentVariable 'PYTHON_EXE' -Candidates @()
$oldPath = $env:PATH
$env:PATH = "$(Split-Path -Parent $iverilog);$(Split-Path -Parent $vvp);$oldPath"
try {
    Write-Step 'Run shared-cascade six-mode FIR regression'
    & (Join-Path $versionDir 'sim\run_regression.ps1')
    if ($LASTEXITCODE -ne 0) { throw "FIR regression failed with exit code $LASTEXITCODE" }

    Write-Step 'Run 100 Mbit/s Ethernet and control simulations'
    $env:PYTHON_EXE = $python
    & (Join-Path $versionDir 'sim\run_ethernet_test.ps1')
    if ($LASTEXITCODE -ne 0) { throw "Ethernet regression failed with exit code $LASTEXITCODE" }
}
finally {
    $env:PATH = $oldPath
}
