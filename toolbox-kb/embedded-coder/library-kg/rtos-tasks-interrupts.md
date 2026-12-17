---
type: Simulink Block Category
title: Rtos tasks interrupts
description: "Example RTOS task and interrupt blocks (VxWorks, DSP/BIOS) that drive function-call subsystems (4 blocks)"
tags: [toolbox-kb, embedded-coder, rtos, task, interrupt, vxworks, dsp/bios, isr]
status: stable
sources:
  - resource: matlab:vxlib1
source: toolbox_kb
managed_by: satk
library: Embedded Coder
kb_folder: embedded-coder
category: rtos-tasks-interrupts
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:09Z" }
---

# Rtos tasks interrupts

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Async Interrupt | vxlib1/Async Interrupt | R2023a+ | Generate VME-based interrupt service routines that execute downstream function-call subsystems or Task Sync blocks. |
| Task | dspbioslib/Task | R2023a+ | Spawn a separate DSP/BIOS task, enabled by a semaphore, that runs the code of the downstream function-call subsystem. |
| Task Sync | vxlib1/Task Sync | R2023a+ | Spawn a separate VxWorks task, enabled by a semaphore, that runs the code of the downstream function-call subsystem or Stateflow chart. |
| Hardware Interrupt | dspbioslib/Hardware Interrupt | R2023a+ | Create a DSP/BIOS interrupt service routine that executes the downstream function-call subsystem or Task block on hardware interrupt events |
