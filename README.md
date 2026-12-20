# ECG FPGA ZedBoard

Five-stage ECG processing pipeline for the Zynq-7020.

## Contents

- `ECG_Module3/` — Vivado project, RTL, testbenches, custom IP repository, block design, implementation reports, bitstream and XSA.
- `reference_and_presentation/` — Python reference and test generation scripts, regenerated testbench and review slides.

## Getting started

For Vitis, create a platform from `ECG_Module3/ecg_system_wrapper.xsa`. The XSA includes the bitstream. The PS application and physical board test remain to be completed.

For Vivado, open `ECG_Module3/ECG_Module3.xpr`. If the custom IP is missing, add `ECG_Module3/ip_repo` under Settings > IP > Repository. The project was made with Vivado 2026.2.

The project was packaged for transfer and has not been reopened on a second computer. The latest routed timing report in the handoff passed the specified constraints.
