---
type: Simulink Block Category
title: Serdes datapath
description: High-speed serial link transmitter and receiver datapath blocks (16 blocks)
tags: [toolbox-kb, serdes-toolbox, serdes, equalizer, cdr, receiver, transmitter]
status: stable
sources:
  - resource: matlab:serdesTopLevel
source: toolbox_kb
managed_by: satk
library: SerDes Toolbox
kb_folder: serdes-toolbox
category: serdes-datapath
block_count: 16
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:11Z" }
---

# Serdes datapath

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Automatic Gain Control | serdesTopLevel/Datapath Blocks/Automatic Gain Control | R2023a+ | Adaptively adjust signal amplitude in a SerDes receiver — use for maintaining consistent signal levels across varying channel loss conditions |
| Clock Data Recovery | serdesTopLevel/Datapath Blocks/Clock Data Recovery | R2023a+ | Extract clock and data from an incoming serial bit stream — use for synchronizing receiver sampling to the optimal eye opening position |
| Decision Feedback Equalizer w/ CDR | serdesTopLevel/Datapath Blocks/Decision Feedback Equalizer w/ CDR | R2023a+ | Equalize inter-symbol interference using post-cursor feedback with integrated clock recovery — use for high-speed serial link receivers requiring both ISI cancellation and timing recovery |
| Feed-Forward Equalizer | serdesTopLevel/Datapath Blocks/Feed-Forward Equalizer | R2023a+ | Apply linear equalization using a tapped delay line — use for pre-emphasis at the transmitter or linear equalization at the receiver to compensate channel loss |
| Saturating Amplifier | serdesTopLevel/Datapath Blocks/Saturating Amplifier | R2023a+ | Amplify a signal with hard saturation limits — use for modeling gain stages that clip at supply rails in SerDes analog front-ends |
| Transparent Pass-Through | serdesTopLevel/Datapath Blocks/Transparent Pass-Through | R2023a+ | Pass the signal without modification — use as a placeholder in SerDes datapath when no processing is needed at a particular stage |
| Variable Gain Amplifier | serdesTopLevel/Datapath Blocks/Variable Gain Amplifier | R2023a+ | Amplify a signal with programmable gain — use for modeling adjustable-gain receiver stages that adapt to different channel loss conditions |
| CDR | serdesDatapath/CDR | R2023a+ | Model a clock data recovery circuit that provides clock sampling times and estimates received data symbols. |
| CTLE | serdesDatapath/CTLE | R2023a+ | Apply a continuous time linear equalizer peaking filter to reduce distortions from lossy channels in a SerDes receiver. |
| DFECDR | serdesDatapath/DFECDR | R2023a+ | Equalize post-cursor intersymbol interference with an adaptive decision feedback equalizer driven by integrated clock data recovery. |
| DFEClkFwd | serdesDatapath/DFEClkFwd | R2023b+ | Enable clock forwarding with a programmable DFE in the receiver AMI model, using CDR only when no clock input is used. |
| FFE | serdesDatapath/FFE | R2023a+ | Apply a symbol-spaced FIR feed-forward equalizer to reduce distortions caused by channel loss impairments. |
| PassThrough | serdesDatapath/PassThrough | R2023a+ | Pass a baseband signal through unmodified, as a SerDes system placeholder or template for user-authored blocks. |
| SaturatingAmplifier | serdesDatapath/SaturatingAmplifier | R2023a+ | Model a saturating amplifier that scales the waveform by a soft-clipping or VinVout voltage response. |
| AGC | serdesDatapath/AGC | R2023a+ | Apply adaptive variable gain to the input waveform to reach a desired RMS output voltage averaged over a specified number of symbols. |
| VGA | serdesDatapath/VGA | R2023a+ | Model a variable gain amplifier that scales the input waveform amplitude by a user-specified gain in a SerDes datapath. |
