$ErrorActionPreference = "Stop"

[Console]::InputEncoding = [System.Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)

$script:RepoRoot = Split-Path -Parent $PSScriptRoot
$script:FpgaDir = Join-Path $script:RepoRoot "anotherversion\fpga"
$script:RtlDir = Join-Path $script:RepoRoot "anotherversion\rtl"
$script:PostSimDir = Join-Path $script:RepoRoot "anotherversion\postsim"
$script:SimDir = Join-Path $script:RepoRoot "anotherversion\sim\main"

function Resolve-Executable {
    param(
        [Parameter(Mandatory = $true)][string]$Name,
        [string]$EnvironmentVariable,
        [string[]]$Candidates = @()
    )

    if ($EnvironmentVariable) {
        $configured = [Environment]::GetEnvironmentVariable($EnvironmentVariable)
        if ($configured) {
            if (Test-Path -LiteralPath $configured) {
                return (Resolve-Path -LiteralPath $configured).Path
            }
            throw "$EnvironmentVariable points to a missing file: $configured"
        }
    }

    $command = Get-Command $Name -ErrorAction SilentlyContinue
    if ($command) {
        return $command.Source
    }

    foreach ($candidate in $Candidates) {
        if (Test-Path -LiteralPath $candidate) {
            return (Resolve-Path -LiteralPath $candidate).Path
        }
    }

    $hint = if ($EnvironmentVariable) { " Set $EnvironmentVariable to its full path." } else { "" }
    throw "Required executable not found: $Name.$hint"
}

function Get-VivadoBat {
    return Resolve-Executable -Name "vivado.bat" -EnvironmentVariable "VIVADO_BAT" -Candidates @(
        "D:\vivado\Vivado\2018.1\bin\vivado.bat",
        "D:\softwares\vivado_green\vivado\2018.3\bin\vivado.bat"
    )
}

function Invoke-Checked {
    param(
        [Parameter(Mandatory = $true)][string]$FilePath,
        [string[]]$Arguments = @(),
        [string]$WorkingDirectory = $script:RepoRoot
    )

    Push-Location $WorkingDirectory
    try {
        $previousErrorActionPreference = $ErrorActionPreference
        try {
            # Native tools such as Vivado may write non-fatal diagnostics to
            # stderr even when they complete successfully. Their exit code is
            # the authoritative result.
            $ErrorActionPreference = "Continue"
            & $FilePath @Arguments
            $exitCode = $LASTEXITCODE
        }
        finally {
            $ErrorActionPreference = $previousErrorActionPreference
        }
    }
    finally {
        Pop-Location
    }

    if ($exitCode -ne 0) {
        throw "Command failed with exit code ${exitCode}: $FilePath $($Arguments -join ' ')"
    }
}

function Invoke-VivadoTcl {
    param(
        [Parameter(Mandatory = $true)][string]$TclPath,
        [string[]]$TclArguments = @()
    )

    if (!(Test-Path -LiteralPath $TclPath)) {
        throw "TCL script not found: $TclPath"
    }

    $arguments = @("-mode", "batch", "-source", $TclPath)
    if ($TclArguments.Count -gt 0) {
        $arguments += "-tclargs"
        $arguments += $TclArguments
    }
    Invoke-Checked -FilePath (Get-VivadoBat) -Arguments $arguments
}

function Write-Step {
    param([Parameter(Mandatory = $true)][string]$Message)
    Write-Host ""
    Write-Host "== $Message ==" -ForegroundColor Cyan
}
