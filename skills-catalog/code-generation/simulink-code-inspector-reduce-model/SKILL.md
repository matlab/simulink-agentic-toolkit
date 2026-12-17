---
name: simulink-code-inspector-reduce-model
description: |
  Reduce a Simulink model to a minimal reproduction of SLCI inspection failures.
  Identify which blocks failed, then simplify the model by removing all blocks not
  connected to the failure — producing a compact, compilable model that still
  exhibits the same SLCI issues.
  Use when asked to: "reduce model for SLCI", "minimize model with SLCI failures",
  "isolate SLCI failing blocks", "simplify model for SLCI", "create minimal SLCI
  reproduction", "SLCI reduce".
  Works from SLCI inspection results, running the inspection first when asked.
  Does not diagnose why inspection failed, check compatibility, or anonymize the model.
license: https://www.mathworks.com/content/dam/mathworks/license/pmrl/license.md
metadata:
  author: MathWorks
  version: "1.0"
---

# SLCI Model Reduction

Produces a minimal Simulink model that still reproduces SLCI inspection failures — useful for debugging, bug reports, or further analysis.

## When to Use

- After SLCI inspection has been run and produces failures
- When the user wants to isolate which blocks are causing SLCI failures
- When preparing a model for a bug report (reduction step before optional sanitization)

## When NOT to Use

- For general model editing or building — use `simulink-build-model`
- When there are no SLCI failures to reproduce
- To run SLCI inspection — never use this skill just to inspect a model; it runs inspection only as a step of a reduction the user asked for
- To simulate or test a model — use `simulink-simulate-model` or `simulink-test-model`
- To find out *why* SLCI inspection failed (compatibility setting or known limitation) — use `simulink-code-inspector-trace-inspection-failure`
- To check whether a model is ready for SLCI inspection or fix configuration incompatibilities — use `simulink-code-inspector-check-compatibility`
- For sanitizing/anonymizing a model for external sharing — use `simulink-sanitize-model`; to share a reduced model, run this skill first, then sanitize the `_slci_minimal` output
- For writing the bug report document itself — use `simulink-file-toolkit-bug-report`, and reference the reduced model from the report

---

## Step 1 — Identify Failed Blocks

Use the failed block paths the user provides. Otherwise, discover them from the SLCI inspection results:

```matlab
addpath('<skillPath>/scripts');
results = slciIdentifyFailures(modelName);   % add 'ReportFolder', folder if the user gave one
```

**Inspection settings:** record any `slci.Configuration` settings the user specifies for the inspection — for example the report folder (`setReportFolder`), `setTopModel`, `setFollowModelLinks`, or `setTerminateOnIncompatibility`. They control what SLCI inspects and where it writes its results, so apply them whenever you run an inspection (case 2 below and Step 6b). SLCI does not save them in the model, so set them on every new `slci.Configuration` object. If the user gave a report folder, pass it to `slciIdentifyFailures` with `'ReportFolder'`.

Then:

1. **`results.isValid` is false and the user did not ask you to run the inspection:** present `results.errorMessage` and stop.
2. **There are no inspection results and the user asked you to run the inspection:** check that the original model compiles (Step 2) — if it does not, present the compile error and stop, because code generation and inspection cannot run. Otherwise run the inspection with the user's inspection settings and the report turned off (see Guardrails), and call `slciIdentifyFailures` again.
3. **`results.summary.failedCount == 0`:** tell the user that all blocks passed and stop.

Otherwise:

```matlab
failedBlockPaths = {results.failedBlocks.BlockPath};
```

See `references/step1-identify-root-cause.md` for detailed triage logic and status reference.

Verify each path exists using `model_query_params` to read the `BlockType` parameter. If any does not exist, **stop** and ask the user to confirm the invalid paths.

**Reduce only the models that contain failures.** The first segment of each failed block path is the model that contains it. When failures are inside a referenced model, reduce that referenced model, not the top model: run Steps 2–7 once for each model that contains failed blocks, with that model as the original. Leave every model without failures unchanged, including the Model blocks that reference a model being reduced. The report counts the blocks of the model it is given; it does not follow Model blocks.

---

## Step 2 — Create a Working Copy

Never modify the original model. The working copy IS the output artifact, saved in the current folder.

