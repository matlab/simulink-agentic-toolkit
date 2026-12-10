---
name: simscape-diagnose-simulation-error
description: "Triage Simscape simulation errors and solver warnings and dispatch to the appropriate diagnostic surface. Covers transient/runtime failures — minimum step size violations (\"unable to reduce the step size without violating minimum step size\"; stiffness, parasitics, event-time), transient initialization failures, and index reduction (\"Cannot solve for one or more variables\"), including errors that appear only with run-time parameters. Use whenever a Simscape model fails to simulate or warns while simulating, or the user asks what such an error or warning means or what causes it, even with no model attached, if the user doesn't quote the message, or if it only shows up after you run the model or read a warnings log. Load it before you explain the cause or attempt a fix."
license: https://www.mathworks.com/content/dam/mathworks/license/pmrl/license.md
metadata:
  author: MathWorks
  version: "0.3.2"
---

Diagnose the simulation error for a Simscape model. In the code below,
`modelName` is the name of that model.

In your answer, quote the tool results your diagnosis rests on (e.g. the
compiled sample times, or the stiffest row with its time, λ and coefficient).
Don't re-run fixes the user says they already tried.

If switching `IndexReductionMethod` to Projection left the constraint count
and the error unchanged, in your run or the user's, failed index reduction is
not the cause. Say so, and don't recommend Projection. If you changed
`IndexReductionMethod`, set it back with `model_edit`. For the likely causes,
see Step 3 of the [Index Reduction path](references/index_reduction_path.md).

## When to Use

When a Simscape model hits "min step size" violations (stiffness, parasitics, event-time), "transient initialization failed to converge", "Cannot solve for one or more variables, including dynamic variable derivatives", or "stepsize control for transient solve".

## When NOT to Use

- Errors in custom .ssc source (parse, unit, equation count, validation): use `simscape-write-language-code`.
- Building or editing a model that has no simulation error: use `simulink-build-model`.

## Setup

The diagnostic API is bundled with this skill as MATLAB packages under
`scripts/+simscape/+agentic`. Use `evaluate_matlab_code` with `project_path`
set to this skill's `scripts/` folder so MATLAB resolves the
package-qualified calls (e.g. `simscape.agentic.statistics_viewer_run(...)`).
Don't `addpath` `scripts/`. Because `project_path` also makes `scripts/` the
current folder, a model that uses `.ssc` files from its own folder fails to
compile (`Unrecognized function or variable`): `addpath` the model's folder first.

Keep warnings on when you check a fix (use `evalc` to shorten the output
instead): after `warning('off','all')`, Simulink records no warnings, so a fix
that didn't work looks like it did. If the script errors, they stay off for the
rest of the session.

Don't write MATLAB code to trace the wiring (e.g. `find_system` or
`PortConnectivity` loops): even on a small model it can hang MATLAB until the
session closes. Start from the components named in the error message. To
follow a signal upstream, e.g. from a Simulink-PS Converter to its source
block, use `model_read`.

Don't run tight-tolerance "reference" sims to check accuracy: on stiff models
they can take many minutes.

## Triage: Which path to follow?

Messages on large models can run to thousands of characters, with the key phrase buried after long lists of variables or components. Don't read them end-to-end: scan for the keywords below and check the rules in the order listed; follow the first rule that matches. For a path, open its file and follow its steps in order:

- If it mentions **"Event iteration failed to converge within the iteration limit"** → the cause is mode chattering, not a discontinuity or index problem. This skill does not apply. Report to the user that the failing component's mode transition logic is entering an infinite loop and needs review.
- If it mentions **"min step size"** at an event time (Step block firing, mode change), OR **"transient initialization failed to converge"** mid-simulation (not at t=0; treat a time like 2.2e-308 as t=0) → start with the **Discontinuous Inputs** path: [references/discontinuous_inputs_path.md](references/discontinuous_inputs_path.md)
- If it mentions **"transient initialization failed to converge"** at **t=0** (or a time like 2.2e-308), **"cannot solve for one or more variables"**, or **"problems possible for transient initialization"** → start with the **Index Reduction** path: [references/index_reduction_path.md](references/index_reduction_path.md)
- If it mentions **"high stiffness"**, **"min step size"**, or **"step size control"** and is NOT clearly tied to an event → start with the **Stiffness** path: [references/stiffness_path.md](references/stiffness_path.md)
- If none of these match (e.g. an undefined variable or a dimension mismatch) → no path applies. Report the error to the user and fix it directly, without starting a path.

----

Copyright 2026 The MathWorks, Inc.

----
