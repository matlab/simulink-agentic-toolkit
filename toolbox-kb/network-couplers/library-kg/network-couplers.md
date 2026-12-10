---
type: Simulink Block Category
title: Network couplers
description: Simscape > Network Couplers (Fundamental Components) (15 blocks)
tags: [toolbox-kb, network-couplers]
status: draft
sources:
  - resource: matlab:SimscapeNetworkCouplersLib
source: toolbox_kb
managed_by: satk
library: Network Couplers
kb_folder: network-couplers
category: network-couplers
block_count: 15
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Network couplers

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Prediction (discrete->continuous) | SimscapeNetworkCouplersLib/Fundamental Components/Prediction (discrete->continuous) | R2023a+ | Use this block prior to connecting a discrete-time network to a continuous time network. The block predicts what the input u is between sampling points by using the last calculated gradient and time elapsed since last sampling event. |
| Prediction (slow->fast) | SimscapeNetworkCouplersLib/Fundamental Components/Prediction (slow->fast) | R2023a+ | Use this block prior to connecting a discrete-time network to another discrete-time network that has a faster sampling rate. The block predicts what the input u would have been had it been sampled at the faster sampling rate. The block does this by calculating the derivative of input u. |
| Smoothing (continuous->discrete) | SimscapeNetworkCouplersLib/Fundamental Components/Smoothing (continuous->discrete) | R2023a+ | Use this block prior to connecting a continuous-time network to a fixed-step network. The block applies a first-order transfer function to smooth high frequency dynamics that cannot be tracked by the fixed-step network. Typically the smoothing time constant should be at least a factor of 10 times larger than the fixed-step size. |
| Smoothing (fast->slow) | SimscapeNetworkCouplersLib/Fundamental Components/Smoothing (fast->slow) | R2023a+ | Use this block prior to connecting a discrete-time network to another discrete-time network with a slower sampling rate. The block averages input u over the specified number of samples and passes the result to output y. |
| Network Coupler (Capacitor) | SimscapeNetworkCouplersLib/Network Coupler (Capacitor) | R2023a+ | Couple two electrical networks via a virtual capacitor — use for partitioning large electrical circuits into separately-solved networks at a capacitive interface |
| Network Coupler (Compressible Link) | SimscapeNetworkCouplersLib/Network Coupler (Compressible Link) | R2023a+ | Couple two mechanical translational networks via a compliance — use for partitioning translational systems where there is a mass on either side of the split |
| Network Coupler (Constant Volume Chamber (IL)) | SimscapeNetworkCouplersLib/Network Coupler (Constant Volume Chamber (IL)) | R2023a+ | Couple isothermal liquid networks via a constant volume chamber — use for partitioning isothermal liquid circuits at a compliance element |
| Network Coupler (Constant Volume Chamber (TL)) | SimscapeNetworkCouplersLib/Network Coupler (Constant Volume Chamber (TL)) | R2023a+ | Couple thermal liquid networks via a constant volume chamber — use for partitioning thermal-liquid circuits at a compliance element |
| Network Coupler (Current-Voltage) | SimscapeNetworkCouplersLib/Network Coupler (Current-Voltage) | R2023a+ | Couple electrical networks with current on one side and voltage on the other — use for interfacing current-source and voltage-source network partitions |
| Network Coupler (Flexible Shaft) | SimscapeNetworkCouplersLib/Network Coupler (Flexible Shaft) | R2023a+ | Couple two mechanical rotational networks via a flexible shaft — use for partitioning driveline models at a compliant shaft element |
| Network Coupler (Inductor) | SimscapeNetworkCouplersLib/Network Coupler (Inductor) | R2023a+ | Couple two electrical networks via a virtual inductor — use for partitioning electrical circuits at an inductive interface element |
| Network Coupler (Thermal Mass) | SimscapeNetworkCouplersLib/Network Coupler (Thermal Mass) | R2023a+ | Couple two thermal networks via a thermal mass — use for partitioning thermal systems at a heat capacity element |
| Network Coupler (Transmission Line) | SimscapeNetworkCouplersLib/Network Coupler (Transmission Line) | R2026b+ | Couple two electrical networks via a transmission line delay — use for naturally decoupling electrical networks separated by propagation delay |
| Network Coupler (Voltage-Current) | SimscapeNetworkCouplersLib/Network Coupler (Voltage-Current) | R2023a+ | Couple electrical networks with voltage on one side and current on the other — use for interfacing voltage-source and current-source network partitions |
| Network Coupler (Voltage-Voltage) | SimscapeNetworkCouplersLib/Network Coupler (Voltage-Voltage) | R2023a+ | Couple two electrical networks via voltage-voltage interface — use for partitioning electrical circuits at a voltage-type coupling point |
