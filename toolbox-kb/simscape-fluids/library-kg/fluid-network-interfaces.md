---
type: Simulink Block Category
title: Fluid network interfaces
description: Simscape Fluids > Fluid Network Interfaces (5 blocks)
tags: [toolbox-kb, simscape-fluids]
status: draft
sources:
  - resource: matlab:SimscapeFluids_lib
source: toolbox_kb
managed_by: satk
library: Simscape Fluids
kb_folder: simscape-fluids
category: fluid-network-interfaces
block_count: 5
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Fluid network interfaces

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Interface (2P-G) | SimscapeFluids_lib/Fluid Network Interfaces/Interface (2P-G) | R2023a+ | This block represents a flow connection between a two-phase fluid network and a gas network. Pressure, temperature, and mass flow rate are equal at the interface. Fluid properties of each fluid network are not shared across the interface. |
| Interface (2P-MA) | SimscapeFluids_lib/Fluid Network Interfaces/Interface (2P-MA) | R2023a+ | This block represents a flow connection between a two-phase fluid network and a moist air network. Pressure, temperature, and mass flow rate are equal at the interface. Fluid properties of each fluid network are not shared across the interface. Moist air leaves port MA at the specified interface specific humidity, trace gas mass fraction, and mass ratio of water droplets to moist air, but enters port MA at a specific humidity, trace gas mass fraction, and mass ratio of water droplets to moist air determined by the moist air network upstream. The interface moisture and trace gas levels can optionally be set by physical signal ports. Relative humidity, specific humidity, water vapor mole fraction, or humidity ratio is set by port W. Wet-bulb temperature is set by port Tw [K]. Trace gas mass or mole fraction is set by port TG. Mass ratio of water droplets to moist air is set by port D. |
| Interface (2P-TL) | SimscapeFluids_lib/Fluid Network Interfaces/Interface (2P-TL) | R2023a+ | This block represents a flow connection between a two-phase fluid network and a thermal liquid network. Pressure, temperature, and mass flow rate are equal at the interface. Fluid properties of each fluid network are not shared across the interface. |
| Interface (G-MA) | SimscapeFluids_lib/Fluid Network Interfaces/Interface (G-MA) | R2023a+ | This block represents a flow connection between a gas network and a two-phase fluid network. Pressure, temperature, and mass flow rate are equal at the interface. Fluid properties of each fluid network are not shared across the interface. Moist air leaves port MA at the specified interface specific humidity, trace gas mass fraction, and mass ratio of water droplets to moist air, but enters port MA at a specific humidity, trace gas mass fraction, and mass ratio of water droplets to moist air determined by the moist air network upstream. The interface moisture and trace gas levels can optionally be set by physical signal ports. Relative humidity, specific humidity, water vapor mole fraction, or humidity ratio is set by port W. Wet-bulb temperature is set by port Tw [K]. Trace gas mass or mole fraction is set by port TG. Mass ratio of water droplets to moist air is set by port D. |
| Interface (TL-IL) | SimscapeFluids_lib/Fluid Network Interfaces/Interface (TL-IL) | R2023a+ | This block represents a flow connection between a thermal liquid network and an isothermal liquid network. Pressure and mass flow rates are equal at the interface. Fluid properties of each fluid network are not shared across the interface. Thermal liquid leaves port TL at the specified interface temperature but enters port TL at a temperature determined by the thermal liquid network upstream. |
