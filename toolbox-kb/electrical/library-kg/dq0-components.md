---
type: Simulink Block Category
title: Dq0 components
description: "Simscape Electrical > DQ0 Components (Converters, Machines, Passive) (4 blocks)"
tags: [toolbox-kb, electrical]
status: draft
sources:
  - resource: matlab:ee_lib
source: toolbox_kb
managed_by: satk
library: Electrical
kb_folder: electrical
category: dq0-components
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-03T15:55:48Z" }
---

# Dq0 components

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Converter (Three-Phase, DQ0) | ee_lib/DQ0 Components/Converters/Converter (Three-Phase, DQ0) | R2026b+ | This block represents a voltage source converter in the direct-quadrature-zero (DQ0) reference frame. Use the DQ0 voltage input to convert the electrical energy between the DC and AC sides. |
| Hybrid Excitation PMSM (DQ0) | ee_lib/DQ0 Components/Machines/Hybrid Excitation PMSM (DQ0) | R2026b+ | This block models the dq0 representation of a hybrid excitation permanent magnet synchronous machine with sinusoidal flux distribution. |
| PMSM (DQ0) | ee_lib/DQ0 Components/Machines/PMSM (DQ0) | R2026b+ | This block represents the dq0 representation of a permanent magnet synchronous machine with sinusoidal flux distribution. |
| Dynamic Load (Three-Phase, DQ0) | ee_lib/DQ0 Components/Passive/Dynamic Load (Three-Phase, DQ0) | R2026b+ | This block implements a dynamic load in the direct-quadrature-zero (DQ0) reference frame. The consumed active and reactive power of the block is equal to the value at the P port and Q port as long as the voltage is greater than the value of the Minimum supply voltage (phase-to-phase RMS) parameter. When the voltage drops below the Minimum supply voltage (phase-to-phase RMS) parameter value, the load behavior changes and acts as an impedance. When you include zero sequence, the block models the zero-sequence circuit as an RL load with the specified zero-sequence resistance and inductance. |
