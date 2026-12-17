---
type: Simulink Block Category
title: Signal routing
description: "Buses, mux/demux, switches, and tagged routing (33 blocks)"
tags: [toolbox-kb, hdl-coder, bus, mux, demux, goto, from, selector, switch, concatenate]
status: draft
sources:
  - resource: matlab:hdlsllib
source: toolbox_kb
managed_by: satk
library: HDL Coder
kb_folder: hdl-coder
category: signal-routing
block_count: 33
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:03Z" }
---

# Signal routing

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Demux | hdlsllib/Commonly Used Blocks/Demux | R2023a+ | Split a vector signal into separate scalar or subvector outputs — use to break out combined signals. |
| Mux | hdlsllib/Commonly Used Blocks/Mux | R2023a+ | Combine separate signals into a single vector — use to bundle signals for compact routing. |
| Switch | hdlsllib/Commonly Used Blocks/Switch | R2023a+ | Pass one of two inputs based on a control condition — use for conditional signal selection. |
| Deserializer1D | hdlsllib/HDL Operations/Deserializer1D | R2023a+ | Convert from scalar to vector, or from smaller-size vector to larger-size vector. The output rate is S / (Ratio + Idle Cycles), where S is the input rate. |
| Multiply-Add | hdlsllib/HDL Operations/Multiply-Add | R2023a+ | Multiply first two inputs and add result to third input or subtract result from third input. The function option defines the mode of operation. This block is designed for efficient mapping to DSP slices on FPGAs. |
| Serializer1D | hdlsllib/HDL Operations/Serializer1D | R2023a+ | Convert from vector to scalar, or to smaller-size vector. The output rate is V * (Ratio + Idle Cycles), where V is the input rate. |
| Switch Case Action Subsystem | hdlsllib/Ports & Subsystems/Switch Case Action Subsystem | R2023a+ | A subsystem block template containing an action port, inport and outport block. |
| Bus Element In | hdlsllib/Signal Routing/Bus Element In | R2023a+ | Inport that receives a selected element of a bus at a subsystem boundary — use for cleaner bus-based interfaces. |
| Bus Assignment | hdlsllib/Signal Routing/Bus Assignment | R2023a+ | Replace selected elements of a bus with new signals — use to update specific bus members. |
| Bus Creator | hdlsllib/Signal Routing/Bus Creator | R2023a+ | Combine multiple signals into a bus — use to bundle related signals for routing. |
| Bus Selector | hdlsllib/Signal Routing/Bus Selector | R2023a+ | Extract selected signals from a bus — use to access individual bus members. |
| Demux | hdlsllib/Signal Routing/Demux | R2023a+ | Split a vector signal into separate scalar or subvector outputs — use to break out combined signals. |
| From | hdlsllib/Signal Routing/From | R2023a+ | Receive a signal by tag from a matching Goto — use for wireless signal routing. |
| Goto | hdlsllib/Signal Routing/Goto | R2023a+ | Send a signal by tag to matching From blocks — use for wireless routing to reduce line clutter. |
| Index Vector | hdlsllib/Signal Routing/Index Vector | R2023a+ | Select one of several inputs using an index signal — use as a data-driven selector. |
| Multiport Switch | hdlsllib/Signal Routing/Multiport Switch | R2023a+ | Select one of several data inputs using a control index — use for index-driven routing. |
| Mux | hdlsllib/Signal Routing/Mux | R2023a+ | Combine separate signals into a single vector — use to bundle signals for compact routing. |
| Selector | hdlsllib/Signal Routing/Selector | R2023a+ | Select a subset of elements from a signal by index — use to extract specific channels or samples. |
| Switch | hdlsllib/Signal Routing/Switch | R2023a+ | Pass one of two inputs based on a control condition — use for conditional signal selection. |
| Bus Element Out | hdlsllib/Signal Routing/Bus Element Out | R2023a+ | Outport that contributes a signal to a bus at a subsystem boundary — use for cleaner bus-based interfaces. |
| Audio Capture Interface | peripheralslib/Audio Capture Interface | R2026b+ | The block outputs a message containing audio data. To access the data, connect the data output to Audio Capture device driver block and place the block in your application algorithm. Set the Input parameter to 'From dialog' and set the Value parameter to specify the audio data. Set the Input to 'From input port' to receive audio data from the input port. Set the Input to 'From timeseries object' to input audio data and time values using timeseries object created in MATLAB. |
| Audio Playback Interface | peripheralslib/Audio Playback Interface | R2026b+ | The block accepts audio data from Audio Playback device driver block. The block outputs or terminates the received data. |
| PWM Interface | peripheralslib/PWM Interface | R2026b+ | Simulates the pulse width modulation (PWM) The block outputs either a switching pulse width modulated waveform or pass the duty cycle value to the output. Also, it generates an "Event" which can be used for synchronizing PWM with ADC or as PWM interrupts to trigger a control algorithm. |
| Video Capture Interface | peripheralslib/Video Capture Interface | R2026b+ | The block outputs a message containing video data. To access the data, connect the data output to Video Capture device driver block and place the block in your application algorithm. Set the Input parameter to 'From dialog' and set the Value parameter to specify the video data. Set the Input to 'From input port' to receive video data from the input port. Set the Input to 'From timeseries object' to input video data and time values using timeseries object created in MATLAB. |
| Video Display Interface | peripheralslib/Video Display Interface | R2026b+ | The block accepts video data from Video Display device driver block. The block outputs or terminates the received data. |
| Interprocess Data Channel | procinterlib/Interprocess Data Channel | R2026b+ | Model data channel between two processes. Interprocess Data Write block writes the data to the channel from one process. Interprocess Data Read block reads the data from the channel from another process. Set Show event port to output a task trigger event when data is written to the channel. |
| Interprocess Data Read | procinterlib/Interprocess Data Read | R2026b+ | Read data from process running in another core. The block outputs the data as a one-dimensional array of the specified data type and length. Set the Data type parameter to match the data type of the incoming data. |
| Hardware Interrupt | proctasklib/Hardware Interrupt | R2026b+ | Trigger the downstream function-call subsystem from an interrupt service routine. The block output triggers the downstream connected function-call subsystems when the selected interrupt occurs. Use the 'Task priority' parameter to set the priority of the downstream function-call subsystem. Use the 'Processor core' parameter to set the core on which to run the task. |
| Proxy Task | proctasklib/Proxy Task | R2026b+ | Represents the effects of a task in your application. This block can be used to model the impact of a task on your application without explicitly implementing such a task. The block should be matched to a task in the Task Manager. The code generated for the Proxy Task is included in the code that is generated from your model. Set the period to match the period of the corresponding task in the Task Manager. |
| Task Trigger Merge | proctasklib/Task Trigger Merge | R2026b+ | Create a task trigger for each set of task triggers arriving at the block input ports from the Task Trigger blocks. Select the number of task triggers to merge together. Connect the input ports to the Task Trigger block outputs and the output to a Task Manager task event port. |
| Event Source | prociodatalib/Event Source | R2026b+ | Output event. The block outputs a message indicating an event. The event can be used to trigger a Task Manager event-driven task. Set the Input parameter to 'From dialog' and set the Sample time parameter to generate events periodically. Set the Input to 'From input port' to receive event trigger from the input port. Set the Input to 'From timeseries object' to generate events using timeseries object created in MATLAB. |
| IO Data Sink | prociodatalib/IO Data Sink | R2026b+ | Capture IO data from hardware. The block accepts data from a device driver block like UDP Write, TCP Write, or Register Write. The block outputs, records or terminates the received data. Set the Output parameter to 'To file' to save the data to a file. Set the Dataset name parameter to the desired filename. |
| IO Data Source | prociodatalib/IO Data Source | R2026b+ | Read and output recorded IO data from hardware. The block outputs a message containing IO device data. To access the data, connect the data output to a device driver block like UDP Read, TCP Read, Stream Read or Register Read and place the block in your application algorithm. Set the Input parameter to 'From File' to play back data from a recorded file. Set the Input parameter to 'From dialog' and set the Value parameter to specify the input data. Set the Input to 'From input port' to receive data and signals from the input ports. Set the Input to 'From timeseries object' to input data and time values using timeseries object created in MATLAB. Set the Device type parameter to 'Stream' and set the Number of buffers parameter to specify the queue length. |
