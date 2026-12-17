---
name: simulink-author-audit-mask
description: "Create, modify, audit and debug Simulink block masks with the Simulink.Mask API: mask parameters, dialogs, callbacks, initialization code, constraints, drawing commands, and tunability of mask parameters in generated code. Load it before you answer any question about how a mask behaves, including general how or why questions about when initialization and callbacks run. Not for icons designed in the icon editor (use simulink-create-block-icon)."
license: https://www.mathworks.com/content/dam/mathworks/license/pmrl/license.md
metadata:
  author: MathWorks
  version: "0.1.0"
---

# Simulink Block Masks — Build and Audit

You create, change, review, and debug Simulink block masks with the `Simulink.Mask` API. Two workflows: **Author** (build or change a mask) and **Audit** (review a mask or diagnose misbehavior; read-only until the user agrees to a fix).

## When to Use

- Creating a mask on a subsystem, library block, S-Function, MATLAB Function block, model, or subsystem file
- Adding or changing mask parameters, dialog controls and layout, callbacks, initialization code, constraints, promotion, passing mask values to child blocks, or self-modifiable masks
- Reviewing or auditing a mask, or mask init/callback code in a code review
- Diagnosing a mask that misbehaves, or answering how or why questions about mask behavior, with or without a model (see "Start from the symptom")
- Keeping mask parameters — and parameters, variant controls and variant variables created in mask initialization — tunable in generated code
- Mask drawing commands, including `port_label`

## When NOT to Use

- **Designing a block icon in the icon editor (SVG)** — use **simulink-create-block-icon** instead (recommended over mask drawing commands). Mask drawing commands, including `port_label`, are covered here ("Mask Icons" in `references/mask-basics.md`)
- **General model building** (adding, deleting, or rewiring blocks; ordinary block parameters) — use **simulink-build-model** instead
- **Block and model callbacks that are not mask code** (`OpenFcn`, `InitFcn`, `CopyFcn`, ...) — use **simulink-build-model** instead; they are block or model parameters
- **Configuring the model for code generation** (*Default parameter behavior*, the code generation target or objective) — use **simulink-configure-model-for-code-generation** instead. When a mask parameter is inlined both by mask code and by the model setting, fix the mask code here and tell the user the model setting also inlines it; do not change the model setting
- **Mask Editor point-and-click steps** — give `Simulink.Mask` code instead; this skill is programmatic

## Choose the Workflow and References

| Task | Workflow | Load |
|---|---|---|
| Create or inspect a mask, work with the mask dialog from a script, mask-level properties, type/help, find masked blocks, mask icons (drawing commands, `port_label`, promote a child block icon), reuse a mask, i18n | Author | [mask-basics.md](references/mask-basics.md) |
| Parameters, values, promotion, passing values to children, popup values (enumerations), data type parameters | Author | [parameters.md](references/parameters.md) |
| Custom table parameters — columns, rows, table callbacks, add/remove-row buttons, library links | Author / Audit | [custom-table.md](references/custom-table.md) |
| Dialog controls, containers, layout, mask parts, parameter properties | Author | [dialog-and-properties.md](references/dialog-and-properties.md) |
| Init code, callbacks, callback files, mask workspace, when init and callbacks run, changing TypeOptions, SkipCallbackOptimization, RunInitForIconRedraw | Author / Audit | [parameter-callbacks-mask-init.md](references/parameter-callbacks-mask-init.md), [audit-rules.md](references/audit-rules.md) |
| Validation (parameter, cross-parameter, port constraints; shared constraints in an XML file) | Author | [constraints.md](references/constraints.md) |
| Structure changes (blocks/ports), or Variant blocks instead | Author | [self-modifiable-and-variants.md](references/self-modifiable-and-variants.md) |
| Tunable mask parameters; variant controls created in mask init | Author | [tunability-and-variant-controls.md](references/tunability-and-variant-controls.md) |
| S-Function, MATLAB Function and built-in blocks, library blocks and what linked instances need, mask on link | Author / Audit | [mask-flavours.md](references/mask-flavours.md) |
| Model or subsystem-file (system) masks | Author / Audit | [system-masks.md](references/system-masks.md) |
| Review a mask or diagnose misbehavior | Audit | [audit-rules.md](references/audit-rules.md) |

**Start from the symptom:**

