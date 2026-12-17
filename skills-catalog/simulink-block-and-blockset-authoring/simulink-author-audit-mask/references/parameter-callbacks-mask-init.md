# Parameter Callbacks, Mask Initialization, and the Mask Workspace

Load when writing or changing mask initialization code or parameter callbacks, deciding when they run, changing dialog options (TypeOptions) at run time, or reading values from the mask workspace.

## Mask Workspace

### Access the Mask Workspace

```matlab
mask = Simulink.Mask.get(blockPath);
ws = mask.getWorkspace();
value = ws.get('param1');       % works after mask init has run (e.g., after a value is set on a mask parameter)
vars = mask.getWorkspaceVariables();             % struct array with Name and Value
```

`ws.set()` works only **inside mask initialization code**, not from the command line. Use mask init or `@()` deferred evaluation to set workspace variables.

### Evaluated Values by Parameter Type

When `Evaluate = 'on'`, the mask workspace contains:

| Parameter Type | Value in Dialog | Evaluated Value in Workspace |
|---|---|---|
| edit | `'5'` | `5` (numeric) |
| checkbox | `'on'` | `1` (double) |
| popup (plain options) | `'option1'` | `1` (index of selected option) |
| popup with `EnumerationMembers`, no member names | `'High'` | the member's value (double) |
| popup with a Simulink-created enumeration (integer values) or an external enumeration class | `'Smooth'` | the enumeration member (`AlgoTypes.Smooth`); non-integer member values give the value (double) — `parameters.md`, "Popup Values" |
| edit (variable) | `'basevar'` | resolved value of `basevar` |

When `Evaluate = 'off'`, the raw string is stored. Resolution order and the `Evaluate` pitfall for paths: "Evaluate Property — Behavior" in `dialog-and-properties.md`.

### Variable Scope Rules

Variables assigned in init or in a script called from init are in the mask workspace (scripts share scope); variables assigned in a function called from init are not (functions have their own scope).

### Reading Values — Avoid slResolve

`slResolve` triggers mask init as a side effect. Read values like this instead:

```matlab
% TEMPLATE — not executable (alternatives, not one script; pick the line that matches the context)

% INSIDE mask init — read from the mask workspace:
val = Simulink.Mask.get(gcb).getWorkspace().get('p1');
val = maskInitContext.MaskWorkspace.get('p1');     % callback-file mode

% IN parameter callbacks — evaluated value without running init:
val = get_param(gcb, 'value@p1');

% Raw string, never evaluated:
str = get_param(gcb, 'p1');
```

Do not use `get_param(blk, 'value@p1')` inside mask init; the mask workspace already holds the evaluated value.

## When Init and Callbacks Run

In this section, **a value is set on a mask parameter** means the value is set the same way as any block parameter value: `model_edit` `configure` in your steps, or the standard MATLAB call for setting a block parameter in mask code and user scripts. Setting it through the mask object (`maskObj.getParameter('p').Value`) runs nothing; see "Callbacks and Init When a Value Is Set" below.

### Mask Initialization Runs

- A value is set on a mask parameter (dialog closed)
- User clicks Apply or OK on the mask dialog
- Update diagram (Ctrl+D), simulation (`sim()`), code generation — the first one after load or after a change; later updates with nothing changed skip it. Self-modifiable masks run init on every update
- Model is opened in the editor (`open_system`) — only self-modifiable masks on library-linked blocks
- Saving the mask from the Mask Editor

### Mask Initialization Does Not Run

- Dialog is open and a value is set on a mask parameter (values are pending until Apply)
- `maskObj.getParameter('p').Value = newVal` is used (silent change)
- Model is loaded (`load_system`) — including self-modifiable masks
- Model is opened (`open_system`) — except self-modifiable masks on library-linked blocks

**Exception:** setting a value on a hidden or non-visible mask parameter runs init even with the dialog open — no Apply will come for that parameter, so it is applied immediately.

### Parameter Callbacks Run

- User changes a value in the dialog and focus leaves the widget
- A value is set on a mask parameter
- Apply on the mask dialog
- The first `sim()` or update diagram (Ctrl+D) after load — not at `load_system`
- Model is opened in the editor
- Opening a model with Edit Time Warnings and Errors enabled
- Closing the dialog without applying (Cancel — callbacks run to revert)

