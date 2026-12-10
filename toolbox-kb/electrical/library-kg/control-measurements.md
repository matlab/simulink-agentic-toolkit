---
type: Simulink Block Category
title: Control measurements
description: Simscape Electrical > Control > Measurements (9 blocks)
tags: [toolbox-kb, electrical]
status: draft
sources:
  - resource: matlab:ee_sl_lib
source: toolbox_kb
managed_by: satk
library: Electrical
kb_folder: electrical
category: control-measurements
block_count: 9
generated: { by: satk-toolbox-build/1, at: "2026-12-03T15:55:48Z" }
---

# Control measurements

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Phasor Measurement Unit (PMU, Three-Phase) | ee_sl_lib/Measurements/Phasor Measurement Unit (PMU, Three-Phase) | R2023a+ | This block implements a phasor measurement unit (PMU). Use it to measure the frequency, phase, and amplitude of a three-phase system at the desired sample rate. |
| Power Measurement | ee_sl_lib/Measurements/Power Measurement | R2023a+ | Single-phase real and reactive power measurement. |
| Power Measurement (Three-Phase) | ee_sl_lib/Measurements/Power Measurement (Three-Phase) | R2023a+ | Three-phase real and reactive power measurement. |
| Power Measurement (Three-Phase, Instantaneous) | ee_sl_lib/Measurements/Power Measurement (Three-Phase, Instantaneous) | R2026a+ | This block measures the three-phase real and reactive instantaneous power. |
| RMS Measurement | ee_sl_lib/Measurements/RMS Measurement | R2023a+ | This block calculates total RMS or RMS of specified harmonics. |
| Sequence Analyzer | ee_sl_lib/Measurements/Sequence Analyzer | R2023a+ | Sequence analyzer takes a three-phase signal and computes the positive-, negative-, and zero-sequence components |
| Sinusoidal Measurement (PLL) | ee_sl_lib/Measurements/Sinusoidal Measurement (PLL) | R2023a+ | This block implements a phase-locked loop (PLL) to estimate the characteristics of a sinusoid. The block outputs the frequency (Hz), angle (rad), and magnitude for a single-phase input signal or for the individual phases of a balanced or unbalanced multi-phase input signal. If the input signal is a vector, use scalar parameters or use vector parameters that are the same size as the input signal. |
| Sinusoidal Measurement (PLL, Three-Phase) | ee_sl_lib/Measurements/Sinusoidal Measurement (PLL, Three-Phase) | R2023a+ | This block implements a phase-locked loop (PLL) to estimate the characteristics of three-phase sinusoids. The block outputs the frequency (Hz), angle (rad), and magnitude for a three-phase input signal. The output angle relates to the first phase of the input. The input signal must be a vector with three elements. |
| Total Harmonic Distortion | ee_sl_lib/Measurements/Total Harmonic Distortion | R2023a+ | This block returns the total harmonic distortion of the input signal. For inherited discrete-time, set Sample time to -1. For discrete-time, set Sample time to a positive value. For continuous-time, set Sample time to zero. |
