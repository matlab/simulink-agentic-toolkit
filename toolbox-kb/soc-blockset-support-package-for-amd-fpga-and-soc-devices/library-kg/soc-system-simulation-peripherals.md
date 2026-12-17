---
type: Simulink Block Category
title: Soc system simulation peripherals
description: Blocks for Soc system simulation peripherals (6 blocks)
tags: [toolbox-kb, soc-blockset-support-package-for-amd-fpga-and-soc-devices]
status: draft
sources:
  - resource: matlab:peripheralslib
source: toolbox_kb
managed_by: satk
library: SoC Blockset Support Package for AMD FPGA and SoC Devices
kb_folder: soc-blockset-support-package-for-amd-fpga-and-soc-devices
category: soc-system-simulation-peripherals
block_count: 6
generated: { by: satk-toolbox-build/1, at: "2026-12-13T20:43:46Z" }
---

# Soc system simulation peripherals

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| ADC Interface | peripheralslib/ADC Interface | R2023a+ | Simulates the analog-to-digital conversion (ADC) The block samples the analog input based on a start event or sample time and outputs a representative digital value in counts. Also, it generate events which can be used for scheduling an algorithm. Acquisition time and Conversion time parameter values sets the delays in the conversion. |
| Audio Capture Interface | peripheralslib/Audio Capture Interface | R2023a+ | The block outputs a message containing audio data. To access the data, connect the data output to Audio Capture device driver block and place the block in your application algorithm. Set the Input parameter to 'From dialog' and set the Value parameter to specify the audio data. Set the Input to 'From input port' to receive audio data from the input port. Set the Input to 'From timeseries object' to input audio data and time values using timeseries object created in MATLAB. |
| Audio Playback Interface | peripheralslib/Audio Playback Interface | R2023a+ | The block accepts audio data from Audio Playback device driver block. The block outputs or terminates the received data. |
| Digital IO Interface | peripheralslib/Digital IO Interface | R2023a+ | Model digital I/O peripheral pins on the SoC development board |
| PWM Interface | peripheralslib/PWM Interface | R2023a+ | Simulates the pulse width modulation (PWM) The block outputs either a switching pulse width modulated waveform or pass the duty cycle value to the output. Also, it generates an "Event" which can be used for synchronizing PWM with ADC or as PWM interrupts to trigger a control algorithm. |
| Video Display Interface | peripheralslib/Video Display Interface | R2023a+ | The block accepts video data from Video Display device driver block. The block outputs or terminates the received data. |
