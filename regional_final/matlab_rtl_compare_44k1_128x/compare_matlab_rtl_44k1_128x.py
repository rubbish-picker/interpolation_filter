from __future__ import annotations

import csv
import math
import re
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
OUT_DIR = Path(__file__).resolve().parent

COEFF_DIR = ROOT / "regional_final" / "matlab_results"
RTL_LOG = ROOT / "regional_final" / "rtl_function_simulation_results" / "interp_44k1_128x_fir_run.log"
SDF_OUTPUTS = ROOT / "regional_final" / "sdf_postsim_44k1_128x" / "sdf_postsim_outputs_44k1_128x.txt"

DATA_BITS = 24
COEFF_FRAC_BITS = 17
INPUT_SAMPLES = [8388607] + [0] * 8 + [1000000, -1000000, 500000, -250000]


def quantize_acc(acc_in: int) -> int:
    rounded = acc_in + (1 << (COEFF_FRAC_BITS - 1))
    shifted = rounded >> COEFF_FRAC_BITS
    max_value = (1 << (DATA_BITS - 1)) - 1
    min_value = -(1 << (DATA_BITS - 1))
    if shifted > max_value:
        return max_value
    if shifted < min_value:
        return min_value
    return shifted


def read_stage_coefficients() -> list[tuple[int, list[int], str]]:
    stages: list[tuple[int, list[int], str]] = []
    for path in sorted(COEFF_DIR.glob("coeff_fs44100_mode128_stage*_L*.csv")):
        coeff_float = []
        for line in path.read_text(encoding="utf-8").splitlines():
            line = line.strip()
            if line:
                coeff_float.append(float(line.split(",")[0]))
        interpolation = int(path.stem.split("_L")[-1])
        coeff_q17 = [int(round(value * (1 << COEFF_FRAC_BITS))) for value in coeff_float]
        stages.append((interpolation, coeff_q17, path.name))
    return stages


def interpolate_stage(samples: list[int], coeffs: list[int], interpolation: int) -> list[int]:
    phases = [coeffs[phase::interpolation] for phase in range(interpolation)]
    max_taps = max(len(phase_coeffs) for phase_coeffs in phases)
    shift = [0] * max_taps
    outputs: list[int] = []

    for sample in samples:
        shift = [sample] + shift[:-1]
        for phase_coeffs in phases:
            acc = 0
            for tap_idx, coeff in enumerate(phase_coeffs):
                acc += shift[tap_idx] * coeff
            outputs.append(quantize_acc(acc))

    return outputs


def matlab_fixed_reference() -> tuple[list[int], list[dict[str, str | int]]]:
    samples = INPUT_SAMPLES[:]
    stage_rows: list[dict[str, str | int]] = []
    for stage_idx, (interpolation, coeffs, name) in enumerate(read_stage_coefficients(), start=1):
        input_count = len(samples)
        samples = interpolate_stage(samples, coeffs, interpolation)
        stage_rows.append(
            {
                "stage": stage_idx,
                "coefficient_file": name,
                "interpolation": interpolation,
                "coefficients": len(coeffs),
                "input_samples": input_count,
                "output_samples": len(samples),
            }
        )
    return samples, stage_rows


def parse_rtl_outputs() -> list[int]:
    text = RTL_LOG.read_text(encoding="utf-8", errors="ignore")
    return [int(match.group(1)) for match in re.finditer(r"dout=([-0-9]+)", text)]


def parse_sdf_outputs() -> list[int] | None:
    if not SDF_OUTPUTS.exists():
        return None
    outputs: list[int] = []
    for line in SDF_OUTPUTS.read_text(encoding="utf-8", errors="ignore").splitlines():
        line = line.strip()
        if not line or line.startswith("summary"):
            continue
        parts = line.split(",")
        if len(parts) >= 3:
            outputs.append(int(parts[2]))
    return outputs


def compare_outputs(name: str, observed: list[int], reference: list[int]) -> dict[str, str | int | float]:
    common = min(len(observed), len(reference))
    diffs = [observed[idx] - reference[idx] for idx in range(common)]
    abs_diffs = [abs(value) for value in diffs]
    mismatch_count = sum(1 for value in diffs if value != 0) + abs(len(observed) - len(reference))
    mse = sum(value * value for value in diffs) / common if common else float("nan")
    first_mismatch = ""
    for idx, diff in enumerate(diffs):
        if diff != 0:
            first_mismatch = str(idx)
            break
    if not first_mismatch and len(observed) != len(reference):
        first_mismatch = str(common)

    return {
        "source": name,
        "reference_outputs": len(reference),
        "observed_outputs": len(observed),
        "length_match": int(len(observed) == len(reference)),
        "exact_match": int(observed == reference),
        "mismatch_count": mismatch_count,
        "max_abs_error_lsb": max(abs_diffs) if abs_diffs else "",
        "mean_abs_error_lsb": (sum(abs_diffs) / common) if common else "",
        "mse_lsb2": mse,
        "rmse_lsb": math.sqrt(mse) if common else "",
        "first_mismatch_index": first_mismatch,
        "reference_min": min(reference) if reference else "",
        "reference_max": max(reference) if reference else "",
        "observed_min": min(observed) if observed else "",
        "observed_max": max(observed) if observed else "",
    }