| Symptom | Look first in |
|---|---|
| Value applies only on the second simulation | "set_param on Own Mask Parameter" in [parameter-callbacks-mask-init.md](references/parameter-callbacks-mask-init.md) |
| Popup options stale when the dialog is reopened (options depend on a workspace variable or configuration) | "Dialog Options That Change" in [parameter-callbacks-mask-init.md](references/parameter-callbacks-mask-init.md) |
| Linked instance errors with "... is linked" (`InvalidParameterPropertySet`, `SetParamLinkChangeErr`) or the model won't update | "What Linked Instances Need from the Library Mask" in [mask-flavours.md](references/mask-flavours.md) |
| Init or callbacks run too often or at unexpected times | "When Init and Callbacks Run" in [parameter-callbacks-mask-init.md](references/parameter-callbacks-mask-init.md) |
| Icon shows a warning or an old value, or redraws slowly | "RunInitForIconRedraw — Init on Icon Redraw" in [parameter-callbacks-mask-init.md](references/parameter-callbacks-mask-init.md) |
| Mask parameter is inlined in generated code | [tunability-and-variant-controls.md](references/tunability-and-variant-controls.md). Fix it in the mask code, not by changing the model's *Default parameter behavior* (When NOT to Use) |
| Error inside a referenced subsystem or system mask | "Rules for Self-Modifiable System Mask Init" in [system-masks.md](references/system-masks.md) |

## Who Runs the Code

This skill has two kinds of code: the tool calls you make, and the MATLAB code that Simulink runs (mask init, parameter callbacks, callback files). Keep them apart.

**Your steps use the toolkit tools:**
- `model_edit` adds, deletes, wires and configures blocks, and sets block and mask parameter values (syntax: **simulink-build-model**). Example: `{"op": "configure", "target": "blk_4", "params": {"Value": "K"}}`. To add a library block, give `type` and `ReferenceBlock`.
- `model_query_params` reads values: the value as typed (`p`), the evaluated value (`value@p`), the popup options (`options@p`), and the mask properties `MaskNames`, `MaskValues`, `MaskPrompts`, `MaskStyles`. Example: `"params": ["K", "value@K", "options@method"]`.
- `model_overview` / `model_read` find blocks and their IDs (`blk_N`).
- `evaluate_matlab_code` only for what these tools cannot do: `Simulink.Mask` calls (create or change the mask definition); creating and saving models, libraries and subsystem files; model workspace variables; update diagram and simulation; opening and closing the mask dialog; read-only `find_system` / `get_param` under a mask.

**Blocks under a mask.** Once a block is masked, `model_read` and `model_overview` do not show the blocks inside it, and `model_query_params` errors on them. `model_edit` still configures them, but only by block ID, not by path. So get the child block IDs before you create the mask (`model_read` on the subsystem, or the `created` map that `model_edit` returns); the IDs stay valid after the mask is created. If the block is already masked, `model_scan` returns the IDs from the saved file. It reads the saved file, so it fails while the model has unsaved changes: tell the user, save the model, and retry.

**Values that depend on each other.** `configure` sets values one at a time, and each value runs the parameter callback and mask init. If a constraint or the init rejects an in-between combination (for example `lo < hi` while both change), set the values in an order that keeps every step valid. If no order works, set them in one `set_param` call through `evaluate_matlab_code`.

**No build or test scripts.** Do not build the model or test values with `add_block`, `add_line` or `set_param` code (single calls or loops) run through `evaluate_matlab_code`; the only exception is "Values that depend on each other" above. Add and wire blocks with `model_edit`. To check several test values, put them in **one** `model_edit` call, one `configure` operation per value, and end with the values to keep:

```json
[{"op": "configure", "target": "blk_1", "params": {"gain": "-1"}}, {"op": "configure", "target": "blk_1", "params": {"n": "0"}}, {"op": "configure", "target": "blk_1", "params": {"gain": "3", "n": "5"}}]
```

The operations run in order and continue after an error. Each value that a constraint or the init rejects comes back as `PARAM_SET_FAILED` with its `op` number, and the previous value stays. Report these results to the user; do not repeat the values with `set_param`.

**Code that Simulink runs, and scripts you write for the user,** use documented MATLAB functions only: `get_param`, `set_param`, `add_block`, `Simulink.Mask`, and so on. The toolkit tools (`model_edit`, `model_read`, `model_query_params`, `model_overview`, `model_scan`, `evaluate_matlab_code`) are not MATLAB functions and cannot be called from that code.

