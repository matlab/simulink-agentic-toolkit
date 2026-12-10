---
type: Simulink Block Category
title: Cells
description: Simscape Battery > Cells (Electrochemical) (5 blocks)
tags: [toolbox-kb, battery]
status: draft
sources:
  - resource: matlab:batt_lib
source: toolbox_kb
managed_by: satk
library: Battery
kb_folder: battery
category: cells
block_count: 5
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:21Z" }
---

# Cells

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Battery | batt_lib/Cells/Battery | R2023a+ | This block models a battery. If you set the Battery charge capacity parameter to Infinite, the block models the battery as a series internal resistance and a constant voltage source. If you set the Battery charge capacity parameter to Finite, the block models the battery as a series internal resistance plus a charge-dependent voltage source defined by: V = Vnom*SOC/(1-beta*(1-SOC)) where SOC is the state of charge and Vnom is the nominal voltage. Coefficient beta is calculated to satisfy a user-defined data point [AH1,V1]. |
| Battery (Table-Based) | batt_lib/Cells/Battery (Table-Based) | R2023a+ | This block models the electro-thermal dynamics of a battery by using electrical circuit elements with variable characteristics and a zero-dimensional lumped-mass thermal heat equation. Lookup tables or empirical relationships can be used to model cycling (fade) and calendar aging of the battery. The block tabulates the variable characteristics of the electrical circuit elements as functions of the state of charge of the battery and, optionally, temperature. |
| Battery Equivalent Circuit | batt_lib/Cells/Battery Equivalent Circuit | R2023b+ | This block models the electro-thermal dynamics of a battery by using electrical circuit elements with variable characteristics and a zero-dimensional lumped-mass thermal heat equation. This block models the faulted dynamics of a battery in shorted, open-circuit, and thermal runaway states. To model cycling (fade) and calendar aging of the battery, you can use lookup tables or empirical relationships. The block tabulates the variable characteristics of the electrical circuit elements as functions of the state of charge of the battery and, optionally, temperature. |
| Battery Single Particle | batt_lib/Cells/Electrochemical/Battery Single Particle | R2024a+ | This block models the battery using the single-particle approach. The block considers the open-circuit potential and the overpotentials from the mass transport and reaction kinetics. The block determines the mass transport overpotential for the electrode by modeling the concentration of the active material within a representative spherical particle. Similarly, the block obtains the mass transport overpotential for the electrolyte by modeling the concentration of the active material in the electrolyte across the cell's cross section. To account for the overpotential from the reaction kinetics, the block analytically solves the Butler-Volmer equation. Thermally, a lumped thermal mass represents the battery and ohmic losses are taken into account. |
| Supercapacitor Equivalent Circuit | batt_lib/Cells/Supercapacitor Equivalent Circuit | R2026b+ | This block models the electrical and thermal dynamics of a supercapacitor cell using an equivalent electrical circuit and a thermal energy balance model. |
