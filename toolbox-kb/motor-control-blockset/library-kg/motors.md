---
type: Simulink Block Category
title: Motors
description: "Electric machine models for BLDC, induction, and PMSM motors used as plants in motor-control simulations (10 blocks)"
tags: [toolbox-kb, motor-control-blockset, motor, PMSM, BLDC, induction, machine, plant]
status: stable
sources:
  - resource: matlab:autolibbldc
source: toolbox_kb
managed_by: satk
library: Motor Control Blockset
kb_folder: motor-control-blockset
category: motors
block_count: 10
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:10Z" }
---

# Motors

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| BLDC | autolibbldc/BLDC | R2023a+ | Trapezoidal back-EMF permanent-magnet motor model — use as the plant in six-step commutated BLDC drive simulations |
| Induction Motor | autolibim/Induction Motor | R2023a+ | Squirrel-cage induction machine model with configurable equivalent-circuit parameters — use as the plant for scalar V/F, direct torque, or vector-control simulations |
| Interior PMSM | autolibpmsminterior/Interior PMSM | R2023a+ | Interior permanent-magnet synchronous machine model with saliency (Ld ≠ Lq) — use as the plant for MTPA, field-weakening, and reluctance-torque studies |
| Surface Mount PMSM | autolibpmsmexterior/Surface Mount PMSM | R2023a+ | Surface-mount permanent-magnet synchronous machine model with symmetric d/q inductance — use as the plant for FOC studies on non-salient PMSMs |
| BLDC Configuration | mcbhdlplantlib/BLDC Configuration | R2023b+ | Configure BLDC system parameters and generate the multiplexed Config input signal for the BLDC HDL motor model |
| BLDC HDL | mcbhdlplantlib/BLDC HDL | R2023b+ | Model a three-phase BLDC motor with trapezoidal back-EMF, driven by a Config input and load torque or speed, with integrator reset |
| Induction Motor Configuration | mcbhdlplantlib/Induction Motor Configuration | R2023a+ | Configure induction motor system parameters and generate the multiplexed Config input signal for the Induction Motor HDL model |
| Induction Motor HDL | mcbhdlplantlib/Induction Motor HDL | R2023a+ | Model a three-phase induction motor driven by phase voltages, a Config input, and load torque or speed, with integrator reset |
| PMSM Configuration | mcbhdlplantlib/PMSM Configuration | R2023a+ | Configure PMSM system parameters and generate the multiplexed Config input signal for the PMSM HDL motor model |
| PMSM HDL | mcbhdlplantlib/PMSM HDL | R2023a+ | Model a three-phase PMSM with sinusoidal back-EMF, driven by a Config input and load torque or speed, with integrator reset |
