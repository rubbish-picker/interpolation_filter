#!/usr/bin/env python3
"""Design and audit the coefficient banks used by the shared FIR engine.

The 2x stages are true equiripple half-band filters.  Their alternating zero
coefficients are made exact before Q1.17 quantization, which lets the RTL skip
those products.  The proven 32x final-stage designs are retained verbatim.
"""

from __future__ import annotations

import argparse
import csv
import json
from dataclasses import dataclass
from pathlib import Path

import numpy as np
from scipy.signal import freqz, remez


COEFF_BITS = 18
COEFF_FRAC_BITS = 17
PASSBAND_HZ = (10.0, 20_000.0)
MAX_ABS_PASS_DB = 0.05
MIN_STOP_DB = 70.0


@dataclass(frozen=True)
class HalfbandSpec:
    fs_in: int
    stage: int
    taps: int

    @property
    def fs_prev(self) -> int:
        return self.fs_in * (2 ** (self.stage - 1))

    @property
    def fs_out(self) -> int:
        return self.fs_prev * 2


HALFBAND_SPECS = (
    HalfbandSpec(44_100, 1, 109),
    HalfbandSpec(44_100, 2, 19),
    HalfbandSpec(44_100, 3, 17),
    HalfbandSpec(48_000, 1, 75),
    HalfbandSpec(48_000, 2, 25),
    HalfbandSpec(48_000, 3, 19),
)


def quantize_q17(coeff: np.ndarray) -> np.ndarray:
    limit = (1 << (COEFF_BITS - 1)) - 1
    values = np.rint(coeff * (1 << COEFF_FRAC_BITS)).astype(np.int64)
    return np.clip(values, -limit - 1, limit)


def design_halfband(spec: HalfbandSpec) -> np.ndarray:
    f_stop = spec.fs_prev - PASSBAND_HZ[1]
    coeff = remez(
        spec.taps,
        [0.0, PASSBAND_HZ[1], f_stop, spec.fs_out / 2],
        [1.0, 0.0],
        weight=[1.0, 1.0],
        fs=spec.fs_out,
        maxiter=300,
    )

    center = (spec.taps - 1) // 2
    even_peak = max(abs(coeff[i]) for i in range(0, spec.taps, 2) if i != center)
    odd_peak = max(abs(coeff[i]) for i in range(1, spec.taps, 2) if i != center)
    zero_parity = 0 if even_peak < odd_peak else 1
    coeff[[i for i in range(spec.taps) if i != center and i % 2 == zero_parity]] = 0.0

    q = quantize_q17(coeff)
    q[(np.arange(spec.taps) != center) & (np.arange(spec.taps) % 2 == zero_parity)] = 0
    if not np.array_equal(q, q[::-1]):
        raise RuntimeError(f"quantized half-band coefficients lost symmetry: {spec}")
    return q


def load_q17_csv(path: Path) -> np.ndarray:
    return quantize_q17(np.loadtxt(path, dtype=np.float64))


def response_metrics(stages: list[tuple[np.ndarray, int]], fs_in: int) -> dict[str, float | bool]:
    fs_out = fs_in * int(np.prod([factor for _, factor in stages]))
    f_max = min(fs_out / 2, max(200_000.0, fs_in * 4.0))
    freq = np.linspace(0.0, f_max, 240_000)
    response = np.ones(freq.shape, dtype=np.complex128)
    stage_fs = fs_in
    for coeff_int, factor in stages:
        stage_fs *= factor
        _, stage_response = freqz(
            coeff_int.astype(np.float64) / (1 << COEFF_FRAC_BITS),
            worN=freq,
            fs=stage_fs,
        )
        response *= stage_response

    response_db = 20 * np.log10(np.maximum(np.abs(response), 1e-15))
    pass_mask = (freq >= PASSBAND_HZ[0]) & (freq <= PASSBAND_HZ[1])
    stop_mask = freq >= (fs_in - PASSBAND_HZ[1])
    pass_db = response_db[pass_mask]
    stop_db = response_db[stop_mask]
    pass_min = float(pass_db.min())
    pass_max = float(pass_db.max())
    stop_atten = float(-stop_db.max())
    return {
        "passband_min_db": pass_min,
        "passband_max_db": pass_max,
        "passband_ripple_pp_db": pass_max - pass_min,
        "stopband_atten_db": stop_atten,
        "pass": pass_min >= -MAX_ABS_PASS_DB
        and pass_max <= MAX_ABS_PASS_DB
        and stop_atten >= MIN_STOP_DB,
    }


