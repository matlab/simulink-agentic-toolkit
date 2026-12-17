---
type: Simulink Block Category
title: Linearization utilities
description: Blocks for linearization and steady-state detection (4 blocks)
tags: [toolbox-kb, simulink-extras, linearization, derivative, transport, steady, fmu]
status: stable
sources:
  - resource: matlab:simulink_extras
source: toolbox_kb
managed_by: satk
library: Simulink Extras
kb_folder: simulink-extras
category: linearization-utilities
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:07Z" }
---

# Linearization utilities

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Switched derivative for linearization | simulink_extras/Linearization/Switched derivative for linearization | R2023a+ | Derivative block that switches behavior for linearization — use when standard derivative blocks cause issues during model linearization |
| FMU | simulink_extras/FMU Import/FMU | R2023a+ | Import a Functional Mock-up Unit into Simulink — use for co-simulating models from other tools via the FMI standard |
| Switched transport delay for linearization | simulink_extras/Linearization/Switched transport delay for linearization | R2023a+ | Transport delay that switches for linearization — use when standard transport delay causes issues during trim or linearization |
| Steady State Detection | simulink_extras/Steady State/Steady State Detection | R2026b+ | Detect when a system reaches steady state during simulation — use for triggering measurements or stopping once signals settle |
