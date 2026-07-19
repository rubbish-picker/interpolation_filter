$ErrorActionPreference = "Stop"

Write-Host "This workflow rebuilds the bitstream from the current source, then programs FPGA SRAM." -ForegroundColor Cyan
Write-Host "Keep the board powered off while Vivado is building. The programming step will ask you to power it on."

& (Join-Path $PSScriptRoot "05_build_tft_bitstream.ps1")
& (Join-Path $PSScriptRoot "07_program_tft_sram.ps1")