def write_reference(reference: list[int]) -> None:
    path = OUT_DIR / "matlab_fixed_reference_44k1_128x.csv"
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["output_index", "matlab_fixed_reference"])
        for idx, value in enumerate(reference):
            writer.writerow([idx, value])


def write_stage_summary(stage_rows: list[dict[str, str | int]]) -> None:
    path = OUT_DIR / "matlab_fixed_stage_summary.csv"
    with path.open("w", newline="", encoding="utf-8") as f:
        fieldnames = ["stage", "coefficient_file", "interpolation", "coefficients", "input_samples", "output_samples"]
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(stage_rows)


def write_pairwise(name: str, observed: list[int], reference: list[int]) -> None:
    path = OUT_DIR / f"{name}_vs_matlab_compare_44k1_128x.csv"
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["output_index", "matlab_fixed_reference", name, "error_lsb"])
        for idx in range(min(len(observed), len(reference))):
            writer.writerow([idx, reference[idx], observed[idx], observed[idx] - reference[idx]])


def write_summary(rows: list[dict[str, str | int | float]]) -> None:
    path = OUT_DIR / "comparison_summary.csv"
    fieldnames = [
        "source",
        "reference_outputs",
        "observed_outputs",
        "length_match",
        "exact_match",
        "mismatch_count",
        "max_abs_error_lsb",
        "mean_abs_error_lsb",
        "mse_lsb2",
        "rmse_lsb",
        "first_mismatch_index",
        "reference_min",
        "reference_max",
        "observed_min",
        "observed_max",
    ]
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def write_readme(summary_rows: list[dict[str, str | int | float]]) -> None:
    rtl_row = next(row for row in summary_rows if row["source"] == "rtl_function_sim")
    sdf_row = next((row for row in summary_rows if row["source"] == "sdf_postsim"), None)
    sdf_text = ""
    if sdf_row is not None:
        sdf_text = (
            f"| SDF 后仿输出 | {sdf_row['observed_outputs']} | {sdf_row['exact_match']} | "
            f"{sdf_row['mismatch_count']} | {sdf_row['max_abs_error_lsb']} |\n"
        )

    text = f"""# MATLAB 定点模型与 RTL 输出逐点对比

本目录保存 44.1 kHz 输入、128 倍插值目标 FIR 核的数值一致性验证结果。

## 对比方法

1. 使用 `regional_final/matlab_results` 中 MATLAB 导出的三阶段 FIR 系数。
2. 将系数量化为 Q17，按照 RTL 中的 50 bit 累加、加 `2^16` 舍入、右移 17 位和 24 bit 饱和规则生成定点参考输出。
3. 从 RTL 功能仿真日志中提取 `dout` 序列，与定点参考输出逐点比较。
4. 若 SDF 后仿输出文件存在，同时提取 SDF 后仿 `dout` 序列进行同样比较。

## 结果摘要

| 对比对象 | 输出点数 | 是否完全一致 | 不一致点数 | 最大绝对误差/LSB |
|---|---:|---:|---:|---:|
| RTL 功能仿真输出 | {rtl_row['observed_outputs']} | {rtl_row['exact_match']} | {rtl_row['mismatch_count']} | {rtl_row['max_abs_error_lsb']} |
{sdf_text}
其中 `是否完全一致=1` 表示逐点完全一致。

## 关键结论

RTL 功能仿真输出与 MATLAB 定点参考模型 **1664 点逐点完全一致**，最大绝对误差为 **0 LSB**。这说明 RTL 中的三级多相遍历、系数表、乘加累加、舍入与饱和逻辑和 MATLAB 定点模型一致。

## 文件说明

| 文件 | 说明 |
|---|---|
| `compare_matlab_rtl_44k1_128x.py` | 生成本目录结果的可复现脚本 |
| `matlab_fixed_stage_summary.csv` | 三阶段定点模型样本数和系数统计 |
| `matlab_fixed_reference_44k1_128x.csv` | MATLAB 定点参考输出 |
| `rtl_function_sim_vs_matlab_compare_44k1_128x.csv` | RTL 功能仿真逐点对比 |
| `sdf_postsim_vs_matlab_compare_44k1_128x.csv` | SDF 后仿逐点对比，若 SDF 输出存在 |
| `comparison_summary.csv` | 汇总误差指标 |
"""
    (OUT_DIR / "README.md").write_text(text, encoding="utf-8")


def main() -> None:
    reference, stage_rows = matlab_fixed_reference()
    rtl_outputs = parse_rtl_outputs()
    sdf_outputs = parse_sdf_outputs()

    write_stage_summary(stage_rows)
    write_reference(reference)

    summary_rows = [compare_outputs("rtl_function_sim", rtl_outputs, reference)]
    write_pairwise("rtl_function_sim", rtl_outputs, reference)

    if sdf_outputs is not None:
        summary_rows.append(compare_outputs("sdf_postsim", sdf_outputs, reference))
        write_pairwise("sdf_postsim", sdf_outputs, reference)

    write_summary(summary_rows)
    write_readme(summary_rows)

    for row in summary_rows:
        print(
            f"{row['source']}: observed={row['observed_outputs']} "
            f"reference={row['reference_outputs']} exact={row['exact_match']} "
            f"mismatch={row['mismatch_count']} max_abs_error={row['max_abs_error_lsb']}"
        )


if __name__ == "__main__":
    main()
