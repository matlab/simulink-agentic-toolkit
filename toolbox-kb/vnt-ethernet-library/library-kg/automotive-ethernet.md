---
type: Simulink Block Category
title: Automotive ethernet
description: Automotive Ethernet communication and AUTOSAR signal packing (7 blocks)
tags: [toolbox-kb, vnt-ethernet-library, ethernet, automotive, autosar, someip, vehicle]
status: stable
sources:
  - resource: matlab:ethernetblkslib
source: toolbox_kb
managed_by: satk
library: VNT Ethernet Library
kb_folder: vnt-ethernet-library
category: automotive-ethernet
block_count: 7
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:09Z" }
---

# Automotive ethernet

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Automotive Ethernet ECU Interface | ethernetblkslib/Automotive Ethernet ECU Interface | R2023a+ | Interface a Simulink model as an automotive Ethernet ECU — use for simulating SOME/IP or DoIP communication endpoints in vehicle network models |
| Automotive Ethernet AsyncIO Port Interface | ethernetblkslib/Automotive Ethernet AsyncIO Port Interface | R2026b+ | Transmit and receive Automotive Ethernet frames over a selected Ethernet port — use for connecting a Simulink model to Automotive Ethernet interface hardware |
| TLV Pack | ethernetblkslib/TLV Pack | R2026b+ | Pack a type and value into a type-length-value (TLV) byte stream — use for building TLV-encoded Ethernet payloads |
| TLV Unpack | ethernetblkslib/TLV Unpack | R2026b+ | Split a type-length-value (TLV) byte stream into its type, length, and value — use for decoding TLV-encoded Ethernet payloads |
| lwIP Network Interface | ethernetblkslib/lwIP Network Interface | R2026b+ | Run an lwIP TCP/IP network interface with configurable MAC, VLAN, IP address, protocol, and port — use for sending and receiving IP traffic over Automotive Ethernet |
| ISignalIPduToSystemSignals | ethernetblkslib/ISignalIPduToSystemSignals | R2026b+ | Unpack an ISignalIPdu byte payload into its system signals as a bus — use for decoding PDUs received over Automotive Ethernet |
| SystemSignalsToISignalIPdu | ethernetblkslib/SystemSignalsToISignalIPdu | R2026b+ | Pack system signals from a bus into an ISignalIPdu byte payload — use for building PDUs to send over Automotive Ethernet |
