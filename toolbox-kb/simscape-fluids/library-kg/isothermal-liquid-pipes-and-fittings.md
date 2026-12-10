---
type: Simulink Block Category
title: Isothermal liquid pipes and fittings
description: Simscape Fluids > Isothermal Liquid > Pipes & Fittings (9 blocks)
tags: [toolbox-kb, simscape-fluids]
status: draft
sources:
  - resource: matlab:SimscapeFluids_lib
source: toolbox_kb
managed_by: satk
library: Simscape Fluids
kb_folder: simscape-fluids
category: isothermal-liquid-pipes-and-fittings
block_count: 9
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Isothermal liquid pipes and fittings

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Area Change (IL) | SimscapeFluids_lib/Isothermal Liquid/Pipes & Fittings/Area Change (IL) | R2023a+ | The block represents a sudden or a gradual area change in an isothermal liquid network. Liquid flow from port A to port B results in a sudden or gradual contraction. Liquid flow from port B to port A results in a sudden or gradual expansion. |
| Cross-Junction (IL) | SimscapeFluids_lib/Isothermal Liquid/Pipes & Fittings/Cross-Junction (IL) | R2023a+ | The block models a cross-junction that joins four connections together in an isothermal liquid network. The block can calculate losses by using either the Idel'chik correlation or specifying custom loss coefficients. The Idel'chik option supports either flow converging to port C or flow diverging from port C. For custom loss coefficients there are four possible flow configurations: diverging flow, converging flow, perpendicular flow, and colliding flow. The block accepts loss coefficients for each of the four configurations. Specify the loss coefficients as scalars or two-element vectors. The first element represents losses where the reference port of the nominal flow configuration is aligned with the main line, while the optional second element represents losses aligned with the branch line. Ports A and C always correspond to the main line, while ports B and D always correspond to the branch line. |
| Elbow (IL) | SimscapeFluids_lib/Isothermal Liquid/Pipes & Fittings/Elbow (IL) | R2023a+ | This block models an elbow in an isothermal liquid network. The block only considers the losses due to the curvature. The bend radius to diameter ratio is assumed to be small enough to neglect viscous friction losses. |
| Local Resistance (IL) | SimscapeFluids_lib/Isothermal Liquid/Pipes & Fittings/Local Resistance (IL) | R2023a+ | This block models the pressure loss due to a local flow resistance such as a bend, elbow, fitting, or a filter in an isothermal liquid network. The resistance can be either symmetrical or asymmetrical depending on the value of loss coefficients for the forward and reverse flows. Forward flow is from port A to port B. |
| Partially Filled Pipe (IL) | SimscapeFluids_lib/Isothermal Liquid/Pipes & Fittings/Partially Filled Pipe (IL) | R2023a+ | This block models a pipe in an isothermal liquid network where the liquid level may be full, empty, or in between. The pipe must not be completely horizontal and Port A is assumed to be higher than port B. When port A is submerged in liquid at the connected block, such as a Tank (IL), flow into port A is equal to flow out of port B. When port A is exposed at the connected block, then flow at port A is set to zero and flow into or out of port B will raise or lower the liquid level in the pipe, respectively. Ports A and B are the isothermal liquid conserving ports associated with the pipe inlet and outlet. Physical signal input AL indicates the relative liquid level of the connected block. When AL > 0, port A is submerged. Otherwise, port A is exposed. Physical signal output L reports the liquid level in the pipe. |
| Pipe (IL) | SimscapeFluids_lib/Isothermal Liquid/Pipes & Fittings/Pipe (IL) | R2023a+ | This block models pipe flow dynamics in an isothermal liquid network due to viscous friction losses. You can optionally include the effects of dynamic compressibility, fluid inertia, and wall compliance. To input elevation gain as a physical signal, set Elevation gain specification to Variable. The pipe may be composed of one or more segments. Each segment contains a volume of liquid. Selecting Enable dynamic compressibility causes pressure to vary dynamically based on the net mass accumulation in the segment. Selecting Enable fluid inertia causes the liquid to resist acceleration. The Initial liquid pressure parameter may each be a vector with 1, 2, or n elements, where n is the number of segments. Specify uniform initial pressure with a 1-element vector. Specify a linear variation from A to B with a 2-element vector. Specify initial pressure of each segment from A to B with an n-element vector. Ports A and B are the isothermal liquid conserving ports associated with the pipe inlet and outlet. Optional physical signal inputs EL [m] and G [m/s^2] are the elevation gain from port A to port B, and the gravitational acceleration, respectively. |
| Pipe Bend (IL) | SimscapeFluids_lib/Isothermal Liquid/Pipes & Fittings/Pipe Bend (IL) | R2023a+ | This block models a pipe bend in an isothermal liquid network. The block represents a gradual change in the curvature of a pipe and it considers the losses due to friction and due to curvature. |
| T-Junction (IL) | SimscapeFluids_lib/Isothermal Liquid/Pipes & Fittings/T-Junction (IL) | R2023a+ | The block models a T-junction consisting of a main branch and a side branch in an isothermal liquid network. Converging flow occurs if flow enters the side branch and merges with the main branch flow. Diverging flow occurs if flow splits from the main branch and exits the side branch. The path between ports A and B is the main branch. The path between ports A and C or between ports B and C is the side branch. |
| Y-Junction (IL) | SimscapeFluids_lib/Isothermal Liquid/Pipes & Fittings/Y-Junction (IL) | R2023a+ | The block models a Y-junction consisting of a main branch and a side branch in an isothermal liquid network. Converging flow occurs if flow enters the side branch and merges with the main branch flow. Diverging flow occurs if flow splits from the main branch and exits the side branch. The path between ports A and B is the main branch. The path between ports A and C or between ports B and C is the side branch. |
