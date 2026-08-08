$ErrorActionPreference = "Stop"

$versionDir = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent $versionDir
$outputDir = Join-Path $versionDir "sim\ethernet"
New-Item -ItemType Directory -Force $outputDir | Out-Null

$iverilog = if ($env:IVERILOG_EXE) { $env:IVERILOG_EXE } else { "C:\iverilog\bin\iverilog.exe" }
$vvp = if ($env:VVP_EXE) { $env:VVP_EXE } else { "C:\iverilog\bin\vvp.exe" }
$python = if ($env:PYTHON_EXE) { $env:PYTHON_EXE } else { "python.exe" }

$simulation = Join-Path $outputDir "tb_ifir_udp_packetizer.out"
$bytes = Join-Path $outputDir "udp_frame_bytes.txt"

& $iverilog -g2012 -s tb_ifir_udp_packetizer -o $simulation `
    (Join-Path $versionDir "rtl\ifir_dual_udp_packetizer.v") `
    (Join-Path $PSScriptRoot "tb_ifir_udp_packetizer.v")
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $vvp $simulation "+OUTPUT=$bytes"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $python (Join-Path $PSScriptRoot "verify_udp_frame.py") $bytes
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
