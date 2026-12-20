"""Show how Python produces the assignments used by a Verilog testbench.

Run with: python show_testbench_generation.py
Keep golden_comparison_demo.py in the same folder.
The generated testbench is a separate copy. Do not add both copies to Vivado.
"""
from pathlib import Path
import argparse
import re

from golden_comparison_demo import DATA, golden_pipeline, read_embedded


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=Path,
                        default=Path(__file__).with_name("tb_ecg_pt_chain_regenerated.v"))
    args = parser.parse_args()

    # Use the same ECG samples as the existing combined-chain testbench.
    source = DATA / "tb_ecg_pt_chain.v"
    samples = read_embedded(source, "in_mem", signed16=True)

    # Python computes each stage. The final stage supplies expected outputs.
    bandpass, squared, energy = golden_pipeline(samples)

    # Show the Verilog lines that represent Python's numerical results.
    print(f"Calculated {len(energy)} expected output words.")
    print("Example assignments generated from Python:")
    peak = max(range(min(1000, len(energy))), key=energy.__getitem__)
    for n in range(max(0, peak - 2), min(len(energy), peak + 3)):
        print(f"exp_mem[{n}] = 32'h{energy[n]:08x};")

    # Replace only expected-value assignments in a COPY of the testbench.
    # Its input data, AXI handshakes and RTL comparison remain unchanged.
    text = source.read_text(encoding="utf-8")
    pattern = r"\bexp_mem\[(\d+)\]\s*=\s*\d+'h[0-9a-fA-F_]+\s*;"

    def assignment(match):
        n = int(match.group(1))
        return f"exp_mem[{n}] = 32'h{energy[n]:08x};"

    text, count = re.subn(pattern, assignment, text)
    if count != len(energy):
        raise SystemExit(f"Expected {len(energy)} assignments, found {count}")
    text = re.sub(r"\bmodule\s+tb_ecg_pt_chain\b",
                  "module tb_ecg_pt_chain_regenerated", text, count=1)
    if args.out.resolve() == source.resolve():
        raise SystemExit("Choose a different output file to preserve the original.")
    args.out.write_text(text, encoding="utf-8")
    print(f"Saved a separate testbench: {args.out.resolve()}")
    print("Vivado compares m_data against exp_mem[got] during simulation.")


if __name__ == "__main__":
    main()
