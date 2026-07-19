param(
    [switch]$Program
)

$ErrorActionPreference = "Stop"

& (Join-Path $PSScriptRoot "01_run_rtl_sim.ps1")
& (Join-Path $PSScriptRoot "02_run_core_impl.ps1")
& (Join-Path $PSScriptRoot "03_run_postsim.ps1")
& (Join-Path $PSScriptRoot "04_run_board_reports.ps1") -Target board
& (Join-Path $PSScriptRoot "05_build_tft_bitstream.ps1")

if ($Program) {
    & (Join-Path $PSScriptRoot "07_program_tft_sram.ps1")
}
else {
    Write-Host ""
    Write-Host "Offline workflow complete. Programming was intentionally skipped." -ForegroundColor Green
    Write-Host "Run .\scripts\07_program_tft_sram.ps1 when the board and JTAG cable are ready."
}
