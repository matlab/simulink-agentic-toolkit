---
type: Simulink Block Category
title: Brakes and detents
description: "Simscape Driveline > Brakes & Detents (Rotational, Translational) (7 blocks)"
tags: [toolbox-kb, driveline]
status: draft
sources:
  - resource: matlab:sdl_lib
source: toolbox_kb
managed_by: satk
library: Driveline
kb_folder: driveline
category: brakes-and-detents
block_count: 7
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Brakes and detents

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Band Brake | sdl_lib/Brakes & Detents/Rotational/Band Brake | R2023a+ | Represents a brake arranged as a band wrapped around a drum and tightened with an external force. This force causes the band to exert friction torque on the shaft. Connection S is a conserving rotational terminal associated with the shaft. Connection F is a physical signal port representing the belt tensioning force. Positive force creates friction torque that resists shaft rotation. Optionally include thermal effects and expose thermal conserving port H by setting Thermal port to Model. |
| Disc Brake | sdl_lib/Brakes & Detents/Rotational/Disc Brake | R2023a+ | Represents a brake arranged as a cylinder applying pressure to one or more pads that can contact the shaft rotor. Pressure from the cylinder causes the pads to exert friction torque on the shaft. The component models a dry brake if the Viscous friction coefficient is set to zero and a wet brake if it is set to a positive value. Connection S is a conserving rotational terminal associated with the shaft. Connection P [bar] is a physical signal port representing the cylinder pressure. Positive pressure creates friction torque that resists shaft rotation. Optionally include thermal effects and expose thermal conserving port H by setting Thermal port to Model. |
| Double-Shoe Brake | sdl_lib/Brakes & Detents/Rotational/Double-Shoe Brake | R2023a+ | Represents a brake arranged as two pivoted rigid shoes symmetrically installed inside or outside a drum and operated by one actuator. The actuator force causes the shoes to exert a friction torque on a shaft connected to the drum. Connection S is a conserving rotational terminal associated with the drum shaft. Connection F is a physical signal port representing the force input to the actuator. Positive force creates friction torque that resists shaft rotation. Optionally include thermal effects and expose thermal conserving port H by setting Thermal port to Model. |
| Loaded-Contact Rotational Friction | sdl_lib/Brakes & Detents/Rotational/Loaded-Contact Rotational Friction | R2023a+ | Represents a model of a loaded-contact rotational friction that transmits torque between two rotating surfaces. The friction is applied when the normal force presented at the physical signal port N exceeds the Threshold force. For the surfaces to lock, the relative follower-base speed must be less than the Velocity tolerance, and the transmitted torque must be less than the static friction limit. The surfaces remain locked unless the torque transmitted exceeds the static friction limit. Connections B (base) and F (follower) are mechanical rotational conserving ports. Optionally include thermal effects and expose thermal conserving port H by setting Friction model to a temperature-dependent setting. |
| Rotational Detent | sdl_lib/Brakes & Detents/Rotational/Rotational Detent | R2023a+ | Represents a mechanical rotational detent that resists relative motion between rod (R) and case (C) until the applied torque reaches its preset value. An applied torque greater than the preset value allows relative rotation between bodies. Multiple detents per revolution are supported. Viscous and kinetic friction are included and can both be set to zero. Connections R and C are mechanical rotational conserving ports. |
| Loaded-Contact Translational Friction | sdl_lib/Brakes & Detents/Translational/Loaded-Contact Translational Friction | R2023a+ | Represents a model of a loaded-contact translational friction that transmits force between two surfaces. The friction is applied when the normal force presented at the physical signal port N exceeds the Threshold force. For the surfaces to lock, the relative follower-base speed must be less than the Velocity tolerance, and the transmitted force must be less than the static friction limit. The surfaces remain locked unless the force transmitted exceeds the static friction limit. Connections B (base) and F (follower) are mechanical translational conserving ports. Optionally include thermal effects and expose thermal conserving port H by setting Friction model to a temperature-dependent setting. |
| Translational Detent | sdl_lib/Brakes & Detents/Translational/Translational Detent | R2023a+ | Represents a double-sided mechanical translational spring-loaded detent that resists relative motion between rod (R) and case (C) until applied force reaches its preset value. An applied force greater than the preset value pushes the detent member into its hole, allowing relative motion between bodies. Viscous and kinetic friction are included. Both of these can be set to zero. Connections R and C are mechanical translational conserving ports. |
