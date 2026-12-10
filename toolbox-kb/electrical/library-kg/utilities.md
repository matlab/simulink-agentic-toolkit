---
type: Simulink Block Category
title: Utilities
description: Simscape Electrical > Utilities (3 blocks)
tags: [toolbox-kb, electrical]
status: draft
sources:
  - resource: matlab:ee_lib
source: toolbox_kb
managed_by: satk
library: Electrical
kb_folder: electrical
category: utilities
block_count: 3
generated: { by: satk-toolbox-build/1, at: "2026-12-03T15:55:48Z" }
---

# Utilities

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Environment Parameters | ee_lib/Utilities/Environment Parameters | R2023a+ | This block controls the SPICE environment parameters of all SPICE-compatible blocks in the electrical network to which it is connected. Not all SPICE environment parameters have a direct equivalent in Simscape Electrical, and many relate to Simulink Solver parameters and/or parameters in the Solver Configuration block. |
| Fault | ee_lib/Utilities/Fault | R2023a+ | The block can be used to represent a circuit connection fault or a component fault. Faults can be triggered by one or more of three mechanisms; at specified times, when permissible ranges are exceeded, and using the external fault input F. Output X is 1 if the component is faulted, and 0 otherwise. |
| Fault (Three-Phase) | ee_lib/Utilities/Fault (Three-Phase) | R2023a+ | This block can be used to represent any permutation of single, double or three-phase grounded or ungrounded fault. Faults can be triggered at specified times or using the external fault input F. Optional output X is 1 if the component is faulted, and 0 otherwise. |
