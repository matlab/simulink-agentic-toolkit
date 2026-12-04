# Stiffness path (min step not at event time)

## Step 1 — Collect blocks with nonzero parasitic parameters

Run `simscape.agentic.parasiticParameters(modelName)`. It finds the parasitic parameters of all blocks and returns every nonzero value with its block, `ReferenceBlock`, parameter name, and unit, smallest first. Do not iterate a per-state table.

Each parasitic creates a time constant ε, e.g. ε = L·g for a parallel conductance on an inductor, ε = r·C for a series resistance on a capacitor. If ε is much smaller than the simulation step size (e.g., ε ≤ 1e-6 s), the parasitic introduces a fast mode. The equation is `ε·ẋ = -x`, which decays as exp(-t/ε) — the solver interprets this as a discontinuity.

## Step 2 — Group by (library block, parasitic value); order smallest first

Bucket the records from Step 1 by **(`ReferenceBlock`, parasitic value)** — instances of the same library block with the same parasitic value form one group, even if the blocks have different names. Zero the whole group in one run: if you zero only one instance, the others keep the same fast mode and the warning stays. Sort groups by parasitic value, smallest first. The smallest value gives the fastest mode, the most likely culprit.

Splitting on value keeps an outlier instance from hiding behind the others.

## Step 3 — Zero one group at a time

For each group, in smallest-first order (if the stiffness results or the circuit point to a group, test it first):

1. Zero every instance in the group and simulate.
2. Interpret:
   - **Sim runs cleanly, model no longer stiff** — the fast mode came from this group. The Stiffness path succeeded. In your answer, list every group (blocks, parameter, value) with its test result, and which parasitics you zeroed; restoring them is the user's decision.
   - **Sim runs cleanly, model still stiff** — the group is not the cause. Restore every instance in the group and continue to the next group.
   - **Singular Jacobian or index reduction error** — at least one instance in the group is structurally required. Restore every instance in the group and continue to the next group.

If no group yields a non-stiff sim, proceed to Step 4.

## Step 4 — If parasitics are not the cause, query Simscape Stiffness

Seed the query with the failure time from the warning message — this is essential for hanging simulations, where the solver never accepts a step at the failure region:

```matlab
% TEMPLATE — not executable
tFail = <failure time>;
[data, simError] = simscape.agentic.stiffness_analyzer_run(modelName, tFail);
```

The wrapper enables stiffness detection, seeds it with `tFail`, and runs the model, catching the expected failure at `tFail`.

If `simError` is not empty, the simulation errored. Tell the user and quote the message, then continue with the rows in `data`.

Each row of `data` reports a stiff state pair with fields including `.stiffness` (the eigenvalue), `.variable`, `.block`, `.coefficient`, and `.location`. The `.block` field points at the source of the fast mode.

See [Stiffness Analyzer reference](stiffness_analyzer.md) for the full API.

## Step 5 — Interpret the eigenvalue rows and pick a fix

**1. Convert `λ` to a decay timescale and sanity-check retuning.**

The `.stiffness` field is the fast-mode eigenvalue reported by Simscape's stiffness detection. The parasitic mode's decay time constant is `τ ≈ 1 / |λ|`. Compare `τ_min = 1/|λ|_max` to the fastest genuine physical timescale the model needs to resolve — the inner control loop, the fastest actuator, whatever is intentionally fast in the physics. If `τ_min` is many orders of magnitude below that, the fast mode is a numerical artifact and retuning is safe. If it's close, retuning may distort real dynamics.

Simulink's MinStep floor scales as `eps(t)` — approximately `t · 2.2e-16`. The earliest absolute time at which the solver can resolve a mode of eigenvalue `|λ|` (needing ~3 samples) is roughly `t_fail ≈ 1 / (3 · |λ| · 2.2e-16)`. Use this to pick a target: choose `|λ|_target` so `t_fail_target` is well past the simulation stop time. This is a lower bound — MinStep violations can also arise from coupled groups (see next step) that this single-mode formula does not predict.

