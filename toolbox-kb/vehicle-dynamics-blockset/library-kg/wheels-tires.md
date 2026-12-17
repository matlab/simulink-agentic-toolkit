---
type: Simulink Block Category
title: Wheels tires
description: "Tire and wheel models with slip, brake, and Magic Formula scaling options (6 blocks)"
tags: [toolbox-kb, vehicle-dynamics-blockset, tire, wheel, magic formula, slip, tydex]
status: stable
sources:
  - resource: matlab:vehdynlibtire
source: toolbox_kb
managed_by: satk
library: Vehicle Dynamics Blockset
kb_folder: vehicle-dynamics-blockset
category: wheels-tires
block_count: 6
generated: { by: satk-toolbox-build/1, at: "2026-12-14T12:55:52Z" }
---

# Wheels tires

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Combined Slip Wheel 2DOF | vehdynlibtire/Combined Slip Wheel 2DOF | R2023a+ | Model combined longitudinal and lateral tire behavior with Magic Formula equations, vertical and rotational DOF, and disc, drum, or mapped brakes |
| Combined Slip Wheel CPI | vehdynlibtire/Combined Slip Wheel CPI | R2023a+ | Model combined-slip Magic Formula tire behavior with vertical and rotational DOF, compliant with the CPI Tydex tire interface standard |
| Combined Slip Wheel STI | vehdynlibtire/Combined Slip Wheel STI | R2023a+ | Model combined-slip Magic Formula tire behavior with vertical and rotational DOF, compliant with the STI Tydex tire interface standard |
| Dugoff Wheel 2DOF | vehdynlibtire/Dugoff Wheel 2DOF | R2023a+ | Model a simplified Dugoff combined-slip tire with vertical and rotational DOF, needing fewer parameters than Magic Formula, with brake options |
| Fiala Wheel 2DOF | vehdynlibtire/Fiala Wheel 2DOF | R2023a+ | Model a simplified Fiala combined-slip tire with vertical and rotational DOF, needing fewer parameters than Magic Formula, with brake options |
| Scale Factors | vehdynlibtire/Scale Factors | R2026b+ | Create Magic Formula tire scale factors as constant parameters or dynamic inputs for the ScaleFctrs port of tire blocks |
