---
type: Simulink Block Category
title: Cyclers
description: Simscape Battery > Cyclers (3 blocks)
tags: [toolbox-kb, battery]
status: draft
sources:
  - resource: matlab:batt_lib
source: toolbox_kb
managed_by: satk
library: Battery
kb_folder: battery
category: cyclers
block_count: 3
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:21Z" }
---

# Cyclers

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Charger | batt_lib/Cyclers/Charger | R2023a+ | This block implements an ideal charger. When the input port, t, detects a rising edge, it performs constant current charging at the value of the Constant charging current parameter until the voltage is greater than or equal to the Voltage threshold parameter. It then performs constant voltage charging at the value of the Constant charging voltage parameter until the current is less than or equal to the Current threshold parameter. |
| Cycler | batt_lib/Cyclers/Cycler | R2023a+ | This block implements an ideal galvanostat, potentiostat, or cycler. When configured as a galvanostat this block represents an ideal current source or sink that is powerful enough to maintain the specified current through it regardless of the voltage across it. The output current is the value at the physical signal port, i. When configured as a potentiostat this block represents an ideal voltage source that is powerful enough to maintain the specified voltage at its output regardless of the current passing through it. The output voltage is the value at the physical signal port, v. When configured as a Cycler, when the value at the control physical signal port, c, is zero, the cycler turns off. When the value at the control physical signal port, c, is one, this block represents a galvanostat. When the value at the control physical signal port, c, is two, this block represents a potentiostat. |
| Discharger | batt_lib/Cyclers/Discharger | R2023a+ | This block implements an ideal discharger. When the input port, t, detects a rising edge, it performs constant current discharging at the value of the Constant discharging current parameter until the voltage is less than or equal to the Voltage threshold parameter. |
