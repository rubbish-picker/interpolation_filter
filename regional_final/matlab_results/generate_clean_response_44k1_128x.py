"""Generate clean and large-label response figures for PowerPoint."""

from __future__ import annotations

from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

from generate_annotated_response_44k1_128x import (
    FS_STAGE,
    SCRIPT_DIR,
    configure_fonts,
    fir_response,
    read_audit_row,
)


def style_axes(ax: plt.Axes) -> None:
    ax.grid(True, color="#ccd5df", alpha=0.65, linewidth=0.9)
    ax.tick_params(axis="both", labelsize=13)
    ax.set_xlabel("Frequency (kHz)", fontsize=14)
    ax.set_ylabel("Magnitude (dB)", fontsize=14)
    for spine in ax.spines.values():
        spine.set_color("#3c4652")
        spine.set_linewidth(1.0)


def main() -> None:
    configure_fonts()

    coeff_names = (
        "coeff_fs44100_mode128_stage1_L2.csv",
        "coeff_fs44100_mode128_stage2_L2.csv",
        "coeff_fs44100_mode128_stage3_L32.csv",
    )
    coeffs = [np.loadtxt(SCRIPT_DIR / name, dtype=np.float64) for name in coeff_names]

    frequencies = np.linspace(0.0, 200_000.0, 180_001)
    response = np.ones(frequencies.shape, dtype=np.complex128)
    for coeff, fs in zip(coeffs, FS_STAGE, strict=True):
        response *= fir_response(coeff, frequencies, fs)
    response_db = 20.0 * np.log10(np.maximum(np.abs(response), 1e-15))
    audit = read_audit_row()

    pb_mask = (frequencies >= 10.0) & (frequencies <= 20_000.0)
    pb_f = frequencies[pb_mask]
    pb_db = response_db[pb_mask]
    pb_max_index = int(np.argmax(pb_db))
    pb_min_index = int(np.argmin(pb_db))

    sb_mask = frequencies >= 24_100.0
    sb_f = frequencies[sb_mask]
    sb_db = response_db[sb_mask]
    sb_peak_index = int(np.argmax(sb_db))

    pb_max_db = audit["passband_max_db"]
    pb_min_db = audit["passband_min_db"]
    pb_pp_db = audit["ripple_pp_db"]
    stop_atten_db = audit["stop_atten_db"]

    output_dir = SCRIPT_DIR.parent / "ppt_defense" / "figures"
    output_dir.mkdir(parents=True, exist_ok=True)

    full_path = output_dir / "matlab_response_44k1_128x_full_clean.png"
    fig, ax = plt.subplots(figsize=(15, 7.2), facecolor="white")
    ax.plot(frequencies / 1e3, response_db, color="#1457b8", linewidth=2.0)
    ax.set_xlim(0.0, 200.0)
    ax.set_ylim(-140.0, 3.0)
    ax.set_xticks(np.arange(0.0, 201.0, 25.0))
    ax.set_yticks([-140, -120, -100, -80, -60, -40, -20, 0])
    style_axes(ax)
    fig.tight_layout(pad=1.2)
    fig.savefig(full_path, dpi=220, facecolor="white")
    plt.close(fig)

    passband_path = output_dir / "matlab_response_44k1_128x_passband_clean.png"
    passband_mask = frequencies <= 20_000.0
    fig, ax = plt.subplots(figsize=(15, 7.2), facecolor="white")
    ax.plot(frequencies[passband_mask] / 1e3, response_db[passband_mask],
            color="#1457b8", linewidth=2.2)
    ax.set_xlim(0.0, 20.0)
    ax.set_ylim(-0.06, 0.06)
    ax.set_xticks(np.arange(0.0, 20.1, 2.0))
    ax.set_yticks(np.arange(-0.05, 0.051, 0.025))
    style_axes(ax)
    fig.tight_layout(pad=1.2)
    fig.savefig(passband_path, dpi=220, facecolor="white")
    plt.close(fig)

    # Large-label full-band version for projection.
    full_annotated_path = output_dir / "matlab_response_44k1_128x_full_annotated_ppt.png"
    fig, ax = plt.subplots(figsize=(15, 7.2), facecolor="white")
    ax.axvspan(0.0, 20.0, color="#43ad6b", alpha=0.075, linewidth=0)
    ax.axvspan(20.0, 24.1, color="#f4aa33", alpha=0.11, linewidth=0)
    ax.axvspan(24.1, 200.0, color="#407ad1", alpha=0.035, linewidth=0)
    ax.plot(frequencies / 1e3, response_db, color="#1457b8", linewidth=2.1)
    ax.axvline(20.0, color="#278f4f", linestyle="--", linewidth=1.5)
    ax.axvline(24.1, color="#df6d14", linestyle="--", linewidth=1.5)
    ax.plot([24.1, 200.0], [-70.0, -70.0], color="#d12a2e",
            linestyle="--", linewidth=1.5)

    sb_x = sb_f[sb_peak_index] / 1e3
    sb_y = sb_db[sb_peak_index]
    ax.plot(sb_x, sb_y, marker="o", markersize=9, markerfacecolor="white",
            markeredgecolor="#d12a2e", markeredgewidth=2.0)
    ax.text(18.7, -8.0, "20 kHz\n通带边缘", ha="right", va="top",
            fontsize=16, color="#176e3b", fontweight="bold")
    ax.text(25.5, -8.0, "24.1 kHz\n阻带起点", ha="left", va="top",
            fontsize=16, color="#b85005", fontweight="bold")
    ax.text(196.5, -67.0, "阻带指标  -70 dB", ha="right", va="bottom",
            fontsize=16, color="#b81a1f", fontweight="bold")
    ax.annotate(f"最差阻带  -{stop_atten_db:.2f} dB",
                xy=(sb_x, sb_y), xytext=(160.0, -91.0),
                ha="left", va="top", fontsize=16, color="#b81a1f",
                arrowprops={"arrowstyle": "->", "color": "#d12a2e",
                            "linewidth": 1.5},
                bbox={"facecolor": "white", "edgecolor": "none", "pad": 2.5})
    ax.text(52.0, -9.0,
            f"通带峰峰值  {pb_pp_db:.5f} dB\n阻带衰减     {stop_atten_db:.2f} dB",
            ha="left", va="top", fontsize=16, color="#1a293d",
            bbox={"boxstyle": "square,pad=0.55", "facecolor": "white",
                  "edgecolor": "#a1adb9", "linewidth": 1.0})
    ax.set_xlim(0.0, 200.0)
    ax.set_ylim(-140.0, 3.0)
    ax.set_xticks(np.arange(0.0, 201.0, 25.0))
    ax.set_yticks([-140, -120, -100, -80, -70, -60, -40, -20, 0])
    style_axes(ax)
    fig.tight_layout(pad=1.2)
    fig.savefig(full_annotated_path, dpi=220, facecolor="white")
    plt.close(fig)

    # Large-label passband version for projection.
    passband_annotated_path = output_dir / "matlab_response_44k1_128x_passband_annotated_ppt.png"
    fig, ax = plt.subplots(figsize=(15, 7.2), facecolor="white")
    ax.axhspan(-0.05, 0.05, color="#43ad6b", alpha=0.075, linewidth=0)
    ax.plot(pb_f / 1e3, pb_db, color="#1457b8", linewidth=2.3)
    ax.axhline(0.05, color="#d12a2e", linestyle="--", linewidth=1.5)
    ax.axhline(-0.05, color="#d12a2e", linestyle="--", linewidth=1.5)

    pb_max_x = pb_f[pb_max_index] / 1e3
    pb_max_y = pb_db[pb_max_index]
    pb_min_x = pb_f[pb_min_index] / 1e3
    pb_min_y = pb_db[pb_min_index]
    ax.plot(pb_max_x, pb_max_y, marker="o", markersize=9,
            markerfacecolor="#278f4f", markeredgecolor="white",
            markeredgewidth=1.4)
    ax.plot(pb_min_x, pb_min_y, marker="o", markersize=9,
            markerfacecolor="#df6d14", markeredgecolor="white",
            markeredgewidth=1.4, clip_on=False)
    ax.annotate(f"最大值  {pb_max_db:+.5f} dB",
                xy=(pb_max_x, pb_max_y), xytext=(10.3, 0.031),
                ha="left", va="bottom", fontsize=16, color="#176e3b",
                arrowprops={"arrowstyle": "->", "color": "#278f4f",
                            "linewidth": 1.5},
                bbox={"facecolor": "white", "edgecolor": "none", "pad": 2.5})
    ax.annotate(f"最小值  {pb_min_db:+.5f} dB",
                xy=(pb_min_x, pb_min_y), xytext=(11.0, -0.033),
                ha="left", va="top", fontsize=16, color="#b85005",
                arrowprops={"arrowstyle": "->", "color": "#df6d14",
                            "linewidth": 1.5},
                bbox={"facecolor": "white", "edgecolor": "none", "pad": 2.5})
    ax.text(19.7, 0.0475, "+0.05 dB 指标上限", ha="right", va="top",
            fontsize=15, color="#b81a1f", fontweight="bold")
    ax.text(19.7, -0.0475, "-0.05 dB 指标下限", ha="right", va="bottom",
            fontsize=15, color="#b81a1f", fontweight="bold")
    ax.text(0.65, 0.042,
            f"10 Hz–20 kHz\n峰峰值  {pb_pp_db:.5f} dB\n满足 ±0.05 dB 指标",
            ha="left", va="top", fontsize=16, color="#1a293d",
            bbox={"boxstyle": "square,pad=0.55", "facecolor": "white",
                  "edgecolor": "#a1adb9", "linewidth": 1.0})
    ax.set_xlim(0.0, 20.0)
    ax.set_ylim(-0.06, 0.06)
    ax.set_xticks(np.arange(0.0, 20.1, 2.0))
    ax.set_yticks(np.arange(-0.05, 0.051, 0.025))
    style_axes(ax)
    fig.tight_layout(pad=1.2)
    fig.savefig(passband_annotated_path, dpi=220, facecolor="white")
    plt.close(fig)

    print("PowerPoint figures written to:")
    for path in (full_path, passband_path, full_annotated_path,
                 passband_annotated_path):
        print(f"  {path}")


if __name__ == "__main__":
    main()
