$ErrorActionPreference = "Stop"

Write-Host "This workflow builds the frequency-response sweep bitstream, then programs FPGA SRAM." -ForegroundColor Cyan
Write-Host "Keep the board powered off while Vivado is building. The programming step will ask you to power it on."

& (Join-Path $PSScriptRoot "09_build_frequency_sweep.ps1")
& (Join-Path $PSScriptRoot "10_program_frequency_sweep.ps1")