- **Check that the original compiles:** compile it once with `set_param(modelName, 'SimulationCommand', 'update')` — this does not modify or save it. Skip this if Step 1 already did it. If it does not compile, tell the user that the original has compile errors, so the reduced model may not compile and reproduction cannot be verified (code generation and inspection need a model that compiles), and ask whether to continue.
- **Name:** use `<model>_slci_minimal`. If that name is already taken — a loaded model, a file in the current folder, or any file of that name on the MATLAB path — add a suffix (`_slci_minimal_1`, `_slci_minimal_2`, ...) until it matches nothing. Never overwrite an earlier run's output.
- **Copy the file:** copy the original model's file to the new name with `copyfile`, make it writable, then load the copy. Do not use `save_system(model, newName)` — it renames the loaded original in memory instead of copying it.
- **Keep dependencies resolvable:** data dictionaries, referenced models, and libraries are found by name on the MATLAB path, not relative to the model file. If the original model's folder is not the current folder and not on the path, add it to the path.
- **Unsaved changes:** the copy is the saved file. If the original has unsaved changes, tell the user the reduction starts from the saved version.

---

## Step 3 — Reduce Model to Failure-Connected Blocks

Trace signal paths to identify which blocks are on the failing path, then remove everything else. Key reminders:

- Keep only blocks **between** failed blocks and their upstream sources — not everything connected to a failed block
- When crossing subsystem boundaries, match by Inport/Outport port **numbers**, not names
- Multiple Data Store Read/Write blocks can reference the same Data Store Memory. Only keep the Read/Write blocks that are on the failing path — remove the rest, even if they share the same store name
- Break library links only for subsystems where internal blocks need to be deleted — never for `'simulink/'` or `'built-in/'` blocks
- Delete lines connected to a block BEFORE deleting the block itself
- Insert stubs at signal boundaries (Inport stub for removed upstream, Outport stub for removed downstream)
- If in doubt, keep the block — over-retention is safer than breaking the model

---

## Step 4 — Reduce Internal Block Content

After Step 3, reduce the internals of kept MATLAB Function blocks and Stateflow charts **if they are failed blocks** (a failure inside one fails the block). In aggressive mode, or when the user asks for chart reduction, also reduce the internals of those that **directly feed a failed block** — keep only what produces the outputs connected to the failed path. Leave the internals of all other kept blocks unchanged.

### MATLAB Function Blocks

1. Read the block's script from its chart object: `chart = find(get_param(bdroot(blockPath), 'Object'), '-isa', 'Stateflow.EMChart', 'Path', blockPath); script = chart.Script;` (a MATLAB Function block has no `Script` block parameter).
2. From the SLCI results, determine what operation caused the failure — the `FailureDetails.CodeLines` of the block (see `references/step1-identify-root-cause.md`). For a block that only feeds a failed block, the targets are the outputs connected to the failed path.
3. Trace data dependencies backward from the failing operation to find the lines that contribute to it.
4. Remove lines that do not contribute (unrelated computations, helper functions not called by kept code). Keep the function signature, type declarations (`assert`, `coder.extrinsic`), and the minimum code path to the failing operation.
5. Assign non-failing outputs a trivial value (e.g., `y2 = zeros(...)`) and replace their downstream root-level Outport blocks with Terminator blocks.
6. Write the reduced script back with `chart.Script = newScript`.

### Stateflow Charts

**Be extremely conservative** — only remove elements that are completely separate from the failed path.

1. Use the Stateflow API to enumerate states and transitions: `rt = sfroot; chart = rt.find('-isa', 'Stateflow.Chart', '-and', 'Path', chartPath);`
2. From the SLCI results, determine which states or transitions failed — the `StateflowDetails` entries with `Failed == true` (see `references/step1-identify-root-cause.md`).
3. Decide what to keep:
   - **Chart has failed elements:** keep (a) every state and transition on a path from the default transition to a failed element, including the source and destination states of each failed transition; (b) any transition that shares a source or destination junction with a failed transition, and any state that contains a failed sub-element; (c) states and transitions that write data a failed element **reads**. Remove everything else except the elements protected by item 4 — writing the same output as a failed element is not, by itself, a reason to keep a state. If unsure whether an element feeds a failed element, keep it.
   - **Chart has no failed elements** (it only feeds a failed block): keep the states and transitions that write the outputs feeding the failed block, plus the source state of every transition into them (including back-edges). Remove states outside that set.
