"""Generate and audit the true prefix-shared interpolation cascade.

This is an executable fallback for environments where MATLAB licensing is not
available. The primary MATLAB model is shared_cascade_model.m. Both flows use
the validated 2x/2x/2x front end and design a Parks-McClellan 16x final stage.
"""

from __future__ import annotations

import csv
import math
from pathlib import Path

import numpy as np
from scipy.signal import freqz, remez


ROOT = Path(__file__).resolve().parents[1]
RESULTS = ROOT / "matlab" / "results"
RTL = ROOT / "rtl"
SEED_RESULTS = ROOT / "matlab" / "seed_coefficients"

FS_VALUES = (44100, 48000)
MODES = (4, 8, 128)
FACTORS = (2, 2, 2, 16)
PREFIX_STAGES = {4: 2, 8: 3, 128: 4}
COEFF_BITS = 18
COEFF_FRAC = 17
DATA_BITS = 24
PASS_LO = 10.0
PASS_HI = 20000.0
MAX_ABS_RIPPLE_DB = 0.05
MIN_STOP_DB = 70.0
TEST_INPUT = np.asarray(
    [0, 1048576, -524288, 2097152, -1572864, 262144], dtype=np.int64
)


def quantize_coefficients(coeff: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    integer = np.rint(coeff * (1 << COEFF_FRAC)).astype(np.int64)
    integer = np.clip(integer, -(1 << (COEFF_BITS - 1)), (1 << (COEFF_BITS - 1)) - 1)
    return integer, integer.astype(np.float64) / (1 << COEFF_FRAC)


def design_final_stage(fs_in: int) -> np.ndarray:
    fs_prev = fs_in * 8.0
    fs_out = fs_in * 128.0
    stop_hz = fs_prev - PASS_HI
    stage_ap_db = MAX_ABS_RIPPLE_DB / 4.0
    rp = (10 ** (stage_ap_db / 20.0) - 1.0) / (10 ** (stage_ap_db / 20.0) + 1.0)
    rs = 10 ** (-80.0 / 20.0)

    # Keep the order fixed so regenerated ROM bases always match the RTL
    # metadata. Sixty-seven taps is the smallest common size that passes both
    # sample rates after Q1.17 quantization.
    coeff = remez(
        67,
        [0.0, PASS_HI, stop_hz, fs_out / 2.0],
        [1.0, 0.0],
        weight=[1.0 / rp, 1.0 / rs],
        fs=fs_out,
        maxiter=200,
        grid_density=32,
    )
    _, quantized = quantize_coefficients(coeff)
    frequency = np.linspace(0.0, fs_out / 2.0, 200000)
    response = freqz(quantized, worN=frequency, fs=fs_out)[1]
    db = 20.0 * np.log10(np.maximum(np.abs(response), 1e-15))
    passband = db[frequency <= PASS_HI]
    stopband = db[frequency >= stop_hz]
    if passband.max() > 0.015 or passband.min() < -0.015 or -stopband.max() < MIN_STOP_DB:
        raise RuntimeError(f"Fixed 67-tap final stage failed for {fs_in} Hz")
    return coeff


def load_shared_design(fs_in: int) -> list[np.ndarray]:
    stages: list[np.ndarray] = []
    for stage_index in range(1, 4):
        path = SEED_RESULTS / f"coeff_fs{fs_in}_shared_stage{stage_index}_L2.csv"
        stages.append(np.loadtxt(path, dtype=np.float64).reshape(-1))
    stages.append(design_final_stage(fs_in))
    return stages


def evaluate(stages: list[np.ndarray], fs_in: int, mode: int) -> dict[str, float | bool]:
    stage_count = PREFIX_STAGES[mode]
    fs_out = fs_in * mode
    # Audit the complete output Nyquist range, including every interpolation
    # image, rather than stopping after only the first 200 kHz.
    f_max = fs_out / 2.0
    frequency = np.linspace(0.0, f_max, 120000)
    response = np.ones(frequency.shape, dtype=np.complex128)
    stage_fs = float(fs_in)

    for factor, coeff in zip(FACTORS[:stage_count], stages[:stage_count]):
        stage_fs *= factor
        response *= freqz(coeff, worN=frequency, fs=stage_fs)[1]

    db = 20.0 * np.log10(np.maximum(np.abs(response), 1e-15))
    passband = db[(frequency >= PASS_LO) & (frequency <= PASS_HI)]
    stopband = db[frequency >= fs_in - PASS_HI]
    pb_min = float(passband.min())
    pb_max = float(passband.max())
    stop_atten = float(-stopband.max())
    passed = pb_max <= MAX_ABS_RIPPLE_DB and pb_min >= -MAX_ABS_RIPPLE_DB and stop_atten >= MIN_STOP_DB
    return {
        "passband_min_db": pb_min,
        "passband_max_db": pb_max,
        "ripple_pp_db": pb_max - pb_min,
        "stop_atten_db": stop_atten,
        "pass": passed,
    }


def saturate(values: np.ndarray, bits: int) -> np.ndarray:
    return np.clip(values, -(1 << (bits - 1)), (1 << (bits - 1)) - 1).astype(np.int64)


def fixed_interpolate(samples: np.ndarray, coeff_int: np.ndarray, factor: int) -> np.ndarray:
    upsampled = np.zeros(len(samples) * factor, dtype=np.int64)
    upsampled[::factor] = samples
    # Values remain below the exact-integer range of float64 for these tests.
    product_sum = np.convolve(upsampled, coeff_int).astype(np.int64)
    rounded = np.floor_divide(product_sum + (1 << (COEFF_FRAC - 1)), 1 << COEFF_FRAC)
    return saturate(rounded, DATA_BITS)


def fixed_prefix_outputs(
    samples: np.ndarray, quantized_stages: list[np.ndarray]
) -> dict[int, np.ndarray]:
    current = samples.astype(np.int64)
    outputs: dict[int, np.ndarray] = {}
    for stage_index, (factor, coeff) in enumerate(zip(FACTORS, quantized_stages), start=1):
        current = fixed_interpolate(current, coeff, factor)
        for mode, prefix in PREFIX_STAGES.items():
            if prefix == stage_index:
                outputs[mode] = current.copy()
    return outputs


def write_hex(path: Path, values: np.ndarray) -> None:
    mask = (1 << DATA_BITS) - 1
    with path.open("w", encoding="ascii", newline="\n") as stream:
        for value in values:
            stream.write(f"{int(value) & mask:06X}\n")


def write_rom(all_stages: dict[int, list[np.ndarray]]) -> tuple[list[dict[str, int]], int]:
    rows: list[dict[str, int]] = []
    rom_values: list[int] = []
    for fs_id, fs_in in enumerate(FS_VALUES):
        for stage_index, (factor, coeff) in enumerate(zip(FACTORS, all_stages[fs_in]), start=1):
            coeff_int, _ = quantize_coefficients(coeff)
            base = len(rom_values)
            rom_values.extend(int(value) for value in coeff_int)
            rows.append(
                {
                    "fs_id": fs_id,
                    "fs_in_hz": fs_in,
                    "stage": stage_index,
                    "stage_factor": factor,
                    "coefficient_count": len(coeff_int),
                    "rom_base": base,
                }
            )

    with (RESULTS / "shared_coeff_map.csv").open("w", newline="", encoding="ascii") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)

    np.savetxt(RESULTS / "shared_coeff_rom_decimal.csv", np.asarray(rom_values), fmt="%d")
    address_bits = math.ceil(math.log2(len(rom_values)))
    path = RTL / "shared_cascade_coeff_rom.v"
    with path.open("w", encoding="ascii", newline="\n") as stream:
        stream.write("`timescale 1ns/1ps\n\n")
        stream.write("// Auto-generated by matlab/generate_shared_cascade.py.\n")
        stream.write("module shared_cascade_coeff_rom (\n")
        stream.write("    input  wire               clk,\n")
        stream.write(f"    input  wire [{address_bits - 1}:0]         addr,\n")
        stream.write(f"    output reg  signed [{COEFF_BITS - 1}:0] data\n")
        stream.write(");\n\n")
        stream.write(f"    localparam integer ROM_DEPTH = {len(rom_values)};\n")
        stream.write(
            f"    (* rom_style = \"block\" *) reg signed [{COEFF_BITS - 1}:0] mem [0:ROM_DEPTH-1];\n"
        )
        stream.write("    integer i;\n\n    initial begin\n")
        stream.write("        for (i = 0; i < ROM_DEPTH; i = i + 1)\n")
        stream.write(f"            mem[i] = {COEFF_BITS}'sd0;\n")
        for index, value in enumerate(rom_values):
            sign = "-" if value < 0 else ""
            stream.write(f"        mem[{index}] = {sign}{COEFF_BITS}'sd{abs(value)};\n")
        stream.write("    end\n\n")
        stream.write("    always @(posedge clk)\n        data <= mem[addr];\n\nendmodule\n")

    with (RESULTS / "shared_rom_summary.csv").open("w", newline="", encoding="ascii") as stream:
        writer = csv.writer(stream)
        writer.writerow(["sample_rate_count", "shared_stage_count", "rom_words", "rom_address_bits", "rom_word_bits"])
        writer.writerow([2, 8, len(rom_values), address_bits, COEFF_BITS])
    return rows, len(rom_values)


