---
type: Simulink Block Category
title: Simscape utilities
description: Simscape > Utilities (11 blocks)
tags: [toolbox-kb, utilities]
status: draft
sources:
  - resource: matlab:nesl_utility
source: toolbox_kb
managed_by: satk
library: Utilities
kb_folder: utilities
category: simscape-utilities
block_count: 11
generated: { by: satk-toolbox-build/1, at: "2026-12-03T16:29:38Z" }
---

# Simscape utilities

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Array Connection | nesl_utility/Array Connection | R2025a+ | This block acts as a mux/demux block for Simscape domains. It concatenates different arrays of nodes into a single array of nodes. |
| Connection Label | nesl_utility/Connection Label | R2023a+ | This block is used to make virtual connections between two Simscape blocks without using physical lines. This removes clutter in the Simscape block diagram. |
| Connection Port | nesl_utility/Connection Port | R2023a+ | Physical Modeling Connection Port block for subsystems |
| Probe | nesl_utility/Probe | R2023a+ | Extracts variables from Simscape blocks and provides them as Simulink signals. |
| PS-Simulink Converter | nesl_utility/PS-Simulink Converter | R2023a+ | Converts the input Physical Signal to a Simulink output signal. Format of Simulink output signal matches the format of Physical Signal. 'Vector format' provides an option for outputting vector Physical Signals as Simulink 1-D arrays. The unit expression in 'Output signal unit' parameter must match or be commensurate with the unit of the Physical Signal and determines the conversion from the Physical Signal to the Simulink output signal. 'Apply affine conversion' check box is only relevant for units with offset (such as temperature units). |
| Simscape Bus | nesl_utility/Simscape Bus | R2023a+ | This block bundles connections into a Simscape Bus line. You can also use it to access one or more connections from an existing Simscape Bus line. Use automatic port creation to add new connections to the block. |
| Simscape Component | nesl_utility/Simscape Component | R2023a+ | Instantiate a custom Simscape (.ssc) component in the model — use to bring a language-authored physical component into a diagram. |
| Simulink-PS Converter | nesl_utility/Simulink-PS Converter | R2023a+ | Converts the Simulink input signal to a Physical Signal. The unit expression in 'Input signal unit' parameter is associated with the Simulink input signal and determines the unit assigned to the Physical Signal. 'Apply affine conversion' check box is only relevant for units with offset (such as temperature units). If the selected solver requires input derivatives, you can either provide them explicitly through additional signal ports, or turn on input filtering to calculate time derivatives. The first-order filter provides one derivative, while the second-order filter provides the first and second derivatives. For piecewise-constant signals, you can also explicitly set the input derivatives to zero. |
| Solver Configuration | nesl_utility/Solver Configuration | R2023a+ | Defines solver settings to use for simulation. |
| Spectrum Analyzer | nesl_utility/Spectrum Analyzer | R2023a+ | Display frequency-domain signals and the frequency spectrum of time-domain signals |
| Variant Connector | nesl_utility/Variant Connector | R2023a+ | Remove or disconnect components from physical network. |
