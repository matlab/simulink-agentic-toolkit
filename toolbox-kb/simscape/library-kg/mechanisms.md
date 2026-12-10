---
type: Simulink Block Category
title: Mechanisms
description: Simscape > Mechanisms (5 blocks)
tags: [toolbox-kb, simscape]
status: draft
sources:
  - resource: matlab:fl_lib
source: toolbox_kb
managed_by: satk
library: Simscape
kb_folder: simscape
category: mechanisms
block_count: 5
generated: { by: satk-toolbox-build/1, at: "2026-12-03T15:55:54Z" }
---

# Mechanisms

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Cam and Follower (AB-PB) | fl_lib/Mechanisms/Cam and Follower (AB-PB) | R2026a+ | This block represents a frictionless cam follower that converts between rotational and translational motion. The angled-based rotational ports Br and Fr are rigidly connected to each other and correspond to the cam axle. The position-based translational ports Bt and Ft correspond to the axle and contact point between the follower and cam. The translational port for cam follower (graphical) setting changes the icon to indicate which port corresponds to which point. Torque is the torque of the rotational system acting on the axle. Positive torque drives the cam in the positive rotational direction. Length is the separation of ports Ft and Bt along the line of transmission. Port Ft has a more positive position than port Bt for positive length. The force acts from port Bt on port Ft. |
| Gear Box (AB) | fl_lib/Mechanisms/Gear Box (AB) | R2026b+ | This block represents an ideal gear box with a fixed gear ratio. The Gear ratio parameter is the ratio of angular velocity of the shaft at port B to angular velocity of the shaft at port F. Gear ratio can be positive or negative. Connections B and F are angle-based rotational conserving ports. Port F has a more positive angle than port B for positive relative angle. |
| Lever (AB-PB) | fl_lib/Mechanisms/Lever (AB-PB) | R2026b+ | This block represents an ideal mechanical lever. Forces at the translational ports act along the translational network direction. Optionally model the lever rotational dynamics. Choose between a linearized small‑angle approximation or a full‑angle nonlinear geometry to define how rotational and translational motions are coupled. Ports T1, T2, and T3 are position-based translational ports that represent the motion of three points on the lever along the translational network direction. Any of these ports can connect to a pivot support, external force source, or load. Projected length from T1 to T3 is the orthogonal projection of the T1-T3 port separation onto the translational network. Port R is an optional angle-based rotational port that represents the entire lever body. When the lever angle is 0 deg, the lever length is perpendicular to the translational network, and the Projected length from T1 to T3 is 0 m. Use the Positive angle parameter to change whether positive lever angles correspond to positive or negative projected lever lengths. The block defines torque as the torque of the lever acting on the rotational network. |
| Slider-Crank (AB-PB) | fl_lib/Mechanisms/Slider-Crank (AB-PB) | R2026b+ | This block represents an ideal slider-crank mechanism that converts between rotational and translational motion. The angle-based rotational ports Br and Fr are rigidly connected to each other and correspond to the crank axle. The position-based translational ports Bt and Ft correspond to the axle and slider. The Translational port for slider (graphical) setting changes the icon to indicate which port corresponds to which point. Optionally enable output signal Fs, the magnitude of the side force between the slider and its guide rail. A crank axle angle of 0 deg corresponds to top dead center and 180 deg corresponds to bottom dead center. At these angles, the slider-crank does not convert force to torque. Torque acts from the rotational system on the crank axle. Positive torque drives the crank in the positive rotational direction. The force acts from port Bt on port Ft. |
| Wheel and Axle (AB-PB) | fl_lib/Mechanisms/Wheel and Axle (AB-PB) | R2026a+ | This block represents an ideal mechanism that converts between rotational and translational motion. The block can represent a rack-pinion, steering wheel, hoisting device, windlass, etc. Use the Positive rotation parameter to change whether positive wheel rotation corresponds to positive or negative axle translation. The angle-based rotational ports Br and Fr are rigidly connected to each other and represent the central axle. The position-based translational port Rt also represents the axle. Torque is torque of the rotational system acting on the axle. Positive torque drives the wheel in the positive rotational direction. Force is the force of the wheel periphery contact point acting on the axle. A positive force drives the axle in the positive direction. |
