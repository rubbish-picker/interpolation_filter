param(
    [ValidateSet("help", "sim", "core-reports", "postsim", "board-reports", "build", "detect", "program", "rebuild-program", "sweep-build", "sweep-program", "sweep-rebuild-program", "all")]
    [string]$Action = "help",
    [switch]$GenerateNetlists,
    [switch]$Program
)

$ErrorActionPreference = "Stop"
$scripts = Join-Path $PSScriptRoot "scripts"

switch ($Action) {
    "sim" { & (Join-Path $scripts "01_run_rtl_sim.ps1") }
    "core-reports" { & (Join-Path $scripts "02_run_core_impl.ps1") }
    "postsim" { & (Join-Path $scripts "03_run_postsim.ps1") -GenerateNetlists:$GenerateNetlists }
    "board-reports" { & (Join-Path $scripts "04_run_board_reports.ps1") }
    "build" { & (Join-Path $scripts "05_build_tft_bitstream.ps1") }
    "detect" { & (Join-Path $scripts "06_detect_jtag.ps1") }
    "program" { & (Join-Path $scripts "07_program_tft_sram.ps1") }
    "rebuild-program" { & (Join-Path $scripts "08_rebuild_and_program.ps1") }
    "sweep-build" { & (Join-Path $scripts "09_build_frequency_sweep.ps1") }
    "sweep-program" { & (Join-Path $scripts "10_program_frequency_sweep.ps1") }
    "sweep-rebuild-program" { & (Join-Path $scripts "11_rebuild_and_program_frequency_sweep.ps1") }
    "all" { & (Join-Path $scripts "run_all.ps1") -Program:$Program }
    default {
        Write-Host "FPGA workflow for the current main branch"
        Write-Host ""
        Write-Host "  .\fpga_workflow.ps1 sim"
        Write-Host "      Run all six RTL behavioral simulations."
        Write-Host "  .\fpga_workflow.ps1 core-reports"
        Write-Host "      Implement all six FIR cores and export resource/timing reports."
        Write-Host "  .\fpga_workflow.ps1 postsim"
        Write-Host "      Run six ModelSim SDF regressions using existing timing netlists."
        Write-Host "  .\fpga_workflow.ps1 postsim -GenerateNetlists"
        Write-Host "      Generate timing netlists first, then run ModelSim SDF regression."
        Write-Host "  .\fpga_workflow.ps1 board-reports"
        Write-Host "      Generate complete board and TFT utilization/timing/power reports."
        Write-Host "  .\fpga_workflow.ps1 build"
        Write-Host "      Build anotherversion\fpga\interpolation_filter_tft_top.bit."
        Write-Host "  .\fpga_workflow.ps1 detect"
        Write-Host "      Wait for manual power-on, then detect the JTAG chain."
        Write-Host "  .\fpga_workflow.ps1 program"
        Write-Host "      Program the existing bitstream without rebuilding it."
        Write-Host "  .\fpga_workflow.ps1 rebuild-program"
        Write-Host "      Rebuild from current source, then wait for power-on and program."
        Write-Host "  .\fpga_workflow.ps1 sweep-build"
        Write-Host "      Build the separate frequency-response sweep bitstream."
        Write-Host "  .\fpga_workflow.ps1 sweep-program"
        Write-Host "      Program the existing frequency-response sweep bitstream."
        Write-Host "  .\fpga_workflow.ps1 sweep-rebuild-program"
        Write-Host "      Rebuild and then program the frequency-response sweep bitstream."
        Write-Host "  .\fpga_workflow.ps1 all"
        Write-Host "      Run all offline verification/report/build steps; do not program."
        Write-Host "  .\fpga_workflow.ps1 all -Program"
        Write-Host "      Run everything, then wait for manual power-on before programming."
        Write-Host ""
        Write-Host "Chinese documentation: scripts\README.md"
        Write-Host "Tool overrides: VIVADO_BAT, IVERILOG_EXE, VVP_EXE, PYTHON_EXE."
    }
}
