---
type: Simulink Block Category
title: Wireless hdl
description: HDL-optimized wireless communication building blocks for FPGA (58 blocks)
tags: [toolbox-kb, wireless-hdl-toolbox, hdl, wireless, fpga, modulation, synchronization]
status: stable
sources:
  - resource: matlab:whdllib
source: toolbox_kb
managed_by: satk
library: Wireless HDL Toolbox
kb_folder: wireless-hdl-toolbox
category: wireless-hdl
block_count: 58
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:13Z" }
---

# Wireless hdl

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Error Detection and Correction | whdllib/Error Detection and Correction | R2023a+ | HDL-optimized blocks for forward error correction — use for implementing channel coding in FPGA-based wireless receivers |
| Modulation | whdllib/Modulation | R2023a+ | HDL-optimized modulation and demodulation blocks — use for implementing digital modulation schemes in FPGA-based wireless transceivers |
| Utilities | whdllib/Utilities | R2023a+ | HDL-optimized utility blocks for wireless designs — use for signal conditioning, buffering, or format conversion in FPGA wireless implementations |
| CCSDS LDPC Decoder | whdledac/CCSDS LDPC Decoder | R2023a+ | Decode LDPC code per the CCSDS Telemetry standard using layered belief propagation — use for HDL channel decoding in CCSDS receivers. |
| CCSDS LDPC Encoder | whdledac/CCSDS LDPC Encoder | R2025a+ | Encode data with LDPC code according to the CCSDS Telemetry standard — use for HDL channel coding in CCSDS transmitters. |
| CCSDS RS Decoder | whdledac/CCSDS RS Decoder | R2023a+ | Decode and recover a message from a Reed-Solomon (RS) codeword according to the CCSDS standard in HDL designs. |
| CCSDS RS Encoder | whdledac/CCSDS RS Encoder | R2023a+ | Encode a message into a Reed-Solomon (RS) codeword according to the CCSDS standard in HDL designs. |
| Depuncturer | whdledac/Depuncturer | R2023a+ | Depuncture data according to a puncture vector, reversing the puncturing scheme to prepare data for HDL decoding. |
| DVB-S2 BCH Decoder | whdledac/DVB-S2 BCH Decoder | R2023a+ | Decode and recover a message from a BCH codeword according to the DVB-S2 standard in HDL receivers. |
| DVB-S2 LDPC Decoder | whdledac/DVB-S2 LDPC Decoder | R2023a+ | Decode LDPC code per the DVB-S2 standard using layered belief propagation with min-sum or normalized min-sum approximation in HDL. |
| DVB-S2 Symbol Demodulator | whdlmod/DVB-S2 Symbol Demodulator | R2023a+ | Demodulate complex constellation symbols to LLR values or data bits according to the DVB-S2 standard in HDL receivers. |
| DVB-S2 Symbol Modulator | whdlmod/DVB-S2 Symbol Modulator | R2023a+ | Modulate data bits to complex constellation symbols according to the DVB-S2 standard in HDL transmitters. |
| DVB-S2X BCH Decoder | whdledac/DVB-S2X BCH Decoder | R2026b+ | Decode and recover a message from a BCH codeword according to the DVB-S2X standard in HDL receivers. |
| DVB-S2X LDPC Decoder | whdledac/DVB-S2X LDPC Decoder | R2026b+ | Decode LDPC code per the DVB-S2X standard using layered belief propagation with min-sum or normalized min-sum approximation in HDL. |
| FFT 1536 | whdlmod/FFT 1536 | R2023a+ | Compute a 1536-point FFT of complex or real input — use for the LTE 15 MHz transmission bandwidth in HDL designs. |
| FIL Frame To Samples | whdlio/FIL Frame To Samples | R2023a+ | Convert frame-based data to a sample stream for FPGA-in-the-loop, selecting consecutive or interleaved samples from the frame. |
| FIL Samples To Frame | whdlio/FIL Samples To Frame | R2023a+ | Convert a sample stream from FPGA-in-the-loop back to frame-based data for frame-based testbench processing. |
| Frame To Samples | whdlio/Frame To Samples | R2023a+ | Convert frame-based data to a sample stream, selecting consecutive or interleaved samples — use to feed HDL wireless blocks. |
| GMSK Demodulator | whdlmod/GMSK Demodulator | R2026a+ | Demodulate Gaussian minimum shift keying (GMSK) modulated symbols to LLR values or bits in HDL receivers. |
| GMSK Modulator | whdlmod/GMSK Modulator | R2024a+ | Modulate data bits using the Gaussian minimum shift keying (GMSK) method in HDL transmitters. |
| LTE Convolutional Decoder | whdledac/LTE Convolutional Decoder | R2023a+ | Decode LTE tail-biting convolutionally encoded data using a wrap-around Viterbi algorithm, with hard or soft decision inputs, in HDL. |
| LTE Convolutional Encoder | whdledac/LTE Convolutional Encoder | R2023a+ | Encode binary samples with the LTE tail-biting convolutional code (rate 1/3, constraint length 7) in HDL designs. |
| LTE CRC Decoder | whdledac/LTE CRC Decoder | R2023a+ | Detect errors in LTE input data using a CRC checksum in HDL receivers. |
| LTE CRC Encoder | whdledac/LTE CRC Encoder | R2023a+ | Generate LTE CRC code bits and append them to the input data stream in HDL transmitters. |
| LTE Gold Sequence Generator | whdlutilities/LTE Gold Sequence Generator | R2023a+ | Generate an LTE Gold sequence in HDL designs. |
| LTE OFDM Demodulator | whdlmod/LTE OFDM Demodulator | R2023a+ | Demodulate time-domain OFDM samples and return the LTE resource grid data in HDL receivers. |
| LTE OFDM Modulator | whdlmod/LTE OFDM Modulator | R2023a+ | Modulate LTE resource grid data and return a time-domain OFDM signal in HDL transmitters. |
| LTE Symbol Demodulator | whdlmod/LTE Symbol Demodulator | R2023a+ | Demodulate complex LTE constellation symbols to data bits or LLR values in HDL receivers. |
| LTE Symbol Modulator | whdlmod/LTE Symbol Modulator | R2023a+ | Modulate data bits to complex LTE data symbols in HDL transmitters. |
| LTE Turbo Decoder | whdledac/LTE Turbo Decoder | R2023a+ | Decode turbo-encoded samples according to the LTE standard in HDL receivers. |
| LTE Turbo Encoder | whdledac/LTE Turbo Encoder | R2023a+ | Encode binary samples using the LTE turbo algorithm in HDL transmitters. |
| NR CRC Decoder | whdledac/NR CRC Decoder | R2023a+ | Detect errors in 5G NR input data using CRC in HDL receivers. |
| NR CRC Encoder | whdledac/NR CRC Encoder | R2023a+ | Generate 5G NR CRC code bits and append them to the input data in HDL transmitters. |
| NR LDPC Decoder | whdledac/NR LDPC Decoder | R2023a+ | Decode LDPC code per the 5G NR standard using layered belief propagation with min-sum or normalized min-sum approximation in HDL. |
| NR LDPC Encoder | whdledac/NR LDPC Encoder | R2023a+ | Perform LDPC encoding according to the 5G NR standard in HDL transmitters. |
| NR Polar Decoder | whdledac/NR Polar Decoder | R2023a+ | Decode polar-encoded samples according to the 5G NR standard in HDL receivers. |
| NR Polar Encoder | whdledac/NR Polar Encoder | R2023a+ | Perform polar encoding according to the 5G NR standard in HDL transmitters. |
| NR Symbol Demodulator | whdlmod/NR Symbol Demodulator | R2023a+ | Demodulate complex NR constellation symbols to data bits or LLR values in HDL receivers. |
| NR Symbol Modulator | whdlmod/NR Symbol Modulator | R2023a+ | Modulate data bits to complex NR data symbols in HDL transmitters. |
| OFDM Channel Estimator | whdlmod/OFDM Channel Estimator | R2023a+ | Estimate the channel from input data and reference subcarriers — use for OFDM channel estimation in HDL receivers. |
| Puncturer | whdledac/Puncturer | R2023a+ | Puncture data according to a specified puncture vector, where 1 keeps data and 0 removes it, in HDL designs. |
| RS Decoder | whdledac/RS Decoder | R2023a+ | Decode and recover a message from a Reed-Solomon (RS) codeword in HDL receivers. |
| RS Encoder | whdledac/RS Encoder | R2023a+ | Encode a message to a Reed-Solomon (RS) codeword in HDL transmitters. |
| Sample Control Bus Creator | whdlutilities/Sample Control Bus Creator | R2023a+ | Create the sample control signal bus used with Wireless HDL Toolbox blocks. |
| Sample Control Bus Selector | whdlutilities/Sample Control Bus Selector | R2023a+ | Select signals from the sample control signal bus used with Wireless HDL Toolbox blocks. |
| Samples To Frame | whdlio/Samples To Frame | R2023a+ | Convert a sample stream to frame-based data — use to collect HDL wireless block outputs into frames. |
| Symbol Demodulator | whdlmod/Symbol Demodulator | R2023a+ | Demodulate complex constellation symbols to LLR values or data bits in HDL wireless receivers. |
| Symbol Modulator | whdlmod/Symbol Modulator | R2025a+ | Modulate data bits to complex data symbols in HDL wireless transmitters. |
| WGN Generator | whdlutilities/WGN Generator | R2026a+ | Generate white Gaussian noise samples in HDL designs — use for noise injection or channel modeling. |
| WLAN LDPC Decoder | whdledac/WLAN LDPC Decoder | R2023a+ | Decode LDPC code per the WLAN standard using layered belief propagation with min-sum or normalized min-sum approximation in HDL. |
| APP Decoder | whdledac/APP Decoder | R2023a+ | Decode convolutionally coded LLR values using the maximum a-posteriori probability (MAP) algorithm — use for HDL soft-decision channel decoding. |
| Convolutional Encoder | whdledac/Convolutional Encoder | R2023a+ | Convolutionally encode binary data bits — use for HDL-optimized channel coding in FPGA-based wireless transmitters. |
| LDPC Decoder | whdledac/LDPC Decoder | R2023b+ | Decode quasi-cyclic LDPC (QC-LDPC) code using layered belief propagation with min-sum or normalized min-sum approximation in HDL designs. |
| LDPC Encoder | whdledac/LDPC Encoder | R2023a+ | Encode data with quasi-cyclic LDPC (QC-LDPC) code — use for HDL channel coding in FPGA-based wireless transmitters. |
| OFDM Demodulator | whdlmod/OFDM Demodulator | R2023a+ | Demodulate time-domain OFDM samples and return subcarriers — use for HDL receivers implementing custom communication protocols. |
| OFDM Equalizer | whdlmod/OFDM Equalizer | R2023a+ | Equalize OFDM data using channel estimate and noise variance with zero forcing (ZF) or MMSE methods in HDL designs. |
| OFDM Modulator | whdlmod/OFDM Modulator | R2023a+ | Modulate frequency-domain OFDM subcarriers to time-domain samples — use for HDL transmitters implementing custom communication protocols. |
| Viterbi Decoder | whdledac/Viterbi Decoder | R2023a+ | Decode convolutionally encoded hard or soft-decision data using a RAM-based Viterbi algorithm — use for HDL channel decoding in wireless receivers. |