Only Apply, OK, or closing the dialog applies values; callbacks also run on Cancel, which is why callbacks must not change child blocks. Opening the dialog when no value has changed does not rerun the callbacks — see "Skip Callback Optimization" below.

### Callbacks and Init When a Value Is Set

| Way | What runs |
|---|---|
| `set_param` call in a user script | The parameter callback, mask init and icon redraw, as for an edit in the dialog |
| Through the mask object: `maskObj.getParameter('p1').Value = '5'` | Nothing: no callback, no init (a silent change) |

## Mask Initialization Code

### Set Initialization Code

```matlab
mask = Simulink.Mask.get(blockPath);
mask.Initialization = ['a = p1 * 2;' newline 'b = p2 + a;'];
```

For a library or shared block, put init in a callback file (see "Callback Organization" below).

### What Belongs in Mask Init

Use mask init for:
- Structural changes to child blocks (requires `SelfModifiable = 'on'` — `self-modifiable-and-variants.md`)
- Computing hidden or internal values from mask parameters (inlined in generated code; when they must stay tunable see `tunability-and-variant-controls.md`)

Avoid in mask init:

| Don't | Use Instead |
|-------|-------------|
| Passing values to child blocks via `set_param` when they must stay tunable | Promotion or workspace resolution (`parameters.md`); `set_param` is acceptable when tunability does not matter |
| Parameter validation | Constraints (`constraints.md`); custom tables are the exception (`custom-table.md`) |
| Icon drawing commands | The mask icon (`mask.Display`, "Mask Icons" in `mask-basics.md`); an icon editor (SVG) icon is preferred — **simulink-create-block-icon** |
| Parameter enable/visible logic, TypeOptions changes | Parameter callbacks (below) |
| `set_param(gcb, 'p1', '5')` on the same block | `ws.set('p1', 5)` (below) |
| `slResolve` | `ws.get('paramName')` |
| `find_system` calls | Known paths (legitimate in self-modifiable masks) |
| Writing base or model workspace variables | Remove; callers read the block's `value@p` |

The full list with severities is in `audit-rules.md`.

### set_param on Own Mask Parameter — Value Applies Only on the Next Simulation

```matlab
% IN MASK INIT — WRONG (value takes effect only on next sim):
set_param(gcb, 'p1', '50');

% CORRECT — use the mask workspace:
ws = Simulink.Mask.get(gcb).getWorkspace();
ws.set('p1', 50);

% In callback-file mode (static method MaskInitialization(maskInitContext)):
maskInitContext.MaskWorkspace.set('p1', 50);

% Changed value must stay tunable — assign an expression (static, code-generation compatible method):
maskInitContext.MaskWorkspace.set('p1', @()myCallbacks.computeP1(p2));
```

Why: when mask init sets a parameter of its own block, Simulink stores the value but does not apply it to the mask workspace in the current cycle (to prevent infinite recursion). It takes effect on the next simulation.

### Dialog Logic in Init — Dialog Lags Until Apply

While the dialog is open, a change runs the parameter callback immediately, but mask init runs only on Apply, OK, update diagram, or simulation. Logic that changes the dialog (TypeOptions, Visible, Enabled) placed in init therefore appears only after Apply. Move it to the parameter callback of the controlling parameter, and compare that parameter's value as text (`'Fast'`), not as its evaluated index (see "Dialog Options That Change" below).

## Parameter Callback Code

### Set a Parameter Callback

```matlab
mask = Simulink.Mask.get(blockPath);
param = mask.getParameter('method');
param.Callback = ['val = get_param(gcb, ''method'');' newline ...
    'if strcmp(val, ''Option1'')' newline ...
    '    set_param(gcb, ''gain'', ''1'');' newline ...
    'end'];
```

### Callback Organization — Callback File or Inline Code

**Callback file (preferred — for any block distributed as a library or shared across projects):**

```matlab
mask.CallbackFile = 'myBlockCallbacks';
```

The file is a classdef with **static methods**: `MaskInitialization(maskInitContext)` for init, and one method per parameter or button, **named after it**, taking `callbackContext`. `maskInitContext` has `BlockHandle`, `MaskObject`, `MaskWorkspace`; `callbackContext` has `BlockHandle`. Prefer the handle (`getfullname(...)` for a path); `gcb` also refers to the block while its init or callback runs. A plain function file is silently ignored.

