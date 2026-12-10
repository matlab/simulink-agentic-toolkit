---
type: Simulink Block Category
title: Sensors
description: Simscape Driveline > Sensors (2 blocks)
tags: [toolbox-kb, driveline]
status: draft
sources:
  - resource: matlab:sdl_lib
source: toolbox_kb
managed_by: satk
library: Driveline
kb_folder: driveline
category: sensors
block_count: 2
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Sensors

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Rotational Power Sensor | sdl_lib/Sensors/Rotational Power Sensor | R2023a+ | The block calculates the power taken by the load connected across the R and C ports under the assumption that only the load is connected to the R port. Refer to the block icon for the arrangement of internal torque and angular velocity sensors. The sensor can return either instantaneous power, power averaged over a fixed time period, power averaged over each vibration cycle, or power averaged over each revolution. Connections R, C, and S are mechanical rotational conserving ports. Port P is a physical signal output. |
| Translational Power Sensor | sdl_lib/Sensors/Translational Power Sensor | R2023a+ | The block calculates the power taken by the load connected across the R and C ports under the assumption that only the load is connected to the R port. Refer to the block icon for the arrangement of internal force and velocity sensors. The sensor can return either instantaneous power, power averaged over a fixed time period, or power averaged over each vibration cycle. Connections R, C, and S are mechanical translational conserving ports. Port P is a physical signal output. |
