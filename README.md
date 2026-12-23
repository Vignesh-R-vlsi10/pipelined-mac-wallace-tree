# Pipelined Multi-Precision MAC Unit with Wallace Tree Multiplier

## Overview
A pipelined multiply-accumulate (MAC) unit designed in Verilog HDL.
It uses a Wallace Tree multiplier to reduce partial product addition
delay and supports multiple precisions.

## Features
- Wallace Tree multiplier
- Pipelined architecture for higher throughput
- Multi-precision operation (16-bit)
- Verified with a self-checking testbench

## Architecture
Describe the pipeline stages here, for example:
1. Partial product generation
2. Wallace Tree reduction
3. Final adder
4. Accumulator



## Folder Structure
- rtl/ : design files
- tb/ : testbench files
- docs/ : diagrams and waveforms

<img width="1061" height="392" alt="16bit sche" src="https://github.com/user-attachments/assets/2b1bf995-4669-492c-af27-4eed0765ba37" />


## How to Simulate
1. Open Vivado and create a new project
2. Add files from rtl/ as design sources
3. Add files from tb/ as simulation sources
4. Run behavioral simulation

## Results
- Tools used: Xilinx Vivado
## Results

**Resource utilization (Vivado synthesis)**

| Parameter | 4-bit | 8-bit | 12-bit | 16-bit |
|-----------|-------|-------|--------|--------|
| Slice LUTs used | 24 | 86 | 12 | 16 |
| LUT utilization (%) | 0.30 | 1.08 | 0.15 | 0.20 |
| Registers used | 8 | 16 | 1 | 1 |
| Register utilization (%) | 0.05 | 0.10 | 0.01 | 0.01 |
| Bonded IOB | 18 | 34 | 50 | 66 |
| IO utilization (%) | 16.07 | 30.36 | 44.64 | 58.93 |
| BUFG (clock) | 1 | 1 | 1 | 1 |

**On-chip power (Vivado power report)**

| Parameter | 4-bit | 8-bit | 12-bit | 16-bit |
|-----------|-------|-------|--------|--------|
| Device static power (µW) | 93 | 265 | 223 | 265 |
| Signals power (µW) | 43 | 76 | 95 | 140 |
| Logic power (µW) | 20 | 20 | 161 | 220 |
| I/O power (µW) | 732 | 1470 | 2283 | 3586 |

## Tools
Verilog HDL, Xilinx Vivado

## Author
Vignesh R
M.Tech VLSI Design and Embedded Systems
