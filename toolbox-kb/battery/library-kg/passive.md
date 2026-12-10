---
type: Simulink Block Category
title: Passive
description: Simscape Battery > Passive (1 blocks)
tags: [toolbox-kb, battery]
status: draft
sources:
  - resource: matlab:batt_lib
source: toolbox_kb
managed_by: satk
library: Battery
kb_folder: battery
category: passive
block_count: 1
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:21Z" }
---

# Passive

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Impedance (State-Space) | batt_lib/Passive/Impedance (State-Space) | R2026b+ | This block models a dynamic frequency-dependent impedance using a state-space representation. These equations define the state-space representation: dx/dt = A*x + B*u y = C*x + D*u where x is the dimensionless state vector, u is the input vector, y is the output vector, A is the state matrix, B is the input matrix, C is the output matrix, and D is the feedthrough or direct transmission matrix. For custom linear time-invariant impedance responses, configure arbitrary state-space parameters (A, B, C, D). |