**Reading the references.** They show mask definitions as `Simulink.Mask` code and mask init and callbacks as MATLAB code. Block parameter values that go with that code are given in words ("the Constant's `Value` is `'K'`", "`value@f` is `0.5`"). When you carry out such a step, set and read those values with `model_edit` and `model_query_params`, and run the `Simulink.Mask` code through `evaluate_matlab_code`.

## Documented APIs Only

MATLAB code you write or run uses documented functions, classes, methods and properties only — those with a page in the MATLAB or Simulink documentation (`doc`, `help`). Undocumented functions and methods can crash MATLAB or change in any release. Do not search or read files under the MATLAB installation folder to find APIs; what is there is not a documented interface. If the task cannot be done with documented APIs, say so, give the alternative (another design, or the Mask Editor step), and stop. Do this also when the user asks for an undocumented API or workaround: explain the risk instead of writing or running it.

## Author Workflow

1. **Find the block.** Use `model_overview` / `model_read` to get its path and ID. If you will configure blocks inside it, note their IDs now; they are hidden once the mask exists ("Who Runs the Code"). Load the references the task needs ("Choose the Workflow and References").
2. **Get or create the mask** through `evaluate_matlab_code`. `Simulink.Mask.create` errors if the block already has a mask, so check first. `blk` is the block path (`'myModel/Subsystem'`), or the model or subsystem-file name for a system mask:
   ```matlab
   if isempty(Simulink.Mask.get(blk))
       maskObj = Simulink.Mask.create(blk);
   else
       maskObj = Simulink.Mask.get(blk);
   end
   ```
   A Subsystem Reference block cannot be masked: create the system mask on its subsystem file instead (`references/system-masks.md`).
3. **Ask the user first** before any change outside the mask definition, and wait for agreement: removing a parameter from a model system mask (this deletes its model workspace variable), writing a variable to a data dictionary or the model workspace, changing the model configuration, or saving a model, library or subsystem file.
4. **Build the mask**: parameters, containers, dialog controls, constraints, callbacks and init code. Choose each design with "Step 4 Decisions" below; for icons, see "Mask Icons" in `references/mask-basics.md`. Write the whole definition as one `Simulink.Mask` script and run it in one `evaluate_matlab_code` call; building it over several calls can leave the mask in an in-between state that errors. Create the containers (tabs, groups) first and give `'Container'` when you add each control; the documented API has no method to move a control to another container later. Init and callback code use MATLAB functions only ("Who Runs the Code").
5. **Check the mask against `references/audit-rules.md`** before you finish; these are the rules the Audit workflow uses.
6. **Verify.** Check the test values in one `model_edit` call ("No build or test scripts") and read them back with `model_query_params` (`value@p`). Set model settings such as `StopTime` with `configure` on `config:<mdl>`. Update or simulate in a separate `evaluate_matlab_code` call that only updates or simulates (no `set_param`). To simulate several settings, alternate one `configure` call and one simulation call per setting. Run `retrieveMask` (Audit Workflow, Step 1) to confirm the definition. List for the user the checks that need a person in the dialog (button clicks, Apply / OK / Cancel): "Working with the Mask Dialog from a Script" in `references/mask-basics.md`.

### Step 4 Decisions

