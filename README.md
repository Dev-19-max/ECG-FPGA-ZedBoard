# FPGA-Based ECG Arrhythmia Detection

**ZedBoard · Zynq-7020 · Verilog · Vivado · Python**

We built a five-stage ECG processing pipeline in programmable logic using a fixed-point implementation of the Pan–Tompkins approach. The design filters ECG samples, extracts QRS features, detects candidate R-peaks and assigns a rule-based rhythm label. We used Python reference models and self-checking Verilog testbenches to verify the hardware behavior.

## System architecture

```text
Zynq PS / DDR3 → AXI DMA (MM2S) → ECG pipeline
                                      │
Zynq PS / DDR3 ← AXI DMA (S2MM) ←─────┘
```

The PS configures the DMA over AXI-Lite. The PL receives and returns samples over AXI Stream. The stream advances when `TVALID` and `TREADY` are high on a rising clock edge.

## The five stages

| Stage | Verilog | Function |
|---|---|---|
| 1 | [Bandpass](ECG_Module3/ip_repo/src/ecg_bandpass.v) | Cascaded integer filters reduce baseline drift and high-frequency noise. |
| 2 | [Derivative and square](ECG_Module3/ip_repo/src/ecg_deriv_square.v) | Estimates slope with a five-point derivative and squares it to emphasize sharp changes. |
| 3 | [Moving window integration](ECG_Module3/ip_repo/src/ecg_mwi.v) | Accumulates 54 squared samples and scales the sum to form a QRS energy envelope. |
| 4 | [R-peak detector](ECG_Module3/ip_repo/src/ecg_peak_detector.v) | Tracks signal and noise levels, detects candidate peaks and applies a refractory period. |
| 5 | [Classifier](ECG_Module3/ip_repo/src/ecg_classifier.v) | Uses RR timing and estimated QRS width to produce a BPM estimate and a rhythm label. |

The [ECG top](ECG_Module3/ip_repo/src/ecg_soc_top.v) connects all five stages. The detector uses `LEARN`, `SEARCH` and `REFRACTORY` states. The classifier labels are Normal, Bradycardia, Tachycardia and PVC.

## Verification and implementation

We used MIT-BIH ECG samples at 360 Hz. The Python model generates expected fixed-point values, and the testbenches compare accepted RTL outputs against those values while exercising stream handshakes.

| Check | Result |
|---|---|
| Full-pipeline testbench | 10,000 output words compared in the reported simulation |
| Routed clock | 90.909 MHz |
| Setup WNS / TNS | +0.140 ns / 0.000 ns |
| Hold WHS | +0.014 ns |
| Failing setup endpoints | 0 |

The routed report states that all user-specified timing constraints are met. The [timing report](ECG_Module3/ECG_Module3.runs/impl_1/ecg_system_wrapper_timing_summary_routed.rpt) and [utilization report](ECG_Module3/ECG_Module3.runs/impl_1/ecg_system_wrapper_utilization_placed.rpt) are included in the project.

## Project files

- [Vivado project](ECG_Module3/ECG_Module3.xpr) and [custom IP](ECG_Module3/ip_repo/component.xml)
- [Hardware export](ECG_Module3/ecg_system_wrapper.xsa) and [bitstream](ECG_Module3/ecg_system_wrapper.bit)
- [Verilog testbenches](ECG_Module3/ECG_Module3.srcs/sim_1/imports/ECG_Modules_1_to_3/) and [Python verification models](verification/)
- [Review presentation](docs/ECG_Review_2.pptx)

## Current scope

The RTL, simulation testbenches, Zynq block design and routed hardware export are complete. The PS application and physical ZedBoard demonstration remain to be tested. The rhythm labels are prototype rules and have not been clinically validated.
