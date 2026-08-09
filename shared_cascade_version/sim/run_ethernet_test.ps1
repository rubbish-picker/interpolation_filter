$ErrorActionPreference = "Stop"

$versionDir = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent $versionDir
$outputDir = Join-Path $versionDir "sim\ethernet"
New-Item -ItemType Directory -Force $outputDir | Out-Null

$iverilog = if ($env:IVERILOG_EXE) { $env:IVERILOG_EXE } else { "C:\iverilog\bin\iverilog.exe" }
$vvp = if ($env:VVP_EXE) { $env:VVP_EXE } else { "C:\iverilog\bin\vvp.exe" }
$python = if ($env:PYTHON_EXE) { $env:PYTHON_EXE } else { "python.exe" }

$simulation = Join-Path $outputDir "tb_ifir_udp_packetizer.out"
$rgmiiSimulation = Join-Path $outputDir "tb_rgmii_tx_100.out"
$mdioSimulation = Join-Path $outputDir "tb_rtl8211e_mdio_init.out"
$controlSimulation = Join-Path $outputDir "tb_ifir_udp_control_rx.out"
$computerWaveformSimulation = Join-Path $outputDir "tb_computer_waveform_control.out"
$bytes = Join-Path $outputDir "udp_frame_bytes.txt"

& $iverilog -g2012 -s tb_ifir_udp_packetizer -o $simulation `
    (Join-Path $versionDir "rtl\ifir_dual_udp_packetizer.v") `
    (Join-Path $versionDir "rtl\rgmii_tx.v") `
    (Join-Path $PSScriptRoot "oddr_model.v") `
    (Join-Path $PSScriptRoot "tb_ifir_udp_packetizer.v")
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $vvp $simulation "+OUTPUT=$bytes"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $python (Join-Path $PSScriptRoot "verify_udp_frame.py") $bytes
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $iverilog -g2012 -s tb_rgmii_tx_100 -o $rgmiiSimulation `
    (Join-Path $versionDir "rtl\rgmii_tx.v") `
    (Join-Path $PSScriptRoot "oddr_model.v") `
    (Join-Path $PSScriptRoot "tb_rgmii_tx_100.v")
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $vvp $rgmiiSimulation
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $iverilog -g2012 -s tb_rtl8211e_mdio_init -o $mdioSimulation `
    (Join-Path $versionDir "rtl\rtl8211e_mdio_init.v") `
    (Join-Path $PSScriptRoot "tb_rtl8211e_mdio_init.v")
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $vvp $mdioSimulation
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $iverilog -g2012 -s tb_ifir_udp_control_rx -o $controlSimulation `
    (Join-Path $versionDir "rtl\ifir_udp_control_rx.v") `
    (Join-Path $PSScriptRoot "tb_ifir_udp_control_rx.v")
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $vvp $controlSimulation
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $iverilog -g2012 -s tb_computer_waveform_control -o $computerWaveformSimulation `
    (Join-Path $versionDir "rtl\shared_cascade_coeff_rom.v") `
    (Join-Path $versionDir "rtl\shared_cascade_interp_fir.v") `
    (Join-Path $versionDir "rtl\frequency_sweep_rom.v") `
    (Join-Path $versionDir "fpga\top_module_tft.v") `
    (Join-Path $PSScriptRoot "tb_computer_waveform_control.v")
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $vvp $computerWaveformSimulation
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
