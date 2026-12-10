---
type: Simulink Block Category
title: Isothermal liquid
description: "Simscape Fluids > Isothermal Liquid (Tanks & Accumulators, Utilities) (5 blocks)"
tags: [toolbox-kb, simscape-fluids]
status: draft
sources:
  - resource: matlab:SimscapeFluids_lib
source: toolbox_kb
managed_by: satk
library: Simscape Fluids
kb_folder: simscape-fluids
category: isothermal-liquid
block_count: 5
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Isothermal liquid

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Gas-Charged Accumulator (IL) | SimscapeFluids_lib/Isothermal Liquid/Tanks & Accumulators/Gas-Charged Accumulator (IL) | R2023a+ | This block models a gas-charged accumulator in an isothermal liquid network. The accumulator consists of a precharged gas chamber and a liquid chamber. The chambers are separated by a bladder, a piston, or any kind of a diaphragm. As the liquid pressure at the accumulator inlet becomes greater than the precharge pressure, liquid enters the accumulator and compresses the gas through a polytropic process. A decrease in the liquid pressure causes the gas to decompress and discharge stored liquid into the system. The separator motion is restricted by a hard stop when the liquid volume is zero and when the liquid volume is at the liquid chamber capacity. The liquid chamber capacity is the total accumulator volume minus the minimum gas volume. Inlet fluid resistance, and separator properties such as inertia and damping are not modeled. The flow rate is positive if fluid flows into the accumulator. |
| Spring-Loaded Accumulator (IL) | SimscapeFluids_lib/Isothermal Liquid/Tanks & Accumulators/Spring-Loaded Accumulator (IL) | R2023a+ | This block models a spring-charged accumulator in an isothermal liquid network. The accumulator consists of a preloaded spring and a liquid chamber. As the liquid pressure at the accumulator inlet becomes greater than the preload pressure, liquid enters the accumulator and compresses the spring. A decrease in the liquid pressure causes the spring to decompress and discharge stored liquid into the system. The separator motion is restricted by a hard stop when the liquid volume is zero and when the liquid volume is at the liquid chamber capacity. Inlet fluid resistance, and spring properties such as inertia and damping are not modeled. The spring pressure is assumed to be linear with respect to the fluid volume. The flow rate is positive if fluid flows into the accumulator. |
| Tank (G-IL) | SimscapeFluids_lib/Isothermal Liquid/Tanks & Accumulators/Tank (G-IL) | R2024a+ | This block models a storage tank with two inlets in a gas network and a selectable number of inlets in an isothermal liquid network. The liquid pressurization changes according to the pressure of the gas volume. The total tank volume is divided into two separate volumes: a liquid volume at the bottom and a gas volume on top. The liquid level must remain above the liquid inlet heights at all times. The pressure at the liquid surface is assumed to be equal to the pressure of the gas volume. The block models the hydrostatic pressure difference between the liquid surface and the liquid inlets. Ports A1 and B1 are the gas conserving ports associated with the gas inlets. Ports A2, B2, C2, D2, E2, and F2 are the isothermal liquid conserving ports associated with the liquid inlets. Port H1 is the thermal conserving ports associated with the temperature of the gas inside the tank. Physical signal outputs V and L report the liquid volume and liquid level, respectively. |
| Tank (IL) | SimscapeFluids_lib/Isothermal Liquid/Tanks & Accumulators/Tank (IL) | R2023a+ | This block models a storage tank in an isothermal liquid network with a selectable number of inlets. Pressure at the liquid surface is assumed to be quasi-steady and equal to the specified pressurization value. The block models the hydrostatic pressure difference between the liquid surface and the inlets. If the liquid level falls below the inlet height, then that inlet port becomes exposed. Further outflow at an exposed port will no longer be subtracted from the liquid volume. Connect a Partially Filled Pipe (IL) to model the continued fall in liquid level along the pipe. Ports A, B, C, D, E, and F are isothermal liquid conserving ports associated with the tank inlets. Physical signal outputs V and L report the liquid volume and liquid level, respectively. |
| Isothermal Liquid Predefined Properties (IL) | SimscapeFluids_lib/Isothermal Liquid/Utilities/Isothermal Liquid Predefined Properties (IL) | R2023a+ | This block provides isothermal liquid properties to the connected isothermal liquid network. The block offers a list of predefined liquids. Use the Isothermal liquid properties button in the Plots section to visualize isothermal liquid properties of the selected liquid as a function of pressure for the connected isothermal liquid network. |
