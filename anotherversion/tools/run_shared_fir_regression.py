#!/usr/bin/env python3
"""Compile the shared FIR and compare every RTL output with a fixed-point model."""

from __future__ import annotations

import argparse
import subprocess
from pathlib import Path

import numpy as np


DATA_BITS = 24
COEFF_FRAC_BITS = 17
SAMPLE_COUNT = 192


def quantize_acc(value: int) -> int:
    shifted = (value + (1 << (COEFF_FRAC_BITS - 1))) >> COEFF_FRAC_BITS
    return min(max(shifted, -(1 << (DATA_BITS - 1))), (1 << (DATA_BITS - 1)) - 1)


def interpolate_stage(samples: list[int], coeff: np.ndarray, factor: int) -> list[int]:
    history: list[int] = []
    output: list[int] = []
    phases = [coeff[phase::factor].astype(np.int64) for phase in range(factor)]
    max_history = max(len(phase) for phase in phases)
    for sample in samples:
        history.insert(0, int(sample))
        del history[max_history:]
        for phase in phases:
            accumulator = sum(
                int(value) * history[index]
                for index, value in enumerate(phase)
                if index < len(history)
            )
            output.append(quantize_acc(accumulator))
    return output


def coefficient_path(result_dir: Path, fs_in: int, stage: int, factor: int) -> Path:
    return result_dir / f"coeff_fs{fs_in}_shared_stage{stage}_L{factor}.csv"


def reference_output(result_dir: Path, mode: int, samples: list[int]) -> list[int]:
    fs_in = 44_100 if mode < 3 else 48_000
    group = mode if mode < 3 else mode - 3
    factors = ((2, 2), (2, 2, 2), (2, 2, 32))[group]
    output = samples
    for stage, factor in enumerate(factors, start=1):
        coeff_float = np.loadtxt(coefficient_path(result_dir, fs_in, stage, factor))
        coeff = np.rint(coeff_float * (1 << COEFF_FRAC_BITS)).astype(np.int64)
        output = interpolate_stage(output, coeff, factor)
    return output


def make_samples() -> list[int]:
    rng = np.random.default_rng(0x441048)
    samples = [0] * SAMPLE_COUNT
    samples[0] = (1 << 23) - 1
    samples[1] = -(1 << 23)
    samples[2] = 1_000_000
    samples[3] = -1_000_000
    phase = np.arange(SAMPLE_COUNT - 20)
    tone = np.rint(0.63 * ((1 << 23) - 1) * np.sin(2 * np.pi * phase / 31)).astype(np.int64)
    noise = rng.integers(-50_000, 50_001, size=tone.shape, dtype=np.int64)
    samples[20:] = (tone + noise).tolist()
    return samples


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--iverilog", type=Path, default=Path(r"C:\iverilog\bin\iverilog.exe"))
    parser.add_argument("--vvp", type=Path, default=Path(r"C:\iverilog\bin\vvp.exe"))
    args = parser.parse_args()
    root = args.root.resolve()
    rtl_dir = root / "anotherversion" / "rtl"
    sim_dir = root / "anotherversion" / "sim"
    result_dir = root / "anotherversion" / "results_optimized"
    sim_dir.mkdir(parents=True, exist_ok=True)

    samples = make_samples()
    with (sim_dir / "shared_input_samples.hex").open("w", encoding="ascii") as stream:
        for sample in samples:
            stream.write(f"{sample & 0xFFFFFF:06x}\n")

    executable = sim_dir / "interp_shared_fir_tb.out"
    compile_command = [
        str(args.iverilog),
        "-g2012",
        "-I",
        str(rtl_dir),
        "-s",
        "interp_shared_fir_tb",
        "-o",
        str(executable),
        str(rtl_dir / "interp_shared_fir.v"),
        str(rtl_dir / "interp_shared_fir_tb.v"),
    ]
    subprocess.run(compile_command, cwd=root, check=True)

    failed = False
    for mode in range(6):
        output_path = sim_dir / f"shared_mode{mode}_rtl.txt"
        command = [str(args.vvp), str(executable), f"+MODE={mode}", f"+OUT={output_path}"]
        completed = subprocess.run(command, cwd=root, check=True, text=True, capture_output=True)
        rtl = [int(line) for line in output_path.read_text(encoding="ascii").splitlines()]
        expected = reference_output(result_dir, mode, samples)
        mismatch = next(
            (index for index, (actual, wanted) in enumerate(zip(rtl, expected)) if actual != wanted),
            None,
        )
        counts_match = len(rtl) == len(expected)
        passed = mismatch is None and counts_match
        failed |= not passed
        detail = "PASS"
        if mismatch is not None:
            detail = f"FAIL first_mismatch={mismatch} rtl={rtl[mismatch]} expected={expected[mismatch]}"
        elif not counts_match:
            detail = f"FAIL count rtl={len(rtl)} expected={len(expected)}"
        print(f"mode={mode} outputs={len(rtl)} {detail} | {completed.stdout.strip()}")

    if failed:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
