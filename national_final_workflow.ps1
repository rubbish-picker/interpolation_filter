param(
    [ValidateSet("help", "sim", "core-reports", "build", "board-reports", "detect", "program", "rebuild-program", "sweep-build", "sweep-program", "sweep-rebuild-program", "dashboard")]
    [string]$Action = "help"
)

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "scripts\common.ps1")

$versionDir = Join-Path $PSScriptRoot "shared_cascade_version"
$fpgaDir = Join-Path $versionDir "fpga"
$bit = Join-Path $fpgaDir "shared_cascade_tft_top.bit"
$sweepBit = Join-Path $fpgaDir "shared_cascade_tft_frequency_sweep.bit"

function Show-Bitstream {
    param([Parameter(Mandatory = $true)][string]$BitPath)

    if (!(Test-Path -LiteralPath $BitPath)) {
        throw "Bitstream not found: $BitPath"
    }

    $item = Get-Item -LiteralPath $BitPath
    $hash = (Get-FileHash -LiteralPath $BitPath -Algorithm SHA256).Hash
    Write-Host "Bitstream: $($item.FullName)" -ForegroundColor Green
    Write-Host "Generated: $($item.LastWriteTime)"
    Write-Host "SHA256: $hash"
}

function Wait-ForBoardPower {
    Write-Host ""
    Write-Host "POWER ON the board now and keep the JTAG cable connected." -ForegroundColor Yellow
    Read-Host "Press Enter when the board is ready"
}

switch ($Action) {
    "sim" {
        $iverilog = Resolve-Executable -Name "iverilog.exe" -EnvironmentVariable "IVERILOG_EXE" -Candidates @(
            "C:\iverilog\bin\iverilog.exe"
        )
        $vvp = Resolve-Executable -Name "vvp.exe" -EnvironmentVariable "VVP_EXE" -Candidates @(
            "C:\iverilog\bin\vvp.exe"
        )
        $oldPath = $env:PATH
        $env:PATH = "$(Split-Path -Parent $iverilog);$(Split-Path -Parent $vvp);$oldPath"
        try {
            & (Join-Path $versionDir "sim\run_regression.ps1")
            if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
            & (Join-Path $versionDir "sim\run_ethernet_test.ps1")
            if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
        }
        finally {
            $env:PATH = $oldPath
        }
    }
    "core-reports" {
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "run_core_synth.tcl")
    }
    "build" {
        Write-Step "Build national-final shared-cascade TFT bitstream"
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "run_tft_impl.tcl")
        Show-Bitstream -BitPath $bit
    }
    "board-reports" {
        Write-Step "Implement national-final TFT/DAC top"
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "run_tft_impl.tcl")
        Write-Step "Implement national-final external AD/DA top"
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "run_ad_da_impl.tcl")
    }
    "detect" {
        Wait-ForBoardPower
        Invoke-VivadoTcl -TclPath (Join-Path $PSScriptRoot "anotherversion\fpga\detect_jtag.tcl")
    }
    "program" {
        Show-Bitstream -BitPath $bit
        Wait-ForBoardPower
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "program_tft_bit.tcl")
    }
    "rebuild-program" {
        Write-Step "Build national-final shared-cascade TFT bitstream"
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "run_tft_impl.tcl")
        Show-Bitstream -BitPath $bit
        Wait-ForBoardPower
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "program_tft_bit.tcl")
    }
    "sweep-build" {
        Write-Step "Build shared-cascade automatic Ethernet sweep bitstream"
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "run_tft_impl.tcl") -TclArguments @("FREQUENCY_SWEEP=1")
        Show-Bitstream -BitPath $sweepBit
    }
    "sweep-program" {
        Show-Bitstream -BitPath $sweepBit
        Wait-ForBoardPower
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "program_tft_frequency_sweep_bit.tcl")
    }
    "sweep-rebuild-program" {
        Write-Step "Build shared-cascade automatic Ethernet sweep bitstream"
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "run_tft_impl.tcl") -TclArguments @("FREQUENCY_SWEEP=1")
        Show-Bitstream -BitPath $sweepBit
        Wait-ForBoardPower
        Invoke-VivadoTcl -TclPath (Join-Path $fpgaDir "program_tft_frequency_sweep_bit.tcl")
    }
    "dashboard" {
        $python = Resolve-Executable -Name "python.exe" -EnvironmentVariable "PYTHON_EXE" -Candidates @(
            "D:\python\python.exe"
        )
        & $python (Join-Path $versionDir "ethernet\dashboard.py")
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
    default {
        Write-Host "National-final shared-cascade workflow"
        Write-Host ""
        Write-Host "  .\national_final_workflow.ps1 sim"
        Write-Host "      Run the six-mode RTL regression."
        Write-Host "  .\national_final_workflow.ps1 core-reports"
        Write-Host "      Synthesize the shared FIR core and generate reports."
        Write-Host "  .\national_final_workflow.ps1 build"
        Write-Host "      Build the optimized TFT bitstream."
        Write-Host "  .\national_final_workflow.ps1 board-reports"
        Write-Host "      Implement both TFT and external AD/DA tops."
        Write-Host "  .\national_final_workflow.ps1 detect"
        Write-Host "      Wait for manual power-on, then detect JTAG."
        Write-Host "  .\national_final_workflow.ps1 program"
        Write-Host "      Wait for manual power-on, then program the existing bitstream."
        Write-Host "  .\national_final_workflow.ps1 rebuild-program"
        Write-Host "      Rebuild, wait for manual power-on, and program."
        Write-Host "  .\national_final_workflow.ps1 sweep-build"
        Write-Host "      Build the six-mode 64-point Ethernet sweep bitstream."
        Write-Host "  .\national_final_workflow.ps1 sweep-program"
        Write-Host "      Program the existing sweep bitstream."
        Write-Host "  .\national_final_workflow.ps1 sweep-rebuild-program"
        Write-Host "      Rebuild and program the sweep bitstream."
        Write-Host "  .\national_final_workflow.ps1 dashboard"
        Write-Host "      Receive UDP telemetry and open the local dashboard."
    }
}