```matlab
classdef myBlockCallbacks
    methods (Static)
        function MaskInitialization(maskInitContext)
            ws = maskInitContext.MaskWorkspace;
            ws.set('total', ws.get('offset') + 1);       % inner block uses 'total'
        end

        function useOffset(callbackContext)              % callback of parameter 'useOffset'
            maskObj = Simulink.Mask.get(callbackContext.BlockHandle);
            maskObj.getParameter('offset').Visible = get_param(callbackContext.BlockHandle, 'useOffset');
        end

        function printButton(callbackContext)            % callback of button 'printButton'
            fprintf('offset = %s\n', get_param(callbackContext.BlockHandle, 'offset'));
        end
    end
end
```

With a callback file, `mask.SaveCallbackFileWithModel = 'on'` also stores a copy of the file in the model, so the model works where the file is not on the path.

**Inline code (quick prototyping or one-off models only):** set `mask.Initialization` and `param.Callback` to code strings; they are saved in the model.

**Migrate inline callbacks to a file** (also shows the file format for an existing block — run it on a copy):

```matlab
mask.migrateCallbacksToMATLABFile('myMigratedCallbacks', true);  % (callback FILE name, overwrite)
```

The migration copies init text unchanged. Review the generated `MaskInitialization`: read parameters with `maskInitContext.MaskWorkspace.get('a')` and write results with `.set('x', ...)` — bare parameter names such as `a` are undefined there.

### Show or Hide Parameters

```matlab
% Callback of 'enFifo' checkbox:
mask = Simulink.Mask.get(gcb);
vis = get_param(gcb, 'enFifo');                     % 'on' / 'off'
mask.getParameter('dataReadWidth').Visible = vis;
mask.getParameter('fifoLevel').Visible = vis;
```

### Dialog Options That Change (TypeOptions)

Change another parameter's options in the controlling parameter's callback. Set the options first, then reset the value only if it is no longer offered (the reverse order warns "The value ... is not valid"):

```matlab
% Callback of 'dataReadWidth':
mask = Simulink.Mask.get(gcb);
fifoLevel = mask.getParameter('fifoLevel');
if strcmp(get_param(gcb, 'dataReadWidth'), '2')
    newOptions = {'4', '2'};
else
    newOptions = {'4', '3', '2', '1'};
end
old = fifoLevel.Value;
fifoLevel.TypeOptions = newOptions;     % options first
if ~ismember(old, newOptions)
    fifoLevel.Value = newOptions{1};    % then reset a value that is no longer offered
end
```

**Library-linked blocks:** a linked instance may change a parameter's `TypeOptions` only if the **library mask is self-modifiable** — even when the mask makes no structural changes. Otherwise the callback errors with `InvalidParameterPropertySet` ("... is linked"), also when the change is routed through a hidden parameter.
1. On the library block: `mask.SelfModifiable = 'on'`, then save the library
2. Change the dependent popup's `TypeOptions` in the controlling parameter's callback, as for an unlinked block
3. Right after `load_system` the instance shows the library's default options until a callback runs; if the saved value must be valid at load, keep the library default options a superset of the saved values

**Options from an external configuration or workspace variable (linked library blocks).** To show options on a linked instance that differ from the library block's — for example `{'op3','op4'}` instead of `{'op1','op2'}` depending on a configuration — every time the user opens the dialog:

1. In the library mask, add a **hidden** parameter (`Hidden = 'on'` — not just `Visible = 'off'`) **above** the popup in the parameter list, so its callback runs before the popup is shown.
2. In the hidden parameter's callback, read the configuration and set the popup's `TypeOptions` (options first, then the value only if needed).
3. On the library mask, set `SkipCallbackOptimization = 'on'` ("Skip Callback Optimization" below), so the callback runs on every dialog open.
4. Set `SelfModifiable = 'on'` on the library mask and save the library.

```matlab
% Library mask setup
m = Simulink.Mask.get('myLib/MyBlock');
h = m.addParameter('Type', 'edit', 'Name', 'myHiddenParam', 'Value', '0');   % add before myPopup
h.Hidden = 'on';
m.addParameter('Type', 'popup', 'Name', 'myPopup', 'TypeOptions', {'op1', 'op2'}, 'Value', 'op1');
m.SelfModifiable = 'on';
m.SkipCallbackOptimization = 'on';      % run all parameter callbacks on every dialog open
h.Callback = [ ...
    'maskObj = Simulink.Mask.get(gcb);' newline ...
    'p = maskObj.getParameter(''myPopup'');' newline ...
    'if evalin(''base'', ''exist(''''cfgMode'''', ''''var'''')'') && evalin(''base'', ''cfgMode'') == 2' newline ...
    '    opts = {''op3'', ''op4''};' newline ...
    'else' newline ...
    '    opts = {''op1'', ''op2''};' newline ...
    'end' newline ...
    'if ~isequal(p.TypeOptions, opts)' newline ...
    '    old = p.Value;' newline ...
    '    p.TypeOptions = opts;' newline ...                                % options first
    '    if ~ismember(old, opts), p.Value = opts{1}; end' newline ...      % then the value, only if needed
    'end'];
```

