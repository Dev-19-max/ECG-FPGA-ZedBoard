"""

Run: python golden_comparison_demo.py
Or:  python golden_comparison_demo.py "C:/path/to/ECG_Modules_1_to_3"

Vivado performs the separate RTL comparison in tb_ecg_pt_chain.v.
"""
from pathlib import Path
import re
import sys

DATA = (Path(sys.argv[1]) if __name__ == "__main__" and len(sys.argv) > 1 else
        Path.home() / "Downloads" / "ECG_Modules_1_to_3")


def read_embedded(path, array, signed16=False):
    # Read the values already embedded in the self-checking Verilog bench.
    pattern = rf"\b{array}\[(\d+)\]\s*=\s*\d+'h([0-9a-fA-F_]+)\s*;"
    pairs = re.findall(pattern, path.read_text(encoding="utf-8"))
    indexed = {int(index): int(value.replace("_", ""), 16)
               for index, value in pairs}
    if not indexed or set(indexed) != set(range(len(indexed))):
        raise ValueError(f"Missing or non-contiguous {array} in {path}")
    values = [indexed[i] for i in range(len(indexed))]
    if signed16:
        values = [v - 65536 if v >= 32768 else v for v in values]
    return values


def moving_sum(values, width):
    result, total = [], 0
    for n, value in enumerate(values):
        total += value
        if n >= width:
            total -= values[n - width]
        result.append(total)
    return result


def delay(values, n, amount):
    return values[n - amount] if n >= amount else 0


def golden_pipeline(ecg):
    # Module 1: cascaded low-pass sums and delayed high-pass subtraction.
    lp = [v >> 9 for v in moving_sum(moving_sum(ecg, 24), 24)]
    lp_sum = moving_sum(lp, 64)
    bandpass = [max(-32768, min(32767, delay(lp, n, 32) - (lp_sum[n] >> 6)))
                for n in range(len(ecg))]

    # Module 2: five-point derivative, then square.
    derivative = [(2 * bandpass[n] + delay(bandpass, n, 1)
                   - delay(bandpass, n, 3) - 2 * delay(bandpass, n, 4)) >> 3
                  for n in range(len(ecg))]
    squared = [d * d for d in derivative]

    # Module 3: 54-sample running sum, scaled by a right shift of 6.
    energy = [v >> 6 for v in moving_sum(squared, 54)]
    return bandpass, squared, energy


def main():
    ecg = read_embedded(DATA / "tb_ecg_bandpass.v", "in_mem", signed16=True)
    stages = golden_pipeline(ecg)
    expected = [
        read_embedded(DATA / "tb_ecg_bandpass.v", "exp_mem", signed16=True),
        read_embedded(DATA / "tb_ecg_deriv_square.v", "exp_mem"),
        read_embedded(DATA / "tb_ecg_pt_chain.v", "exp_mem"),
    ]
    for i, (calculated, supplied) in enumerate(zip(stages, expected), 1):
        mismatches = sum(a != b for a, b in zip(calculated, supplied))
        mismatches += abs(len(calculated) - len(supplied))
        print(f"Module {i}: {len(calculated)} samples, {mismatches} mismatches")
        if mismatches:
            raise SystemExit("Reference comparison failed")

    # Show a few meaningful rows near a QRS energy maximum.
    energy = stages[2]
    peak = max(range(min(1000, len(energy))), key=energy.__getitem__)
    print("\nSample  ECG  Bandpass  Squared  Python energy  Stored energy")
    for n in range(max(0, peak - 2), min(len(ecg), peak + 3)):
        print(n, ecg[n], stages[0][n], stages[1][n], energy[n], expected[2][n])


if __name__ == "__main__":
    main()
