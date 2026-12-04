# Discontinuous Inputs path

Event-time min-step violations and mid-sim transient initialization failures are both symptoms of the same underlying issue: a discontinuity forces the solver to re-initialize, and either the step size or Newton convergence fails at the discontinuity time. Do Steps 1–5 in order; try Stiffness-path fixes (e.g., parasitics) only if smoothing fails.

## Step 1 — Pin AbsTol and turn off auto-scale first

Often sufficient on its own. Use `model_query_params` to read the model-level `AbsTol` and `AutoScaleAbsTol`.

The Simscape-recommended default (set by `ssc_new`) is `AbsTol = 1e-3` with `AutoScaleAbsTol = off`. With `AutoScaleAbsTol = on`, the effective AbsTol tracks the running maximum of each state — once a transient spike widens `xmax`, AbsTol stays loose for the rest of the sim. The solver can then accept bad steps it never recovers from. It can also end up too tight if `xmax` is small, causing Newton to fail to converge on DAE re-solves after discontinuities. With `daessc`, `AutoScaleAbsTol` has no effect and `auto` behaves like AbsTol = RelTol, so this step changes little.

Use `model_edit` (configure operation) to set `AbsTol` to `1e-3` and `AutoScaleAbsTol` to `off`. `1e-3` (roughly `xmax · reltol` with `xmax = 1`) is only a starting point: tighter values like `1e-4` or `1e-5` are often better, as long as sim time and convergence stay acceptable. Suggest that the user tighten it step by step. If this fixes it, stop here.

## Step 2 — Find discontinuity sources with zero-crossing detection off

Use `model_query_params` to read the model's `ZeroCrossControl` and the `ZeroCross` parameter of the source blocks. Without zero-crossing (ZC) detection, the solver steps past the event without re-initializing, so it never solves for consistent states across the discontinuity. Fix: either enable ZC detection on the source block, or eliminate the discontinuity (e.g., replace `Pulse Generator` with `Signal Generator` using a square waveform — `Pulse Generator` is discrete and has a known Fixed-In-Minor quirk where the signal appears one-step-delayed to Simscape).

## Step 3 — Inspect the compiled sample times at each S-PS input

Run `simscape.agentic.spsInputSampleTimes(modelName)`. It compiles the model and returns each S-PS (Simulink-PS Converter) block, where Simulink signals enter the Simscape network, with the compiled sample time of its input. Fix only inputs that change near the failure; a constant signal needs no fix.

- `[T 0]` with T > 0 — discrete signal (discontinuous). Fix: insert a First Order Hold just before the S-PS converter. A First Order Hold needs a discrete input, so don't replace an upstream Zero-Order Hold: its input is usually continuous. Prefer this to the S-PS converter's input filtering, which needs a well-chosen time constant.
- `[0 1]` — Fixed-In-Minor. Still discontinuous (updates at minor time steps). If it comes from a Rate Transition with a discrete input, replace the Rate Transition with a First Order Hold, which then gets that discrete input.
- `[0 0]` — continuous, but it can still step, e.g. after a Switch, MultiPortSwitch, sharp lookup table, comparator, or a Data Store written by a discrete controller. For a mid-sim failure, log the S-PS inputs and look for jumps just before the failure ([S-PS input jumps](sps_input_jumps.md)). Fix: turn on the S-PS converter's input filtering, which starts from the input's initial value. A Transfer Function low-pass starts from 0, so it suits only signals that start at 0.

## Step 4 — Choose the smoothing time constant

For the input filter or the Transfer Function `1/(τ·s + 1)`, pick τ based on the physical bandwidth of what the signal represents:

- Match the controller sample period
- Or match the actuator response time (a real actuator can't follow a step anyway)

Too small → doesn't smooth enough to help the solver. Too large → sluggish response, loses genuine transient behavior.

## Step 5 — Apply and verify

Use `model_edit` to insert/replace the smoothing blocks, then use `model_test` (or `sim` via `evaluate_matlab_code`) to verify the simulation completes.

## When NOT to smooth

Do not smooth signals that represent physically real discontinuities — e.g., a valve command that should snap shut, a circuit-breaker trip, an impact event. For those, the mode change is real and the solver should re-initialize; investigate solver settings (`MaxModeIter`, `ConsistencyTolSource` — read/write with `model_query_params` and `model_edit` on the Solver Configuration block) or the physics instead. To see which state fails to converge in the re-initialization, run [`initialization_analyzer`](initialization_analyzer.md) and pick the `solveIdx` that matches the failure time. If the event blocks an ideal source (e.g., a flow source behind a closed valve), add a relief valve or leakage path; compliance alone (e.g., a Constant Volume Chamber) runs, but pressure keeps rising.

If none of the above resolves the issue, proceed to the [Stiffness path](stiffness_path.md) or the [Index Reduction path](index_reduction_path.md), depending on the error message. For a mid-sim failure, do the `[0 0]` jump check first.

----

Copyright 2026 The MathWorks, Inc.

----
