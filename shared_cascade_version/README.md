# True Prefix-Shared Interpolation FIR

This directory is an independent implementation. It does not modify
`latest_version` or `anotherversion`.

## Architecture

```text
24-bit input
    -> shared 2x stage
    -> shared 2x stage -> 4x output
    -> shared 2x stage -> 8x output
    -> shared 16x stage -> 128x output
```

The six modes are 44.1/48 kHz combined with 4x/8x/128x. Every mode uses the
same controller, stage histories, coefficient ROM, 50-bit accumulator, and one
24x18-bit sequential multiplier. Unlike the prior configurable core, the
upstream coefficients and intermediate calculations are literal common
prefixes.

## Main files

- `matlab/shared_cascade_model.m`: primary MATLAB design and audit model.
- `matlab/generate_shared_cascade.py`: executable SciPy fallback generator.
- `matlab/seed_coefficients/`: validated common 2x/2x/2x front-end seeds.
- `rtl/shared_cascade_interp_fir.v`: four-stage prefix-shared RTL core.
- `rtl/shared_cascade_coeff_rom.v`: generated 334 x 18-bit coefficient ROM.
- `sim/run_regression.ps1`: six-mode exact fixed-point and throughput tests.
- `rtl/frequency_sweep_rom.v`: 64-point logarithmic sweep table and dwell schedule.
- `rtl/ifir_dual_udp_packetizer.v`: independent 24-bit input/output protocol-v2 packetizer.
- `rtl/rgmii_tx.v`: fixed 100 Mbit/s RTL8211EG RGMII transmit boundary.
- `ethernet/dashboard.py`: six-mode input/output waveform, FFT, gain, and phase dashboard.
- `fpga/top_module_tft.v`: retained TFT/DAC board wrapper.
- `fpga/top_module.v`: retained external AD/DA board wrapper.
- `reports/resource_comparison.md`: measured comparison with `latest_version`.

## Reproduce

Generate coefficients with MATLAB when its licensing service is available:

```powershell
matlab -batch "cd('shared_cascade_version/matlab'); run('shared_cascade_model.m')"
```

Current fallback generation command:

```powershell
D:\python\python.exe shared_cascade_version\matlab\generate_shared_cascade.py
```

Run the six-mode RTL regression:

```powershell
powershell -ExecutionPolicy Bypass -File shared_cascade_version\sim\run_regression.ps1
```

Run core synthesis and both complete implementations:

```powershell
D:\vivado\Vivado\2017.4\bin\vivado.bat -mode batch -source shared_cascade_version/fpga/run_core_synth.tcl
D:\vivado\Vivado\2017.4\bin\vivado.bat -mode batch -source shared_cascade_version/fpga/run_tft_impl.tcl
D:\vivado\Vivado\2017.4\bin\vivado.bat -mode batch -source shared_cascade_version/fpga/run_ad_da_impl.tcl
```

Generated board images:

- `fpga/shared_cascade_tft_top.bit`
- `fpga/shared_cascade_ad_da_top.bit`

The contest board supplies a physical 20 MHz clock. The TFT top constrains that
input at 20 MHz and uses an MMCM to generate the verified 50 MHz FIR/TFT working
clock, preserving the 48 kHz/128x throughput margin.

The repository-root PowerShell entry point for this branch is:

```powershell
.\national_final_workflow.ps1 sim
.\national_final_workflow.ps1 build
.\national_final_workflow.ps1 program
.\national_final_workflow.ps1 dashboard
```

`program` always stops for manual board power-on before opening the JTAG target.

For the final demonstration, the repository-root programming shortcut is:

```powershell
.\program_final.ps1
.\program_final.ps1 -Rebuild
.\program_final.ps1 -CheckOnly
```

The default command programs the verified existing image. `-Rebuild` runs the
complete Vivado implementation first, while `-CheckOnly` prints the image
metadata and SHA256 without opening JTAG. Every run writes a timestamped UTF-8
log under the repository-root `logs` directory.

The TFT image is a unified runtime-switchable bitstream. It boots in normal
TFT/DAC/Ethernet mode. The rightmost key on the second matrix-keypad row toggles
the automatic six-mode 64-point Ethernet sweep. During a sweep AD9708 is held
at midpoint; pressing the same key restores the previous normal mode and source.

See `ethernet/README.md` for cabling, UDP, dashboard, and sweep operation.

Program the volatile TFT/DAC image:

```powershell
D:\vivado\Vivado\2017.4\bin\vivado.bat -mode batch -source shared_cascade_version/fpga/program_tft_bit.tcl
```

The copied TFT wrapper retains its existing behavior, including entering the
DAC/external-display page after reset (`DAC_OUTPUT_ON_BOOT = 1`).

## Verified result

- All floating and Q1.17 responses meet +/-0.05 dB passband and at least 70 dB
  stopband requirements over the complete output Nyquist range.
- All six RTL modes match the generated 24-bit fixed-point vectors exactly.
- Direct internal-state comparison proves exact stage-2 and stage-3 prefix
  reuse for both 44.1 kHz and 48 kHz mode groups.
- Worst real-time case: 48 kHz/128x, 969 of 1041 clocks, 72 clocks of margin.
- FIR core: 765 LUT, 1785 FF, 1 DSP48E1, and 1 RAMB18.
- Unified TFT/DAC/Ethernet top: 5061 LUT, 7123 FF, 2 DSP48E1, and 4 RAMB18;
  routed WNS 0.401 ns, WHS 0.056 ns, and zero routing errors.
- External AD/DA top: routed WNS 5.867 ns at 50 MHz, zero routing errors.