4. Never remove default transitions, unconditional fallthrough transitions, or transitions that write to chart outputs. This rule takes priority over item 3: such a transition is kept even when item 3 would remove it.
5. To remove a state, box, or function, delete everything inside it first — deleting only the container moves its contents up to the parent. After removing transitions, delete only junctions that have **no remaining** incoming or outgoing transitions. Remove `Local`-scope data only if the variable name does not appear in any remaining transition or state label.
6. Keep the chart interface (inputs, outputs, events) intact. If compilation fails after reduction, **restore the last removed element** — never remove chart inputs, outputs, or data to work around the error.

---

## Step 5 — Aggressive Reduction (optional)

Only when the user asks for aggressive or maximum reduction — never on your own, however large the reduced model is. See `references/aggressive-reduction.md` for the process and protected set definition. Before starting, save the reduced model and copy its file to `<newModelName>_pre_aggressive.slx` in the same folder — Step 6b returns to it if the aggressive result no longer reproduces the failure. Delete the copy after Step 6b.

---

## Step 6 — Compile, Reroute Lines, and Save

Compile the reduced model in its own `evaluate_matlab_code` call, so the result is a clear pass or fail:

```matlab
set_param(newModelName, 'SimulationCommand', 'update');
```

- **Passes:** print exactly `Compile verification: PASSED`.
- **Fails, and the original compiled (Step 2):** the reduction caused the error. Fix it and compile again, up to 3 times, and record each fix for `'CompilationFixes'` (Step 7). After aggressive reduction, restore `<newModelName>_pre_aggressive.slx` instead of fixing. If it still fails, present the error and ask the user whether to stop or write the report as is.
- **Fails, and the original did not compile:** do not fix it. Present the errors, skip Step 6b, and write the report with `'OriginalCompiles', false`.

Then reroute the remaining signal lines and save, without moving any block:

- **Keep every block where it was in the original.** A full layout moves every block away from its original position, which makes the reduced model hard to diff against the original. Do not use `model_edit` layout — it re-places blocks.
- **Reroute the lines.** Removing blocks leaves lines that run across the gaps or through other blocks, which makes the model hard to inspect manually. Rerouting them keeps the model easy to follow and leaves the block positions unchanged, so it can still be diffed easily.

```matlab
lines = find_system(newModelName, 'FindAll', 'on', 'Type', 'line');
try
    Simulink.BlockDiagram.routeLine(lines);
catch                                    % e.g. lines inside a locked library link
    for k = 1:numel(lines)
        try, Simulink.BlockDiagram.routeLine(lines(k)); catch, end
    end
end
save_system(newModelName);
```

Offer a full layout only if the user asks for one.

---

## Step 6b — Verify the Failure Still Reproduces

**Skip this step** and write the report with `'Reinspection', "not run"` (Step 7), telling the user that reproduction was not verified, when:
- the reduced model does not compile (code generation and inspection cannot run), or
- the user gave failed block paths without inspection results. Their environment often cannot run the inspection, so do not run SLCI to check them.

**Ask first when the original inspection was long.** If `minutes(duration(results.inspectionTime)) > 30`, ask the user whether to verify: say how long the original took, and that the reduced model usually inspects faster. If they decline, skip as above. If `results.inspectionTime` is empty (older releases), verify without asking.

**Inspect** the reduced model with the same inspection settings as the original (Step 1), code generation on, and the report turned off (see Guardrails). Do not reuse the code location settings (`setCodeFolder`, `setCodePlacement`) — this step generates new code for the reduced model:

```matlab
config = slci.Configuration(newModelName);
% apply the user's inspection settings from Step 1, for example:
% config.setTopModel(false); config.setFollowModelLinks(true); config.setReportFolder(reportFolder);
config.setGenerateCode(true);
if ismethod(config, 'setIsReportGeneration'), config.setIsReportGeneration(false); end
config.inspect();
reducedResults = slciIdentifyFailures(newModelName);   % add 'ReportFolder', reportFolder if set
```