| Decision | Choose (preferred first) | Details |
|---|---|---|
| Pass a mask value to a child block | Direct pass-through → **promotion**; the value or an expression of it → **workspace resolution** (set the child parameter once to the name or expression). `set_param` from mask init only when tunability does not matter (the value is inlined in generated code) — never from a parameter callback; on a library block it needs `SelfModifiable='on'` | "Passing Mask Parameter Values to Child Blocks" in `references/parameters.md` |
| Validate a value | Standard numeric rule → `CommonConstraints:*` when it matches exactly; other single-parameter rule → parameter constraint (rules or `CustomConstraint`); several parameters (`min < max`) → cross-parameter constraint; port signal attributes → port constraint. **Never** in mask init (exception: custom tables) | `references/constraints.md`, `references/custom-table.md` |
| Change structure | Known, finite variations → Variant blocks driven by a mask popup (keeps tunability); dynamic or numerous → self-modifiable mask; only values change → neither | `references/self-modifiable-and-variants.md` |
| Place code | Dialog behavior (Visible, Enabled, TypeOptions) → parameter callbacks (on a library block, changing another parameter's TypeOptions needs `SelfModifiable='on'`); computed values and structure → mask init; validation → constraints; icon → the icon editor with **simulink-create-block-icon** (preferred), or drawing commands including `port_label` | `references/parameter-callbacks-mask-init.md`, "Mask Icons" in `references/mask-basics.md` |

## Audit Workflow

### Step 1: Retrieve the mask

Run the bundled script through `evaluate_matlab_code` with `project_path` set to `SKILL_DIR/scripts`, where `SKILL_DIR` is the absolute path of the folder that contains this SKILL.md:

```matlab
retrieveMask('<blockPath>')        % block, model, or subsystem file
```

It prints where the mask is (system mask, library, linked block, inside a referenced subsystem), the mask-level flags, the init code, parameter and dialog control callbacks, the icon, each parameter's properties (promotion targets, custom table columns) and the constraint names. Also:
- If `CallbackFile` is non-empty, read that class file — callbacks and `MaskInitialization` live there.
- If the mask is a system mask, or the block sits inside a referenced subsystem, also load [`references/system-masks.md`](references/system-masks.md) and check its rules (supported types, SelfModifiable, structural-init rules, ClassObject).
- If any mask parameter has `Type = 'customtable'`, also load [`references/custom-table.md`](references/custom-table.md) and check its **Audit Rules**.
- If any mask parameter feeds variant controls, also load [`references/tunability-and-variant-controls.md`](references/tunability-and-variant-controls.md).

### Step 2: Audit against the issue tables

Load [`references/audit-rules.md`](references/audit-rules.md) and scan the retrieved code against every table there (and the reference tables you loaded). For each match, record the issue, its severity, the exact offending line(s), and the fix. Check **Common Mistakes When Auditing** in that file before reporting, to avoid false positives.

### Step 3: Report findings

Group findings by severity — Errors, then Warnings, then Info — with the offending line and the fix for each. Before/after code and explanations are in the topic references listed at the top of [`references/audit-rules.md`](references/audit-rules.md). For timing questions ("why did init run?"), use "When Init and Callbacks Run" in [`references/parameter-callbacks-mask-init.md`](references/parameter-callbacks-mask-init.md).

### Step 4: Fix — only after the user agrees

Ask before changing the user's mask. Then:
1. Apply the fixes as in the Author workflow (mask definition with `Simulink.Mask`, blocks with `model_edit`); use its references for larger redesigns.
2. **Verify:** re-run Step 1 and Step 2 on the changed mask and confirm each finding is gone. For timing fixes, repeat the operation and confirm the result (for example, the first simulation now uses the new value). For tunability fixes, keep the model's existing code generation target and objective, turn on generate-code-only with `model_edit` (`configure` on `config:<mdl>`, `GenCodeOnly: on`; GRT needs a fixed-step solver), run `slbuild(mdl)` via `evaluate_matlab_code`, and check `<mdl>_grt_rtw/<mdl>_data.c` (`<mdl>_ert_rtw/...` for Embedded Coder): a tunable value appears as `/* Mask Parameter: <block>_<param> */`, an inlined one as `/* Expression: ... */`. Restore `GenCodeOnly` afterward.

## Key Functions

| Function | Use |
|----------|-----|
| `maskObj.addParameter('Type', t, 'Name', n, ...)` | Add a parameter (`'promote'` for promotion) |
| `maskObj.addDialogControl('Type', t, 'Name', n, ...)` | Add a container, button, text, table, lookup table control |
| `maskObj.addParameterConstraint` / `addCrossParameterConstraint` | Validation |
| `maskObj.getParameter(name)` | Name-based parameter access |
| `maskObj.getWorkspace()` → `.get` / `.set` | Read/write evaluated values inside init (variables after init: `maskObj.getWorkspaceVariables()`) |
| `p.Behavior`, where `p = maskObj.getParameter('param1')` | Behavioral properties of the mask parameter, R2026b and later (`Derived`, `EvalOnlyCustomValues`; the same `Hidden` / `Evaluate` / … as the top-level properties) — "Behavioral Properties" in `references/dialog-and-properties.md`; check with `isprop(p,'Behavior')` |

----

Copyright 2026 The MathWorks, Inc.

----