def polyphase_terms(coeff: np.ndarray, factor: int) -> list[list[dict[str, int | bool]]]:
    phases: list[list[dict[str, int | bool]]] = []
    for phase in range(factor):
        phase_coeff = coeff[phase::factor]
        terms: list[dict[str, int | bool]] = []
        if factor == 2:
            if not np.array_equal(phase_coeff, phase_coeff[::-1]):
                raise RuntimeError("2x polyphase branch is not symmetric")
            for left in range((len(phase_coeff) + 1) // 2):
                right = len(phase_coeff) - 1 - left
                value = int(phase_coeff[left])
                if value == 0:
                    continue
                terms.append(
                    {
                        "coeff": value,
                        "age_a": left,
                        "age_b": right,
                        "pair": left != right,
                    }
                )
        else:
            for age, value in enumerate(phase_coeff):
                if value != 0:
                    terms.append(
                        {"coeff": int(value), "age_a": age, "age_b": 0, "pair": False}
                    )
        phases.append(terms)
    return phases


def write_csv(path: Path, coeff_int: np.ndarray) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    np.savetxt(path, coeff_int.astype(np.float64) / (1 << COEFF_FRAC_BITS), fmt="%.18g")


def signed_bits(value: int, width: int) -> int:
    return value & ((1 << width) - 1)


def write_rom_include(path: Path, banks: list[dict]) -> None:
    terms: list[dict] = []
    metadata: list[dict] = []
    for bank_id, bank in enumerate(banks):
        for phase_id, phase_terms in enumerate(bank["terms"]):
            base = len(terms)
            terms.extend(phase_terms)
            metadata.append(
                {
                    "bank": bank_id,
                    "phase": phase_id,
                    "base": base,
                    "count": len(phase_terms),
                }
            )

    lines = [
        "// Generated by tools/design_optimized_coefficients.py; do not edit by hand.",
        f"localparam integer SHARED_TERM_COUNT = {len(terms)};",
        "(* rom_style = \"distributed\" *) reg [30:0] shared_term_rom [0:SHARED_TERM_COUNT-1];",
        "initial begin",
    ]
    for index, term in enumerate(terms):
        descriptor = (
            (int(bool(term["pair"])) << 30)
            | (int(term["age_b"]) << 24)
            | (int(term["age_a"]) << 18)
            | signed_bits(int(term["coeff"]), COEFF_BITS)
        )
        lines.append(f"    shared_term_rom[{index}] = 31'h{descriptor:08X};")
    lines.extend(["end", ""])

    lines.extend(
        [
            "function automatic [8:0] shared_term_base;",
            "    input [2:0] bank;",
            "    input [5:0] phase;",
            "    begin",
            "        case ({bank, phase})",
        ]
    )
    for item in metadata:
        key = (item["bank"] << 6) | item["phase"]
        lines.append(f"            9'h{key:03X}: shared_term_base = 9'd{item['base']};")
    lines.extend(
        [
            "            default: shared_term_base = 9'd0;",
            "        endcase",
            "    end",
            "endfunction",
            "",
            "function automatic [5:0] shared_term_count;",
            "    input [2:0] bank;",
            "    input [5:0] phase;",
            "    begin",
            "        case ({bank, phase})",
        ]
    )
    for item in metadata:
        key = (item["bank"] << 6) | item["phase"]
        lines.append(f"            9'h{key:03X}: shared_term_count = 6'd{item['count']};")
    lines.extend(
        [
            "            default: shared_term_count = 6'd0;",
            "        endcase",
            "    end",
            "endfunction",
            "",
        ]
    )
    path.write_text("\n".join(lines), encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    args = parser.parse_args()
    root = args.root.resolve()
    source_results = root / "anotherversion" / "results"
    out_dir = root / "anotherversion" / "results_optimized"
    rtl_dir = root / "anotherversion" / "rtl"

    halfbands: dict[tuple[int, int], np.ndarray] = {}
    for spec in HALFBAND_SPECS:
        coeff = design_halfband(spec)
        halfbands[(spec.fs_in, spec.stage)] = coeff
        write_csv(out_dir / f"coeff_fs{spec.fs_in}_shared_stage{spec.stage}_L2.csv", coeff)

    l32 = {
        44_100: load_q17_csv(source_results / "coeff_fs44100_mode128_stage3_L32.csv"),
        48_000: load_q17_csv(source_results / "coeff_fs48000_mode128_stage3_L32.csv"),
    }
    for fs_in, coeff in l32.items():
        write_csv(out_dir / f"coeff_fs{fs_in}_shared_stage3_L32.csv", coeff)

    banks = []
    bank_lookup: dict[tuple[int, int, int], int] = {}
    for fs_in in (44_100, 48_000):
        for stage in (1, 2, 3):
            coeff = halfbands[(fs_in, stage)]
            bank_lookup[(fs_in, stage, 2)] = len(banks)
            banks.append(
                {
                    "name": f"fs{fs_in}_stage{stage}_L2",
                    "fs_in": fs_in,
                    "stage": stage,
                    "factor": 2,
                    "coeff": coeff.tolist(),
                    "terms": polyphase_terms(coeff, 2),
                }
            )
        coeff = l32[fs_in]
        bank_lookup[(fs_in, 3, 32)] = len(banks)
        banks.append(
            {
                "name": f"fs{fs_in}_stage3_L32",
                "fs_in": fs_in,
                "stage": 3,
                "factor": 32,
                "coeff": coeff.tolist(),
                "terms": polyphase_terms(coeff, 32),
            }
        )

    audits = []
    for fs_in in (44_100, 48_000):
        for mode in (4, 8, 128):
            factors = {4: (2, 2), 8: (2, 2, 2), 128: (2, 2, 32)}[mode]
            stages = []
            for stage, factor in enumerate(factors, start=1):
                coeff = halfbands[(fs_in, stage)] if factor == 2 else l32[fs_in]
                stages.append((coeff, factor))
            metrics = response_metrics(stages, fs_in)
            metrics.update({"fs_in_hz": fs_in, "mode_x": mode})
            audits.append(metrics)
            if not metrics["pass"]:
                raise RuntimeError(f"optimized cascade fails requirements: {metrics}")

    manifest = {
        "coefficient_bits": COEFF_BITS,
        "coefficient_fractional_bits": COEFF_FRAC_BITS,
        "banks": [
            {
                "id": index,
                "name": bank["name"],
                "fs_in": bank["fs_in"],
                "stage": bank["stage"],
                "factor": bank["factor"],
                "tap_count": len(bank["coeff"]),
                "nonzero_coefficient_count": int(np.count_nonzero(bank["coeff"])),
                "folded_term_count": sum(len(phase) for phase in bank["terms"]),
                "phase_term_counts": [len(phase) for phase in bank["terms"]],
            }
            for index, bank in enumerate(banks)
        ],
        "bank_lookup": {"_".join(map(str, key)): value for key, value in bank_lookup.items()},
        "audits": audits,
    }
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "shared_filter_manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    with (out_dir / "optimized_audit_summary.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(audits[0].keys()))
        writer.writeheader()
        writer.writerows(audits)

    write_rom_include(rtl_dir / "interp_shared_fir_rom.vh", banks)
    print(json.dumps(manifest, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
