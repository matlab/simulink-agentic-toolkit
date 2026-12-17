---
type: Simulink Block Category
title: Interrupts system
description: "Interrupt management, math co-processors, and system-level utilities (27 blocks)"
tags: [toolbox-kb, stm32-microcontroller-blockset, interrupt, NVIC, CORDIC, system, event]
status: stable
sources:
  - resource: matlab:stm32f1xxblockslib
source: toolbox_kb
managed_by: satk
library: STM32 Microcontroller Blockset
kb_folder: stm32-microcontroller-blockset
category: interrupts-system
block_count: 27
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:12Z" }
---

# Interrupts system

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Hardware Interrupt | stm32f1xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32f2xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32f3xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32f4xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32f7xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32g0xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32g4xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| CORDIC co-processor | stm32g4xxblockslib/CORDIC co-processor | R2026a+ | Accelerate trigonometric or hyperbolic math computations using dedicated hardware for real-time signal processing |
| Hardware Interrupt | stm32h5xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32h7xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| CORDIC co-processor | stm32h7xxblockslib/CORDIC co-processor | R2026a+ | Accelerate trigonometric or hyperbolic math computations using dedicated hardware for real-time signal processing |
| Hardware Interrupt | stm32l4xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32l5xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32u5xxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| CORDIC co-processor | stm32u5xxblockslib/CORDIC co-processor | R2026a+ | Accelerate trigonometric or hyperbolic math computations using dedicated hardware for real-time signal processing |
| Hardware Interrupt | stm32wbxxblockslib/Hardware Interrupt | R2026a+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
|  Utilities | stm32lib/ Utilities | R2026a+ | Access utility functions and helper blocks for STM32 Discovery board configuration |
| External Interrupt | stm32f7lib/External Interrupt | R2026a+ | Trigger execution based on an external GPIO pin edge event on an mbed-based STM32 board |
| External Interrupt | stm32f769ilib/External Interrupt | R2026a+ | Trigger execution based on an external GPIO pin edge event on an mbed-based STM32 board |
| STM32L475VG-Discovery (B-L475E-IOT01A) | stm32nucleodiscoboardslib/STM32L475VG-Discovery (B-L475E-IOT01A) | R2026a+ | Access onboard sensors and peripherals specific to the STM32L475VG IoT Discovery board |
| External Interrupt | stm32nucleodiscoboardslib/Common/External Interrupt | R2026a+ | Trigger execution based on an external GPIO pin edge event on an mbed-based STM32 board |
| Blockset Name2 | stm32lib/Blockset Name2 | R2026a+ | Library identification marker that displays the blockset name in the Simulink library browser |
| CORDIC co-processor | stm32h7rsxxblockslib/CORDIC co-processor | R2026b+ | Accelerate trigonometric or hyperbolic math computations using dedicated hardware for real-time signal processing |
| Hardware Interrupt | stm32h7rsxxblockslib/Hardware Interrupt | R2026b+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Hardware Interrupt | stm32n6xxblockslib/Hardware Interrupt | R2026b+ | Trigger model execution from a hardware peripheral interrupt such as a timer or ADC completion |
| Execution Profiler | stmutilitieslib/Execution Profiler | R2026a+ | Profile the execution time of functions on STM32 using DWT Timer, GPIO, or Timer measurement modes. |
| Register Read/Write | stmutilitieslib/Register Read//Write | R2026a+ | Read from or write to bit fields of STM32 registers using CMSIS-SVD definitions or custom start and end bit positions |
