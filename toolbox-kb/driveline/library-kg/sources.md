---
type: Simulink Block Category
title: Sources
description: Simscape Driveline > Sources (9 blocks)
tags: [toolbox-kb, driveline]
status: draft
sources:
  - resource: matlab:sdl_lib
source: toolbox_kb
managed_by: satk
library: Driveline
kb_folder: driveline
category: sources
block_count: 9
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Sources

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Battery (System-Level) | sdl_lib/Sources/Battery (System-Level) | R2023a+ | This block models a battery. If you select Infinite for the Battery charge capacity parameter, the block models the battery as a series internal resistance and a constant voltage source. If you select Finite for the Battery charge capacity parameter, the block models the battery as a series internal resistance plus a charge-dependent voltage source defined by: V = Vnom*SOC/(1-beta*(1-SOC)) where SOC is the state of charge and Vnom is the nominal voltage. Coefficient beta is calculated to satisfy a user-defined data point [AH1,V1]. |
| Force Noise Source | sdl_lib/Sources/Force Noise Source | R2023a+ | The block produces zero-mean normally (Gaussian) distributed force based on the power spectral density input and a random noise source. The seed can be regenerated for each simulation run, fixed at the time of block creation, or fixed to a user-provided value. The input port, P, is the single-sided noise power spectral density in N^2/Hz. |
| Rotational Velocity Noise Source | sdl_lib/Sources/Rotational Velocity Noise Source | R2023a+ | The block produces zero-mean normally (Gaussian) distributed rotational velocity based on the power spectral density input and a random noise source. The seed can be regenerated for each simulation run, fixed at the time of block creation, or fixed to a user-provided value. The input port, P, is the single-sided noise power spectral density in (rad/s)^2/Hz. |
| Sinusoidal Force Source | sdl_lib/Sources/Sinusoidal Force Source | R2023a+ | The block produces sinusoidal force with a constant offset. Block connections B and F are mechanical translational conserving ports. A positive force value generates force acting from B to F. |
| Sinusoidal Rotational Velocity Source | sdl_lib/Sources/Sinusoidal Rotational Velocity Source | R2023a+ | The block produces sinusoidal rotational velocity with a constant offset. Block connections B and F are mechanical rotational conserving ports. The relative velocity is determined as W = W_F - W_B, where W_B and W_F are the absolute rotational velocities of terminals B and F, respectively. |
| Sinusoidal Torque Source | sdl_lib/Sources/Sinusoidal Torque Source | R2023a+ | The block produces sinusoidal torque with a constant offset. Block connections B and F are mechanical rotational conserving ports. A positive torque value generates torque acting from B to F. |
| Sinusoidal Translational Velocity Source | sdl_lib/Sources/Sinusoidal Translational Velocity Source | R2023a+ | The block produces sinusoidal translational velocity with a constant offset. Block connections B and F are mechanical translational conserving ports. The relative velocity is determined as V = V_F - V_B, where V_B and V_F are the absolute velocities of terminals B and F, respectively. |
| Torque Noise Source | sdl_lib/Sources/Torque Noise Source | R2023a+ | The block produces zero-mean normally (Gaussian) distributed torque based on the power spectral density input and a random noise source. The seed can be regenerated for each simulation run, fixed at the time of block creation, or fixed to a user-provided value. The input port, P, is the single-sided noise power spectral density in (N*m)^2/Hz. |
| Translational Velocity Noise Source | sdl_lib/Sources/Translational Velocity Noise Source | R2023a+ | The block produces zero-mean normally (Gaussian) distributed translational velocity based on the power spectral density input and a random noise source. The seed can be regenerated for each simulation run, fixed at the time of block creation, or fixed to a user-provided value. The input port, P, is the single-sided noise power spectral density in (m/s)^2/Hz. |
