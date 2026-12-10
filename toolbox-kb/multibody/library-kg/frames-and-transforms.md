---
type: Simulink Block Category
title: Frames and transforms
description: Simscape Multibody > Frames and Transforms (4 blocks)
tags: [toolbox-kb, multibody]
status: draft
sources:
  - resource: matlab:sm_lib
source: toolbox_kb
managed_by: satk
library: Multibody
kb_folder: multibody
category: frames-and-transforms
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Frames and transforms

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Reference Frame | sm_lib/Frames and Transforms/Reference Frame | R2023a+ | Defines a frame to which other frames in a network can be referenced or to which blocks can be attached. Reference frames are not required, but serve as a modeling and design convenience. Port R is a frame port identified with the reference frame. Any frame port directly connected to R is also identified with the reference frame. |
| Rigid Transform | sm_lib/Frames and Transforms/Rigid Transform | R2023a+ | Defines a fixed 3-D rigid transformation between two frames. Two components independently specify the translational and rotational parts of the transformation. Different translations and rotations can be freely combined. In the expandable nodes under Properties, choose the type and parameters of the two transformation components. Ports B and F are frame ports that represent the base and follower frames, respectively. The transformation represents the follower frame origin and axis orientation in the base frame. |
| Transform Sensor | sm_lib/Frames and Transforms/Transform Sensor | R2023a+ | Measures time-dependent relationship between two frames. A Transform Sensor passively senses this 3-D time-varying transformation, and its derivatives, between the two frames. In the expandable nodes under Properties, select which rotational and translational relationships, including velocities and accelerations, you want to measure. After you apply these settings, the block displays the corresponding output physical signal ports. Ports B and F are frame ports that represent the base and follower frames, respectively. The sensor measures the transformation and its derivatives as follower frame relative to base frame. The transformation components can be measured in one of several frames. |
| World Frame | sm_lib/Frames and Transforms/World Frame | R2023a+ | Provides access to the world or ground frame, a unique motionless, orthogonal, right-handed coordinate frame predefined in any mechanical model. The world frame is the ground of all frame networks in a mechanical model. A model can have multiple World Frame blocks, but all represent the same frame. Port W is a frame port identified with the world frame. Any frame port directly connected to W is also identified with the world frame. |
