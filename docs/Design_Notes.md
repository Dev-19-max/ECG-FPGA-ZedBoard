# Design Notes

## Why we used a streaming pipeline

ECG samples arrive at 360 Hz in the MIT-BIH recordings. We process them through a chain of fixed-point stages in the PL. Each stage can hold its output when the next stage is busy, using AXI Stream valid and ready signals. This lets the stages run concurrently while keeping sample order intact.

## Signal processing

1. The bandpass stage combines low-pass and high-pass filtering to retain the main QRS frequency range.
2. The derivative stage measures changes across five samples. Squaring makes both rising and falling slopes contribute positive energy.
3. The moving integrator sums 54 samples, corresponding to 150 ms at 360 Hz. The sum is shifted right by six bits to scale the result.
4. The peak detector learns initial signal and noise levels, searches for peaks above an adaptive threshold and enters a refractory period after detection. It also estimates the width of the above-threshold region.
5. The classifier tracks RR intervals and uses an eight-interval average for BPM and rhythm rules. A short interval with a sufficiently wide QRS can produce a PVC label.

## Output word

The classifier returns one 32-bit word per accepted sample. Bit 31 marks a detected peak. Bits 30–29 hold the class, bits 28–20 hold the BPM estimate and bits 19–0 hold the clipped integration value. Class codes 0, 1, 2 and 3 represent Normal, Bradycardia, Tachycardia and PVC respectively. The latest class and BPM remain in the word between peak events.

## Verification

The Python model follows the integer arithmetic used in the RTL. The testbench contains ECG input samples and expected output words. It compares output words on accepted transfers and exercises pauses in the stream. The full-chain testbench is `tb_ecg_soc_top`.

The routed design met the specified 11 ns clock constraint with +0.140 ns WNS and +0.014 ns WHS. This margin is small, so timing should be checked again after changes to the design.

## Limitations

The labels are heuristic outputs for a student prototype. Matching the Python reference verifies consistency of the implementations on the tested samples. It does not establish clinical sensitivity or diagnostic accuracy. Physical board operation and the PS application still need validation.
