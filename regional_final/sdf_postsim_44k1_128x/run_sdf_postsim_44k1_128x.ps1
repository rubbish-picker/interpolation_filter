$ErrorActionPreference = "Stop"

$resultDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$modelsimBin = "D:\Modelsim\win64"
$vivadoVerilog = "D:\vivado\Vivado\2017.4\data\verilog\src"

$vlib = Join-Path $modelsimBin "vlib.exe"
$vmap = Join-Path $modelsimBin "vmap.exe"
$vlog = Join-Path $modelsimBin "vlog.exe"
$vsim = Join-Path $modelsimBin "vsim.exe"

if (!(Test-Path $vlib) -or !(Test-Path $vmap) -or !(Test-Path $vlog) -or !(Test-Path $vsim)) {
    throw "ModelSim executables not found under $modelsimBin"
}
if (!(Test-Path (Join-Path $vivadoVerilog "glbl.v"))) {
    throw "Vivado Verilog simulation library not found under $vivadoVerilog"
}

Set-Location $resultDir

if (Test-Path ".\work") {
    $workPath = (Resolve-Path ".\work").Path
    $resultPath = (Resolve-Path $resultDir).Path
    if (!$workPath.StartsWith($resultPath, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Refusing to remove work library outside result directory: $workPath"
    }
    Remove-Item -Recurse -Force -LiteralPath $workPath
}
& $vlib work | Tee-Object -FilePath ".\compile.log"
& $vmap work work | Tee-Object -FilePath ".\compile.log" -Append

$primitives = @(
    "LUT1", "LUT2", "LUT3", "LUT4", "LUT5", "LUT6",
    "MUXF7", "MUXF8", "FDRE", "CARRY4", "DSP48E1",
    "BUFG", "IBUF", "OBUF"
)

foreach ($prim in $primitives) {
    $primPath = Join-Path $vivadoVerilog "unisims\$prim.v"
    if (!(Test-Path $primPath)) {
        throw "Missing primitive file: $primPath"
    }
    & $vlog -work work $primPath | Tee-Object -FilePath ".\compile.log" -Append
}

& $vlog -work work (Join-Path $vivadoVerilog "glbl.v") | Tee-Object -FilePath ".\compile.log" -Append
& $vlog -work work ".\interp_44k1_128x_fir_timesim.v" ".\interp_44k1_128x_fir_sdf_tb.v" | Tee-Object -FilePath ".\compile.log" -Append

& $vsim -c -t 1ps -sdfnoerror -sdfmax "/interp_44k1_128x_fir_sdf_tb/dut=.\interp_44k1_128x_fir_timesim.sdf" interp_44k1_128x_fir_sdf_tb glbl -do "run -all; quit -f" | Tee-Object -FilePath ".\sdf_postsim_44k1_128x.log"
