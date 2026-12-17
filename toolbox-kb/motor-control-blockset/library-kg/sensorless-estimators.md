---
type: Simulink Block Category
title: Sensorless estimators
description: Rotor position and speed observers that eliminate the need for a physical position sensor (4 blocks)
tags: [toolbox-kb, motor-control-blockset, sensorless, observer, flux, sliding mode, EMF, high frequency]
status: stable
sources:
  - resource: matlab:mcbsensorlessestimatorlib
source: toolbox_kb
managed_by: satk
library: Motor Control Blockset
kb_folder: motor-control-blockset
category: sensorless-estimators
block_count: 4
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:04Z" }
---

# Sensorless estimators

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Extended EMF Observer | mcbsensorlessestimatorlib/Extended EMF Observer | R2023a+ | Estimate rotor position of a salient PMSM from extended back-EMF at medium-to-high speed — use for sensorless FOC of interior PMSMs above the low-speed region |
| Flux Observer | mcbpositiondecoderlib/Flux Observer | R2023a+ | Estimate stator flux and rotor angle by integrating the voltage equation with drift compensation — use as the position observer for medium- to high-speed sensorless FOC |
| Pulsating High Freq Observer | mcbsensorlessestimatorlib/Pulsating High Freq Observer | R2023a+ | Inject a high-frequency voltage signal on the d-axis and demodulate the resulting current ripple to extract rotor position — use for sensorless PMSM control at zero and low speed where back-EMF is too small |
| Sliding Mode Observer | mcbsensorlessestimatorlib/Sliding Mode Observer | R2023a+ | Estimate back-EMF and rotor angle using a sliding-mode current observer — use for robust sensorless PMSM position estimation in the presence of parameter variation |
