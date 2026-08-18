. (Join-Path $PSScriptRoot "00_common.ps1")

Write-Step "JTAG detection"
& (Join-Path $script:FpgaDir "detect_jtag.ps1")
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}
