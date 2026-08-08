[CmdletBinding()]
param(
    [switch]$Rebuild,
    [switch]$CheckOnly
)

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "scripts\common.ps1")

$fpgaDir = Join-Path $PSScriptRoot "shared_cascade_version\fpga"
$bitPath = Join-Path $fpgaDir "shared_cascade_tft_top.bit"
$buildTcl = Join-Path $fpgaDir "run_tft_impl.tcl"
$programTcl = Join-Path $fpgaDir "program_tft_bit.tcl"
$logDir = Join-Path $PSScriptRoot "logs"
$logPath = Join-Path $logDir ("program_final_{0}.log" -f (Get-Date -Format "yyyyMMdd_HHmmss_fff"))

New-Item -ItemType Directory -Force -Path $logDir | Out-Null
Start-Transcript -LiteralPath $logPath | Out-Null

try {
    if ($Rebuild) {
        Write-Step "Build unified TFT, DAC, Ethernet, and sweep bitstream"
        Invoke-VivadoTcl -TclPath $buildTcl
    }

    if (!(Test-Path -LiteralPath $bitPath)) {
        throw "Bitstream not found: $bitPath. Run this script with -Rebuild first."
    }

    $bit = Get-Item -LiteralPath $bitPath
    $hash = (Get-FileHash -LiteralPath $bitPath -Algorithm SHA256).Hash

    Write-Step "Unified final bitstream"
    Write-Host "File:      $($bit.FullName)" -ForegroundColor Green
    Write-Host "Generated: $($bit.LastWriteTime)"
    Write-Host "Size:      $($bit.Length) bytes"
    Write-Host "SHA256:    $hash"

    if ($CheckOnly) {
        Write-Host ""
        Write-Host "Check completed; JTAG was not opened." -ForegroundColor Green
        return
    }

    Write-Host ""
    Write-Host "Power on the FPGA board and keep the JTAG cable connected." -ForegroundColor Yellow
    Read-Host "Press Enter to program the board"

    Write-Step "Program FPGA over JTAG"
    Invoke-VivadoTcl -TclPath $programTcl

    Write-Host ""
    Write-Host "Programming completed successfully." -ForegroundColor Green
    Write-Host "Normal mode starts after reset. Use the rightmost key on the second keypad row to toggle SWEEP."
}
finally {
    Stop-Transcript | Out-Null
    Write-Host "Log:       $logPath"
}
