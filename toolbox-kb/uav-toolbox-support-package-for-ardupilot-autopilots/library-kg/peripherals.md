---
type: Simulink Block Category
title: Peripherals
description: Access ArduPilot hardware peripherals (5 blocks)
tags: [toolbox-kb, uav-toolbox-support-package-for-ardupilot-autopilots, peripheral, sensor, serial, pwm]
status: draft
sources:
  - resource: matlab:ardupilotPeripheralslib
source: toolbox_kb
managed_by: satk
library: UAV Toolbox Support Package for ArduPilot Autopilots
kb_folder: uav-toolbox-support-package-for-ardupilot-autopilots
category: peripherals
block_count: 5
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:08Z" }
---

# Peripherals

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| RC Receive | ardupilotPeripheralslib/RC Receive | R2025b+ | RC Receive block fetches raw channel data, with optional trim and deadzone adjustments from RC transmitter signals for the selected channels. |
| I2C Controller Read | ardupilotPeripheralslib/I2C Controller Read | R2026b+ | Read data from an I2C peripheral device or its register — use for reading I2C sensors on ArduPilot hardware |
| I2C Controller Write | ardupilotPeripheralslib/I2C Controller Write | R2026b+ | Write data to an I2C peripheral device or its register — use for configuring or driving I2C devices on ArduPilot hardware |
| Serial Receive | ardupilotPeripheralslib/Serial Receive | R2026b+ | Read data from the Universal Asynchronous Receiver Transmitter(UART) port. The block outputs the values received as an [Nx1] array. |
| Serial Transmit | ardupilotPeripheralslib/Serial Transmit | R2026b+ | Send serial data to the Universal Asynchronous Receiver Transmitter(UART) port. The block expects the values as an [Nx1] or [1xN] array. |
