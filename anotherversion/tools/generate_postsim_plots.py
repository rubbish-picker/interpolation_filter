import math
from pathlib import Path

import matplotlib.pyplot as plt

import run_postsim_regression as r


ROOT = Path(__file__).resolve().parents[1]
POSTSIM = ROOT / "postsim"
PLOT_DIR = POSTSIM / "plots"


def load_case(cfg):
    top = f"interp_{cfg['tag']}_{cfg['mode']}x_fir"
    log_path = POSTSIM / f"modelsim_postsim_{cfg['tag']}_{cfg['mode']}x_sdfnoerr_safe.txt"
    if not log_path.exists():
        raise FileNotFoundError(f"missing log: {log_path}")

    parsed = r.parse_log_outputs(log_path)
    ref = r.software_reference(cfg["fs"], cfg["mode"])
    parsed["ref"] = ref
    parsed["top"] = top
    parsed.update(r.parse_utilization(cfg["tag"], cfg["mode"]))
    parsed.update(r.parse_timing(cfg["tag"], cfg["mode"]))
    return parsed


def _fmt_num(v):
    return "NA" if v is None else str(v)


def plot_case(cfg, parsed):
    outputs = parsed["outputs"]
    ref = parsed["ref"]
    n = max(len(outputs), len(ref))
    x_ref = list(range(len(ref)))
    x_out = list(range(len(outputs)))
    err = []
    for i in range(n):
        yo = outputs[i] if i < len(outputs) else math.nan
        yr = ref[i] if i < len(ref) else math.nan
        err.append(yo - yr if not math.isnan(yo) and not math.isnan(yr) else math.nan)

    title = (
        f"Post-layout SDF simulation | fs={cfg['fs']} Hz | mode={cfg['mode']}x | "
        f"match={outputs == ref}"
    )
    subtitle = (
        f"LUT={_fmt_num(parsed.get('slice_luts'))}, FF={_fmt_num(parsed.get('slice_registers'))}, "
        f"DSP={_fmt_num(parsed.get('dsp48e1'))}, RAMB18={_fmt_num(parsed.get('ramb18'))}, "
        f"WNS(ns)={_fmt_num(parsed.get('wns_ns'))}, WHS(ns)={_fmt_num(parsed.get('whs_ns'))}"
    )

    fig = plt.figure(figsize=(14, 8), dpi=150)
    gs = fig.add_gridspec(2, 1, height_ratios=[3, 1.4], hspace=0.28)

    ax1 = fig.add_subplot(gs[0, 0])
    ax1.plot(x_ref, ref, label="Software reference", linewidth=1.8, color="#1f77b4")
    ax1.plot(x_out, outputs, label="ModelSim SDF back-annotated", linewidth=1.2, color="#d62728", alpha=0.85)
    ax1.set_ylabel("Output sample value")
    ax1.set_xlabel("Output sample index")
    ax1.grid(True, alpha=0.3)
    ax1.legend(loc="best")
    ax1.set_title(title + "\n" + subtitle, fontsize=12)

    ax2 = fig.add_subplot(gs[1, 0])
    ax2.plot(range(n), err, color="#2ca02c", linewidth=1.2)
    ax2.axhline(0, color="black", linewidth=0.8, alpha=0.7)
    ax2.set_ylabel("SDF - Ref")
    ax2.set_xlabel("Output sample index")
    ax2.grid(True, alpha=0.3)
    ax2.set_title(f"Error trace | outputs={len(outputs)} expected={len(ref)}")

    log_name = f"modelsim_postsim_{cfg['tag']}_{cfg['mode']}x_sdfnoerr_safe.txt"
    fig.text(0.01, 0.01, f"log: {POSTSIM / log_name}", fontsize=8, color="gray")
    out = PLOT_DIR / f"postsim_{cfg['tag']}_{cfg['mode']}x.png"
    fig.savefig(out, bbox_inches="tight")
    plt.close(fig)
    return out


def plot_overview(images):
    fig, axes = plt.subplots(2, 3, figsize=(18, 10), dpi=150)
    axes = axes.ravel()
    for ax, img_path in zip(axes, images):
        img = plt.imread(img_path)
        ax.imshow(img)
        ax.set_title(img_path.stem.replace("postsim_", ""))
        ax.axis("off")
    for ax in axes[len(images):]:
        ax.axis("off")
    fig.suptitle("Post-layout SDF simulation summary", fontsize=16)
    out = PLOT_DIR / "postsim_overview_2x3.png"
    fig.savefig(out, bbox_inches="tight")
    plt.close(fig)
    return out


def main():
    PLOT_DIR.mkdir(parents=True, exist_ok=True)
    outs = []
    for cfg in r.CONFIGS:
        parsed = load_case(cfg)
        out = plot_case(cfg, parsed)
        outs.append(out)
        print(f"[ok] {out}")
    ov = plot_overview(outs)
    print(f"[ok] {ov}")


if __name__ == "__main__":
    main()
