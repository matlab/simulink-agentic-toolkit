---
type: Simulink Block Category
title: Soc system simulation processor task execution
description: Blocks for Soc system simulation processor task execution (5 blocks)
tags: [toolbox-kb, soc-blockset-support-package-for-amd-fpga-and-soc-devices]
status: draft
sources:
  - resource: matlab:proctasklib
source: toolbox_kb
managed_by: satk
library: SoC Blockset Support Package for AMD FPGA and SoC Devices
kb_folder: soc-blockset-support-package-for-amd-fpga-and-soc-devices
category: soc-system-simulation-processor-task-execution
block_count: 5
generated: { by: satk-toolbox-build/1, at: "2026-12-13T20:43:46Z" }
---

# Soc system simulation processor task execution

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Hardware Interrupt | proctasklib/Hardware Interrupt | R2024b+ | Trigger the downstream function-call subsystem from an interrupt service routine. The block output triggers the downstream connected function-call subsystems when the selected interrupt occurs. Use the 'Task priority' parameter to set the priority of the downstream function-call subsystem. Use the 'Processor core' parameter to set the core on which to run the task. |
| Proxy Task | proctasklib/Proxy Task | R2023a+ | Represents the effects of a task in your application. This block can be used to model the impact of a task on your application without explicitly implementing such a task. The block should be matched to a task in the Task Manager. The code generated for the Proxy Task is included in the code that is generated from your model. Set the period to match the period of the corresponding task in the Task Manager. |
| Task Manager | proctasklib/Task Manager | R2023a+ | Schedule and manage multiple processor tasks with priorities and timing |
| Task Trigger | proctasklib/Task Trigger | R2023b+ | Triggers execution of a task in your application. The task is represented in the Task Manager block. Connect the block output to the event port of the respective task in the Task Manager block. |
| Task Trigger Merge | proctasklib/Task Trigger Merge | R2023b+ | Create a task trigger for each set of task triggers arriving at the block input ports from the Task Trigger blocks. Select the number of task triggers to merge together. Connect the input ports to the Task Trigger block outputs and the output to a Task Manager task event port. |
