---
type: Simulink Block Category
title: Peripherals
description: "Peripheral device interface models for ADC, audio, video, PWM, and digital I/O (15 blocks)"
tags: [toolbox-kb, soc-blockset, ADC, audio, video, PWM, peripheral, capture]
status: stable
sources:
  - resource: matlab:peripheralslib
source: toolbox_kb
managed_by: satk
library: SoC Blockset
kb_folder: soc-blockset
category: peripherals
block_count: 15
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:12Z" }
---

# Peripherals

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| ADC Interface | peripheralslib/ADC Interface | R2023a+ | Model an analog-to-digital converter peripheral on the SoC development board |
| Audio Capture Interface | peripheralslib/Audio Capture Interface | R2023a+ | Model an audio input peripheral for capturing audio samples on the SoC |
| Audio Playback Interface | peripheralslib/Audio Playback Interface | R2023a+ | Model an audio output peripheral for playing audio samples on the SoC |
| Digital IO Interface | peripheralslib/Digital IO Interface | R2023a+ | Model digital I/O peripheral pins on the SoC development board |
| PWM Interface | peripheralslib/PWM Interface | R2023a+ | Model a PWM output peripheral on the SoC for motor or LED control |
| Video Capture Interface | peripheralslib/Video Capture Interface | R2023a+ | Model a camera or video input peripheral on the SoC development board |
| Video Display Interface | peripheralslib/Video Display Interface | R2023a+ | Model a video output peripheral for driving a display from the SoC |
| ADC To Vector | xilinxrfsoclib/ADC To Vector | R2026b+ | Convert concatenated 16-bit ADC input samples into a vector output sized by the samples per clock setting |
| Aurora 64B66B | socauroralib/Aurora 64B66B | R2026b+ | Provide high-speed serial communication over the Xilinx Aurora interface with streaming data input and output and transceiver loopback control |
| HDMI Rx | xilinxsocvisionlib/HDMI Rx | R2026b+ | Simulate the HDMI Rx interface, converting a video stream to 16-bit YCbCr 4:2:2 pixels with a pixelcontrol bus for SoC Builder workflows |
| HDMI Tx | xilinxsocvisionlib/HDMI Tx | R2026b+ | Simulate the HDMI Tx interface, converting 16-bit YCbCr 4:2:2 pixels and a pixelcontrol bus to video frames for SoC Builder workflows |
| RF Data Converter | xilinxrfsoclib/RF Data Converter | R2026b+ | Provide RF data path interfaces between hardware logic and up to 16 ADC and 16 DAC channels with packed 16-bit samples |
| RFDC Bus Creator | xilinxrfsoclib/RFDC Bus Creator | R2026b+ | Combine control signals into an RF Data Converter real-time interface compatible bus, including ADC threshold controls for RFSoC devices |
| RFDC Bus Selector | xilinxrfsoclib/RFDC Bus Selector | R2026b+ | Separate an RF Data Converter real-time interface compatible bus into individual threshold control signals for RFSoC devices |
| Vector To DAC | xilinxrfsoclib/Vector To DAC | R2026b+ | Convert vector inputs into concatenated 16-bit DAC output samples, ordering the first sample as LSB and the last as MSB |
