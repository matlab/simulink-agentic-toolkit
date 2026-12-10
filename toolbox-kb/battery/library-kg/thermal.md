---
type: Simulink Block Category
title: Thermal
description: Simscape Battery > Thermal (5 blocks)
tags: [toolbox-kb, battery]
status: draft
sources:
  - resource: matlab:batt_lib
source: toolbox_kb
managed_by: satk
library: Battery
kb_folder: battery
category: thermal
block_count: 5
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:21Z" }
---

# Thermal

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Array of Thermal Nodes Connector | batt_lib/Thermal/Array of Thermal Nodes Connector | R2024a+ | This component concatenates different arrays of thermal nodes into a single array of thermal nodes port |
| Edge Cooling | batt_lib/Thermal/Edge Cooling | R2023a+ | This block models a battery cooling plate with edge cooling. You can attach a battery (created using Simscape battery pack builder) on the two sides of the plate. You can cool any of the four edges of the cooling plate. The fluid_in and fluid_out ports are thermal fluid ports. The output ports are the plate temperature, Tp, the fluid pressure drop, dP, and the fluid temperature change, dT. |
| Parallel Channels | batt_lib/Thermal/Parallel Channels | R2023a+ | This block models a battery cooling plate with multiple channels and a pair of distributor channels for inlet and outlet flow. You can attach a battery (created using Simscape battery pack builder) on two sides of the plate. The fluid_in and fluid_out ports are thermal fluid ports. The output ports are the plate temperature, Tp, the fluid pressure drop, dP, and the fluid temperature change, dT. |
| Thermal ROM | batt_lib/Thermal/Thermal ROM | R2026b+ | This block implements a reduced-order thermal model for battery systems using a state-space representation. The model captures the thermal dynamics of a battery cell and its interaction with external cooling or heating systems. These state-space equations describe the cell thermal dynamics: E·ẋ(t) = A·x(t) + B·u(t) y(t) = C·x(t) + D·u(t) where: x(t) - Thermal state vector (reduced-order temperature states) u(t) - Input vector [cell heat generation; external heat flows] y(t) - Output vector [cell temperature; probe temperatures; external interface temperatures] E - Thermal mass matrix (thermal capacitance) A - Thermal stiffness matrix (thermal conductance) B - Heat flow input matrix (heat distribution) C - Temperature output matrix (temperature mapping) D - Direct feedthrough matrix (internally set to zero) The B matrix is constructed from one or more factors that represent different thermal dynamics: CellHeatFlowInputMatrix - Volume-specific heat generation from the battery cell InterfaceHeatFlowInputMatrix - Heat exchange at thermal boundary conditions The C matrix contains the mapping between the thermal state vector and the output vector, allowing for temperature reporting at different specific locations: CellTemperatureOutputMatrix - Volumetric average temperature of battery cell ProbeTemperatureOutputMatrix - Temperature at specified monitoring points InterfaceTemperatureOutputMatrix - Interface temperatures for thermal boundary conditions Ports: Cell - Thermal connection for cell heat generation Interface - External thermal connections for cooling/heating |
| U-shaped Channels | batt_lib/Thermal/U-shaped Channels | R2023a+ | This block models a battery cooling plate with flat channels. You can attach a battery (created using Simscape battery pack builder) on two sides of the plate. The fluid_in and fluid_out ports are thermal fluid ports. The output ports are the plate temperature, Tp, the fluid pressure drop, dP, and the fluid temperature change, dT. |
