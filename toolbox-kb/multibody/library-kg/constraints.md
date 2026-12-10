---
type: Simulink Block Category
title: Constraints
description: Simscape Multibody > Constraints (4 blocks)
tags: [toolbox-kb, multibody]
status: draft
sources:
  - resource: matlab:sm_lib
source: toolbox_kb
managed_by: satk
library: Multibody
kb_folder: multibody
category: constraints
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Constraints

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Angle Constraint | sm_lib/Constraints/Angle Constraint | R2023a+ | Maintains a specified angle between the z-axes of two frames. In the nodes under Properties, select the type of constraint and angle value (for General type). Ports B and F are frame ports that represent the base and follower frames, respectively. The constraint angle runs from the base z-axis to the follower z-axis. |
| Distance Constraint | sm_lib/Constraints/Distance Constraint | R2023a+ | Maintains the origins of two frames at a specified distance. The relative orientation of the two frames is unrestricted. In the nodes under Properties, select the distance value. Ports B and F are frame ports that represent the base and follower frames, respectively. |
| Point on Curve Constraint | sm_lib/Constraints/Point on Curve Constraint | R2023a+ | Constrains the follower frame origin to the curve specified at geometry port B. The follower frame remains free to rotate, subject to the constraints imposed by the remainder of the model. The curve definition is external to this block and comes from the block connected to port B. Port B is a geometry port that represents the curve along which the follower frame origin is to move. Port F is a frame port that represents the follower frame. |
| Point on Surface Constraint | sm_lib/Constraints/Point on Surface Constraint | R2023a+ | Constrains the follower frame origin to the surface specified at geometry port B. The surface definition is external to this block and comes from the block connected to port B. Port B is a geometry port that represents the surface on which the follower frame origin is to move. Port F is a frame port that represents the follower frame. |
