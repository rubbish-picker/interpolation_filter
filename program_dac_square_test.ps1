$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$vivado = "D:\vivado\Vivado\2018.1\bin\vivado.bat"
$buildTcl = Join-Path $repoRoot "anotherversion\fpga\run_dac_square_test.tcl"
$programTcl = Join-Path $repoRoot "anotherversion\fpga\program_dac_square_test.tcl"

if (!(Test-Path -LiteralPath $vivado)) {
    throw "Vivado not found: $vivado"
}

if (!(Test-Path -LiteralPath $buildTcl)) {
    throw "Build TCL not found: $buildTcl"
}

if (!(Test-Path -LiteralPath $programTcl)) {
    throw "Program TCL not found: $programTcl"
}

Write-Host "Building DAC square-test bitstream..."
& $vivado -mode batch -source $buildTcl
if ($LASTEXITCODE -ne 0) {
    throw "Vivado build failed with exit code $LASTEXITCODE"
}

Write-Host "Programming FPGA through JTAG..."
& $vivado -mode batch -source $programTcl
if ($LASTEXITCODE -ne 0) {
    throw "Vivado programming failed with exit code $LASTEXITCODE"
}

Write-Host "Done."
