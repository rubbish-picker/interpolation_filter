$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$iverilog = 'C:\iverilog\bin\iverilog.exe'
$vvp = 'C:\iverilog\bin\vvp.exe'

if (-not (Test-Path -LiteralPath $iverilog)) {
    throw "Icarus Verilog not found: $iverilog"
}

Push-Location $root
try {
    python -X utf8 'anotherversion\tools\design_optimized_coefficients.py'
    if ($LASTEXITCODE -ne 0) { throw 'Coefficient/ROM generation failed.' }

    python -X utf8 'anotherversion\tools\run_shared_fir_regression.py'
    if ($LASTEXITCODE -ne 0) { throw 'Six-mode shared FIR regression failed.' }

    & $iverilog -g2012 `
        -I 'anotherversion\rtl' `
        -I 'anotherversion\fpga' `
        -s top_module_tft_smoke_tb `
        -o 'anotherversion\sim\top_module_tft_smoke_tb.out' `
        'anotherversion\rtl\interp_shared_fir.v' `
        'anotherversion\fpga\top_module_tft.v' `
        'anotherversion\fpga\top_module_tft_smoke_tb.v'
    if ($LASTEXITCODE -ne 0) { throw 'TFT top smoke-test compilation failed.' }

    & $vvp 'anotherversion\sim\top_module_tft_smoke_tb.out'
    if ($LASTEXITCODE -ne 0) { throw 'TFT top smoke test failed.' }

    Write-Host 'OPTIMIZED VERIFICATION PASS' -ForegroundColor Green
}
finally {
    Pop-Location
}
