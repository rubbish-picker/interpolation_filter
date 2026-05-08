import math
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

import run_postsim_regression as r


ROOT = Path(__file__).resolve().parents[1]
POSTSIM = ROOT / "postsim"
PLOT_DIR = POSTSIM / "plots"


def dbfs(x):
    return 20.0 * np.log10(np.maximum(np.abs(x), 1e-12))


def spectrum(samples, fs_out):
    y = np.asarray(samples, dtype=float)
    if y.size == 0:
        return np.array([]), np.array([])
    y = y - np.mean(y)
    win = np.hanning(y.size) if y.size > 1 else np.ones_like(y)
    nfft = 1 << int(math.ceil(math.log2(max(256, y.size * 8))))
    spec = np.fft.rfft(y * win, n=nfft)
    mag = dbfs(spec / max(np.sum(win) / 2.0, 1.0))
    mag = mag - np.max(mag)
    freq = np.fft.rfftfreq(nfft, d=1.0 / fs_out)
    return freq, mag


def load_case(cfg):
    log_path = POSTSIM / f"modelsim_postsim_{cfg['tag']}_{cfg['mode']}x_sdfnoerr_safe.txt"
    parsed = r.parse_log_outputs(log_path)
    ref = r.software_reference(cfg["fs"], cfg["mode"])
    return parsed["outputs"], ref, log_path


def plot_case(cfg):
    outputs, ref, log_path = load_case(cfg)
    fs_out = cfg["fs"] * cfg["mode"]
    f_out, m_out = spectrum(outputs, fs_out)
    f_ref, m_ref = spectrum(ref, fs_out)

    fig, ax = plt.subplots(figsize=(12, 6), dpi=150)
    ax.plot(f_ref / 1000.0, m_ref, label="Software reference", linewidth=1.7)
    ax.plot(f_out / 1000.0, m_out, label="ModelSim SDF output", linewidth=1.1, alpha=0.85)
    ax.axvspan(0.01, 20.0, color="#2ca02c", alpha=0.08, label="10 Hz-20 kHz passband")
    ax.set_title(
        f"Post-layout SDF output spectrum | fs={cfg['fs']} Hz | mode={cfg['mode']}x | "
        f"fs_out={fs_out/1e6:.4f} MHz | match={outputs == ref}"
    )
    ax.set_xlabel("Frequency (kHz)")
    ax.set_ylabel("Normalized magnitude (dB)")
    ax.set_ylim(-140, 5)
    ax.set_xlim(0, min(fs_out / 2.0, 200000.0) / 1000.0)
    ax.grid(True, alpha=0.3)
    ax.legend(loc="best")
    fig.text(0.01, 0.01, f"log: {log_path}", fontsize=8, color="gray")

    out = PLOT_DIR / f"postsim_spectrum_{cfg['tag']}_{cfg['mode']}x.png"
    fig.savefig(out, bbox_inches="tight")
    plt.close(fig)
    return out


def plot_overview(images):
    fig, axes = plt.subplots(2, 3, figsize=(18, 10), dpi=150)
    axes = axes.ravel()
    for ax, img_path in zip(axes, images):
        img = plt.imread(img_path)
        ax.imshow(img)
        ax.set_title(img_path.stem.replace("postsim_spectrum_", ""))
        ax.axis("off")
    for ax in axes[len(images):]:
        ax.axis("off")
    fig.suptitle("Post-layout SDF output spectrum overview", fontsize=16)
    out = PLOT_DIR / "postsim_spectrum_overview_2x3.png"
    fig.savefig(out, bbox_inches="tight")
    plt.close(fig)
    return out


def main():
    PLOT_DIR.mkdir(parents=True, exist_ok=True)
    outputs = []
    for cfg in r.CONFIGS:
        out = plot_case(cfg)
        outputs.append(out)
        print(f"[ok] {out}")
    overview = plot_overview(outputs)
    print(f"[ok] {overview}")


if __name__ == "__main__":
    main()
