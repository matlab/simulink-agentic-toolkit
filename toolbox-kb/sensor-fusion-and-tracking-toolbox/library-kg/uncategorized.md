---
type: Simulink Block Category
title: Uncategorized
description: Blocks for Uncategorized (6 blocks)
tags: [toolbox-kb, sensor-fusion-and-tracking-toolbox]
status: stable
sources:
  - resource: matlab:mspfiltlib
source: toolbox_kb
managed_by: satk
library: Sensor Fusion and Tracking Toolbox
kb_folder: sensor-fusion-and-tracking-toolbox
category: uncategorized
block_count: 6
generated: { by: satk-toolbox-build/1, at: "2026-12-13T20:24:05Z" }
---

# Uncategorized

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| AHRS | mspfiltlib/AHRS | R2023a+ | Estimate orientation using an Attitude and Heading Reference System filter — use for fusing accelerometer, gyroscope, and magnetometer data into robust orientation estimates |
| Complementary Filter | mspfiltlib/Complementary Filter | R2023a+ | Estimate orientation using a complementary filter — use for lightweight sensor fusion of accelerometer and gyroscope with tunable trust between sensors |
| IMU Filter | mspfiltlib/IMU Filter | R2023b+ | Estimate orientation from IMU data using a Kalman-based filter — use for accurate attitude estimation from noisy accelerometer and gyroscope measurements |
| ecompass | mspfiltlib/ecompass | R2024a+ | Compute heading from accelerometer and magnetometer readings — use for determining magnetic north direction in tilt-compensated compass applications |
| IMU | mspsensorlib/IMU | R2023a+ | Simulate inertial measurement unit sensor readings — use for generating realistic accelerometer and gyroscope measurements with configurable noise models |
| INS | mspsensorlib/INS | R2023a+ | Simulate inertial navigation system and GNSS/GPS outputs by adding noise to input position, velocity, and orientation — use for testing navigation and fusion algorithms |
