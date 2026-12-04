# Index Reduction path (transient initialization failure)

## Background

A transient initialization error (see Triage) can occur when the Simscape solver receives an unreduced high-index DAE.

A common root cause is that **index reduction did not engage** for one or more algebraic constraints in the model's SSC equations. To confirm it, switch to Projection and check whether the constraint count increases.

## Step 1 — Record baseline constraint count

See [Statistics Viewer reference](statistics_viewer.md) for the full API.

```matlab
stats1 = simscape.agentic.statistics_viewer_run(modelName);
summary1 = stats1.summary();
fprintf('Baseline constraints: %d\n', summary1.numConstraints);
```

Record `summary1.numConstraints` as the baseline (N1).

## Step 2 — Switch to Projection

Use `model_overview` to find the Solver Configuration block (reference block: `nesl_utility/Solver Configuration`). Then use `model_query_params` to read its current `IndexReductionMethod`.

If it is already `Projection`, stop: tell the user that the failure has a different root cause (see the "N2 == N1" causes in Step 3).

Otherwise, use `model_edit` (configure operation) to set `IndexReductionMethod` to `Projection`.

- **DerivativeReplacement** (default): Differentiates constraint equations analytically and adds the derived equations to the system. Usually faster. Can fail silently: the model compiles, but index reduction does not engage for the problematic constraint.
- **Projection**: Lets the solver integrate freely, then projects the solution back onto the constraint manifold at each step. Particularly effective for systems with fixed geometric constraints in Cartesian coordinates (e.g., pendulums, linkages, closed kinematic chains).

## Step 3 — Check constraint count after switching

```matlab
stats2 = simscape.agentic.statistics_viewer_run(modelName);
summary2 = stats2.summary();
fprintf('Constraints after Projection: %d\n', summary2.numConstraints);
```

Record `summary2.numConstraints` as the new count (N2).

**Interpretation:**

- **If N2 > N1:** Projection exposed constraints that DerivativeReplacement was not handling: a high-index problem that requires Projection. Go to Step 4.
- **If N2 == N1:** Switching to Projection did not change the constraint count. The transient initialization error is NOT caused by failed index reduction — the problem lies elsewhere. Use `model_edit` to set `IndexReductionMethod` back to its original value, and tell the user that this skill does not apply. Common alternative causes:
  - **Inter-component non-reducible high-index constraint:** Two components on the same node both define the across-variable from independent state variables. The error message identifies the conflicting components directly; don't write code to trace the wiring. Neither method can detect or reduce this. Fix: insert an algebraic element to break the constraint. If the constrained differential variable is an across variable, insert something in **series** (e.g., a Rotational Damper). If the constrained differential variable is a through variable, insert something in **parallel**. A damper is ideal: one linear equation relating through and across variables.
  - **Failed IC/CIC solve for reasons other than index reduction:** the initialization Newton iteration diverged. Use [`initialization_analyzer`](initialization_analyzer.md) to trace the state trajectory of each Newton iteration (for models with the local solver enabled, use [`variable_viewer`](variable_viewer.md) instead). A single run captures multiple solves (IC at t=0, plus CIC and re-solves after mode changes); call `analysis.solveEvents()` first to list them and pick the `solveIdx` that matches the failure time reported in the error message. Then call `analysis.stateTable(solveIdx)` and `analysis.suggestions(solveIdx)` — do not use the default `solveIdx=1` unless the failure is at t=0.

## Step 4 — Verify the fix

Re-simulate the model using `model_test` (or `evaluate_matlab_code` with `sim(modelName)`) to confirm the error is resolved.

Report to the user: the model has a high-index constraint that DerivativeReplacement was not reducing. Projection handles it correctly. The change is applied to the model in memory — leave it to the user to decide whether to save.

## Step 5 — Last resort

If none of the above resolves the issue, try enabling the local solver on the Solver Configuration block (`UseLocalSolver = 'on'`).

----

Copyright 2026 The MathWorks, Inc.

----
