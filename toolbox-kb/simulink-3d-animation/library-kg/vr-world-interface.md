---
type: Simulink Block Category
title: Vr world interface
description: Legacy Virtual Reality (VRML) world interface blocks and coordinate/rotation utilities (16 blocks)
tags: [toolbox-kb, simulink-3d-animation, vr, vrml, virtual world, vr sink, vr source, rotation]
status: stable
sources:
  - resource: matlab:vrlib
source: toolbox_kb
managed_by: satk
library: Simulink 3D Animation
kb_folder: simulink-3d-animation
category: vr-world-interface
block_count: 16
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:11Z" }
---

# Vr world interface

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| MATLAB to VR Coordinates | vrlib/Utilities/MATLAB to VR Coordinates | R2023a+ | Convert MATLAB coordinates to VR coordinates by transforming point [x y z] into [x z -y]. |
| Normalize Vector | vrlib/Utilities/Normalize Vector | R2023a+ | Normalize an input vector to the parallel unit vector, outputting zeros when its modulus is below a specified threshold. |
| Rotation Between 2 Vectors | vrlib/Utilities/Rotation Between 2 Vectors | R2023a+ | Calculate the VRML axis-angle rotation that transforms one 3x1 input vector into a second 3x1 input vector. |
| Rotation Matrix to VR Rotation | vrlib/Utilities/Rotation Matrix to VR Rotation | R2023a+ | Convert a 3x3 rotation matrix or 9-element vector into the axis/angle rotation representation used in VR worlds. |
| Viewpoint Direction to VR Orientation | vrlib/Utilities/Viewpoint Direction to VR Orientation | R2023a+ | Convert a 3-element viewpoint direction vector into the corresponding 4-element VR viewpoint orientation rotation. |
| VR Placeholder | vrlib/VR Placeholder | R2023a+ | Generate a vector of VR Placeholder signals to mask unused or unaffected components of VRML fields. |
| VR RigidBodyTree | vrlib/VR RigidBodyTree | R2023a+ | Insert and display a Robotics System Toolbox rigidBodyTree object in a virtual world in the configuration given by the Config input. |
| VR Rotation to Rotation Matrix | vrlib/Utilities/VR Rotation to Rotation Matrix | R2023a+ | Convert the axis/angle rotation representation used in VR worlds into a 3x3 rotation matrix. |
| VR Signal Expander | vrlib/VR Signal Expander | R2023a+ | Expand an input vector into a fully qualified VRML field signal, filling unspecified positions with VR Placeholder values. |
| VR Sink | vrlib/VR Sink | R2023a+ | Write Simulink signals to selected fields of a virtual world to control the VR scene. |
| VR Source | vrlib/VR Source | R2023a+ | Read selected fields of a virtual world into Simulink as block outputs. |
| VR Text Output | vrlib/VR Text Output | R2023a+ | Format input values with an sprintf-style format string and display the result in a Text node of the virtual world. |
| VR to MATLAB Coordinates | vrlib/Utilities/VR to MATLAB Coordinates | R2023a+ | Convert VR coordinates to MATLAB coordinates by transforming point [x y z] into [x -z y]. |
| VR To Video | vrlib/VR To Video | R2023a+ | Write Simulink signals to selected virtual world fields, with the video output port enabled. |
| VR Tracer | vrlib/VR Tracer | R2023a+ | Trace the trajectory of an object in a virtual scene by placing markers or line segments at regular time steps. |
| Cross Product | vrlib/Utilities/Cross Product | R2023a+ | Compute the cross product of two 3x1 vectors — legacy (removed) virtual reality utility for vector and rotation calculations. |
