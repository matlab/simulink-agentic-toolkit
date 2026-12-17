# Step 1 Reference: Identify Failed Blocks from SLCI Inspection Results

## Identify Failures

`results = slciIdentifyFailures(modelName)` (SKILL.md Step 1) reads the results of a loaded model.

### Result Triage

Three possible outcomes:

#### Preconditions Failed (`results.isValid == false`)
Present `results.errorMessage` to user and **STOP**. One exception: if there are no inspection results and the user asked you to run the inspection, run it and call `slciIdentifyFailures` again — then stop if there are still no results or no failures. Common causes:
- Model not loaded — ask user to open it
- No inspection results — if the user asked you to run the inspection, generate code and run it with the inspection settings the user specified and the inspection report turned off where supported (see the SKILL.md guardrails); otherwise tell the user no results were found and ask them to run the inspection

#### Inspection Passed (`results.isValid == true` AND `results.summary.failedCount == 0`)
Inform user all blocks passed inspection — there is no root cause to identify. **STOP**.

#### Inspection Has Failures (`results.summary.failedCount > 0`)
Present a short failure summary (failed block paths and statuses), then continue to reduction. Do not wait for confirmation — the user has already asked for a reduction, and it works on a copy.

The `results` struct contains:
- `results.overallStatus` — `'PASSED'`, `'FAILED'`, or `'UNKNOWN'`
- `results.failedBlocks` — N×1 struct array with fields:
  - `Name` — block display name
  - `BlockPath` — full Simulink block path (usable with `model_query_params` or `model_read`)
  - `Status` — raw DMR status (e.g. `FAILED_TO_VERIFY`, `UNABLE_TO_PROCESS`)
  - `StatusText` — human-readable description (e.g. "Failed to verify")
  - `FailureDetails` — struct array, one entry per failed output slice (see below)
  - `StateflowDetails` — struct array for Stateflow charts, one entry per state or transition; empty for other blocks (see below)
- `results.summary.totalCount` — total inspected blocks
- `results.summary.failedCount` — number of failed blocks
- `results.summary.verifiedCount` — number of verified blocks
- `results.reportFolder` — path to the SLCI report folder

### Failure Details (MATLAB Function blocks and other blocks)

`results.failedBlocks(k).FailureDetails` lists each output slice that did not verify:

| Field | Content |
|---|---|
| `SliceName` | Output/slice identifier |
| `Status` | Slice-level status text |
| `Reason` | Human-readable failure reason |
| `CodeLines` | Struct array of the generated-code lines that failed: `File`, `StartLine`, `EndLine`, `Code`, `Status`, `Reason` |

Use `CodeLines` to find the failing operation inside a MATLAB Function block (Step 4).

### Stateflow Details

`results.failedBlocks(k).StateflowDetails` lists every state and transition in a failed chart:

| Field | Content |
|---|---|
| `Name` | State or transition display name (transition label) |
| `Type` | `'State'`, `'Transition'`, `'GraphicalFunction'`, `'TruthTable'`, or `'Other'` |
| `Status` | Status text |
| `SSID` | Stateflow `SSIdNumber`; match it to chart objects with `chart.find('SSIdNumber', ssid)` |
| `Failed` | `true` if the element failed inspection; verified and justified elements are `false` |

The failed Stateflow elements for Step 4 are the entries with `Failed == true`.

## Status Reference

| Status | StatusText | Meaning |
|--------|-----------|---------|
| FAILED_TO_VERIFY | Failed to verify | Generated code could not be matched to model behavior |
| UNABLE_TO_PROCESS | Unable to process | Block is unsupported or blocked by upstream failure |
| PARTIALLY_PROCESSED | Partially processed | Some verification slices passed, some failed |
| VERIFIED | Verified | Block passed SLCI inspection |
| JUSTIFIED | Justified | Block failed but has a user-provided justification |

## Guardrails

- **Read-only** — never modify the model or its inspection results
- **Always call `slciIdentifyFailures` first** — do not manually query DMR files
- If the function throws an error, present the error message clearly
- Present block names exactly as returned — do not truncate or modify them

----

Copyright 2026 The MathWorks, Inc.

----
