---
type: Simulink Block Category
title: Belts and cables
description: Simscape Multibody > Belts and Cables (4 blocks)
tags: [toolbox-kb, multibody]
status: draft
sources:
  - resource: matlab:sm_lib
source: toolbox_kb
managed_by: satk
library: Multibody
kb_folder: multibody
category: belts-and-cables
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Belts and cables

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Belt-Cable End | sm_lib/Belts and Cables/Belt-Cable End | R2023a+ | Represents the end point of a belt-cable. The reference frame is the end point of the belt-cable. The relative orientation of the reference frame is unrestricted. A belt-cable circuit can have a maximum of two Belt-Cable End blocks. Port R is a frame port identified with the reference frame. Port E is a belt-cable port to connect the belt-cable end to the belt-cable circuit. |
| Belt-Cable Properties | sm_lib/Belts and Cables/Belt-Cable Properties | R2023a+ | Set belt-cable properties and parameters that apply to the entire belt-cable circuit to which the block is connected. Each belt-cable circuit must have exactly one Belt-Cable Properties blocks connected. In the expandable nodes under Properties, specify the graphic properties of the belt-cable. Port P is a belt-cable port that you connect to the target belt-cable circuit by a connection line at any belt-cable node of the circuit. |
| Belt-Cable Spool | sm_lib/Belts and Cables/Belt-Cable Spool | R2023a+ | Represents a spool of belt-cable with infinite capacity to spool and unspool. The spool rotates about the reference frame z-axis. The belt-cable must enter the spool in the xy-plane of the spool. During simulation, this alignment must be maintained by the rest of the mechanism. The belt-cable wraps from port A to infinity in the standard counter-clockwise direction. A belt-cable circuit can have a maximum of two Belt-Cable Spool blocks connected. Port R is a frame port identified with the reference frame of the spool. Port A is a belt-cable port to connect the belt-cable spool to the belt-cable circuit. |
| Pulley | sm_lib/Belts and Cables/Pulley | R2023a+ | Represents a pulley of a belt-cable circuit. The pulley rotates about the reference frame z-axis. The belt-cable must enter and leave the pulley in the xy-plane of the pulley. During simulation, this alignment must be maintained by the rest of the mechanism. The belt-cable wraps from port A to port B in the standard counter-clockwise direction. Port R is a frame port identified with the reference frame of the pulley. Ports A and B are belt-cable ports to connect the pulley to the belt-cable circuit. |
