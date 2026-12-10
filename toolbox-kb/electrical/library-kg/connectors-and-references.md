---
type: Simulink Block Category
title: Connectors and references
description: Simscape Electrical > Connectors & References (15 blocks)
tags: [toolbox-kb, electrical]
status: draft
sources:
  - resource: matlab:ee_lib
source: toolbox_kb
managed_by: satk
library: Electrical
kb_folder: electrical
category: connectors-and-references
block_count: 15
generated: { by: satk-toolbox-build/1, at: "2026-12-03T15:55:48Z" }
---

# Connectors and references

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Array of Electrical Nodes | ee_lib/Connectors & References/Array of Electrical Nodes | R2024b+ | This component concatenates different arrays of electrical nodes into a single array of electrical nodes port. |
| Busbar | ee_lib/Connectors & References/Busbar | R2023a+ | Busbar connector for load flow analysis. This block is intended for use with three-phase Simscape networks that are compatible with frequency-time simulation mode. If using time simulation mode, then calculated voltage, phase, active power and reactive power will only be meaningful if the system is balanced and no harmonics are present. For automated post-simulation annotation of initial load flow results, enable both Simscape logging and frequency-time simulation mode. |
| Busbar (DC) | ee_lib/Connectors & References/Busbar (DC) | R2023a+ | Busbar (DC) connector for load flow analysis. This block is intended for use with DC electrical networks. |
| Cable and Connectors | ee_lib/Connectors & References/Cable and Connectors | R2024b+ | This block represents a cable modeled by resistors and inductors. For most applications, you can connect two or more blocks together directly with physical connection lines. These connection lines are heavily idealized. If you need a physics-based model for your electrical cable and connectors, use this block to connect the components instead. |
| Delta Reference (Three-Phase) | ee_lib/Connectors & References/Delta Reference (Three-Phase) | R2023a+ | This block provides a reference for delta-connected networks. |
| Electrical Reference | ee_lib/Connectors & References/Electrical Reference | R2023a+ | Electrical reference port. A model must contain at least one electrical reference port (electrical ground). |
| Floating Neutral (Three-Phase) | ee_lib/Connectors & References/Floating Neutral (Three-Phase) | R2023a+ | Connects the a, b and c phases to create a floating neutral point. The Parasitic ground conductance represents a small parasitic effect. A small value of Parasitic ground conductance may be required for the simulation of some circuit topologies. |
| Floating Reference | ee_lib/Connectors & References/Floating Reference | R2023b+ | This block provides an electrical reference that you can use to measure the voltage of other nodes in a floating electrical network. To represent the physical capacitance between the network and the ground plane, the block implements a capacitance between the floating network and the electrical ground. This capacitance blocks the DC current instead of sinking or sourcing it as the Electrical Reference block does. |
| Grounded Neutral (Three-Phase) | ee_lib/Connectors & References/Grounded Neutral (Three-Phase) | R2023a+ | Connects the a, b and c phases to ground. |
| Neutral Port (Three-Phase) | ee_lib/Connectors & References/Neutral Port (Three-Phase) | R2023a+ | Connects the a, b and c phases to the neutral port n. The Parasitic ground conductance represents a small parasitic effect. A small value of Parasitic ground conductance may be required for the simulation of some circuit topologies. |
| Open Circuit | ee_lib/Connectors & References/Open Circuit | R2023a+ | This block represents an electrical open circuit. Current cannot pass through this block. This block can be used to optionally specify initial voltage. |
| Open Circuit (Three-Phase) | ee_lib/Connectors & References/Open Circuit (Three-Phase) | R2023a+ | Three-phase electrical open circuit. The component draws no current. |
| Phase Permute | ee_lib/Connectors & References/Phase Permute | R2023a+ | Permute sequence of phases between 1-2-3 and 2-3-1. |
| Phase Splitter | ee_lib/Connectors & References/Phase Splitter | R2023a+ | Separates out a three-phase electrical connection into its constituent a, b and c phases. |
| PS Three-Element Demux | ee_lib/Connectors & References/PS Three-Element Demux | R2023b+ | Splits a PS row vector of length three into three scalar physical signals. |
