[CmdletBinding()]
param([switch]$CheckOnly)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '00_common.ps1')

$fpgaDir = Join-Path $script:RepoRoot 'shared_cascade_version\fpga'
$bitPath = Join-Path $fpgaDir 'shared_cascade_tft_top.bit'
$programTcl = Join-Path $fpgaDir 'program_tft_bit.tcl'
$logDir = Join-Path $script:RepoRoot 'logs'
$logPath = Join-Path $logDir ("program_tft_{0}.log" -f (Get-Date -Format 'yyyyMMdd_HHmmss_fff'))

New-Item -ItemType Directory -Force -Path $logDir | Out-Null
Start-Transcript -LiteralPath $logPath | Out-Null
try {
    if (!(Test-Path -LiteralPath $bitPath)) {
        throw "Bitstream not found: $bitPath. Run .\scripts\build_tft.ps1 first."
    }

    $bit = Get-Item -LiteralPath $bitPath
    $hash = (Get-FileHash -LiteralPath $bitPath -Algorithm SHA256).Hash
    Write-Step 'Unified final bitstream'
    Write-Host "File:      $($bit.FullName)" -ForegroundColor Green
    Write-Host "Generated: $($bit.LastWriteTime)"
    Write-Host "Size:      $($bit.Length) bytes"
    Write-Host "SHA256:    $hash"

    if ($CheckOnly) {
        Write-Host ''
        Write-Host 'Check completed; JTAG was not opened.' -ForegroundColor Green
        return
    }

    Write-Host ''
    Write-Host 'Power on the FPGA board and keep the JTAG cable connected.' -ForegroundColor Yellow
    Read-Host 'Press Enter to program the board'
    Write-Step 'Program FPGA over JTAG'
    Invoke-VivadoTcl -TclPath $programTcl
    Write-Host ''
    Write-Host 'Programming completed successfully.' -ForegroundColor Green
}
finally {
    Stop-Transcript | Out-Null
    Write-Host "Log:       $logPath"
}
