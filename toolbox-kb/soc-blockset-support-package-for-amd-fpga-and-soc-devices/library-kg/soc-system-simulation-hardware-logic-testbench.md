---
type: Simulink Block Category
title: Soc system simulation hardware logic testbench
description: Blocks for Soc system simulation hardware logic testbench (6 blocks)
tags: [toolbox-kb, soc-blockset-support-package-for-amd-fpga-and-soc-devices]
status: draft
sources:
  - resource: matlab:hwlogictestlib
source: toolbox_kb
managed_by: satk
library: SoC Blockset Support Package for AMD FPGA and SoC Devices
kb_folder: soc-blockset-support-package-for-amd-fpga-and-soc-devices
category: soc-system-simulation-hardware-logic-testbench
block_count: 6
generated: { by: satk-toolbox-build/1, at: "2026-12-13T20:43:46Z" }
---

# Soc system simulation hardware logic testbench

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| AXI4 Master Sink | hwlogictestlib/AXI4 Master Sink | R2023a+ | Receive data for random memory access using AXI4-Master interface. The block accepts data along with a control bus and outputs a control bus. |
| AXI4 Master Source | hwlogictestlib/AXI4 Master Source | R2023a+ | Generate data for random memory access using AXI4-Master interface. The block accepts a control bus and outputs data along with a control bus. |
| Stream Data Sink | hwlogictestlib/Stream Data Sink | R2023a+ | Receive a continuous stream of data from AXI4-Stream data interface blocks. The block accepts stream data along with a control bus and outputs a control bus. |
| Stream Data Source | hwlogictestlib/Stream Data Source | R2023a+ | Generate a continuous stream of data for AXI4-Stream data interface blocks. The block accepts a control bus and outputs stream data along with a control bus. |
| Video Test Sink | hwlogictestlib/Video Test Sink | R2023a+ | Receive a continuous stream of video data from AXI4-Stream video interface blocks. The block accepts video stream data along with a control bus and outputs a control bus. A Computer Vision Toolbox license is required to use 'View Input' option. |
| Video Test Source | hwlogictestlib/Video Test Source | R2023a+ | Generate a continuous stream of video data for AXI4-Stream video interface blocks. The block accepts a control bus and outputs video stream data along with a control bus. A Computer Vision Toolbox license is required to use 'Video file' as 'Video Source'. |