An original failure still fails if a block at the same path relative to the model is in `reducedResults.failedBlocks`, even with a different status. New failures are expected and do not matter here.

- **Every original failure still fails:** continue to Step 7.
- **One no longer fails, after aggressive reduction:** `close_system(newModelName, 0)`, copy `<newModelName>_pre_aggressive.slx` over the reduced model's file, load it, and inspect again. Then delete the copy.
- **One no longer fails, after simple reduction** (or after restoring the pre-aggressive copy): do not present the model as a reproduction. Write the report (Step 7), tell the user which failures disappeared, and stop.

---

## Step 7 — Write the Reduction Report

Write the report with `slciWriteReductionReport`. It computes the block counts and lists, the compile status, the re-inspection result, and the MATLAB Function and Stateflow changes itself — do not write these by hand:

```matlab
r = slciWriteReductionReport(modelName, newModelName, ...
    'FailedBlocks', results.failedBlocks, ...       % or failedBlockPaths
    'KeptReasons', {blockPath, reason; ...}, ...
    'RemovedReasons', {blockPath, reason; ...}, ...
    'CompilationFixes', ["..."], ...                 % "" if none
    'ReducedFailures', reducedResults);              % only if Step 6b ran
```

- `KeptReasons`: blocks kept for a specific reason (feedback loop, bus source, subsystem port).
- `RemovedReasons`: blocks removed despite an apparent link to the failed path (a Goto/From with the same tag but different visibility, another reader of the same Data Store, an unselected bus element).
- `'Reinspection', "not run"` is the default when `ReducedFailures` is not given; `'OriginalCompiles', false` records that the original does not compile (Step 2); `'OutputFile'` writes the report elsewhere.

If `r.compileStatus` is `FAILED`, present `r.compileMessage` to the user. `r` also holds `file`, `originalCount`, `reducedCount`, `kept`, `removed`, `added`, `codeChanges`, and `chartChanges` — the same data as the report.

The report (`<newModelName>_report.md`) is the authoritative record. Give the user a Markdown link to it (for example `[myModel_slci_minimal_report.md](myModel_slci_minimal_report.md)`) with a short summary — do NOT print its tables or block lists inline. If aggressive mode did not run, say in one sentence that it can reduce the model further if the user asks.

---

## Guardrails

- **Always use the MATLAB MCP tools** (`evaluate_matlab_code`, `model_read`, etc.) — never invoke MATLAB from `Bash`
- **Direct API use is limited to MCP gaps** — the `Script` property of a MATLAB Function block's `Stateflow.EMChart` object, the Stateflow API for chart internals, `Simulink.BlockDiagram.routeLine`, and `SimulationCommand update` are intentional here (no MCP tool covers them); use `model_edit` for everything else, including deleting blocks and lines
- **Never modify the original model** — always work on a copy. Never save the original, even if MATLAB prompts you to (for example, "Save the model to remove this notification")
- **Never close models that are already open, and never overwrite an existing model or file** — use incremented names (Step 2)
- **Compile check is mandatory** (Step 2 for the original, Step 6 for the reduced model) — never generate code or run inspection on a model that does not compile
- **Verify reproduction when failures came from SLCI results** (Step 6b) — unless the original inspection took longer than 30 minutes and the user declines verification; never present a model as a reproduction when an original failure no longer fails, or when verification was skipped without saying so; never run SLCI when the user only provided failed block paths
- **Turn off the SLCI inspection report when the release supports it** — whenever you run an inspection (Step 1 or Step 6b), call `config.setIsReportGeneration(false)` before `config.inspect()` if `ismethod(config, 'setIsReportGeneration')` is true; otherwise run `config.inspect()` as is. `slciIdentifyFailures` reads everything it needs from the verification results file, so the report only adds inspection time
- **Always write the reduction report** (Step 7) — the reduction is not complete until `<newModelName>_report.md` exists
- **Preserve failed blocks** — never delete or modify any block in the `failedBlockPaths` list, except for the internal reduction of MATLAB Function blocks and Stateflow charts in Step 4
- **Handle errors gracefully** — if a single block cannot be queried or deleted (permissions, protected subsystems), skip it and continue

----

Copyright 2026 The MathWorks, Inc.

----
