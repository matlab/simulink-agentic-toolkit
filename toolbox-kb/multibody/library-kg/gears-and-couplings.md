---
type: Simulink Block Category
title: Gears and couplings
description: Simscape Multibody > Gears and Couplings (Gears) (4 blocks)
tags: [toolbox-kb, multibody]
status: draft
sources:
  - resource: matlab:sm_lib
source: toolbox_kb
managed_by: satk
library: Multibody
kb_folder: multibody
category: gears-and-couplings
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Gears and couplings

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Bevel Gear Constraint | sm_lib/Gears and Couplings/Gears/Bevel Gear Constraint | R2023a+ | Represents a bevel gear constraint between two frames. The block constrains the base and follower frames to corotate as meshed gears. The base and follower gears rotate about the base and follower z-axes, respectively. The pitch circle radii of the base and follower gears can be specified to define the geometry of the gears. The block can model right-angled and angular bevel gears. During simulation, the gears must be held in alignment by the rest of the mechanism. Ports B and F are frame ports that represent the base and follower frames, respectively. |
| Common Gear Constraint | sm_lib/Gears and Couplings/Gears/Common Gear Constraint | R2023a+ | Represents a common gear constraint between two frames. The block constrains the base and follower frames to corotate as meshed gears. The base and follower gears rotate about the base and follower z-axes, respectively. Either the center distance and gear ratio (follower teeth/base teeth) or the pitch circle radii of the base and follower gears can be specified to define the geometry of the gears. During simulation, the gears must be held in alignment by the rest of the mechanism. Ports B and F are frame ports that represent the base and follower frames, respectively. |
| Rack and Pinion Constraint | sm_lib/Gears and Couplings/Gears/Rack and Pinion Constraint | R2023a+ | Represents a rack and pinion constraint between two frames. The pinion gear rotates about the base z-axis and the rack slides along the follower z-axis. In the zero configuration, the follower z-axis is parallel to the base x-axis. The follower frame origin lies on the negative y-axis of the base frame. The y-axes of the base and follower frames are parallel. During simulation, the rack and pinion must be held in alignment by the rest of the mechanism. Ports B and F are frame ports that represent the base and follower frames, respectively. |
| Worm and Gear Constraint | sm_lib/Gears and Couplings/Gears/Worm and Gear Constraint | R2023a+ | Represents a perpendicular worm and gear constraint between two frames. The worm rotates about the base z-axis and the gear rotates about the follower z-axis. During simulation, the base and follower frames must be held in alignment by the rest of the mechanism. Ports B and F are frame ports that represent the base and follower frames, respectively. |