def main() -> None:
    RESULTS.mkdir(parents=True, exist_ok=True)
    RTL.mkdir(parents=True, exist_ok=True)
    all_stages = {fs_in: load_shared_design(fs_in) for fs_in in FS_VALUES}

    audit_rows: list[dict[str, float | int | bool]] = []
    vector_rows: list[dict[str, int | str]] = []
    for fs_index, fs_in in enumerate(FS_VALUES):
        stages = all_stages[fs_in]
        quantized_int: list[np.ndarray] = []
        quantized_float: list[np.ndarray] = []
        for stage_index, (factor, coeff) in enumerate(zip(FACTORS, stages), start=1):
            coeff_int, coeff_float = quantize_coefficients(coeff)
            quantized_int.append(coeff_int)
            quantized_float.append(coeff_float)
            np.savetxt(
                RESULTS / f"coeff_fs{fs_in}_shared_stage{stage_index}_L{factor}.csv",
                coeff,
                fmt="%.18g",
            )

        fixed_outputs = fixed_prefix_outputs(TEST_INPUT, quantized_int)
        for mode_index, mode in enumerate(MODES):
            floating = evaluate(stages, fs_in, mode)
            quantized = evaluate(quantized_float, fs_in, mode)
            mode_id = fs_index * len(MODES) + mode_index
            expected_count = len(TEST_INPUT) * mode
            vector = fixed_outputs[mode][:expected_count]
            vector_name = f"expected_mode{mode_id}.hex"
            write_hex(RESULTS / vector_name, vector)
            vector_rows.append(
                {
                    "mode_id": mode_id,
                    "fs_in_hz": fs_in,
                    "interpolation_x": mode,
                    "sample_count": expected_count,
                    "file": vector_name,
                }
            )
            audit_rows.append(
                {
                    "fs_in_hz": fs_in,
                    "mode_x": mode,
                    "float_ripple_pp_db": floating["ripple_pp_db"],
                    "float_passband_max_db": floating["passband_max_db"],
                    "float_passband_min_db": floating["passband_min_db"],
                    "float_stop_atten_db": floating["stop_atten_db"],
                    "float_pass": floating["pass"],
                    "q18_ripple_pp_db": quantized["ripple_pp_db"],
                    "q18_passband_max_db": quantized["passband_max_db"],
                    "q18_passband_min_db": quantized["passband_min_db"],
                    "q18_stop_atten_db": quantized["stop_atten_db"],
                    "q18_pass": quantized["pass"],
                }
            )

    with (RESULTS / "audit_summary.csv").open("w", newline="", encoding="ascii") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(audit_rows[0]))
        writer.writeheader()
        writer.writerows(audit_rows)
    with (RESULTS / "rtl_reference_vectors.csv").open("w", newline="", encoding="ascii") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(vector_rows[0]))
        writer.writeheader()
        writer.writerows(vector_rows)

    coeff_rows, rom_words = write_rom(all_stages)
    print("Prefix-shared cascade generated")
    for row in audit_rows:
        print(
            f"  {row['fs_in_hz']} Hz {row['mode_x']}x: "
            f"q18 ripple={row['q18_ripple_pp_db']:.5f} dB, "
            f"stop={row['q18_stop_atten_db']:.2f} dB, pass={row['q18_pass']}"
        )
    print("  stage lengths:")
    for row in coeff_rows:
        print(
            f"    fs={row['fs_in_hz']} stage={row['stage']} L={row['stage_factor']} "
            f"taps={row['coefficient_count']} base={row['rom_base']}"
        )
    print(f"  ROM: {rom_words} x {COEFF_BITS} bits")


if __name__ == "__main__":
    main()
