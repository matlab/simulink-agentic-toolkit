---
type: Simulink Block Category
title: Soc system simulation memory
description: Blocks for Soc system simulation memory (8 blocks)
tags: [toolbox-kb, soc-blockset-support-package-for-amd-fpga-and-soc-devices]
status: draft
sources:
  - resource: matlab:socmemlib
source: toolbox_kb
managed_by: satk
library: SoC Blockset Support Package for AMD FPGA and SoC Devices
kb_folder: soc-blockset-support-package-for-amd-fpga-and-soc-devices
category: soc-system-simulation-memory
block_count: 8
generated: { by: satk-toolbox-build/1, at: "2026-12-13T20:43:46Z" }
---

# Soc system simulation memory

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| AXI4 Random Access Memory | socmemlib/AXI4 Random Access Memory | R2023a+ | Model random access memory transfers as read and write bursts. Data, CtrlIn and CtrlOut ports read and write data. In the Performance Report Apps, metrics can be visualized after running a simulation. |
| AXI4 Video Frame Buffer | socmemlib/AXI4 Video Frame Buffer | R2023a+ | Model video frame buffer memory transfers as read and write bursts. Data, CtrlIn and CtrlOut ports read and write data. Burst length, Bandwidth, FIFO depth and other parameters can be changed in the Advanced section. In the Performance Report Apps, metrics can be visualized after running a simulation. |
| AXI4-Stream to Software | socmemlib/AXI4-Stream to Software | R2023a+ | Model memory transfers from AX4-stream to software as write bursts. wrData, wrCtrlIn and wrCtrlOut ports write data from stream. rdData, rdEvent and rdDone ports read data from software using Stream Read block. Burst length, Bandwidth, FIFO depth and other parameters can be changed in the Advanced section. In the Performance Report Apps, metrics can be visualized after running a simulation. |
| IP Core Register Read | socmemlib/IP Core Register Read | R2023a+ | Read data from a memory-mapped register of a hardware logic IP core. The block interfaces with a Register Write block and outputs the read data. Set the Output data type and Output vector size parameters to match the equivalents in the register being read. |
| Interrupt Channel | socmemlib/Interrupt Channel | R2023a+ | Model interrupts from FPGA to processor. Each pair of input and output ports with the same name represent an interrupt. On the FPGA side (HW) each input interfaces with a boolean signal from the FPGA, or an event from an Event Source or Memory Channel blocks. On the processor side (SW) each output connects to a Task Manager event input port. Add or remove interrupts by using the New and Delete buttons, respectively. To change the priority of interrupts, arrange their order using the Move Up and Move Down buttons. Change the Name and Trigger Type of an interrupt by editing the value in the table. Set the interrupt Trigger Type to Rising Edge if the interrupt is coming from FPGA logic. Set the interrupt Trigger Type to SoC event if the interrupt is coming from Event Source block or Memory Channel block. |
| Memory Traffic Generator | socmemlib/Memory Traffic Generator | R2023a+ | Generate read or write requests to memory as a dummy master. This block can be used to model the impact that another master has on your application without explicitly designing that master. The block outputs memory request signals which should be connected to the burstReq and burstDone ports of a Memory Controller block. These signal lines do not transmit data. The Burst length parameter is derived from the Burst size and Controller Data Width specified in the Hardware Implementation Pane. In generated code, this block outputs uniformly distributed traffic request signals. In simulation, when 'Allow simulation-only parameters' is selected, this block provides more control than the generated code. Set the Random time between bursts parameter to specify the min and max values between bursts. |
| Register Channel | socmemlib/Register Channel | R2023a+ | Model the transfer of register values between processor and FPGA. Each pair of input and output ports with the same name represent a register. On the FPGA side (HW) each port interfaces directly with the FPGA logic. On the processor side (SW) each port interfaces directly with a Register Read block if the register direction is configured to read, or with a Register Write block if the register direction is configured to write. Alternatively IO Data Source or IO Data Sink blocks can be used instead of Register Read or Register Write blocks when there is no processor in the system. Add or remove registers by using the New and Delete buttons, respectively. Arrange the order of the registers using Move Up and Move Down buttons. Change the Name, Direction, Data Type, Dimension and Initial Value of a register by editing the value in the table. Set register Direction to Read when the processor reads from the register, or to Write when the processor writes to the register. Set register Data Type and Dimension to match the values in the Register Read or Register Write blocks. |
| Software to AXI4-Stream | socmemlib/Software to AXI4-Stream | R2023a+ | Model memory transfers from software to AX4-stream as read bursts. wrData, wrEvent and wrDone ports write data from software using Stream Write block. rdData, rdCtrlIn and rdCtrlOut ports read data from stream. Burst length, Bandwidth, FIFO depth and other parameters can be changed in the Advanced section. In the Performance Report Apps, metrics can be visualized after running a simulation. |
