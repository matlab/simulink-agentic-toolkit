---
type: Simulink Block Category
title: Synchronization
description: "Carrier, symbol, and frame synchronization (6 blocks)"
tags: [toolbox-kb, communications-toolbox, synchronization, carrier synchronizer, symbol synchronizer, preamble]
status: draft
sources:
  - resource: matlab:commrfcorlib
source: toolbox_kb
managed_by: satk
library: Communications Toolbox
kb_folder: communications-toolbox
category: synchronization
block_count: 6
generated: { by: satk-toolbox-build/1, at: "2026-12-14T12:55:36Z" }
---

# Synchronization

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Coarse Frequency Compensator | commrfcorlib/Coarse Frequency Compensator | R2023a+ | Estimate and remove a large carrier frequency offset — use as the first stage of carrier recovery. |
| Carrier Synchronizer | commsync2/Carrier Synchronizer | R2023a+ | Recover carrier phase and residual frequency offset — use to lock onto the carrier before symbol decisions. |
| Coarse Frequency Compensator | commsync2/Coarse Frequency Compensator | R2023a+ | Estimate and remove a large carrier frequency offset — use as the first stage of carrier recovery. |
| Preamble Detector | commsync2/Preamble Detector | R2023a+ | Detect a known preamble in a received stream and report its timing — use for frame synchronization. |
| Symbol Synchronizer | commsync2/Symbol Synchronizer | R2023a+ | Recover symbol timing and produce one sample per symbol — use for timing recovery at the receiver. |
| Discrete-Time VCO | commsynccomp2/Discrete-Time VCO | R2023a+ | Generate a discrete-time output signal whose frequency changes in response to the amplitude variations of the input signal. The input signal must be a scalar. |
