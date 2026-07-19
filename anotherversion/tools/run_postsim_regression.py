import argparse
import csv
import math
import os
import re
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
POSTSIM = ROOT / "postsim"
RESULTS = ROOT / "results"
RTL = ROOT / "rtl"

MODELSIM_BIN = Path(os.environ.get(
    "MODELSIM_BIN",
    r"D:\softwares\Modelsim_win64_SE_10.5_and_crack\software\win64",
))
MODELSIM_LICENSE = Path(os.environ.get(
    "MODELSIM_LICENSE",
    r"D:\softwares\Modelsim_win64_SE_10.5_and_crack\LICENSE.TXT",
))
VIVADO_VERILOG = Path(os.environ.get(
    "VIVADO_VERILOG",
    r"D:\vivado\Vivado\2018.1\data\verilog\src",
))

CONFIGS = [
    {"fs": 44100, "tag": "44k1", "mode": 4},
    {"fs": 44100, "tag": "44k1", "mode": 8},
    {"fs": 44100, "tag": "44k1", "mode": 128},
    {"fs": 48000, "tag": "48k", "mode": 4},
    {"fs": 48000, "tag": "48k", "mode": 8},
    {"fs": 48000, "tag": "48k", "mode": 128},
]

INPUTS = [8388607] + [0] * 8 + [1000000, -1000000, 500000, -250000]
DATA_BITS = 24
COEFF_FRAC = 17
WAIT_CYCLES = {4: 2500, 8: 5000, 128: 50000}
PRIMITIVES = [
    "LUT1", "LUT2", "LUT3", "LUT4", "LUT5", "LUT6",
    "MUXF7", "MUXF8", "MUXF9", "FDRE", "CARRY4", "DSP48E1", "RAMB18E1",
    "BUFG", "IBUF", "OBUF",
]


def quantize_acc(acc_in: int) -> int:
    rounded = acc_in + (1 << 16)
    shifted = rounded >> 17
    maxv = (1 << (DATA_BITS - 1)) - 1
    minv = -(1 << (DATA_BITS - 1))
    if shifted > maxv:
        return maxv
    if shifted < minv:
        return minv
    return shifted


def read_coeffs(fs: int, mode: int):
    files = sorted(RESULTS.glob(f"coeff_fs{fs}_mode{mode}_stage*_L*.csv"))
    stages = []
    for f in files:
        vals = []
        for line in f.read_text(encoding="utf-8").splitlines():
            line = line.strip()
            if line:
                vals.append(float(line.split(",")[0]))
        q17 = [int(round(v * (1 << COEFF_FRAC))) for v in vals]
        L = int(f.stem.split("_L")[-1])
        stages.append({"L": L, "coeff": q17, "name": f.name})
    return stages


def interp_stage(samples, coeffs, L):
    phases = [coeffs[p::L] for p in range(L)]
    taps = max(len(p) for p in phases)
    shift = [0] * taps
    outs = []
    for sample in samples:
        shift = [sample] + shift[:-1]
        for p in range(L):
            acc = 0
            pc = phases[p]
            for i, c in enumerate(pc):
                acc += shift[i] * c
            outs.append(quantize_acc(acc))
    return outs


def software_reference(fs: int, mode: int):
    data = INPUTS[:]
    for st in read_coeffs(fs, mode):
        data = interp_stage(data, st["coeff"], st["L"])
    return data


def parse_log_outputs(path: Path):
    raw = path.read_bytes()
    text = None
    for enc in ("utf-8", "utf-16", "utf-16-le", "gbk", "latin1"):
        try:
            text = raw.decode(enc)
            break
        except UnicodeDecodeError:
            continue
    if text is None:
        text = raw.decode("latin1", errors="ignore")
    outputs = [int(m.group(1)) for m in re.finditer(r"dout=([-0-9]+)", text)]
    summary = re.search(r"TIMING TB summary: inputs=(\d+) outputs=(\d+)", text)
    err_load = "Error loading design" in text
    sdf3261 = len(re.findall(r"vsim-SDF-3261", text))
    sdf3262 = len(re.findall(r"vsim-SDF-3262", text))
    return {
        "text": text,
        "outputs": outputs,
        "summary_inputs": int(summary.group(1)) if summary else None,
        "summary_outputs": int(summary.group(2)) if summary else len(outputs),
        "error_loading_design": err_load,
        "sdf3261": sdf3261,
        "sdf3262": sdf3262,
    }


def parse_report_value(path: Path, pattern: str):
    if not path.exists():
        return None
    text = path.read_text(encoding="utf-8", errors="ignore")
    m = re.search(pattern, text)
    return m.group(1).strip() if m else None


