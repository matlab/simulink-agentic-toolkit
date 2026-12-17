---
type: Simulink Block Category
title: Serdes utilities
description: "SerDes system setup blocks for stimulus, channel, and IBIS-AMI model generation (4 blocks)"
tags: [toolbox-kb, serdes-toolbox, stimulus, channel, ibis-ami, ami, prbs, clock_times]
status: stable
sources:
  - resource: matlab:serdesUtilities
source: toolbox_kb
managed_by: satk
library: SerDes Toolbox
kb_folder: serdes-toolbox
category: serdes-utilities
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-14T12:55:49Z" }
---

# Serdes utilities

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| AMI | serdesUtilities/AMI | R2023b+ | Co-design a SerDes architecture with other vendor designs in a SerDes Toolbox model. |
| Analog Channel | serdesUtilities/Analog Channel | R2023a+ | Construct a channel loss model from a channel loss metric or an impulse response in a SerDes Toolbox model. |
| IBIS-AMI clock_times | serdesUtilities/IBIS-AMI clock_times | R2023a+ | Output recovered SerDes clock time values from the AMI_GetWave function of a generated IBIS-AMI model. |
| Stimulus | serdesUtilities/Stimulus | R2023a+ | Set the PRBS pattern and number of symbols to simulate in a SerDes Toolbox model. |
