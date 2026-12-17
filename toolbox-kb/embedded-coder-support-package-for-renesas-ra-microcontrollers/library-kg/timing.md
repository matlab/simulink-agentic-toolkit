---
type: Simulink Block Category
title: Timing
description: Timer and interrupt management on Renesas RA (7 blocks)
tags: [toolbox-kb, embedded-coder-support-package-for-renesas-ra-microcontrollers, timer, interrupt, pwm, isr, gpt]
status: stable
sources:
  - resource: matlab:ra6basedlib
source: toolbox_kb
managed_by: satk
library: Embedded Coder Support Package for Renesas RA Microcontrollers
kb_folder: embedded-coder-support-package-for-renesas-ra-microcontrollers
category: timing
block_count: 7
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:03Z" }
---

# Timing

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Hardware Interrupt | ra6basedlib/Hardware Interrupt | R2026a+ | Configure hardware interrupt service routines on Renesas RA MCUs — use for triggering function-call subsystems from peripheral interrupts |
| PWM Output | ra6basedlib/PWM Output | R2026a+ | Generate PWM signals on Renesas RA timer outputs — use for motor control, LED dimming, or servo positioning |
| Three-Phase PWM | ra6basedlib/Three-Phase PWM | R2026a+ | Generate three-phase PWM waveforms on Renesas RA — use for driving BLDC motors or three-phase inverters in motor control applications |
| Analog To Digital Converter (r_adc) | ra6basedlib/Analog To Digital Converter (r_adc) | R2026b+ | Convert an analog input to a digital value with the r_adc ADC peripheral — use for reading analog sensors on Renesas RA microcontrollers |
| Port Output Enable(GPT) | ra6basedlib/Port Output Enable(GPT) | R2026b+ | Start, stop, and monitor GPT PWM outputs through the Port Output Enable (POEG) peripheral — use for software PWM shutdown and output protection on Renesas RA microcontrollers |
| SPI | ra6basedlib/SPI | R2026b+ | Write data to and read data from an SPI peripheral device — use for SPI communication on Renesas RA microcontrollers |
| Timer | ra6basedlib/Timer | R2026b+ | Run the GPT or AGT timer peripheral — use for timing, counting, or periodic events on Renesas RA microcontrollers |
