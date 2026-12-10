---
type: Simulink Block Category
title: Fuel cell
description: Simscape Battery > Fuel Cell (2 blocks)
tags: [toolbox-kb, battery]
status: draft
sources:
  - resource: matlab:batt_lib
source: toolbox_kb
managed_by: satk
library: Battery
kb_folder: battery
category: fuel-cell
block_count: 2
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:21Z" }
---

# Fuel cell

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Fuel Cell (Table-Based) | batt_lib/Fuel Cell/Fuel Cell (Table-Based) | R2026b+ | This block models a fuel cell using a user‑supplied voltage–current (V–I) curve that maps current to single‑cell voltage. The block computes the stack voltage as the product of the number of cells and the interpolated single‑cell voltage from the V–I curve. |
| Fuel Cell Equivalent Circuit | batt_lib/Fuel Cell/Fuel Cell Equivalent Circuit | R2026b+ | This block models a polymer electrolyte membrane (PEM) fuel cell using electrical circuit elements and a dynamic membrane water content model that determines the cell's ohmic losses. |
