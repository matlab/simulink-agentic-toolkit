---
type: Simulink Block Category
title: Steering
description: "Kinematic, mapped, and dynamic steering system models (3 blocks)"
tags: [toolbox-kb, vehicle-dynamics-blockset, steering, ackerman, rack and pinion, wheel angle]
status: stable
sources:
  - resource: matlab:vehdynlibsteering
source: toolbox_kb
managed_by: satk
library: Vehicle Dynamics Blockset
kb_folder: vehicle-dynamics-blockset
category: steering
block_count: 3
generated: { by: satk-toolbox-build/1, at: "2026-12-14T12:55:52Z" }
---

# Steering

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Kinematic Steering | vehdynlibsteering/Kinematic Steering | R2023a+ | Compute wheel steer angles from a kinematic steering model configured as ideal Ackerman, rack-and-pinion, or parallel steering |
| Mapped Steering | vehdynlibsteering/Mapped Steering | R2023a+ | Compute wheel steer angles from lookup tables using a mapped steering model with a speed-dependent option |
| Steering System | vehdynlibsteering/Steering System | R2023a+ | Model dynamic steering with Ackermann or rack-and-pinion mechanisms, steering shaft, and input options |