Then save the library.

On a linked instance, opening the dialog with `cfgMode = 2` shows `op3/op4`; after `cfgMode = 1`, the next open shows `op1/op2`. Without `SelfModifiable = 'on'` the instance keeps the library's `op1/op2`; without `SkipCallbackOptimization = 'on'` it keeps the options from the first open.

Do not do this in the block's `OpenFcn`: `OpenFcn` runs on double-click only. Opening the dialog from the block's Mask Parameters menu (`open_system(blk, 'mask')`) skips it, so the options stay stale. The hidden-parameter callback runs for every way of opening the dialog.

### Skip Callback Optimization

```matlab
maskObj.SkipCallbackOptimization = 'on';
```

Parameter callbacks run whenever a parameter value changes. Opening the dialog when no value has changed does not rerun them — that is the optimization. When the dialog state depends on something outside the mask (a workspace variable or an external configuration), the library author sets `SkipCallbackOptimization = 'on'` on the mask so that all parameter callbacks run every time the block's dialog opens; linked instances inherit the setting. It is a mask property set once, not code inside a callback.

### Callback Best Practices

| DO in Callbacks | DON'T in Callbacks |
|-----------------|-------------------|
| Change visibility/enable of other params | Set child block parameter values |
| Change TypeOptions of other params | Make structural changes to the subsystem |
| Update a dependent parameter value on the dialog | Use `errordlg()` (use `error()` instead) |
| Use `error()` to stop with a proper message | Change `SelfModifiable` (set it once, at mask creation) |
| Use `maskObj.getParameter('name').Visible` | Use old-style `MaskVisibilities`/`MaskEnables` bulk APIs |

### Avoid Old-Style Bulk Mask APIs

These `set_param`/`get_param` properties address mask parameters by **index position**: `MaskEnables`, `MaskEnableString`, `MaskVisibilities`, `MaskVisibilityString`, `MaskStyles`, `MaskStyleString`, `MaskValues`, `MaskValueString`, `MaskTunableValues`, `MaskTunableValueString`. Use the name-based mask object methods instead:

```matlab
% OLD STYLE — index-based, fragile:
vis = get_param(gcb, 'MaskVisibilities');
vis{2} = 'on';
set_param(gcb, 'MaskVisibilities', vis);

% NEW STYLE — name-based, safe across reordering:
maskObj = Simulink.Mask.get(gcb);
maskObj.getParameter('mode').Visible = 'on';
maskObj.getParameter('gain').Enabled = 'off';
maskObj.getParameter('cutoff').Value = '10';
```

### Promoted Parameter Callbacks

When a built-in block parameter is promoted to a mask, the original block's dialog-level behavior does not carry over to the promoted mask parameter. If the parameter is promoted to a higher-level subsystem (not the immediate parent), a parameter callback on the original block does not run. Put any needed callback logic on the mask parameter itself.

## RunInitForIconRedraw — Init on Icon Redraw

Set the flag from what the icon uses:
- Icon **does not depend on any mask parameter** (static text, shapes, images, port labels): `'off'`
- Icon **depends on a mask parameter** — a dialog parameter or a variable created by mask init: `'on'`

`'on'` means the icon uses the evaluated values of the mask (dialog parameters and init variables), so they are evaluated (and init runs) before the icon is redrawn. With `'off'` the display commands get no mask workspace — referencing a mask parameter gives "Unrecognized function or variable". The default `'analyze'` (Simulink decides) is not recommended; set `'on'` or `'off'` explicitly.

These rules apply to drawing-command icons (`mask.Display`) only. Drawing commands: "Mask Icons" in `mask-basics.md`; icons created with the icon editor (SVG/DVG, preferred): **simulink-create-block-icon**.

----

Copyright 2026 The MathWorks, Inc.

----
