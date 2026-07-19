# interpolation_filter

Minimum reproducible project for the audio interpolation FIR design.

## Hardware Target

The contest FPGA board uses:

- FPGA: `XC7A35T-2FGG484C`
- Vivado part: `xc7a35tfgg484-2`
- On-board oscillator: 50 MHz or 20 MHz, depending on board population

All post-implementation scripts in `anotherversion/postsim/` target
`xc7a35tfgg484-2`.

## Contents

- `anotherversion/interp_filter_project.m`: MATLAB design, audit, and coefficient export
- `anotherversion/rtl/`: RTL and behavioral testbenches for 44.1 kHz / 48 kHz and 4x / 8x / 128x modes
- `anotherversion/fpga/top_module.v`: simple FPGA wrapper for bring-up
- `anotherversion/results/coeff_*.csv`: exported FIR coefficients
- `anotherversion/postsim/run_postimpl*.tcl`: Vivado post-implementation netlist/SDF export scripts
- `anotherversion/postsim/*_timing_tb.v`: timing testbenches for SDF simulation
- `anotherversion/tools/run_postsim_regression.py`: ModelSim SDF regression helper
- `anotherversion/tools/generate_postsim_plots.py`: post-simulation plot generator

## Required Tools

- MATLAB with signal-processing FIR design functions such as `firpmord`, `firpm`, and `kaiserord`
- Vivado 2018.3
- ModelSim SE 10.5

If local install paths differ, update these constants in
`anotherversion/tools/run_postsim_regression.py`:

- `MODELSIM_BIN`
- `MODELSIM_LICENSE`
- `VIVADO_VERILOG`

## Reproduce

### PowerShell Entry Points

Run the complete offline main-branch workflow from the repository root:

```powershell
.\fpga_workflow.ps1 all
```

This runs RTL simulation, six-core implementation and SDF regression, board
reports, and TFT bitstream generation. It intentionally does not program the
board. Run programming separately so the script can stop and wait for manual
power-on:

```powershell
.\fpga_workflow.ps1 program
```

Use `.\fpga_workflow.ps1 help` to list every independent action. The underlying
single-purpose scripts are in `scripts/`. Their Chinese usage documentation is
in `scripts/README.md`.

### 1. Regenerate Coefficients

Open MATLAB in `anotherversion/` and run:

```matlab
interp_filter_project
```

This regenerates `results/coeff_*.csv`.

### 2. Run Behavioral Simulation

Example with Icarus Verilog:

```powershell
iverilog -g2012 -o sim.out anotherversion/rtl/interp_44k1_4x_fir.v anotherversion/rtl/interp_44k1_4x_fir_tb.v
vvp sim.out
```

The other five configurations are run the same way.

### 3. Run Vivado Post-Implementation Export

Example:

```powershell
D:\softwares\vivado_green\vivado\2018.3\bin\vivado.bat -mode batch -source anotherversion/postsim/run_postimpl_44k1_4x.tcl
```

Generated `timesim.v`, `timesim.sdf`, and reports are local build outputs and are ignored by git.

### 4. Run ModelSim SDF Simulation

```powershell
python anotherversion/tools/run_postsim_regression.py --compile --run
```

The script compiles Vivado primitives, compiles the post-implementation netlist and timing testbench, applies SDF backannotation, and compares the output with the software reference.

### 5. Generate Post-Simulation Plots

```powershell
python anotherversion/tools/generate_postsim_plots.py
```

Plots are written to `anotherversion/postsim/plots/` and ignored by git.

## Notes

The board IO table includes high-speed AD/DA signals (`AD_D[7:0]`, `AD_CLK`,
`DA_D[7:0]`, `DA_CLK`). The current FIR core verification is independent of a
specific board IO wrapper. A final board demo should add an XDC and top-level IO
mapping that matches the chosen external interface.
