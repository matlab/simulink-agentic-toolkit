# Audit Rules — Anti-Pattern Catalog

Load in the Audit workflow (Step 2) and whenever you write init or callback code, to avoid these patterns. Each row: the issue, its severity, what goes wrong, and the fix. Check **Common Mistakes When Auditing** before reporting, to avoid false positives. Before/after code and explanations are in the topic references: `parameter-callbacks-mask-init.md` (init, callbacks, when they run, batching, workspace reads, TypeOptions, old-style APIs, RunInitForIconRedraw), `parameters.md` (passing values to children), `tunability-and-variant-controls.md` (computed values), `constraints.md` (common constraints), `mask-flavours.md` (linked instances). Also check the extra tables in `custom-table.md` (custom tables) and `system-masks.md` (system masks).

## Mask Init Code

| Issue | Severity | What's Wrong | Fix |
|-------|----------|--------------|-----|
| `set_param(gcb, 'ownParam', v)` on own mask parameter | Error | Value takes effect only on the next simulation (Simulink ignores the update to prevent recursion) | `ws.set('p1', v)` / `maskInitContext.MaskWorkspace.set` ("set_param on Own Mask Parameter" in `parameter-callbacks-mask-init.md`) |
| `set_param(child, 'Param', value)` to pass mask values | Warning | Value is inlined in generated code (not tunable); init reruns and dirties the model on every change. Acceptable when tunability does not matter | Preferred: workspace resolution (child references the mask parameter name) or promotion. Raise to Error when the user needs the parameter tunable |
| Computation in init that a child block uses (`force = mass*acc`) | Info | Fine when the value need not be tunable; the result is inlined in generated code. Raise to Warning when the user needs it tunable | When tunable: derived mask parameter (where available: `isprop(p,'Behavior') && isprop(p.Behavior,'Derived')`), else `ws.set('force', @()fcn(mass, acc))` in callback-file init (R2023b+), or the expression in the child parameter |
| Validation code (`error`, `assert`, `validateattributes`) | Error | Init is the wrong place for validation | Parameter constraints or cross-parameter constraints |
| Visibility/enable logic (`.Visible=`, `.Enabled=`, `MaskVisibilities`, `MaskEnables`) | Error | Init runs at the wrong times for UI state; dialog lags until Apply | Move to parameter callbacks |
| TypeOptions changes | Error | Dialog options change only after Apply | Move to the controlling parameter's callback |
| Icon drawing commands written from init (`set_param(...,'MaskDisplay',...)`) | Error | Icon code belongs in the mask icon, not in init | Remove from init; put the drawing commands in `mask.Display` ("Mask Icons" in `mask-basics.md`), or create the icon with the icon editor (**simulink-create-block-icon**, preferred) |
| Multiple separate `set_param` calls to the same block: `set_param(blk, 'p1', '5'); set_param(blk, 'p2', '15'); set_param(blk, 'p3', '511');` | Warning | Each call reruns the callback + init cycle | One call with all the values: `set_param(blk, 'p1', '5', 'p2', '15', 'p3', '511')` |
| `slResolve` | Warning | Triggers mask init as a side effect | Read from the mask workspace (`ws.get`). Do not use `get_param(blk,'value@p')` inside init |
| `find_system` | Warning | Expensive on every init run (legitimate in self-modifiable masks) | Use known paths or constants |
| `assignin` / `evalin` / writes to base or model workspace | Warning | Init manipulating external workspaces | Remove; let callers read the block's `value@p` |
| Function definitions in init | Info | Function variables are not in the mask workspace | Call a script or assign directly in init |
| `set_param` on parent block from child init | Error | Parent and child both initialize the same parameter | Remove |
| `set_param` from init on a block inside a nested masked subsystem (`set_param([gcb '/childMask/Constant'], 'Value', 'k')`) | Error | The value is evaluated in the nested mask's workspace, which may not be initialized yet when this init runs: "Cannot resolve symbol 'k' in the workspace of masked block ... because the workspace is uninitialized". Whether it errors depends on whether an earlier update initialized that workspace | Set the nested mask's parameter instead (`set_param([gcb '/childMask'], 'm', 'k')`, the inner block uses `m`), or promote it; changes inside the nested block belong in its own init |
| Init that reads the signals coming into the block — signal names or bus hierarchy (`InputSignalNames`, a Bus Selector's `InputSignals`) — to set block parameters (`OutputSignals`, `GotoTag`) | Warning | Not supported: mask init must not read signal or bus information from its inputs, because the result is not deterministic. Init does not rerun when the incoming signals change, and it can run before the blocks that define them | Remove that code from init; this workflow is not supported in mask init |
| Creating `Simulink.Parameter` / `Simulink.Signal` objects | Warning | Data objects do not belong in mask init | Create them in the appropriate workspace |
| Block deleting itself from init | Error | Not allowed | Remove |
| Changing library default values at runtime | Warning | Defaults belong in the mask definition | Set defaults in the mask |
| Commenting/uncommenting blocks from init | Warning | Unsupported workflow | Remove |
| Unconditionally modifying subsystem contents | Warning | Breaks with model reference | Make structural changes conditional |
| `clear` | Warning | Can corrupt the mask workspace | Remove |
| Setting model-level params (StartTime, solver settings) | Error | Cannot change once simulation starts | Remove |
| Branching on `get_param(bdroot, 'SimulationStatus')` in init | Warning | Init runs at edit, update, and compile time; results that depend on the status differ between editing and simulation | Compute the same result whatever the status |
| Re-evaluating parameters already in the workspace | Info | Redundant | Remove |
| Modifying the model workspace during update diagram | Error | Not allowed during compilation | Remove |
| Old-style index APIs (`MaskValues`, `MaskVisibilities`, `MaskEnables`, `MaskStyles`, `MaskTunableValues`, and `*String` forms) | Warning | Index-based; break on reorder | `maskObj.getParameter('name').Value/.Visible/.Enabled/.Tunable` |

## Parameter Callbacks

| Issue | Severity | What's Wrong | Fix |
|-------|----------|--------------|-----|
| `set_param` on child blocks | Warning | Callbacks run while editing and on Cancel — the child changes even if the user cancels | Numeric values: workspace resolution. Choices: promote, or `set_param` from mask init with the mask parameter `Evaluate='off'` |
| `errordlg()` | Error | Does not stop execution | `error()` |
| Structural changes (`add_block` / `delete_block`) | Error | Callbacks must not change structure | Mask init with `SelfModifiable='on'` |
| Reading a popup by evaluated index to decide dialog logic | Info | Index meaning differs across TypeOptions kinds | Compare the text value: `strcmp(get_param(gcb,'mode'),'Fast')` |
| `slResolve` in callback | Warning | Triggers mask init | `get_param(blk, 'value@p')` or workspace methods |
| Changing parameter type | Error | Not allowed | Types are fixed at definition |
| Old-style index APIs | Warning | Break on reorder | `maskObj.getParameter('name')` |

## Icon / Display Code (drawing commands)

| Issue | Severity | What's Wrong | Fix |
|-------|----------|--------------|-----|
| `imread()` in display commands | Error | Reads the file on every redraw; slow | `image('filename.png')` |
| A name in display commands that is neither a mask parameter nor an init variable (e.g. `blockName`) | Error | Not defined in display commands — the icon shows "Unrecognized function or variable" | Use the mask variable (`num2str(gain)`) with `RunInitForIconRedraw='on'` |
| Both drawing commands and a DVG icon | Warning | Redundant — the DVG icon takes priority | Keep one. To keep and edit the DVG icon, use **simulink-create-block-icon** |
| No icon defined | Info | No visual identity | Add an icon with **simulink-create-block-icon** |
| `RunInitForIconRedraw='on'` but the icon does not depend on any mask parameter | Warning | Evaluation (and init) runs on redraws for nothing | Set to `'off'` |
| Icon depends on a mask parameter (dialog parameter or init variable) + `RunInitForIconRedraw='off'` | Warning | With `'off'` display commands get no mask workspace — the icon shows "Could not evaluate MaskDisplay commands … Unrecognized function or variable" or stale values | Set to `'on'` |
| `RunInitForIconRedraw` left at the default `'analyze'` | Info | Not a recommended setting — the redraw behavior is left to Simulink | `'on'` if the icon depends on a mask parameter, otherwise `'off'` |

Flag an explicit `'on'`/`'off'` that contradicts what the icon uses, and the `'analyze'` default as Info (see "RunInitForIconRedraw — Init on Icon Redraw" in `parameter-callbacks-mask-init.md`). These rules apply to drawing-command icons only. A stale DVG icon is a `d:` expression issue — hand off to **simulink-create-block-icon**.

## Design Patterns

| Issue | Severity | What's Wrong | Fix |
|-------|----------|--------------|-----|
| No constraints on numeric edit parameters | Info | No input validation | Add a constraint, preferably a `CommonConstraints:*` one |
| Custom constraint identical to a `CommonConstraints:*` rule | Info | Duplicates an existing definition; extra model memory | Set `ConstraintName` to the common constraint; delete the custom one |
| `SelfModifiable='on'` without structural changes | Warning | Init reruns on every update diagram, even when nothing changed | Remove; consider Variants. Exception: a library mask that changes `TypeOptions` or custom-table column properties from callbacks, or sets child parameters from init, needs it (`mask-flavours.md`) |
| Large inline callbacks (>500 chars) or inline init on library blocks | Info | Hard to debug and diff | `mask.CallbackFile` class file |
| `Evaluate='on'` for path-like values | Warning | MATLAB tries to evaluate the path as an expression | `Evaluate='off'` |
| Promoted parameter `Tunable='on'` on parent, `'off'` on child | Info | Tunability can only be lowered, not raised | Make the child tunable |
| Callback that sets dialog state (`TypeOptions`, `Visible`, `Enabled`) from a workspace variable or external configuration, with `SkipCallbackOptimization='off'` on the mask | Warning | Opening the dialog with no value change does not rerun the callbacks; after the configuration changes the dialog shows stale options | Library author sets `SkipCallbackOptimization = 'on'` on the mask (linked instances inherit it) |
| Library block whose callbacks change `TypeOptions`, with `SelfModifiable='off'` | Error | On linked instances the change errors with `InvalidParameterPropertySet` ("... is linked") | Set `SelfModifiable='on'` on the library mask |
| Library block whose mask init uses `set_param` on a child block, with `SelfModifiable='off'` | Error | On linked instances, setting a value on the mask parameter and update/simulation error with `SetParamLinkChangeErr`; the child keeps its library value | Set `SelfModifiable='on'` on the library mask, or pass the value with workspace resolution or promotion |
| No `MaskType` | Info | Can't find the block by type | Set `mask.Type` |
| `ReadOnly` toggled in callbacks | Warning | `ReadOnly='on'` forces `Enabled='off'` and `NeverSave='on'`; turning it off does not restore them | Set at creation and keep stable |
| `Simulink.Mask.create` without existence check | Warning | Errors if a mask exists | Check `isempty(Simulink.Mask.get(blk))` first |
| Callbacks copying values between a popup and a workspace variable | Warning | The two copies drift | Variable association (`VariableName`) |

## Common Mistakes When Auditing

| Mistake | Correct Approach |
|---------|------------------|
| Flagging `set_param` to child blocks in a **self-modifiable** mask init | Flag only value-passing; structural add/remove/configure is legitimate there |
| Flagging `find_system` in self-modifiable init | Flag only in non-self-modifiable init |
| Flagging `SelfModifiable='on'` on a library mask that changes `TypeOptions` or sets child parameters from init | Required for linked instances — not an issue |
| Missing the dialog-open exception for hidden params | Setting a value on a hidden or non-visible mask parameter triggers init even with the dialog open |
| Not reading the external callback file | If `CallbackFile` is set, audit that file |
| Treating all old-style API use as equal | `set_param` with old-style APIs = Warning; read-only `get_param` = Info |
| Flagging `error(...)` validation of a `customtable` parameter in mask init | Constraints do not support custom tables — init is the supported place (`custom-table.md`) |
| Applying block-mask rules to a system mask | Detect system masks (`strcmp(bdroot(blk), blk)`) and check the rules in `system-masks.md` |
| Blaming mask code for lost tunability without checking the model | If all parameters are inlined, not just mask ones, the cause is model configuration |
| Applying `RunInitForIconRedraw` advice to a DVG icon | Those rules cover drawing commands only |

## Severity Levels

- **Error** — causes incorrect behavior or breaks in some scenarios
- **Warning** — performance cost, maintenance burden, or fragile pattern
- **Info** — improvement suggestion, not a bug

----

Copyright 2026 The MathWorks, Inc.

----
