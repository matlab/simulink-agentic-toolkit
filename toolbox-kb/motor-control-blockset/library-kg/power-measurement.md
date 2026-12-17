---
type: Simulink Block Category
title: Power measurement
description: "Electrical measurement blocks that compute RMS, active/apparent power, and harmonic distortion of sampled signals (5 blocks)"
tags: [toolbox-kb, motor-control-blockset, RMS, power, THD, harmonic, measurement, distortion factor]
status: stable
sources:
  - resource: matlab:mcbpccmeasurement
source: toolbox_kb
managed_by: satk
library: Motor Control Blockset
kb_folder: motor-control-blockset
category: power-measurement
block_count: 5
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:10Z" }
---

# Power measurement

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Selected Frequency Amplitude | mcbpccmeasurement/Selected Frequency Amplitude | R2026b+ | Measure the amplitude or power of a specified sinusoidal frequency in a signal using a moving or triggered fixed window |
| Total Power Factor | mcbpccpwrfctrlib/Total Power Factor | R2026b+ | Measure the total power factor of a single-phase system from voltage and current signals |
| Power Measurement | mcbpccpwrfctrlib/Power Measurement | R2026b+ | Compute active and apparent power of a single-phase system from measured voltage and current signals |
| RMS | mcbpccmeasurement/RMS | R2026b+ | Compute the root mean square or mean square of an input signal over a moving window or a triggered fixed window |
| Total Harmonic Distortion | mcbpccmeasurement/Total Harmonic Distortion | R2026b+ | Compute total harmonic distortion or distortion factor of a sinusoidal frequency in a signal over a moving or triggered fixed window |
