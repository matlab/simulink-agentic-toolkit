---
type: Simulink Block Category
title: Sensor decoders
description: "Position/speed decoders for Hall, quadrature encoder, and resolver sensors, plus watchdog and speed-measurement helpers (7 blocks)"
tags: [toolbox-kb, motor-control-blockset, hall, encoder, resolver, quadrature, position, speed, watchdog]
status: stable
sources:
  - resource: matlab:mcbpositiondecoderlib
source: toolbox_kb
managed_by: satk
library: Motor Control Blockset
kb_folder: motor-control-blockset
category: sensor-decoders
block_count: 7
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:04Z" }
---

# Sensor decoders

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Hall Speed and Position | mcbpositiondecoderlib/Hall Speed and Position | R2023a+ | Decode Hall-sensor A/B/C states into electrical angle and rotor speed — use to obtain position/speed feedback for BLDC drives and low-resolution PMSM applications |
| Hall Validity | mcbpositiondecoderlib/Hall Validity | R2023a+ | Detect illegal Hall-sensor state transitions such as all-high or all-low patterns — use to flag broken Hall sensors or wiring errors so the drive can go into a safe state |
| Mechanical to Electrical Position | mcbpositiondecoderlib/Mechanical to Electrical Position | R2023a+ | Convert mechanical shaft angle to electrical angle using the pole-pair count and apply modulo wrapping — use anywhere a mechanical sensor feeds an electrical control loop |
| Quadrature Decoder | mcbpositiondecoderlib/Quadrature Decoder | R2023a+ | Decode A/B encoder pulses into an accumulated count, direction, and index reset — use to convert incremental encoder feedback into position and speed for high-resolution servos |
| Resolver Decoder | mcbresolverdecoderlib/Resolver Decoder | R2023a+ | Demodulate resolver sine/cosine channels and excitation to recover rotor angle — use for motor-control feedback in high-vibration or high-temperature environments where encoders are unsuitable |
| Software Watchdog Timer | mcblib/Sensor Decoders/Software Watchdog Timer | R2023a+ | Software watchdog that trips if a periodic kick signal is missed — use to detect task overruns or firmware hangs and force the drive into a safe state |
| Speed Measurement | mcbpositiondecoderlib/Speed Measurement | R2023a+ | Differentiate an accumulated position with configurable filtering to produce a low-noise speed estimate — use to close speed loops from encoder or resolver feedback |
