---
type: Simulink Block Category
title: Vehicle utilities
description: Vehicle dynamics utilities for offroad models (3 blocks)
tags: [toolbox-kb, offroad-autonomy-library, chassis, wheel, ground, terrain, vehicle]
status: stable
sources:
  - resource: matlab:offgroundfollowlib
source: toolbox_kb
managed_by: satk
library: Offroad Autonomy Library
kb_folder: offroad-autonomy-library
category: vehicle-utilities
block_count: 3
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:49:45Z" }
---

# Vehicle utilities

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Four-Wheel Ground Following | offgroundfollowlib/Four-Wheel Ground Following | R2026b+ | Compute a four-wheel chassis 3-D pose that follows the ground — use for keeping off-road vehicles on uneven terrain |
| Chassis To Tree-Frame Motion | offroadvehutillib/Chassis To Tree-Frame Motion | R2026b+ | Transform chassis-frame velocity into rigid body tree frame motion — use for driving a rigid body tree vehicle model from chassis motion |
| Vehicle Wheel Joint Configuration | offroadvehutillib/Vehicle Wheel Joint Configuration | R2026b+ | Compute wheel joint configuration for a front-steered vehicle assuming pure rolling — use for wheel spin and steering visualization |