**2. Group rows by |λ| — coupled modes must be retuned together.**

Sort rows by `|λ|` descending. If the top row is >10× larger than the next → single-block fix, act on that `.block` alone. If the top 2–N rows share the same `|λ|` (within a factor of ~2) → coupled group, act on all their `.block`s together. Retuning only part of such a group leaves the MinStep violations.

**3. Map `.block` to the actual dialog parameter that controls the mode.**

`.coefficient` gives the parasitic's signed magnitude (e.g. `-2e-11`), not its unit or type. Read the block's `DialogParameters` and look for names containing `C`, `L`, `R`, `G_parasitic`, `R_parasitic`. Each parameter has a `<name>_unit` sibling (e.g. `c_unit = 'F'`, `l_unit = 'H'`); read it with `model_query_params` to confirm the parameter type. The retune direction depends on what the parameter sits against, not on its name:

- **Capacitance** or **inductance** (`C`, `L`) → **raise** to slow the mode.
- **Series resistance** (`r`, `R_parasitic`) → **raise** against a capacitance (τ = R·C), **lower** against an inductance (τ = L/R).
- **Parallel conductance** (`g`, `G_parasitic`) → **lower** against a capacitance (τ = C/G), **raise** against an inductance (τ = L·G).

Unsure (e.g. `G_parasitic` on a current source)? Change it 10×, re-run the analyzer, keep the direction that lowers |λ|.

Prefer to retune parasitic terms over main capacitances/inductances when both are candidates: main `C` and `L` values are design choices, while `G_parasitic` and `R_parasitic` are usually left at defaults.

Scale the parameter to move `τ` in the chosen direction by the ratio `|λ|_current / |λ|_target`. Example: `|λ|_current = 7.6e12`, `|λ|_target = 1e6` ⇒ ratio 7.6e6. Raise by multiplying (`C_new = C_old · 7.6e6`), lower by dividing (`G_new = G_old / 7.6e6`).

After retuning, re-run the stiffness detection. If `|λ|_max` dropped by roughly the expected ratio, the fix landed. If it rose, reverse the direction. If it didn't move, the parameter may be unused in this block configuration, or the group is larger — expand.

## Step 6 — If stiffness is inconclusive or the user can't change the parameters, try variable scaling

See [Variable Scaling Analyzer reference](variable_scaling_analyzer.md) and [Nominal Values reference](nominal_values.md) for the full API.

1. Run the Variable Scaling Analyzer:
   ```matlab
   scaling = simscape.agentic.variable_scaling_analyzer_run(modelName);
   T = scaling.scalingTable();
   disp(head(T(T.IsFlagged, :), 20))   % flagged states, at most 20
   ```
2. Check suggestions:
   ```matlab
   msgs = scaling.suggestions();
   disp(msgs')
   ```
3. If any state is flagged (`IsFlagged`), set nominal values for its unit, even if nominal values are already on. New models have them on by default, so the suggestions may not ask you to enable them.
   - Read the `MinData` and `MaxData` columns to find the operating magnitude of the flagged states. Skip states whose unit is `unknown` or `1`.
   - Set the nominal value of each unit to the order of magnitude of the operating point (e.g., 100 V, 10 A). Tell the user that every state with that unit is now checked against AbsTol × nominal value (e.g., 1e-3 × 100 V = 0.1 V) and that other units keep AbsTol.
   ```matlab
   N = simscape.agentic.nominal_values_get_nominal_values(modelName);
   N.Value(N.Unit == "V") = "10";   % add a row if the unit is not in the table
   simscape.agentic.nominal_values_set_nominal_values(modelName, N);
   simscape.agentic.nominal_values_set_nominal_enabled(modelName, true);
   ```
4. Re-run to verify the warning is gone

----

Copyright 2026 The MathWorks, Inc.

----
