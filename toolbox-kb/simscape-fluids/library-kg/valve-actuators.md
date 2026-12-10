---
type: Simulink Block Category
title: Valve actuators
description: Simscape Fluids > Valve Actuators (2 blocks)
tags: [toolbox-kb, simscape-fluids]
status: draft
sources:
  - resource: matlab:SimscapeFluids_lib
source: toolbox_kb
managed_by: satk
library: Simscape Fluids
kb_folder: simscape-fluids
category: valve-actuators
block_count: 2
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Valve actuators

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Multiposition Valve Actuator | SimscapeFluids_lib/Valve Actuators/Multiposition Valve Actuator | R2023a+ | This block is a model of an actuator that drives a 2- or 3-position directional valve. The actuator is activated if the valve control input crosses above 50% of its nominal value, and it is deactivated if the input goes below 50% of its nominal value. When activated, the push-pin reaches its stroke after the switching-on time, and when deactivated, it fully retracts after the switching-off time. If a motion is interrupted, the switching-on or switching-off time for the next motion is reduced in proportion to the amount of the motion remaining. The motion profile does not depend on load. For the 2-position model, the actuator can be selected to move in the positive or negative direction. For the 3-position model, input A moves the actuator in a positive direction, and input B moves it in a negative direction. Switching from positive to negative actuation can only occur when the actuator is in the neutral position. Physical signal input A is used as the control input for the 2-position valve and the positive control input for the 3-position valve. Physical signal input B is used as the negative control input for the 3-position valve. Physical signal output S gives the actuator position. |
| Proportional Valve Actuator | SimscapeFluids_lib/Valve Actuators/Proportional Valve Actuator | R2023a+ | This block is a simplified model of a valve actuator. The actuator gain converts the control input into valve actuator position. The dynamics are modeled as a first order lag that also limits the actuator position to +/- valve stroke. The valve control input is set by the unitless physical signal input, I. Physical signal output, S, represents the valve actuator position in m. |
