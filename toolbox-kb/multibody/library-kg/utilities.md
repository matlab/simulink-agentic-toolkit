---
type: Simulink Block Category
title: Utilities
description: Simscape Multibody > Utilities (1 blocks)
tags: [toolbox-kb, multibody]
status: draft
sources:
  - resource: matlab:sm_lib
source: toolbox_kb
managed_by: satk
library: Multibody
kb_folder: multibody
category: utilities
block_count: 1
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Utilities

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Mechanism Configuration | sm_lib/Utilities/Mechanism Configuration | R2023a+ | Sets mechanical and simulation parameters that apply to an entire machine, the target machine to which the block is connected. In the Properties section below, you can specify uniform gravity for the entire mechanism and also set the linearization delta. The linearization delta specifies the perturbation value that is used to compute numerical partial derivatives for linearization. Port C is a frame node that you connect to the target machine by a connection line at any frame node of the machine. |
