[CmdletBinding()]
param(
    [ValidateRange(1, 65535)]
    [int]$HttpPort = 8011,

    [ValidateRange(1, 65535)]
    [int]$UdpPort = 4000,

    [string]$PythonExe,

    [switch]$NoBrowser,
    [switch]$Demo
)

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "scripts\common.ps1")

$dashboardPath = Join-Path $PSScriptRoot "shared_cascade_version\ethernet\dashboard.py"
$logDir = Join-Path $PSScriptRoot "logs"
$logPath = Join-Path $logDir ("start_dashboard_{0}.log" -f (Get-Date -Format "yyyyMMdd_HHmmss_fff"))

New-Item -ItemType Directory -Force -Path $logDir | Out-Null
Start-Transcript -LiteralPath $logPath | Out-Null

try {
    if (!(Test-Path -LiteralPath $dashboardPath)) {
        throw "Dashboard server not found: $dashboardPath"
    }

    if (!$PythonExe) {
        $PythonExe = Join-Path $env:USERPROFILE ".conda\envs\pytorch\python.exe"
    }
    if (!(Test-Path -LiteralPath $PythonExe -PathType Leaf)) {
        throw "Python interpreter not found: $PythonExe. Use -PythonExe with a Python 3 path."
    }
    $python = (Resolve-Path -LiteralPath $PythonExe).Path
    $url = "http://127.0.0.1:$HttpPort/"

    Write-Step "Start Ethernet telemetry dashboard"
    Write-Host "Python:    $python"
    Write-Host "UDP port:  $UdpPort"
    Write-Host "Web page:  $url" -ForegroundColor Green
    Write-Host "Data log:  $(Join-Path (Split-Path -Parent $dashboardPath) 'logs\dashboard.log')"
    Write-Host "Stop with: Ctrl+C"
    Write-Host ""

    $arguments = @(
        $dashboardPath,
        "--udp-port", $UdpPort,
        "--http-port", $HttpPort
    )
    if ($NoBrowser) {
        $arguments += "--no-browser"
    }
    if ($Demo) {
        $arguments += "--demo"
    }

    & $python @arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Dashboard exited with code $LASTEXITCODE."
    }
}
finally {
    Stop-Transcript | Out-Null
    Write-Host "Launcher log: $logPath"
}
