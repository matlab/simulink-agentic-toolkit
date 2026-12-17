# Aggressive Reduction

Attempt to remove additional non-failed blocks one-by-one after connectivity-based reduction, keeping each removal only if the model still compiles AND the failed blocks retain their signal context.

## Process

For each candidate block not in the protected set, save state, delete the block (insert stubs at boundaries), and attempt a compile check. If compile succeeds, keep the removal. If it fails, undo (reload from last good save). Process blocks from leaves inward (deepest path first) — removing a leaf is less likely to cascade. A compile check per removal is cheap but does not prove the failure still reproduces; SKILL.md Step 6b re-inspects once after the whole pass and falls back to the pre-aggressive copy if a failure disappeared. When the user only provided failed block paths, Step 6b is skipped, so the result relies on the protected set and compile checks alone.

## Protected Set (NEVER remove)

The protected set defines the minimum signal context required to reproduce the SLCI failure. Removing any of these blocks risks making the failure non-reproducible even if the model still compiles.

- **The failed blocks themselves** — the blocks under SLCI inspection
- **Immediate neighbors of failed blocks** (one hop upstream and downstream) — these provide the signal context that creates the failure condition
- **All stub blocks inserted during reduction** — removing stubs leaves dangling ports
- **All Inport and Outport blocks reachable from a failed block** via signal connectivity — without these the model cannot receive stimulus or produce observable outputs during SLCI inspection. Exception: see Bus Input Pruning below.

## Bus Input Pruning

When a Bus Selector between a Bus Creator and a failed block selects only some bus elements, the Inports feeding the unselected elements are not part of the failure context. In aggressive mode, remove those Inports, reduce the Bus Creator's `Inputs` to the remaining elements, and, if the element names change, update the Bus Selector's `OutputSignals` to match. Keep the Bus Creator and Bus Selector themselves. Compile-check after the change; if it fails, undo it.

## Critical Guardrails

- If after aggressive reduction the model has zero Inports or zero Outports, the reduction has gone too far — undo the last removal(s) that eliminated the boundary blocks.
- **Restraint principle**: The goal is a minimal model that *reproduces the SLCI failure*, not the smallest possible model. A 9-block model that preserves the failure context is better than a 4-block model that compiles but loses the signal structure SLCI was inspecting.

----

Copyright 2026 The MathWorks, Inc.

----
