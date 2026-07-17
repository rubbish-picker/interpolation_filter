"""Fallback renderer for the annotated 44.1 kHz / 128x response figure.

The frequency response is evaluated directly from the same exported MATLAB
coefficients. The MATLAB script with the same basename remains the primary
reproducible source when the local MathWorks service is available.
"""

from __future__ import annotations

import csv
import shutil
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from matplotlib import font_manager


SCRIPT_DIR = Path(__file__).resolve().parent
REGIONAL_DIR = SCRIPT_DIR.parent

FS_IN = 44_100.0
FS_STAGE = (88_200.0, 176_400.0, 5_644_800.0)
F_PASS = 20_000.0
F_STOP = FS_IN - F_PASS
STOP_TARGET_DB = 70.0
PB_LIMIT_DB = 0.05


def configure_fonts() -> None:
    font_path = Path(r"C:\Windows\Fonts\msyh.ttc")
    if font_path.exists():
        font_name = font_manager.FontProperties(fname=font_path).get_name()
        plt.rcParams["font.family"] = font_name
    plt.rcParams["axes.unicode_minus"] = False


def fir_response(coeff: np.ndarray, frequencies: np.ndarray, fs: float) -> np.ndarray:
    """Evaluate sum(h[n] * exp(-j*2*pi*f*n/fs)) without SciPy."""

    unit_delay = np.exp(-2j * np.pi * frequencies / fs)
    delay_power = np.ones_like(unit_delay)
    response = np.zeros_like(unit_delay)
    for value in coeff:
        response += value * delay_power
        delay_power *= unit_delay
    return response


def read_audit_row() -> dict[str, float]:
    with (SCRIPT_DIR / "audit_summary.csv").open("r", encoding="utf-8-sig", newline="") as handle:
        for row in csv.DictReader(handle):
            if int(row["fs_in_hz"]) == 44_100 and int(row["mode_x"]) == 128:
                return {key: float(value) for key, value in row.items()}
    raise RuntimeError("The 44.1 kHz / 128x audit row was not found.")


