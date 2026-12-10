---
type: Simulink Block Category
title: Control mathematical transforms
description: Simscape Electrical > Control > Mathematical Transforms (14 blocks)
tags: [toolbox-kb, electrical]
status: draft
sources:
  - resource: matlab:ee_sl_lib
source: toolbox_kb
managed_by: satk
library: Electrical
kb_folder: electrical
category: control-mathematical-transforms
block_count: 14
generated: { by: satk-toolbox-build/1, at: "2026-12-03T15:55:48Z" }
---

# Control mathematical transforms

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Clarke to Park Angle Transform | ee_sl_lib/Mathematical Transforms/Clarke to Park Angle Transform | R2023a+ | Convert ɑβ0 components in a stationary reference frame to dq0 components in a rotating reference frame. In motor control theory, the D-axis usually aligns with the ɑ-axis. For power conversion applications, the Q-axis usually aligns with the ɑ-axis. |
| Clarke Transform | ee_sl_lib/Mathematical Transforms/Clarke Transform | R2023a+ | Convert time-domain three-phase components in an abc reference frame to ɑβ0 components in a stationary reference frame. In the stationary reference frame, the phase-a axis is aligned with the ɑ-axis. |
| Coordinate Transform (Five-Phase) | ee_sl_lib/Mathematical Transforms/Coordinate Transform (Five-Phase) | R2023a+ | This block implements a rotating reference frame transformation for five-phase machines. |
| Decoupled Transform (Six-Phase, Dual-Star) | ee_sl_lib/Mathematical Transforms/Decoupled Transform (Six-Phase, Dual-Star) | R2026b+ | This block implements a decoupled transformation for six-phase, dual-star machines. |
| Decoupled Transform (Six-Phase, Symmetrical) | ee_sl_lib/Mathematical Transforms/Decoupled Transform (Six-Phase, Symmetrical) | R2026b+ | This block implements a decoupled transformation for symmetrical six-phase machines. |
| Inverse Clarke Transform | ee_sl_lib/Mathematical Transforms/Inverse Clarke Transform | R2023a+ | Convert time-domain ɑβ0 components in a stationary reference frame to three-phase components in an abc reference frame. In the abc reference frame, the phase-a axis is aligned with the ɑ-axis. |
| Inverse Coordinate Transform (Five-Phase) | ee_sl_lib/Mathematical Transforms/Inverse Coordinate Transform (Five-Phase) | R2023a+ | This block implements an inverse rotating reference frame transformation for five-phase machines. |
| Inverse Decoupled Transform  (Six-Phase, Symmetrical) | ee_sl_lib/Mathematical Transforms/Inverse Decoupled Transform  (Six-Phase, Symmetrical) | R2026b+ | This block implements an inverse decoupled transformation for symmetrical six-phase machines. |
| Inverse Decoupled Transform (Six-Phase, Dual-Star) | ee_sl_lib/Mathematical Transforms/Inverse Decoupled Transform (Six-Phase, Dual-Star) | R2026b+ | This block implements an inverse decoupled transformation for six-phase, dual-star machines. |
| Inverse Park Transform | ee_sl_lib/Mathematical Transforms/Inverse Park Transform | R2023a+ | This block implements a rotating reference frame transformation commonly known as the inverse Park transform. |
| Inverse Symmetrical-Components Transform | ee_sl_lib/Mathematical Transforms/Inverse Symmetrical-Components Transform | R2023a+ | This block implements an inverse symmetrical-components transformation. When the power invariant option is off, the block implements the inverse Fortescue transformation. |
| Park to Clarke Angle Transform | ee_sl_lib/Mathematical Transforms/Park to Clarke Angle Transform | R2023a+ | Convert dq0 components in a rotating reference frame to ɑβ0 components in a stationary reference frame. In motor control theory, the D-axis usually aligns with the ɑ-axis. For power conversion applications, the Q-axis usually aligns with the ɑ-axis. |
| Park Transform | ee_sl_lib/Mathematical Transforms/Park Transform | R2023a+ | This block implements a rotating reference frame transformation commonly known as the Park transform. |
| Symmetrical-Components Transform | ee_sl_lib/Mathematical Transforms/Symmetrical-Components Transform | R2023a+ | This block implements a symmetrical-components transformation. When the power invariant option is off, the block implements the Fortescue transformation. |
