---
type: Simulink Block Category
title: Controllers
description: "Closed-loop current, speed, and voltage controllers plus autotuning and gain-selection helpers (15 blocks)"
tags: [toolbox-kb, motor-control-blockset, PI, FOC, controller, autotuner, gain, I-F, V/F]
status: stable
sources:
  - resource: matlab:mcblib
source: toolbox_kb
managed_by: satk
library: Motor Control Blockset
kb_folder: motor-control-blockset
category: controllers
block_count: 15
generated: { by: satk-toolbox-build/1, at: "2026-12-14T12:55:48Z" }
---

# Controllers

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Derating Function | mcblib/Controls/Controllers/Derating Function | R2023a+ | Reduce a torque or current command based on temperature, DC bus voltage, or other limits — use to keep the drive within safe operating limits without abrupt shutoff |
| FOC Default Controller Gains | mcbcontrollergainlib/FOC Default Controller Gains | R2023b+ | Compute default PI gains for current, speed, and flux loops from motor parameters and bandwidth targets — use as a starting point before autotuning or hand tuning |
| Field Oriented Control Autotuner | focautotunershared/Field Oriented Control Autotuner | R2023a+ | Run a closed-loop system-identification and gain-tuning routine on a live FOC drive — use to derive current, speed, and field-weakening PI gains automatically on target hardware |
| Field-Oriented Current Controller | mcbfoclib/Field-Oriented Current Controller | R2023b+ | Regulate d and q axis currents to their references with decoupled PI loops and voltage limiting — use as the inner current loop of any FOC-based motor drive |
| I-F Controller | mcbpmsmiflib/I-F Controller | R2024a+ | Drive a PMSM in open-loop current mode with a rotating angle ramp — use during sensorless startup before the position observer converges |
| PI Controller | mcblib/Controls/Controllers/PI Controller | R2023a+ | Discrete PI controller with anti-windup and output saturation tailored for motor-control loops — use to build custom current, speed, position, or flux regulators |
| Sensorless Six-Step Commutation | mcbsensorlesssixsteplib/Sensorless Six-Step Commutation | R2025a+ | Perform BLDC six-step commutation using back-EMF zero-crossing detection instead of Hall sensors — use for low-cost BLDC drives without position feedback |
| VbyF Controller | mcbpmsmvflib/VbyF Controller | R2023b+ | Produce a stator voltage reference proportional to frequency for scalar V/F control of induction motors — use when full-vector control is unnecessary, e.g. fans and pumps |
| PI Controller | mcblib/Control/Induction Machine/Controllers/PI Controller | R2026b+ | Discrete PI controller with anti-windup and output saturation tailored for motor-control loops — use to build custom current, speed, position, or flux regulators |
| PFC Current Controller | pccpfclib/PFC Current Controller | R2026b+ | Regulate inductor current in a power factor correction boost converter using discrete-time PI control with saturation, anti-windup, and external reset |
| PFC Voltage Controller | pccpfclib/PFC Voltage Controller  | R2026b+ | Regulate DC bus voltage in a power factor correction boost converter using discrete-time PI control with saturation, anti-windup, and external reset |
| PR Controller | mcbpccprcontrollerlib/PR Controller | R2026b+ | Track sinusoidal AC signals at a specified resonant frequency using an ideal or damped proportional-resonant controller |
| Resonant Converter Gains | pccresonantconvlib/Resonant Converter Gains | R2026b+ | Compute voltage controller gains for an LLC resonant converter using direct frequency control, output as a bus for the Resonant Voltage Controller |
| Resonant Voltage Controller | pccresonantconvlib/Resonant Voltage Controller  | R2026b+ | Regulate resonant converter output voltage with a PI or higher-order compensator producing frequency or time-shift control output |
| Soft Charge Control | pccsoftcharge/Soft Charge Control | R2026b+ | Generate thyristor gate pulses that ramp turn-on time to soft-charge the DC bus capacitor in a totem-pole PFC |
