from __future__ import annotations

import argparse
import json
import math
from pathlib import Path


REPO_ROOT = Path(__file__).resolve().parents[2]
DEFAULT_INPUT = REPO_ROOT / "reference" / "measured_frequency_response.json"


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Plot normalized board-measured interpolation-filter frequency response."
    )
    parser.add_argument(
        "input",
        nargs="?",
        type=Path,
        default=DEFAULT_INPUT,
        help="UTF-8 JSON measurement file",
    )
    return parser.parse_args()


def load_measurements(path: Path) -> tuple[dict, list[dict]]:
    with path.open("r", encoding="utf-8") as handle:
        document = json.load(handle)

    rows = []
    for row in document.get("measurements", []):
        frequency = row.get("frequency_hz")
        output_amplitude = row.get("output_amplitude")
        input_amplitude = row.get("input_amplitude")

        if output_amplitude is None:
            continue
        if not isinstance(frequency, (int, float)) or frequency <= 0:
            raise ValueError(f"Invalid frequency_hz: {frequency!r}")
        if not isinstance(output_amplitude, (int, float)) or output_amplitude <= 0:
            raise ValueError(
                f"output_amplitude must be positive at {frequency} Hz"
            )
        if input_amplitude is not None and (
            not isinstance(input_amplitude, (int, float)) or input_amplitude <= 0
        ):
            raise ValueError(
                f"input_amplitude must be positive at {frequency} Hz"
            )

        ratio = output_amplitude
        if input_amplitude is not None:
            ratio = output_amplitude / input_amplitude

        rows.append(
            {
                **row,
                "frequency_hz": float(frequency),
                "output_amplitude": float(output_amplitude),
                "input_amplitude": (
                    float(input_amplitude) if input_amplitude is not None else None
                ),
                "amplitude_ratio": float(ratio),
            }
        )

    rows.sort(key=lambda item: item["frequency_hz"])
    if len(rows) < 2:
        raise ValueError(
            "At least two output_amplitude values are required. "
            f"Fill measurements in {path}."
        )
    return document, rows


def normalize(document: dict, rows: list[dict]) -> tuple[list[dict], dict]:
    target = float(document.get("reference_frequency_hz", 1000))
    reference = min(rows, key=lambda item: abs(item["frequency_hz"] - target))
    reference_ratio = reference["amplitude_ratio"]

    for row in rows:
        row["normalized_gain_db"] = 20.0 * math.log10(
            row["amplitude_ratio"] / reference_ratio
        )
    return rows, reference


def save_outputs(input_path: Path, document: dict, rows: list[dict], reference: dict) -> None:
    try:
        import matplotlib.pyplot as plt
    except ImportError as exc:
        raise RuntimeError(
            "matplotlib is required. Use the Python environment already used by the project."
        ) from exc

    output_dir = input_path.resolve().parent
    stem = input_path.stem
    png_path = output_dir / f"{stem}.png"
    svg_path = output_dir / f"{stem}.svg"
    processed_path = output_dir / f"{stem}_processed.json"

    frequencies = [row["frequency_hz"] for row in rows]
    gains = [row["normalized_gain_db"] for row in rows]

    figure, axis = plt.subplots(figsize=(10.5, 5.8), constrained_layout=True)
    axis.semilogx(
        frequencies,
        gains,
        color="#1565c0",
        marker="o",
        linewidth=1.8,
        markersize=5,
        label="Board measurement",
    )
    axis.axhline(0.05, color="#c62828", linewidth=1.0, linestyle="--", label="±0.05 dB target")
    axis.axhline(-0.05, color="#c62828", linewidth=1.0, linestyle="--")
    axis.axhline(0.0, color="#444444", linewidth=0.8)
    axis.set_xlim(10, 20000)
    axis.set_xlabel("Frequency (Hz)")
    axis.set_ylabel(f"Normalized magnitude (dB, ref. {reference['frequency_hz']:g} Hz)")
    axis.set_title(f"Measured frequency response — {document.get('mode', 'unknown mode')}")
    axis.grid(True, which="both", color="#d0d0d0", linewidth=0.6, alpha=0.8)
    axis.legend(loc="best")

    figure.savefig(png_path, dpi=180)
    figure.savefig(svg_path)
    plt.close(figure)

    processed = {
        "mode": document.get("mode"),
        "amplitude_unit": document.get("amplitude_unit", "Vpp"),
        "reference_frequency_hz_requested": document.get(
            "reference_frequency_hz", 1000
        ),
        "reference_frequency_hz_used": reference["frequency_hz"],
        "measurement_path": document.get("measurement_path"),
        "measurements": rows,
    }
    with processed_path.open("w", encoding="utf-8", newline="\n") as handle:
        json.dump(processed, handle, ensure_ascii=False, indent=2)
        handle.write("\n")

    print(f"PNG: {png_path}")
    print(f"SVG: {svg_path}")
    print(f"Processed data: {processed_path}")


def main() -> None:
    args = parse_args()
    document, rows = load_measurements(args.input)
    rows, reference = normalize(document, rows)
    save_outputs(args.input, document, rows, reference)


if __name__ == "__main__":
    main()
