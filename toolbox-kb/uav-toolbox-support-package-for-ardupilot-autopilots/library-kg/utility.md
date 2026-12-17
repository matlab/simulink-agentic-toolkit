---
type: Simulink Block Category
title: Utility
description: Timing and helper blocks (4 blocks)
tags: [toolbox-kb, uav-toolbox-support-package-for-ardupilot-autopilots, utility, timestamp, time]
status: draft
sources:
  - resource: matlab:ardupilotUtilslib
source: toolbox_kb
managed_by: satk
library: UAV Toolbox Support Package for ArduPilot Autopilots
kb_folder: uav-toolbox-support-package-for-ardupilot-autopilots
category: utility
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:08Z" }
---

# Utility

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Timestamp | ardupilotUtilslib/Timestamp | R2025a+ | Read the current ArduPilot system timestamp — use to time-stamp data or compute time deltas in deployed control code. |
| DataFlash Log | ardupilotUtilslib/DataFlash Log | R2026b+ | The DataFlash Log block logs the input signals to ArduPilot DataFlash log (.bin) format on the SD card. Specify the name of the log message below. Use signal selection to Add or remove the input signals. |
| Read Parameter | ardupilotUtilslib/Read Parameter | R2026b+ | Read the value of a named ArduPilot parameter, with a status output — use to make controller gains or settings tunable through ArduPilot parameters |
| Write Parameter | ardupilotUtilslib/Write Parameter | R2026b+ | Write a value to a named ArduPilot parameter, with an optional status output — use to update ArduPilot settings from a Simulink controller |
