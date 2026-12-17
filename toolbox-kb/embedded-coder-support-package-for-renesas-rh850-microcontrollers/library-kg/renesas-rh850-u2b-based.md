---
type: Simulink Block Category
title: Renesas rh850 u2b based
description: Blocks for Renesas rh850 u2b based (1 blocks)
tags: [toolbox-kb, embedded-coder-support-package-for-renesas-rh850-microcontrollers]
status: draft
sources:
  - resource: matlab:rh850u2bxblockslib
source: toolbox_kb
managed_by: satk
library: Embedded Coder Support Package for Renesas RH850 Microcontrollers
kb_folder: embedded-coder-support-package-for-renesas-rh850-microcontrollers
category: renesas-rh850-u2b-based
block_count: 1
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:03Z" }
---

# Renesas rh850 u2b based

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Hardware Interrupt | rh850u2bxblockslib/Hardware Interrupt | R2026b+ | Trigger the downstream function-call subsystem from an interrupt service routine. Select the interrupt service routine with the 'Interrupt group' and the 'Interrupt name' parameters. Use the 'Simulink task priority' parameter to set the priority of the downstream function-call subsystem. Enable 'Run interrupt service routine as atomic unit' to block all other interrupts while executing the selected interrupt service routine. |
