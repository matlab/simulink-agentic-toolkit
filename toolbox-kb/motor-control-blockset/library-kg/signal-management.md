---
type: Simulink Block Category
title: Signal management
description: "Signal packing, filtering, PLLs, dead-time compensation, and protocol codecs for embedded motor-control signal paths (14 blocks)"
tags: [toolbox-kb, motor-control-blockset, byte pack, IIR, PLL, dead-time, protocol, memory, filter]
status: stable
sources:
  - resource: matlab:mcblib
source: toolbox_kb
managed_by: satk
library: Motor Control Blockset
kb_folder: motor-control-blockset
category: signal-management
block_count: 14
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:10Z" }
---

# Signal management

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Byte Pack | mcblib/Signal Management/Byte Pack | R2024a+ | Pack heterogeneous scalar signals into a single byte buffer using a specified layout — use to build serial or CAN telemetry frames from Simulink signals |
| Byte Reversal | mcblib/Signal Management/Byte Reversal | R2024a+ | Reverse the byte order of a value or vector — use to convert between little-endian and big-endian representations when talking to external hardware |
| Byte Unpack | mcblib/Signal Management/Byte Unpack | R2024a+ | Unpack a byte buffer into heterogeneous scalar signals using a specified layout — use to parse incoming serial or CAN telemetry frames |
| Compute Parameter | mcblib/Signal Management/Compute Parameter | R2024a+ | Perform a one-time computation at model start based on workspace parameters and expose the result on an outport — use to derive constants (e.g., inverse Rs) that would otherwise recur every step |
| Dead-Time Compensator | mcbdeadtimecomplib/Dead-Time Compensator | R2024a+ | Compensate inverter dead-time distortion by adding a current-sign-dependent voltage offset — use to restore output-voltage linearity in FOC drives at low modulation index |
| IIR Filter | mcblib/Signal Management/IIR Filter | R2023a+ | Second-order IIR filter with fixed-point-friendly implementation — use for anti-aliasing sensor measurements, smoothing speed feedback, or shaping references in motor-control loops |
| Memory Copy | mcblib/Signal Management/Memory Copy | R2024a+ | Copy a block of data between arrays or buffers in generated code — use to move telemetry or parameter blocks efficiently without loop constructs |
| PLL with Feed Forward | mcblib/Signal Management/PLL with Feed Forward | R2023b+ | Track the phase and frequency of a sinusoidal signal or estimated back-EMF using a PLL with feed-forward speed input — use to smooth rotor angle estimates from noisy observers |
| Position Compensation | mcblib/Signal Management/Position Compensation | R2023a+ | Compensate rotor angle for the one-sample delay between current sample time and the next PWM update — use to sharpen FOC current tracking at high electrical frequencies |
| Protocol Decoder | mcblib/Signal Management/Protocol Decoder | R2024a+ | Decode framed messages according to a user-defined protocol (headers, checksum, payload) — use to parse serial or embedded communication streams inside the target model |
| Protocol Encoder | mcblib/Signal Management/Protocol Encoder | R2024a+ | Encode framed messages according to a user-defined protocol — use to construct serial or embedded communication streams from Simulink signals |
| Vector plot | mcblib/Signal Management/Vector plot | R2023a+ | Visualize two-dimensional vector quantities (e.g. alpha/beta or d/q) as an animated diagram during simulation — use to inspect FOC transforms and current-vector trajectories |
| Position Compensation | mcbpccposcomplib/Position Compensation | R2026b+ | Compensate rotor angle for the one-sample delay between current sample time and the next PWM update — use to sharpen FOC current tracking at high electrical frequencies |
| SOGI PLL | mcbsogipll/SOGI PLL | R2026a+ | Estimate phase angle (or sine and cosine) and angular frequency of a single-phase sinusoidal signal using a SOGI phase-locked loop |
