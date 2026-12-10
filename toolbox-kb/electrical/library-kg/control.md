---
type: Simulink Block Category
title: Control
description: "Simscape Electrical > Control (BLDC Control, Converter Control, General Machine Control, Observers, Protection, Renewables Control, SRM Control, Turbine-Governors) (25 blocks)"
tags: [toolbox-kb, electrical]
status: draft
sources:
  - resource: matlab:ee_sl_lib
source: toolbox_kb
managed_by: satk
library: Electrical
kb_folder: electrical
category: control
block_count: 25
generated: { by: satk-toolbox-build/1, at: "2026-12-03T15:55:48Z" }
---

# Control

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| BLDC Commutation Logic | ee_sl_lib/BLDC Control/BLDC Commutation Logic | R2023a+ | This block implements a commutation logic for brushless DC motors. |
| BLDC Current Controller | ee_sl_lib/BLDC Control/BLDC Current Controller | R2023a+ | This block implements a discrete-time PI-based BLDC current controller. |
| BLDC Current Controller with PWM Generation | ee_sl_lib/BLDC Control/BLDC Current Controller with PWM Generation | R2023a+ | This block implements a discrete-time PI-based BLDC current controller with internal PWM generation. |
| Bridge Cycloconverter Voltage Controller (Three-Phase) | ee_sl_lib/Converter Control/Bridge Cycloconverter Voltage Controller (Three-Phase) | R2023a+ | This block implements a PI-based rms voltage controller for three-phase bridge cycloconverters. |
| DC-DC Voltage Controller | ee_sl_lib/Converter Control/DC-DC Voltage Controller | R2023a+ | This block implements a discrete-time PI-based DC-DC voltage controller. |
| PFC Rectifier Controller (Three-Phase)  | ee_sl_lib/Converter Control/PFC Rectifier Controller (Three-Phase)  | R2024a+ | This block implements a PID-based power factor correction (PFC) rectifier controller. The inputs to the block are the output DC bus voltage reference measured in volts, the per-unit reactive power reference, the DC bus voltage measured in volts, the per-unit measured AC voltage, and the per-unit measured AC current. The output of the block is the per-unit reference voltage. For discrete-time simulation, set Sample time to a positive value or -1 to inherit the sample time. For continuous-time simulation, set Sample time to zero. |
| Thyristor Rectifier Voltage Controller (Three-Phase) | ee_sl_lib/Converter Control/Thyristor Rectifier Voltage Controller (Three-Phase) | R2023a+ | This block implements a discrete-time PI-based DC-link voltage controller for three-phase thyristor rectifiers. |
| DC Current Controller | ee_sl_lib/General Machine Control/DC Current Controller | R2023a+ | This block implements a discrete-time PI-based DC current controller. |
| DC Voltage Controller | ee_sl_lib/General Machine Control/DC Voltage Controller | R2023a+ | This block implements a discrete-time PI-based DC voltage controller. |
| Hysteresis Current Controller (Three-Phase) | ee_sl_lib/General Machine Control/Hysteresis Current Controller (Three-Phase) | R2023a+ | This block implements a three-phase hysteresis current controller. |
| Velocity Controller | ee_sl_lib/General Machine Control/Velocity Controller | R2023a+ | This block implements a discrete-time velocity controller. |
| Induction Machine Flux Observer | ee_sl_lib/Observers/Induction Machine Flux Observer | R2023a+ | This block implements an induction machine flux observer in the per-unit system. |
| Luenberger Observer | ee_sl_lib/Observers/Luenberger Observer | R2023a+ | This block implements a discrete time Luenberger observer. |
| Quadrature Shaft Decoder | ee_sl_lib/Observers/Quadrature Shaft Decoder | R2023a+ | This block implements a quadrature decoder used to decode the output of an incremental shaft encoder. |
| Resolver-to-Digital Converter | ee_sl_lib/Observers/Resolver-to-Digital Converter | R2023a+ | This block implements a resolver-to-digital converter. |
| d-q Voltage Limiter | ee_sl_lib/Protection/d-q Voltage Limiter | R2023a+ | This block implements a voltage limiter in the rotor d-q reference frame. |
| Impedance Scan (Three-Phase) | ee_sl_lib/Renewables Control/Impedance Scan (Three-Phase) | R2026a+ | This block injects voltage or current disturbances into a three-phase electrical system and measures the perturbed currents or voltages. The signal at the data port contains the perturbed measurements. To plot the frequency spectrum, store this signal in a variable and use the impedanceScanBodePlot function. |
| Solar PV Controller (Three-Phase) | ee_sl_lib/Renewables Control/Solar PV Controller (Three-Phase) | R2024a+ | This block implements a photovoltaic (PV) grid-following (GF) controller that uses a maximum power point tracking (MPPT) algorithm. The controller takes as input the per-unit reactive power reference, the AC-side per-unit voltage and current, and the DC-side voltage and current in volts and amps, respectively. The output of the controller is the per-unit reference voltage wave for the solar inverter. For inherited discrete-time, set Sample time to -1. For discrete-time, set Sample time to a positive value. For continuous-time, set Sample time to zero. |
| SRM Commutation Logic | ee_sl_lib/SRM Control/SRM Commutation Logic | R2023a+ | This block implements the commutation logic for a three-phase switched reluctance machine. |
| SRM Current Controller | ee_sl_lib/SRM Control/SRM Current Controller | R2023a+ | This block implements a discrete-time PI-based SRM current controller. |
| SRM Current Controller with PWM Generation | ee_sl_lib/SRM Control/SRM Current Controller with PWM Generation | R2023a+ | This block implements a discrete-time PI-based SRM current controller with internal PWM generation. |
| SRM Hysteresis Current Controller | ee_sl_lib/SRM Control/SRM Hysteresis Current Controller | R2023a+ | This block implements a SRM hysteresis current controller. |
| Controller LCFB1 | ee_sl_lib/Turbine-Governors/Controller LCFB1 | R2023a+ | This block implements a turbine load controller model LCFB1. For inherited discrete-time, set Sample time to -1. For discrete-time, set Sample time to a positive value. For continuous-time, set Sample time to zero. For more information on using this block click the Help button. |
| Governor Type 1 | ee_sl_lib/Turbine-Governors/Governor Type 1 | R2023a+ | This block implements an IEEEG1 steam turbine governor model. For inherited discrete-time, set Sample time to -1. For discrete-time, set Sample time to a positive value. For continuous-time, set Sample time to zero. For more information on using this block click the Help button. |
| Governor Type 3 | ee_sl_lib/Turbine-Governors/Governor Type 3 | R2023a+ | This block implements an IEEEG3 turbine-governor model. For inherited discrete-time, set Sample time to -1. For discrete-time, set Sample time to a positive value. For continuous-time, set Sample time to zero. For more information on using this block click the Help button. |
