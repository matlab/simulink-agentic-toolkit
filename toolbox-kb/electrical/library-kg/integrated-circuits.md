---
type: Simulink Block Category
title: Integrated circuits
description: Simscape Electrical > Integrated Circuits (Logic) (21 blocks)
tags: [toolbox-kb, electrical]
status: draft
sources:
  - resource: matlab:ee_lib
source: toolbox_kb
managed_by: satk
library: Electrical
kb_folder: electrical
category: integrated-circuits
block_count: 21
generated: { by: satk-toolbox-build/1, at: "2026-12-03T15:55:48Z" }
---

# Integrated circuits

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Band-Limited Op-Amp | ee_lib/Integrated Circuits/Band-Limited Op-Amp | R2023a+ | This block models a band-limited op-amp. Denoting the voltages at the positive and negative pins as Vp and Vm respectively, the block uses this equation to calculate the output voltage: Vout = A*(Vp-Vm)*1/(s/(2*pi*f)+1)-Iout*Rout where A is the gain, Rout is the output resistance, Iout is the output current, s is the Laplace operator, and f is the 3dB bandwidth. The block calculates the input current by using this equation: (Vp-Vm)/Rin where Rin is the input resistance. The no-load output voltage is limited in the range [Vmin, Vmax] and the slew rate is limited in the range [-Vdot,+Vdot]. The Initial output voltage, V0, sets the initial op-amp output voltage. Note that this initial output voltage does not consider any voltage drop across Rout. If, in the Solver Configuration block, you select the Start simulation from steady state parameter, then this block does not use the initial condition. |
| Comparator | ee_lib/Integrated Circuits/Comparator | R2023a+ | This block implements a simplified model of a comparator. Set the input offset, output low and output high voltages for the supply voltage used. Default output parameters are for a supply voltage of 5 volts. |
| Controlled PWM Voltage | ee_lib/Integrated Circuits/Controlled PWM Voltage | R2023a+ | This block creates a Pulse-Width Modulated (PWM) voltage across the PWM and REF ports. The output voltage is zero when the pulse is low, and is equal to the Output voltage amplitude parameter when high. Duty cycle is set by the input value. At time zero, the pulse is initialized as high unless the duty cycle is set to zero or the Pulse delay time is greater than zero. The Simulation mode can be set to PWM or Averaged. In PWM mode, the output is a PWM signal. In Averaged mode, the output is constant with value equal to the averaged PWM signal. |
| Finite-Gain Op-Amp | ee_lib/Integrated Circuits/Finite-Gain Op-Amp | R2023a+ | This block models a gain-limited op-amp. If the voltages at the positive and negative pins are denoted Vp and Vm, then the output voltage is given by Vout = A*(Vp-Vm)-Iout*Rout where A is the gain, Rout is the output resistance and Iout is the output current. The input current is given by (Vp-Vm)/Rin where Rin is the input resistance. The output voltage is limited by the minimum and maximum values Vmin and Vmax. |
| Fully Differential Op-Amp | ee_lib/Integrated Circuits/Fully Differential Op-Amp | R2023a+ | This block models a fully differential op-amp. The output common-mode voltage is controlled by the common-mode port cm. Internal resistors set the nominal output common-mode voltage to be midway between the values you provide for the positive and negative supply voltages. Consult the block reference documentation for an op-amp model equivalent circuit. The Initial differential output voltage does not take account of the voltage drop due to the output resistance. The initial condition is not used if you select the Start simulation from steady state option in the Solver Configuration block. |
| CMOS AND | ee_lib/Integrated Circuits/Logic/CMOS AND | R2023a+ | The block implements a simplified model of a CMOS AND logic gate. Set the Input low, Input high, Output low and Output high parameters for the supply voltage used. Default values are for a supply voltage of 5 volts. |
| CMOS Buffer | ee_lib/Integrated Circuits/Logic/CMOS Buffer | R2023a+ | The block implements a simplified model of a CMOS buffer gate. Set the Input low, Input high, Output low and Output high parameters for the supply voltage used. Default values are for a supply voltage of 5 volts. |
| CMOS NAND | ee_lib/Integrated Circuits/Logic/CMOS NAND | R2023a+ | The block implements a simplified model of a CMOS NAND logic gate. Set the Input low, Input high, Output low and Output high parameters for the supply voltage used. Default values are for a supply voltage of 5 volts. |
| CMOS NOR | ee_lib/Integrated Circuits/Logic/CMOS NOR | R2023a+ | The block implements a simplified model of a CMOS NOR logic gate. Set the Input low, Input high, Output low and Output high parameters for the supply voltage used. Default values are for a supply voltage of 5 volts. |
| CMOS NOT | ee_lib/Integrated Circuits/Logic/CMOS NOT | R2023a+ | The block implements a simplified model of a CMOS NOT logic gate. Set the Input low, Input high, Output low and Output high parameters for the supply voltage used. Default values are for a supply voltage of 5 volts. |
| CMOS OR | ee_lib/Integrated Circuits/Logic/CMOS OR | R2023a+ | The block implements a simplified model of a CMOS OR logic gate. Set the Input low, Input high, Output low and Output high parameters for the supply voltage used. Default values are for a supply voltage of 5 volts. |
| CMOS XOR | ee_lib/Integrated Circuits/Logic/CMOS XOR | R2023a+ | The block implements a simplified model of a CMOS XOR logic gate. Set the Input low, Input high, Output low and Output high parameters for the supply voltage used. Default values are for a supply voltage of 5 volts. |
| D Flip-Flop | ee_lib/Integrated Circuits/Logic/D Flip-Flop | R2024a+ | This block represents a behavioral model of a clocked D-type flip-flop. |
| D Latch | ee_lib/Integrated Circuits/Logic/D Latch | R2024a+ | This block represents a behavioral model of a D-type latch. |
| S-R Latch | ee_lib/Integrated Circuits/Logic/S-R Latch | R2023a+ | This block implements a simplified model of a set-reset latch. Set the input low, input high, output low and output high voltages for the supply voltage used. Default values are typical for a supply voltage of 5 volts. |
| Schmitt Trigger | ee_lib/Integrated Circuits/Logic/Schmitt Trigger | R2023a+ | The block implements a behavioral model of Schmitt trigger. The output goes high when the input rises above the High level input voltage value and doesn't go low until the input falls below the lower-valued Low level input voltage value. This implements a hysteresis characteristic between input and output. Set the Input low, Input high, Output low and Output high parameters for the supply voltage used. Default values are for a supply voltage of 5 volts. |
| Multiplier | ee_lib/Integrated Circuits/Multiplier | R2023a+ | Models an integrated circuit The block implements the following equation which defines the voltage applied to the output port: Vout = A*( (X1-X2)*(Y1-Y2)/K - (Z1-Z2) ) where X1, X2, Y1, Y2, Z1, Z2 are the voltages presented at the input ports, A is the gain and K is the scale factor. |
| Operational Transconductance Amplifier | ee_lib/Integrated Circuits/Operational Transconductance Amplifier | R2023a+ | This block represents a behavioral model of an operational transconductance amplifier such as the LM13700. The main simplifying assumption is that the input stage is linear. Input and output resistance are assumed to scale linearly with the ratio of the Reference control current to the control current flowing into port C. Conversely, transconductance is assumed to scale linearly with one over this ratio. |
| Push-Pull Output | ee_lib/Integrated Circuits/Push-Pull Output | R2023a+ | The block implements a CMOS push-pull output stage. The gates of the complementary pair are connected together, and the gate voltage is given by Vg = k*(X+c) where X is the PS input value. Use this block to interface integrated circuit behaviors, defined in Simulink(R) or by PS blocks, to an electrical network. |
| Timer | ee_lib/Integrated Circuits/Timer | R2023a+ | This block implements a simple functional model of a timer integrated circuit. Default values are representative of the 555 class of devices. Consult the documentation for assumptions and description of parameters. |
| Voltage-Controlled Oscillator | ee_lib/Integrated Circuits/Voltage-Controlled Oscillator | R2023a+ | This block represents a Voltage-Controlled Oscillator (VCO). A sinusoidal voltage is presented across the output ports 2+ and 2-. The frequency of the sinusoid is a function of the voltage presented across the input ports 1+ and 1-. |
