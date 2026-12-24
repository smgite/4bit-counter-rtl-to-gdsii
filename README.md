# 4-Bit Synchronous Counter | RTL-to-GDSII ASIC Design

## Project Overview

Design and physical implementation of a 4-bit synchronous binary up-counter using the open-source SKY130 130 nm technology.

The project demonstrates a complete RTL-to-GDSII ASIC design flow, including functional verification, logic synthesis, physical design, static timing analysis and physical verification.

## Design Specifications

- Architecture: 4-bit synchronous up-counter
- Counting range: 0–15
- Reset: Active-high synchronous reset
- Target clock frequency: 100 MHz
- Clock period: 10 ns
- Technology: SKY130
- Standard cell library: sky130_fd_sc_hd

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Yosys
- OpenLane 2
- OpenROAD
- Magic
- Netgen
- KLayout
- Ubuntu WSL
- Nix

## ASIC Design Flow

RTL Design → Functional Simulation → Logic Synthesis → Floorplanning → Placement → Clock Tree Synthesis → Routing → Static Timing Analysis → Physical Verification → GDSII Generation

## Implementation Results

| Parameter | Result |
|---|---:|
| Target frequency | 100 MHz |
| Die area | 10,000 µm² |
| Core area | 6,761.48 µm² |
| Reported standard cell area | 371.606 µm² |
| Reported standard cell count | 113 |
| Sequential cells | 4 |
| Estimated total power | 98.24 µW |
| Worst setup slack | +5.908 ns |
| Worst hold slack | +0.114 ns |
| Routed wire length | 452 µm |
| Setup violations | 0 |
| Hold violations | 0 |
| DRC errors | 0 |
| LVS errors | 0 |
| Antenna violations | 0 |

## Verification

- Verified binary counting and rollover from 15 to 0.
- Achieved positive setup and hold slack across nine analyzed timing corners.
- Completed DRC, LVS and antenna verification successfully.
- Generated and visualized the final GDSII layout.

## Repository Structure

- rtl/ — Verilog source code
- testbench/ — Functional verification
- simulation/ — Simulation outputs
- synthesis/ — Synthesized netlist
- physical/ — Selected physical design outputs
- reports/ — Implementation metrics
- images/ — Project screenshots
- config.json — OpenLane configuration

## Limitations

This is an educational ASIC implementation using default OpenLane timing constraints. Power values are tool estimates. The design has not been fabricated or validated on silicon.

## Future Scope

- Custom SDC timing constraints
- Power, performance and area optimization
- Parameterized counter architecture
- Arithmetic logic unit implementation
- RISC-V processor development

## Implementation Results

### 1. RTL Simulation - GTKWave

Functional verification of the 4-bit synchronous counter,
including reset, increment and overflow from 15 to 0.

![RTL Simulation](waveform.png)

### 2. Logic Synthesis - Yosys

Conversion of Verilog RTL into a synthesized logic netlist.

![Logic Synthesis](synthesis_netlist.png)

### 3. Physical Design - KLayout

Final GDSII layout implemented using SKY130 130nm technology.

![Physical Layout](layout.png)

### 4. Physical Verification - OpenLane2

Successful completion of all 78 flow stages with zero DRC,
LVS and antenna violations.

![Physical Verification](verification.png)