def parse_utilization(tag: str, mode: int):
    rpt = POSTSIM / f"utilization_{tag}_{mode}x_impl.rpt"
    if not rpt.exists() and tag == "44k1" and mode == 4:
        rpt = POSTSIM / "utilization_44k1_4x.rpt"
    if not rpt.exists():
        return {}
    text = rpt.read_text(encoding="utf-8", errors="ignore")
    out = {}
    patterns = {
        "slice_luts": r"\|\s*Slice LUTs\*?\s*\|\s*([0-9,]+)\s*\|",
        "slice_registers": r"\|\s*Slice Registers\s*\|\s*([0-9,]+)\s*\|",
        "dsp48e1": r"\|\s*DSPs\s*\|\s*([0-9,]+)\s*\|",
        "ramb18": r"\|\s*RAMB18\s*\|\s*([0-9,]+)\s*\|",
        "ramb36": r"\|\s*RAMB36/FIFO\*\s*\|\s*([0-9,]+)\s*\|",
    }
    for k, p in patterns.items():
        m = re.search(p, text)
        out[k] = m.group(1).replace(",", "") if m else None
    return out


def parse_timing(tag: str, mode: int):
    rpt = POSTSIM / f"timing_{tag}_{mode}x_impl.rpt"
    if not rpt.exists():
        return {}
    text = rpt.read_text(encoding="utf-8", errors="ignore")
    out = {}
    m = re.search(
        r"WNS\(ns\).*?^\s*[-]+\s+[-]+.*?^\s*([-0-9.]+)\s+([-0-9.]+)\s+\d+\s+\d+\s+([-0-9.]+)\s+([-0-9.]+)\s+\d+\s+\d+",
        text,
        re.M | re.S,
    )
    if m:
        out["wns_ns"], out["tns_ns"], out["whs_ns"], out["ths_ns"] = m.groups()
    else:
        out["wns_ns"] = out["tns_ns"] = out["whs_ns"] = out["ths_ns"] = None
    return out


def run(cmd, cwd: Path, env=None, log_path: Path | None = None):
    proc = subprocess.run(
        cmd,
        cwd=str(cwd),
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        encoding="utf-8",
        errors="ignore",
    )
    if log_path is not None:
        log_path.write_text(proc.stdout, encoding="utf-8")
    return proc.returncode, proc.stdout


def modelsim_env():
    env = os.environ.copy()
    env["MGLS_LICENSE_FILE"] = str(MODELSIM_LICENSE)
    env.pop("LM_LICENSE_FILE", None)
    return env


def compile_postsim_work(workdir: Path):
    if workdir.exists():
        for child in workdir.iterdir():
            if child.is_file():
                child.unlink()
            else:
                if child.name.lower() == "work":
                    continue
    env = modelsim_env()
    vlib = MODELSIM_BIN / "vlib.exe"
    vmap = MODELSIM_BIN / "vmap.exe"
    vlog = MODELSIM_BIN / "vlog.exe"

    libdir = workdir / "work"
    if libdir.exists():
        import shutil
        shutil.rmtree(libdir)
    workdir.mkdir(parents=True, exist_ok=True)

    run([str(vlib), "work"], workdir, env=env)
    run([str(vmap), "work", "work"], workdir, env=env)

    for prim in PRIMITIVES:
        prim_path = VIVADO_VERILOG / "unisims" / f"{prim}.v"
        rc, out = run([str(vlog), "-work", "work", str(prim_path)], workdir, env=env)
        if rc != 0:
            raise RuntimeError(f"compile primitive failed: {prim}\n{out}")

    glbl = VIVADO_VERILOG / "glbl.v"
    rc, out = run([str(vlog), "-work", "work", str(glbl)], workdir, env=env)
    if rc != 0:
        raise RuntimeError(f"compile glbl failed\n{out}")

    for cfg in CONFIGS:
        top = f"interp_{cfg['tag']}_{cfg['mode']}x_fir"
        timesim = POSTSIM / f"{top}_timesim.v"
        tb = POSTSIM / f"{top}_timing_tb.v"
        cmd = [str(vlog), "-work", "work", "+define+SLOW_TIMING_CLK", "+define+TB_INPUT_SETUP_SAFE", str(timesim), str(tb)]
        rc, out = run(cmd, workdir, env=env)
        if rc != 0:
            raise RuntimeError(f"compile {top} failed\n{out}")


