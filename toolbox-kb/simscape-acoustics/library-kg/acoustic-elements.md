---
type: Simulink Block Category
title: Acoustic elements
description: Fundamental acoustic lumped elements (6 blocks)
tags: [toolbox-kb, simscape-acoustics, compliance, inertance, resistance, switch, element]
status: stable
sources:
  - resource: matlab:acoustic_lib
source: toolbox_kb
managed_by: satk
library: Simscape Acoustics
kb_folder: simscape-acoustics
category: acoustic-elements
block_count: 6
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:49:46Z" }
---

# Acoustic elements

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Variable Acoustic Resistance | acoustic_lib/Acoustic Elements/Variable Acoustic Resistance | R2023a+ | Acoustic resistance with variable value — use for modeling adjustable damping or flow-dependent losses |
| Acoustic Compliance | acoustic_lib/Acoustic Elements/Acoustic Compliance | R2026b+ | Linear acoustic compliance (U = C*dP/dt) — use for modeling acoustic volumes that store pressure energy |
| Acoustic Inertance | acoustic_lib/Acoustic Elements/Acoustic Inertance | R2026b+ | Linear acoustic inertance (acoustic mass, P = M*dU/dt) — use for modeling air mass in ducts or ports |
| Acoustic Reference | acoustic_lib/Acoustic Elements/Acoustic Reference | R2026b+ | Acoustic reference with zero dynamic pressure — use as the required pressure reference in every acoustic network |
| Acoustic Resistance | acoustic_lib/Acoustic Elements/Acoustic Resistance | R2026b+ | Linear acoustic resistance (P = U*R) — use for modeling losses in acoustic networks |
| Acoustic Switch | acoustic_lib/Acoustic Elements/Acoustic Switch | R2026b+ | Acoustic switch that closes when a physical signal exceeds a threshold — use for opening or closing an acoustic path during simulation |
