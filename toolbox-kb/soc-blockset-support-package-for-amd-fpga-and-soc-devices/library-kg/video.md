---
type: Simulink Block Category
title: Video
description: HDMI and camera video capture/output (18 blocks)
tags: [toolbox-kb, soc-blockset-support-package-for-amd-fpga-and-soc-devices, hdmi, video capture, usb, mipi]
status: draft
sources:
  - resource: matlab:mpsoczcu102lib
source: toolbox_kb
managed_by: satk
library: SoC Blockset Support Package for AMD FPGA and SoC Devices
kb_folder: soc-blockset-support-package-for-amd-fpga-and-soc-devices
category: video
block_count: 18
generated: { by: satk-toolbox-build/1, at: "2026-12-13T20:43:46Z" }
---

# Video

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| HDMI Rx | mpsoczcu102lib/HDMI Rx | R2023a+ | Receive a video stream over HDMI on the board — use to capture external HDMI video into the design. |
| HDMI Tx | mpsoczcu102lib/HDMI Tx | R2023a+ | Transmit a video stream over HDMI from the board — use to output processed video to an HDMI display. |
| Video Capture HDMI | mpsoczcu102lib/Video Capture HDMI | R2023a+ | Capture live video from the board's HDMI input as a pixel stream — use as a hardware video source. |
| Video Capture USB | mpsoczcu102lib/Video Capture USB | R2024b+ | Capture live video from a USB camera on the board — use as a hardware video source. |
| HDMI Rx | mpsoczcu106lib/HDMI Rx | R2023a+ | Receive a video stream over HDMI on the board — use to capture external HDMI video into the design. |
| HDMI Tx | mpsoczcu106lib/HDMI Tx | R2023a+ | Transmit a video stream over HDMI from the board — use to output processed video to an HDMI display. |
| Video Capture HDMI | mpsoczcu106lib/Video Capture HDMI | R2023a+ | Capture live video from the board's HDMI input as a pixel stream — use as a hardware video source. |
| Video Capture MIPI | mpsoczcu106lib/Video Capture MIPI | R2023a+ | Capture live video from a MIPI-CSI camera on the board — use as a hardware camera source. |
| Video Capture USB | mpsoczcu106lib/Video Capture USB | R2024b+ | Capture live video from a USB camera on the board — use as a hardware video source. |
| Video Capture HDMI | zynq7000picozedlib/Video Capture HDMI | R2023a+ | Capture live video from the board's HDMI input as a pixel stream — use as a hardware video source. |
| Video Capture HDMI | zynq7000zc702lib/Video Capture HDMI | R2023a+ | Capture live video from the board's HDMI input as a pixel stream — use as a hardware video source. |
| HDMI Rx | zynq7000zc706lib/HDMI Rx | R2023a+ | Receive a video stream over HDMI on the board — use to capture external HDMI video into the design. |
| HDMI Tx | zynq7000zc706lib/HDMI Tx | R2023a+ | Transmit a video stream over HDMI from the board — use to output processed video to an HDMI display. |
| Video Capture HDMI | zynq7000zc706lib/Video Capture HDMI | R2023a+ | Capture live video from the board's HDMI input as a pixel stream — use as a hardware video source. |
| HDMI Rx | zynq7000zedboardlib/HDMI Rx | R2023a+ | Receive a video stream over HDMI on the board — use to capture external HDMI video into the design. |
| HDMI Tx | zynq7000zedboardlib/HDMI Tx | R2023a+ | Transmit a video stream over HDMI from the board — use to output processed video to an HDMI display. |
| Video Capture HDMI | zynq7000zedboardlib/Video Capture HDMI | R2023a+ | Capture live video from the board's HDMI input as a pixel stream — use as a hardware video source. |
| Video Capture Interface | peripheralslib/Video Capture Interface | R2023a+ | The block outputs a message containing video data. To access the data, connect the data output to Video Capture device driver block and place the block in your application algorithm. Set the Input parameter to 'From dialog' and set the Value parameter to specify the video data. Set the Input to 'From input port' to receive video data from the input port. Set the Input to 'From timeseries object' to input video data and time values using timeseries object created in MATLAB. |
