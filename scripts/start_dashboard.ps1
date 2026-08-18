[CmdletBinding()]
param(
    [ValidateRange(1, 65535)]
    [int]$HttpPort = 8011,

    [ValidateRange(1, 65535)]
    [int]$UdpPort = 4000,

    [string]$ControlTarget,

    [string]$ControlBind,

    [ValidateRange(1, 65535)]
    [int]$ControlPort = 4001,

    [string]$PythonExe,

    [switch]$NoBrowser,
    [switch]$Demo
)

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "00_common.ps1")

function Get-DirectedBroadcastAddress {
    param(
        [Parameter(Mandatory = $true)][string]$IPAddress,
        [Parameter(Mandatory = $true)][ValidateRange(0, 32)][int]$PrefixLength
    )

    $bytes = [System.Net.IPAddress]::Parse($IPAddress).GetAddressBytes()
    $broadcast = for ($index = 0; $index -lt 4; $index++) {
        $remaining = $PrefixLength - ($index * 8)
        $networkBits = [Math]::Max(0, [Math]::Min(8, $remaining))
        $mask = if ($networkBits -eq 0) { 0 } else { 256 - [Math]::Pow(2, 8 - $networkBits) }
        [int]$bytes[$index] -bor (255 - [int]$mask)
    }
    return ($broadcast -join ".")
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$dashboardPath = Join-Path $repoRoot "shared_cascade_version\ethernet\dashboard.py"
$logDir = Join-Path $repoRoot "logs"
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

    if (!$Demo -and (!$ControlBind -or !$ControlTarget)) {
        $activePhysical = @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue |
            Where-Object { $_.Status -eq "Up" })
        $adapter = $activePhysical |
            Where-Object { $_.InterfaceDescription -match "(?i)USB.*Ethernet|Ethernet.*USB" } |
            Select-Object -First 1
        if (!$adapter) {
            $adapter = $activePhysical |
                Where-Object { $_.Name -notmatch "(?i)WLAN|Wi-Fi" } |
                Select-Object -First 1
        }
        if (!$adapter) {
            throw "No active wired USB Ethernet adapter was found. Connect the board network cable first."
        }

        $adapterAddress = Get-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue |
            Where-Object { $_.IPAddress -ne "0.0.0.0" } |
            Sort-Object -Property @{Expression = { $_.PrefixOrigin -eq "Manual" }; Descending = $true} |
            Select-Object -First 1
        if (!$adapterAddress) {
            throw "The active USB Ethernet adapter has no IPv4 address yet. Wait for Windows to finish connecting, then run the script again."
        }

        if (!$ControlBind) {
            $ControlBind = $adapterAddress.IPAddress
        }
        if (!$ControlTarget) {
            $ControlTarget = Get-DirectedBroadcastAddress -IPAddress $adapterAddress.IPAddress -PrefixLength $adapterAddress.PrefixLength
        }
    }
    if (!$ControlTarget) {
        $ControlTarget = "127.0.0.1"
    }

    Write-Step "Start Ethernet telemetry dashboard"
    Write-Host "Python:    $python"
    Write-Host "UDP port:  $UdpPort"
    Write-Host "Adapter:   $ControlBind"
    Write-Host "Control:   ${ControlTarget}:$ControlPort"
    Write-Host "Web page:  $url" -ForegroundColor Green
    Write-Host "Data log:  $(Join-Path (Split-Path -Parent $dashboardPath) 'logs\dashboard.log')"
    Write-Host "Stop with: Ctrl+C"
    Write-Host ""

    $arguments = @(
        $dashboardPath,
        "--udp-port", $UdpPort,
        "--http-port", $HttpPort,
        "--control-target", $ControlTarget,
        "--control-port", $ControlPort
    )
    if ($ControlBind) {
        $arguments += @("--control-bind", $ControlBind)
    }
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