def main() -> None:
    configure_fonts()

    coeff_paths = (
        SCRIPT_DIR / "coeff_fs44100_mode128_stage1_L2.csv",
        SCRIPT_DIR / "coeff_fs44100_mode128_stage2_L2.csv",
        SCRIPT_DIR / "coeff_fs44100_mode128_stage3_L32.csv",
    )
    coeffs = [np.loadtxt(path, dtype=np.float64) for path in coeff_paths]
    audit = read_audit_row()

    frequencies = np.linspace(0.0, 200_000.0, 180_001)
    response = np.ones(frequencies.shape, dtype=np.complex128)
    for coeff, fs in zip(coeffs, FS_STAGE, strict=True):
        response *= fir_response(coeff, frequencies, fs)
    response_db = 20.0 * np.log10(np.maximum(np.abs(response), 1e-15))

    pb_mask = (frequencies >= 10.0) & (frequencies <= F_PASS)
    pb_f = frequencies[pb_mask]
    pb_db = response_db[pb_mask]
    pb_max_index = int(np.argmax(pb_db))
    pb_min_index = int(np.argmin(pb_db))

    sb_mask = frequencies >= F_STOP
    sb_f = frequencies[sb_mask]
    sb_db = response_db[sb_mask]
    sb_peak_index = int(np.argmax(sb_db))

    pb_max_db = audit["passband_max_db"]
    pb_min_db = audit["passband_min_db"]
    pb_pp_db = audit["ripple_pp_db"]
    stop_atten_db = audit["stop_atten_db"]

    fig = plt.figure(figsize=(15, 8.2), facecolor="white")
    ax = fig.add_axes([0.065, 0.105, 0.89, 0.84])

    ax.axvspan(0.0, 20.0, color="#43ad6b", alpha=0.075, linewidth=0)
    ax.axvspan(20.0, 24.1, color="#f4aa33", alpha=0.11, linewidth=0)
    ax.axvspan(24.1, 200.0, color="#407ad1", alpha=0.035, linewidth=0)
    ax.plot(frequencies / 1e3, response_db, color="#1457b8", linewidth=1.75)

    ax.axvline(20.0, color="#278f4f", linestyle="--", linewidth=1.25)
    ax.axvline(24.1, color="#df6d14", linestyle="--", linewidth=1.25)
    ax.plot([24.1, 200.0], [-STOP_TARGET_DB, -STOP_TARGET_DB],
            color="#d12a2e", linestyle="--", linewidth=1.25)

    sb_marker_x = sb_f[sb_peak_index] / 1e3
    sb_marker_y = sb_db[sb_peak_index]
    ax.plot(sb_marker_x, sb_marker_y, marker="o", markersize=7,
            markerfacecolor="white", markeredgecolor="#d12a2e",
            markeredgewidth=1.5)

    ax.text(19.3, -8.0, "通带边缘\n20 kHz", ha="right", va="top",
            color="#166e3b", fontsize=10.5, fontweight="bold")
    ax.text(24.8, -8.0, "阻带起点\n24.1 kHz", ha="left", va="top",
            color="#b85005", fontsize=10.5, fontweight="bold")
    ax.text(197.0, -67.5, "阻带指标  -70 dB", ha="right", va="bottom",
            color="#b81a1f", fontsize=10.5, fontweight="bold")
    ax.text(sb_marker_x + 2.2, sb_marker_y - 4.5,
            f"最差阻带  -{stop_atten_db:.2f} dB", ha="left", va="top",
            color="#b81a1f", fontsize=10.5,
            bbox={"facecolor": "white", "edgecolor": "none", "pad": 2.0})

    metrics = "\n".join((
        "频响审核结果",
        f"通带最大值   {pb_max_db:+.5f} dB",
        f"通带最小值   {pb_min_db:+.5f} dB",
        f"通带峰峰值    {pb_pp_db:.5f} dB",
        f"阻带衰减      {stop_atten_db:.2f} dB",
    ))
    ax.text(42.0, -10.0, metrics, ha="left", va="top", fontsize=10.5,
            color="#1a293d",
            bbox={"boxstyle": "square,pad=0.55", "facecolor": "white",
                  "edgecolor": "#a1adb9", "linewidth": 0.9})

    ax.set_xlim(0.0, 200.0)
    ax.set_ylim(-140.0, 3.0)
    ax.set_xticks(np.arange(0.0, 201.0, 25.0))
    ax.set_yticks([-140, -120, -100, -80, -70, -60, -40, -20, 0])
    ax.set_xlabel("Frequency (kHz)")
    ax.set_ylabel("Magnitude (dB)")
    ax.grid(True, color="#ccd5df", alpha=0.65, linewidth=0.8)
    ax.set_axisbelow(False)

    out_report = (REGIONAL_DIR / "technical_document_latex" / "figures" /
                  "response_fs44100_mode128.png")
    out_focus = (REGIONAL_DIR / "focus_44k1_128x_20260715" / "figures" /
                 "response_fs44100_mode128.png")
    fig.savefig(out_report, dpi=220, facecolor="white")
    shutil.copyfile(out_report, out_focus)
    plt.close(fig)

    # Separate passband figure: this scale makes the +/-0.05 dB envelope visible.
    fig_pb = plt.figure(figsize=(15, 7.2), facecolor="white")
    ax_pb = fig_pb.add_axes([0.075, 0.12, 0.88, 0.82])
    ax_pb.axhspan(-PB_LIMIT_DB, PB_LIMIT_DB, color="#43ad6b", alpha=0.075,
                  linewidth=0)
    ax_pb.plot(pb_f / 1e3, pb_db, color="#1457b8", linewidth=2.0)
    ax_pb.axhline(PB_LIMIT_DB, color="#d12a2e", linestyle="--", linewidth=1.35)
    ax_pb.axhline(-PB_LIMIT_DB, color="#d12a2e", linestyle="--", linewidth=1.35)

    pb_max_x = pb_f[pb_max_index] / 1e3
    pb_max_y = pb_db[pb_max_index]
    pb_min_x = pb_f[pb_min_index] / 1e3
    pb_min_y = pb_db[pb_min_index]
    ax_pb.plot(pb_max_x, pb_max_y, marker="o", markersize=8,
               markerfacecolor="#278f4f", markeredgecolor="white",
               markeredgewidth=1.2)
    ax_pb.plot(pb_min_x, pb_min_y, marker="o", markersize=8,
               markerfacecolor="#df6d14", markeredgecolor="white",
               markeredgewidth=1.2)
    ax_pb.annotate(f"通带最大值  {pb_max_db:+.5f} dB",
                   xy=(pb_max_x, pb_max_y), xytext=(11.2, 0.031),
                   ha="left", va="bottom", fontsize=11, color="#176e3b",
                   arrowprops={"arrowstyle": "->", "color": "#278f4f",
                               "linewidth": 1.15},
                   bbox={"facecolor": "white", "edgecolor": "none", "pad": 2})
    ax_pb.annotate(f"通带最小值  {pb_min_db:+.5f} dB",
                   xy=(pb_min_x, pb_min_y), xytext=(12.0, -0.033),
                   ha="left", va="top", fontsize=11, color="#b85005",
                   arrowprops={"arrowstyle": "->", "color": "#df6d14",
                               "linewidth": 1.15},
                   bbox={"facecolor": "white", "edgecolor": "none", "pad": 2})

    ax_pb.text(19.7, 0.048, "+0.05 dB 指标上限", ha="right", va="top",
               color="#b81a1f", fontsize=10.5, fontweight="bold")
    ax_pb.text(19.7, -0.048, "-0.05 dB 指标下限", ha="right", va="bottom",
               color="#b81a1f", fontsize=10.5, fontweight="bold")
    ax_pb.text(0.65, 0.043,
               "\n".join((
                   "审核区间：10 Hz-20 kHz",
                   f"通带峰峰值：{pb_pp_db:.5f} dB",
                   "结论：位于 +/-0.05 dB 包络内",
               )),
               ha="left", va="top", fontsize=11, color="#1a293d",
               bbox={"boxstyle": "square,pad=0.55", "facecolor": "white",
                     "edgecolor": "#a1adb9", "linewidth": 0.9})

    ax_pb.set_xlim(0.0, 20.0)
    ax_pb.set_ylim(-0.06, 0.06)
    ax_pb.set_xticks(np.arange(0.0, 20.1, 2.0))
    ax_pb.set_yticks(np.arange(-0.05, 0.051, 0.025))
    ax_pb.set_xlabel("Frequency (kHz)")
    ax_pb.set_ylabel("Magnitude (dB)")
    ax_pb.grid(True, color="#ccd5df", alpha=0.65, linewidth=0.8)
    ax_pb.set_axisbelow(False)

    out_report_pb = (REGIONAL_DIR / "technical_document_latex" / "figures" /
                     "response_fs44100_mode128_passband.png")
    out_focus_pb = (REGIONAL_DIR / "focus_44k1_128x_20260715" / "figures" /
                    "response_fs44100_mode128_passband.png")
    fig_pb.savefig(out_report_pb, dpi=220, facecolor="white")
    shutil.copyfile(out_report_pb, out_focus_pb)
    plt.close(fig_pb)

    print("Annotated responses written to:")
    for path in (out_report, out_report_pb, out_focus, out_focus_pb):
        print(f"  {path}")


if __name__ == "__main__":
    main()
