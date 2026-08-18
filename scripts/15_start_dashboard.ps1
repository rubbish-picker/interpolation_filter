[CmdletBinding()]
param(
    [int]$HttpPort = 8011,
    [int]$UdpPort = 4000,
    [string]$ControlTarget,
    [string]$ControlBind,
    [int]$ControlPort = 4001,
    [string]$PythonExe,
    [switch]$NoBrowser,
    [switch]$Demo
)

$launcher = Join-Path $PSScriptRoot 'start_dashboard.ps1'
& $launcher @PSBoundParameters
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