def run_postsim_case(workdir: Path, cfg):
    env = modelsim_env()
    vsim = MODELSIM_BIN / "vsim.exe"
    top = f"interp_{cfg['tag']}_{cfg['mode']}x_fir"
    tb = f"{top}_timing_tb"
    sdf = POSTSIM / f"{top}_timesim.sdf"
    log_path = POSTSIM / f"modelsim_postsim_{cfg['tag']}_{cfg['mode']}x_sdfnoerr_safe.txt"
    cmd = [
        str(vsim), "-c", "-t", "1ps",
        "-sdfnoerror",
        "-sdfmax", f"/{tb}/dut={sdf}",
        tb, "glbl",
        "-do", "run -all; quit -f",
    ]
    returncode, _ = run(cmd, workdir, env=env, log_path=log_path)
    parsed = parse_log_outputs(log_path)
    ref = software_reference(cfg["fs"], cfg["mode"])
    parsed["expected_outputs"] = len(ref)
    parsed["equal_to_ref"] = parsed["outputs"] == ref
    parsed["mismatch_index"] = None
    if not parsed["equal_to_ref"]:
        lim = min(len(parsed["outputs"]), len(ref))
        for i in range(lim):
            if parsed["outputs"][i] != ref[i]:
                parsed["mismatch_index"] = i
                break
        if parsed["mismatch_index"] is None and len(parsed["outputs"]) != len(ref):
            parsed["mismatch_index"] = lim
    parsed["returncode"] = returncode
    parsed["log_path"] = str(log_path)
    parsed["top"] = top
    parsed["tb"] = tb
    parsed["wait_cycles"] = WAIT_CYCLES[cfg["mode"]]
    parsed.update(parse_utilization(cfg["tag"], cfg["mode"]))
    parsed.update(parse_timing(cfg["tag"], cfg["mode"]))
    return parsed


def write_summary(rows):
    out_csv = POSTSIM / "postsim_regression_summary.csv"
    fields = [
        "fs", "mode", "top", "returncode", "error_loading_design",
        "summary_inputs", "summary_outputs", "expected_outputs",
        "equal_to_ref", "mismatch_index", "sdf3261", "sdf3262",
        "slice_luts", "slice_registers", "dsp48e1", "ramb18", "ramb36",
        "wns_ns", "tns_ns", "whs_ns", "ths_ns", "log_path",
    ]
    with out_csv.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fields)
        writer.writeheader()
        for r in rows:
            writer.writerow({k: r.get(k) for k in fields})
    return out_csv


def try_make_montage():
    try:
        from PIL import Image, ImageDraw
    except Exception:
        return None
    imgs = []
    for cfg in CONFIGS:
        p = RESULTS / f"response_fs{cfg['fs']}_mode{cfg['mode']}.png"
        if p.exists():
            imgs.append((f"{cfg['fs']}Hz {cfg['mode']}x", Image.open(p).convert("RGB")))
    if len(imgs) != 6:
        return None
    tile_w = 900
    tile_h = 500
    pad = 20
    canvas = Image.new("RGB", (tile_w * 3 + pad * 4, tile_h * 2 + pad * 3), "white")
    draw = ImageDraw.Draw(canvas)
    for idx, (label, img) in enumerate(imgs):
        row = idx // 3
        col = idx % 3
        x = pad + col * (tile_w + pad)
        y = pad + row * (tile_h + pad)
        im = img.copy()
        im.thumbnail((tile_w, tile_h - 24))
        ox = x + (tile_w - im.width) // 2
        oy = y + 24 + (tile_h - 24 - im.height) // 2
        draw.text((x + 8, y + 4), label, fill="black")
        canvas.paste(im, (ox, oy))
    out = RESULTS / "response_overview_2x3.png"
    canvas.save(out)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--compile", action="store_true")
    ap.add_argument("--run", action="store_true")
    ap.add_argument("--montage", action="store_true")
    ap.add_argument("--workdir", default=str(POSTSIM / "modelsim_regression"))
    args = ap.parse_args()

    workdir = Path(args.workdir)
    if args.compile:
        compile_postsim_work(workdir)
        print(f"[ok] compiled work: {workdir}")

    rows = []
    if args.run:
        for cfg in CONFIGS:
            row = run_postsim_case(workdir, cfg)
            row["fs"] = cfg["fs"]
            row["mode"] = cfg["mode"]
            rows.append(row)
            print(
                f"[{cfg['fs']} {cfg['mode']}x] rc={row['returncode']} "
                f"load_err={row['error_loading_design']} "
                f"out={row['summary_outputs']}/{row['expected_outputs']} "
                f"equal={row['equal_to_ref']} sdf3261={row['sdf3261']} sdf3262={row['sdf3262']}"
            )
        out_csv = write_summary(rows)
        print(f"[ok] summary -> {out_csv}")

    if args.montage:
        out = try_make_montage()
        print(f"[ok] montage -> {out}" if out else "[warn] montage skipped")


if __name__ == "__main__":
    main()
