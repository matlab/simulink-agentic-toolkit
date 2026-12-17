---
type: Simulink Block Category
title: Soc system simulation hardware logic connectivity
description: Blocks for Soc system simulation hardware logic connectivity (6 blocks)
tags: [toolbox-kb, soc-blockset-support-package-for-amd-fpga-and-soc-devices]
status: draft
sources:
  - resource: matlab:hwlogicconnlib
source: toolbox_kb
managed_by: satk
library: SoC Blockset Support Package for AMD FPGA and SoC Devices
kb_folder: soc-blockset-support-package-for-amd-fpga-and-soc-devices
category: soc-system-simulation-hardware-logic-connectivity
block_count: 6
generated: { by: satk-toolbox-build/1, at: "2026-12-13T20:43:46Z" }
---

# Soc system simulation hardware logic connectivity

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| SoC Bus Creator | hwlogicconnlib/SoC Bus Creator | R2023a+ | Combine a set of signals into an AXI interface compatible bus. The block accepts control signals and outputs a bus. Set the Control protocol parameter to the desired protocol interface type. |
| SoC Bus Selector | hwlogicconnlib/SoC Bus Selector | R2023a+ | Convert a set of control signals from an AXI interface compatible bus. The block accepts a bus and outputs control signals. Set the Control protocol parameter to the desired protocol interface type. |
| Stream Connector | hwlogicconnlib/Stream Connector | R2023a+ | Connect two hardware logic IP cores using an AXI4-Stream interface. The block accepts data, valid and last signals from the upstream data interface and outputs a ready signal. The block outputs data, valid and last signals to the downstream interface and accepts a ready signal. |
| Stream FIFO | hwlogicconnlib/Stream FIFO | R2023a+ | Implement a first-in, first-one (FIFO) to control the backpressure between upstream and downstream hardware logic data interfaces. The block accepts data and valid signals from the upstream interface, and outputs a ready signal to that interface. The block outputs data and valid signals to the downstream data interface and accepts a ready signal from that interface. Set the Almost full threshold parameter to output a ready signal value of FALSE when FIFO capacity reaches the specified threshold. |
| Video Stream Connector | hwlogicconnlib/Video Stream Connector | R2023a+ | Connect two hardware logic IP cores using an AXI4-Stream video interface. The block accepts data and control signals from the upstream video interface and outputs a control signal to that interface. The block outputs data and control signals to the downstream video interface and accepts a control signal from that interface. |
| Video Stream FIFO | hwlogicconnlib/Video Stream FIFO | R2023a+ | Implement a first-in, first-out (FIFO) to control the backpressure between upstream and downstream hardware logic video interfaces. The block accepts pixel and control signals from the upstream interface, and outputs a ready signal to that interface. The block outputs pixel and control signals to the downstream video interface and accepts a ready signal from that interface. Set the Almost full threshold parameter to output a ready signal value of FALSE when FIFO capacity reaches the specified threshold. |
