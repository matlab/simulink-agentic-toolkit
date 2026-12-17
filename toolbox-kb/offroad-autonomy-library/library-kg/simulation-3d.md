---
type: Simulink Block Category
title: Simulation 3d
description: "3D visualization and virtual sensor simulation for offroad scenarios (9 blocks)"
tags: [toolbox-kb, offroad-autonomy-library, "3d", simulation, scene, camera, lidar]
status: stable
sources:
  - resource: matlab:offroadsim3dlib
source: toolbox_kb
managed_by: satk
library: Offroad Autonomy Library
kb_folder: offroad-autonomy-library
category: simulation-3d
block_count: 9
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:49:45Z" }
---

# Simulation 3d

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Simulation 3D Physics Backhoe | offroadsim3dlib/Simulation 3D Physics Backhoe | R2024b+ | Spawn a physics-enabled 3D backhoe in the simulation scene — use for simulating excavation operations with realistic articulated arm dynamics |
| Simulation 3D Physics Dump Truck | offroadsim3dlib/Simulation 3D Physics Dump Truck | R2024b+ | Spawn a physics-enabled 3D dump truck in the simulation scene — use for simulating loading and hauling operations with bed tilt dynamics |
| Simulation 3D Camera | offroadsim3dlib/Simulation 3D Camera | R2024b+ | Attach a virtual camera sensor in the 3D simulation scene — use for generating synthetic camera images for perception algorithm development |
| Simulation 3D Lidar | offroadsim3dlib/Simulation 3D Lidar | R2024b+ | Attach a virtual lidar sensor in the 3D simulation scene — use for generating synthetic point clouds for offroad perception testing |
| Simulation 3D Scene Configuration | offroadsim3dlib/Simulation 3D Scene Configuration | R2024b+ | Configure the 3D simulation environment and scene — use for selecting terrain, weather, and lighting conditions for offroad simulation |
| Simulation 3D Four-Wheel Ground Following | offgroundfollowlib/Simulation 3D Four-Wheel Ground Following | R2026b+ | Compute an actor's 3-D pose so it follows the ground in the 3-D environment — use for terrain-following 3-D simulation actors |
| Simulation 3D Agricultural Tractor | offroadsim3dlib/Simulation 3D Agricultural Tractor | R2026b+ | Place an agricultural tractor with ground following in the 3-D simulation environment — use for visualizing farm vehicle scenarios |
| Simulation 3D Haul Truck | offroadsim3dlib/Simulation 3D Haul Truck | R2026b+ | Simulate a haul truck in the 3-D visualization environment from X, Y, and yaw inputs — use for mining or construction vehicle scenarios |
| Simulation 3D Offroad Vehicle | offroadsim3dlib/Simulation 3D Offroad Vehicle | R2026b+ | Simulate an off-road vehicle in the 3-D environment from a rigid body tree model — use for visualizing custom off-road vehicles |
