---
type: Simulink Block Category
title: I2c interface
description: I2C bus peripherals for multi-device communication with sensors and EEPROMs (42 blocks)
tags: [toolbox-kb, stm32-microcontroller-blockset, I2C, TWI, address, sensor, bus]
status: stable
sources:
  - resource: matlab:stm32f1xxblockslib
source: toolbox_kb
managed_by: satk
library: STM32 Microcontroller Blockset
kb_folder: stm32-microcontroller-blockset
category: i2c-interface
block_count: 42
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:08Z" }
---

# I2c interface

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| I2C Controller Read | stm32f1xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32f1xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32f2xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32f2xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32f3xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32f3xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32f4xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32f4xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32f7xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32f7xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32g0xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32g0xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32g4xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32g4xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32h5xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32h5xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32h7xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32h7xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32l4xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32l4xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32l5xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32l5xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32u5xxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32u5xxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32wbxxblockslib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32wbxxblockslib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32f7lib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32f7lib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32f769ilib/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32f769ilib/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32nucleodiscoboardslib/Common/I2C Controller Read | R2026a+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32nucleodiscoboardslib/Common/I2C Controller Write | R2026a+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Master Read | stm32nucleodiscoboardslib/MBED Based Sensors/I2C Master Read | R2026a+ | Read from an I2C peripheral on an mbed-based STM32 board |
| I2C Master Write | stm32nucleodiscoboardslib/MBED Based Sensors/I2C Master Write | R2026a+ | Write to an I2C peripheral on an mbed-based STM32 board |
| I2C Master Read | stm32nucleodiscoboardslib/STM32F7/I2C Master Read | R2026a+ | Read from an I2C peripheral on an mbed-based STM32 board |
| I2C Master Write | stm32nucleodiscoboardslib/STM32F7/I2C Master Write | R2026a+ | Write to an I2C peripheral on an mbed-based STM32 board |
| I2C Master Read | stm32nucleodiscoboardslib/STM32H7/I2C Master Read | R2026a+ | Read from an I2C peripheral on an mbed-based STM32 board |
| I2C Master Write | stm32nucleodiscoboardslib/STM32H7/I2C Master Write | R2026a+ | Write to an I2C peripheral on an mbed-based STM32 board |
| I2C Controller Read | stm32h7rsxxblockslib/I2C Controller Read | R2026b+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32h7rsxxblockslib/I2C Controller Write | R2026b+ | Write data or commands to a peripheral device connected to the I2C bus |
| I2C Controller Read | stm32n6xxblockslib/I2C Controller Read | R2026b+ | Read data from a peripheral device connected to the I2C bus at a specified address |
| I2C Controller Write | stm32n6xxblockslib/I2C Controller Write | R2026b+ | Write data or commands to a peripheral device connected to the I2C bus |
