---
type: Simulink Block Category
title: Inertias and loads
description: Simscape Driveline > Inertias & Loads (3 blocks)
tags: [toolbox-kb, driveline]
status: draft
sources:
  - resource: matlab:sdl_lib
source: toolbox_kb
managed_by: satk
library: Driveline
kb_folder: driveline
category: inertias-and-loads
block_count: 3
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Inertias and loads

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Unbalanced Load | sdl_lib/Inertias & Loads/Unbalanced Load | R2023a+ | The block represents an unbalanced load with an instantaneous rotational inertia dependent on the angle. The inertia can be specified in terms of the path of its rotation or directly as a function of rotation angle. |
| Variable Inertia | sdl_lib/Inertias & Loads/Variable Inertia | R2023a+ | The block represents an ideal variable inertia. The block has one mechanical rotational conserving port and one physical signal input representing the inertia. The block saturates the input inertia to be greater than or equal to the Minimum inertia. The block positive direction is from its port to the reference point. This means that the inertia torque is positive if the inertia is accelerated in positive direction. |
| Variable Mass | sdl_lib/Inertias & Loads/Variable Mass | R2023a+ | The block represents an ideal variable mass. The block has one mechanical translational conserving port and one physical signal input representing the mass. The block saturates the input mass to be greater than or equal to the Minimum mass. The block positive direction is from its port to the reference point. This means that the inertia force is positive if mass is accelerated in positive direction. |
