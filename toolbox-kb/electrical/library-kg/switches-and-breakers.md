---
type: Simulink Block Category
title: Switches and breakers
description: Simscape Electrical > Switches & Breakers (Relays) (13 blocks)
tags: [toolbox-kb, electrical]
status: draft
sources:
  - resource: matlab:ee_lib
source: toolbox_kb
managed_by: satk
library: Electrical
kb_folder: electrical
category: switches-and-breakers
block_count: 13
generated: { by: satk-toolbox-build/1, at: "2026-12-03T15:55:48Z" }
---

# Switches and breakers

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Circuit Breaker | ee_lib/Switches & Breakers/Circuit Breaker | R2023a+ | The block represents an AC circuit breaker controlled by an external control signal vT. The breaker is closed if voltage vT is less than the threshold. If vT rises above the threshold, then the circuit is broken when the current next crosses zero. |
| Circuit Breaker (Three-Phase) | ee_lib/Switches & Breakers/Circuit Breaker (Three-Phase) | R2023a+ | The block represents three-phase circuit breaker controlled by an external control signal vT. The breaker is closed if voltage vT is less than the threshold. If vT rises above the threshold value, each phase is disconnected in turn as its current crosses zero. |
| Circuit Breaker (with arc) | ee_lib/Switches & Breakers/Circuit Breaker (with arc) | R2023a+ | The block represents an AC circuit breaker with Mayr arc representation controlled by an external control signal vT. The breaker is closed if voltage vT is less than the threshold. If vT rises above the threshold, then the circuit is broken with an arc during the current interruption. Choose this circuit breaker if, when the breaker opens, detailed representation of arcing is required. |
| DPDT Switch | ee_lib/Switches & Breakers/DPDT Switch | R2023a+ | The block represents a Double-Pole Double-Throw (DPDT) switch controlled by an external control signal vT. If vT is greater than the threshold, then the switch is closed, otherwise the switch is open. If a non-zero threshold width is defined, then the switch conductance varies smoothly between off-state and on-state values as vT varies between threshold and threshold plus threshold width. The threshold width must be zero to enable switched linear solver optimizations. |
| DPST Switch | ee_lib/Switches & Breakers/DPST Switch | R2023a+ | The block represents a Double-Pole Single-Throw (DPST) switch controlled by an external control signal vT. If vT is greater than the threshold, then the switch is closed, otherwise the switch is open. If a non-zero threshold width is defined, then the switch conductance varies smoothly between off-state and on-state values as vT varies between threshold and threshold plus threshold width. The threshold width must be zero to enable switched linear solver optimizations. |
| Fuse | ee_lib/Switches & Breakers/Fuse | R2023a+ | The block represents a fuse. The fuse blows if the current through it is too high for a sufficiently long time. The Fuse resistance R and Open-circuit conductance G must be greater than zero. |
| SPDT Relay | ee_lib/Switches & Breakers/Relays/SPDT Relay | R2023a+ | The block represents a Single-Pole Double-Throw (SPDT) relay. |
| SPST Relay | ee_lib/Switches & Breakers/Relays/SPST Relay | R2023a+ | The block represents a Single-Pole Single-Throw (SPST) relay. |
| SPDT Switch | ee_lib/Switches & Breakers/SPDT Switch | R2023a+ | The block represents a Single-Pole Double-Throw (SPDT) switch controlled by an external control signal vT. If vT is greater than the threshold, then the switch is closed, otherwise the switch is open. If a non-zero threshold width is defined, then the switch conductance varies smoothly between off-state and on-state values as vT varies between threshold and threshold plus threshold width. The threshold width must be zero to enable switched linear solver optimizations. |
| SPDT Switch (Three-Phase) | ee_lib/Switches & Breakers/SPDT Switch (Three-Phase) | R2023a+ | The block represents a double-throw three-phase switch controlled by an external control signal vT. The switch common ports ~1 connect to ports ~3 when vT is above the threshold, and connect to ports ~2 when vT is less than or equal the threshold. |
| SPMT Switch | ee_lib/Switches & Breakers/SPMT Switch | R2023a+ | The block represents a Single-Pole Multiple-Throw (SPMT) switch controlled by an external physical signal vT. The pole connects to the throw with index closest to the vT value. |
| SPST Switch | ee_lib/Switches & Breakers/SPST Switch | R2023a+ | The block represents a Single-Pole Single-Throw (SPST) switch controlled by an external control signal vT. If vT is greater than the threshold, then the switch is closed, otherwise the switch is open. If a non-zero threshold width is defined, then the switch conductance varies smoothly between off-state and on-state values as vT varies between threshold and threshold plus threshold width. The threshold width must be zero to enable switched linear solver optimizations. |
| SPST Switch (Three-Phase) | ee_lib/Switches & Breakers/SPST Switch (Three-Phase) | R2023a+ | The block represents a single-throw three-phase switch controlled by an external control signal vT. The switch common ports ~1 connect to ports ~2 when vT is above the threshold, and disconnect when vT is less than or equal to the threshold. |
