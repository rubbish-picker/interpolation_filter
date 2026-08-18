param(
    [ValidateSet("board", "tft", "both")]
    [string]$Target = "both"
)

. (Join-Path $PSScriptRoot "00_common.ps1")

if ($Target -eq "board" -or $Target -eq "both") {
    Write-Step "Board AD/DA implementation reports"
    Invoke-VivadoTcl -TclPath (Join-Path $script:FpgaDir "run_board_impl.tcl")
}

if ($Target -eq "tft" -or $Target -eq "both") {
    Write-Step "Complete TFT demonstration implementation reports"
    Invoke-VivadoTcl -TclPath (Join-Path $script:FpgaDir "run_tft_impl.tcl")
}

Write-Host "Implementation reports are ready in $script:FpgaDir" -ForegroundColor Green
