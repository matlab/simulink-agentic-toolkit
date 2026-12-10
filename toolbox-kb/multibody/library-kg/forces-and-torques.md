---
type: Simulink Block Category
title: Forces and torques
description: Simscape Multibody > Forces and Torques (9 blocks)
tags: [toolbox-kb, multibody]
status: draft
sources:
  - resource: matlab:sm_lib
source: toolbox_kb
managed_by: satk
library: Multibody
kb_folder: multibody
category: forces-and-torques
block_count: 9
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Forces and torques

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Custom Tire Force and Torque | sm_lib/Forces and Torques/Custom Tire Force and Torque | R2024a+ | Applies an external force and torque at the contact frame based on physical signal inputs. The block follows the ISO sign convention for a passenger car tire which is assumed a disk that lies in the xy-plane of the follower frame. Port B is a geometry port that represents the surface on which the tire makes contact. Port F is a frame port that represents the tire. |
| External Force and Torque | sm_lib/Forces and Torques/External Force and Torque | R2023a+ | Applies an external force and torque at the attached frame. The force and torque are specified by the physical signal inputs. |
| Gravitational Field | sm_lib/Forces and Torques/Gravitational Field | R2023a+ | Creates a gravitational field centered about the attached frame. The field is equivalent to that of a point mass placed at the origin of the attached frame (inverse square law). Every rigid component (with mass) that is part of the same mechanism, except the one to which this block is attached, experiences a force at its center of mass due to the gravitational field. Port B is a frame port and the gravitational field is centered at the origin of the frame to which this port is connected. |
| Internal Force | sm_lib/Forces and Torques/Internal Force | R2023a+ | Applies an internal force between the attached frames. The force is specified by the physical signal input and acts in equal magnitude and opposite directions at the two frames. The direction of the force is along the line connecting the origins of the base and follower frames. Ports B and F represent the base and follower frames, respectively. The physical signal input port fm can be used to input the time varying force magnitude. |
| Inverse Square Law Force | sm_lib/Forces and Torques/Inverse Square Law Force | R2023a+ | Applies a force that is proportional to the inverse square of the distance between the two frames that the block is connected to and acts along the line connecting the two frame origins. The forces are equal and opposite on the attached frames. The force is attractive between the frames if the force constant is negative and repulsive if the force constant is positive. In the expandable nodes under Properties, enter the force constant. If you choose to measure the force, the block displays the corresponding output physical signal port. Ports B and F are frame ports that represent the base and follower frames, respectively. |
| Magic Formula Tire Force and Torque | sm_lib/Forces and Torques/Magic Formula Tire Force and Torque | R2023a+ | Applies a force and torque to the follower frame in accordance with the Magic Formula equations. The block follows the ISO sign convention for a passenger car tire which is assumed a disk that lies in the xy-plane of the follower frame. Port B is a geometry port that represents the surface on which the tire makes contact. Port F is a frame port that represents the tire. |
| Planar Contact Force | sm_lib/Forces and Torques/Planar Contact Force | R2023b+ | Applies normal and frictional planar contact forces between the two geometries to which the block is connected. The applied forces are equal and opposite and lie along a common line of action. In the expandable nodes under Properties, enter the force parameters. If you choose to sense quantities related to the contact forces or provide custom input forces, the block displays the corresponding physical signal ports. Ports B and F are geometry ports that represent the base and follower geometries, respectively. |
| Spatial Contact Force | sm_lib/Forces and Torques/Spatial Contact Force | R2023a+ | Applies normal and frictional contact forces between the two geometries to which the block is connected. The applied forces are equal and opposite and lie along a common line of action. In the expandable nodes under Properties, enter the force parameters. If you choose to sense quantities related to the contact forces or provide custom input forces, the block displays the corresponding physical signal ports. Ports B and F are geometry ports that represent the base and follower geometries, respectively. |
| Spring and Damper Force | sm_lib/Forces and Torques/Spring and Damper Force | R2023a+ | Applies a linear damped spring force between the two frames that the block is connected to and acts along the line connecting the two frame origins. The forces are equal and opposite on the attached frames. The spring force is attractive between the frames if the spring distance is greater than the spring's natural length. In the expandable nodes under Properties, enter the force parameters. If you choose to measure the force, the block displays the corresponding output physical signal port. Ports B and F are frame ports that represent the base and follower frames, respectively. |
