# Dialog Controls, Parameter Properties, and Layout

Load when building the mask dialog (containers, buttons, images, trees, lookup tables, mask parts, layout) or setting parameter properties (Evaluate, Tunable, ReadOnly, Hidden).

## Dialog Control Operations

### Dialog Control Types

**Containers:**
| Type | Class | Description |
|------|-------|-------------|
| `panel` | `Simulink.dialog.Panel` | Invisible grouping container |
| `group` | `Simulink.dialog.Group` | Group with border/title |
| `tabcontainer` | `Simulink.dialog.TabContainer` | Tab container |
| `tab` | `Simulink.dialog.Tab` | Individual tab |
| `collapsiblepanel` | `Simulink.dialog.CollapsiblePanel` | Expandable/collapsible section |

**Display elements:**
| Type | Class | Description |
|------|-------|-------------|
| `text` | `Simulink.dialog.Text` | Static text |
| `image` | `Simulink.dialog.Image` | Static image |
| `pushbutton` | `Simulink.dialog.Button` | Clickable button |
| `hyperlink` | `Simulink.dialog.Hyperlink` | Clickable hyperlink |
| `webbrowser` | `Simulink.dialog.WebBrowser` | Embedded web content |

**Advanced controls:**
| Type | Class | Description |
|------|-------|-------------|
| `lookuptablecontrol` | `Simulink.dialog.LookupTableControl` | Lookup table editor (breakpoints + table data) |
| `treecontrol` | `Simulink.dialog.TreeControl` | Tree/hierarchical view |
| `table` | `Simulink.dialog.Table` | Table layout |
| `parametertree` | `Simulink.dialog.ParameterTree` | Parameter tree view |
| `maskpartreference` | `Simulink.dialog.MaskPartReference` | Reference to a shared mask part XML file (R2024b+) |

### Add Dialog Controls

Always use the PV-pair form (`'Type', ..., 'Name', ...`). The positional form `(type, name)` works but is less readable and does not support additional properties.

```matlab
mask = Simulink.Mask.get(blockPath);
mask.addDialogControl('Type', 'panel', 'Name', 'myPanel');
mask.addDialogControl('Type', 'group', 'Name', 'settingsGroup', 'Prompt', 'Settings');
mask.addDialogControl('Type', 'tabcontainer', 'Name', 'tabs');
mask.addDialogControl('Type', 'tab', 'Name', 'tab1', 'Prompt', 'General', 'Container', 'tabs');
mask.addDialogControl('Type', 'tab', 'Name', 'tab2', 'Prompt', 'Advanced', 'Container', 'tabs');
mask.addDialogControl('Type', 'collapsiblepanel', 'Name', 'advSection', 'Prompt', 'Advanced Options');
mask.addDialogControl('Type', 'text', 'Name', 'infoText', 'Prompt', 'Enter values below:');
mask.addDialogControl('Type', 'pushbutton', 'Name', 'applyBtn', ...
    'Prompt', 'Apply', 'Callback', 'disp(''Apply clicked'')');
mask.addDialogControl('Type', 'image', 'Name', 'logo', 'FilePath', 'logo.png');  % file must exist on the path
mask.addDialogControl('Type', 'hyperlink', 'Name', 'docLink', ...
    'Prompt', 'Open Documentation', 'Callback', 'web(''https://www.mathworks.com/help'')');
mask.addDialogControl('Type', 'lookuptablecontrol', 'Name', 'lutCtrl');
mask.addDialogControl('Type', 'maskpartreference', 'Name', 'sharedPart', ...
    'FileName', 'sharedPart');   % R2024b+; workflow in "Mask Part Reference" below
```

`webbrowser`, `treecontrol`, and `parametertree` controls are created and configured the same way:

```matlab
web = mask.addDialogControl('Type', 'webbrowser', 'Name', 'helpPage');
web.Url = 'https://www.mathworks.com';
tree = mask.addDialogControl('Type', 'treecontrol', 'Name', 'signalTree', 'Prompt', 'Signals');
tree.TreeItems = {'Bus1', {'a', 'b'}, 'Bus2'};          % a nested cell array holds the children of the item before it
mask.addDialogControl('Type', 'parametertree', 'Name', 'paramTree', 'Prompt', 'Parameters');
mask.addParameter('Type', 'edit', 'Name', 'p1', 'Value', '1', 'Container', 'paramTree');
```

### Remove and Get Dialog Controls

```matlab
mask.removeDialogControl('controlName');
mask.removeAllDialogControls();
ctrls = mask.getDialogControls();          % all top-level controls
ctrl = mask.getDialogControl('ctrlName');   % by name
cloned = mask.cloneDialogControls();
mask.setDialogControls(controls);
```

### Place Controls and Parameters in Containers

Create the container first, then name it in `'Container'` when adding each control or parameter. The documented API can't move an existing control to another container: re-create the parameter in the target container, or move it in the Mask Editor.

```matlab
mask.addDialogControl('Type', 'tabcontainer', 'Name', 'tabs');
mask.addDialogControl('Type', 'tab', 'Name', 'mainTab', 'Prompt', 'Main', 'Container', 'tabs');
mask.addDialogControl('Type', 'group', 'Name', 'gainsGroup', 'Prompt', 'Gains', 'Container', 'mainTab');   % group inside a tab
mask.addParameter('Type', 'edit', 'Name', 'Kp', 'Prompt', 'P:', 'Value', '1', 'Container', 'gainsGroup');
mask.addParameter('Type', 'edit', 'Name', 'Ki', 'Prompt', 'I:', 'Value', '0', 'Container', 'gainsGroup');
```

### Mask Part Reference — Sharing Definitions

A mask part reference (available from R2024b) stores a repeated part of a mask — controls and the parameters inside them, with their default values — in an XML file that several masks reference.

```matlab
% Block A: create the part and save it to partA.xml
partCtrlA = maskA.addDialogControl('Type', 'maskpartreference', 'Name', 'part');
partCtrlA.FileName = 'partA';
maskA.addParameter('Type', 'edit', 'Name', 'a', 'Value', '0', 'Container', 'part');
partCtrlA.save();                               % writes partA.xml; the part is locked again

% Block B: reference the same file
partCtrlB = maskB.addDialogControl('Type', 'maskpartreference', 'Name', 'part');
partCtrlB.FileName = 'partA';
partCtrlB.load();                               % brings in the controls and parameters
```

- **Instance values:** set them as mask parameter values on that block (block B's `a` is `'5'`). The value is stored with that block and kept on save and reopen; the shared default in the XML file and other blocks are not changed. The part reference's `InstanceValues` property lists them (`{'name'; 'value'; ...}`) — read it, do not assign it.
- **Shared defaults and layout:** the part is locked. Changing a parameter's `.Value` or other property, or adding, moving, or removing controls inside it, errors (`CannotModifyParametersInsideLockedReferenceContainer`, `CannotModifyControlInsideLockedReferenceContainer`, `CannotAddInsideLockedReferenceContainer`) until you call `part.unlock()`. `part.save()` writes the change to the XML file and locks the part again. Other blocks that reference the file pick up **layout** changes (for example an added parameter, with its default) the next time the model is loaded, and keep their own values. A changed **default of an existing parameter** does not reach them — each block keeps the value it has. Calling `load()` again on a block re-reads the file but resets that block's instance values, so do not use it to refresh a block that has its own values.
- Do not give the control's MATLAB variable the same name as the part file (`partA = ...` with `FileName = 'partA'`): `save()` then writes no file.
- A mask part reference cannot contain another mask part reference. Exporting to R2024a turns it into a plain panel.

### Lookup Table Control

**Breakpoint** = input values (one per dimension). **Table data** = output values. LUT binds to existing mask edit parameters that hold the numeric data.

**Programmatic setup:**

```matlab
maskObj = Simulink.Mask.get(blockPath);

% Add parameters for table data and breakpoints
maskObj.addParameter('Name', 'torque', 'Prompt', 'Torque:', 'Type', 'edit');
maskObj.addParameter('Name', 'speed', 'Prompt', 'Engine speed:', 'Type', 'edit');
maskObj.addParameter('Name', 'fuelflowtable', 'Prompt', 'Fuel Flow Map:', 'Type', 'edit');

% Add lookup table control and bind to parameters
lutControl = maskObj.addDialogControl('Name', 'fuelflowlut', 'Type', 'lookuptablecontrol');
lutControl.Table.Name = 'fuelflowtable';
lutControl.Table.Unit = 'kg/s';
lutControl.Table.FieldName = 'Fuel Flow';
lutControl.Breakpoints(1).Name = 'torque';
lutControl.Breakpoints(1).Unit = 'Nm';
lutControl.Breakpoints(1).FieldName = 'Torque';
lutControl.Breakpoints(2).Name = 'speed';
lutControl.Breakpoints(2).Unit = 'rpm';
lutControl.Breakpoints(2).FieldName = 'Speed';
```

## Parameter and Dialog Control Property Changes

### All Parameter Properties

| Property | Description | Values |
|----------|-------------|--------|
| `Type` | Parameter type | see types table |
| `TypeOptions` | Options for popup/combobox/listbox/radiobutton | cell array of strings |
| `Name` | Programmatic name | string |
| `Prompt` | Display label (supports i18n catalog IDs) | string |
| `Value` | Current value | string |
| `Evaluate` | Evaluate the value as a MATLAB expression in the parent context ("Evaluate Property — Behavior") | `'on'` / `'off'` |
| `Tunable` | Whether the value can change during simulation (see "Tunable Property — Options") | `'on'` / `'off'` / `'run-to-run'` |
| `Enabled` | Parameter is editable | `'on'` / `'off'` |
| `Visible` | Parameter is shown in dialog | `'on'` / `'off'` |
| `Hidden` | Hidden from the dialog and the parameter list (`get_param` still returns the value) | `'on'` / `'off'` |
| `ReadOnly` | Cannot be edited | `'on'` / `'off'` |
| `NeverSave` | Don't save value in model file | `'on'` / `'off'` |
| `ShowTooltip` | Show tooltip on hover | `'on'` / `'off'` |
| `Callback` | MATLAB code on value change | string |
| `Alias` | Alternative name (a value can be set or read with either name) | string |
| `Range` | Min/max range (slider/dial/spinbox) | `[min max]` |
| `StepSize` | Step increment — spinbox parameters only | numeric |
| `ConstraintName` | Associated constraint name | string |
| `VariableName` | Associated tunable variable | string |
| `Behavior` | Behavioral properties (R2026b and later) — see "Behavioral Properties" below | `Simulink.MaskParameter.Behavior` |
| `IsVariantControl` | Is variant control parameter | `'on'` / `'off'` |
| `VariantControlType` | Type of variant control | string |
| `VariantControlName` | Variant control name | string |
| `DialogControl` | Layout control object | `Simulink.dialog.parameter.*` |

### Behavioral Properties (`p.Behavior`, R2026b and later)

From R2026b a mask parameter has a `Behavior` object (`Simulink.MaskParameter.Behavior`). It does not exist in earlier releases; check with `isprop(p, 'Behavior')`.

| `p.Behavior.` property | Same as | Notes |
|---|---|---|
| `Evaluate`, `Tunable`, `ReadOnly`, `Hidden`, `NeverSave` | `p.Evaluate`, `p.Tunable`, `p.ReadOnly`, `p.Hidden`, `p.NeverSave` | One setting, two ways to reach it: setting either updates the other. Use the top-level properties when the code must also run before R2026b |
| `EvalOnlyCustomValues` | — (only on `Behavior`) | Combo box only (other types error). Requires `Evaluate = 'on'` first — a new combo box starts with `Evaluate = 'off'`. Use it when the author lists options (`op1`, `op2`, `op3`) and the end user may type something else, such as a workspace variable `basevar`: a listed option is not evaluated — the text `'op1'` is stored in the mask workspace — while a typed value is evaluated (`basevar` → `5`), and that value is stored in the mask workspace and used in simulation. In generated code with *Default parameter behavior* `Tunable`, the typed variable is kept (`/* Variable: basevar */`). With `'off'`, listed options are evaluated too |
| `Derived` | — (only on `Behavior`) | Computed parameter, hidden on the dialog; setting its value errors ("because it is derived"). Set the expression as `Value` first, then `Derived = 'on'`. Check with `isprop(p.Behavior, 'Derived')`. Not supported on model system masks (`system-masks.md`). Example: "Keeping a Computed Value Tunable" in `tunability-and-variant-controls.md` |

```matlab
pm = mask.addParameter('Name', 'mode', 'Type', 'combobox', 'TypeOptions', {'Coarse', 'Fine'}, 'Value', 'Coarse');
pm.Behavior.Hidden = 'on';                       % same as pm.Hidden = 'on'
pf = mask.addParameter('Name', 'force', 'Type', 'edit', 'Value', 'mass*acceleration');
pf.Behavior.Derived = 'on';
pg = mask.addParameter('Name', 'gainSel', 'Type', 'combobox', 'TypeOptions', {'low', 'high'}, 'Value', 'low');
pg.Behavior.Evaluate = 'on';                     % required before EvalOnlyCustomValues
pg.Behavior.EvalOnlyCustomValues = 'on';         % 'low'/'high' stored as text; a typed variable (basevar) is evaluated
```

### Modify Parameter Properties

```matlab
param = mask.getParameter('paramName');
param.Value = '42';
param.Callback = 'disp(''value changed'')';
param.Range = [0 100];
param.StepSize = 5;        % spinbox parameters only
param.set('Prompt', 'Gain:', 'Value', '10');  % several properties at once
```

### Dialog Control Properties

**Container properties (Panel, Group, Tab, CollapsiblePanel, TabContainer):**
- `Prompt` — title text
- `Row` — `'new'` or `'current'`
- `Enabled` — `'on'` / `'off'`
- `Visible` — `'on'` / `'off'`
- `AlignPrompts` — align child prompts (`'on'` / `'off'`)
- `DialogControls` — child controls array
- `Expand` — initial expand state for CollapsiblePanel (`'on'` / `'off'`)

**Text properties:** `Prompt`, `WordWrap`, `Row`, `HorizontalStretch`

**Button properties:** `Prompt`, `FilePath`, `Callback`, `Row`, `HorizontalStretch`

**Parameter widget layout properties:**
- `PromptLocation` — `'top'` (default) or `'left'` (prompt on same row as widget)
- `Row` — `'new'` or `'current'`
- `HorizontalStretch` — `'on'` / `'off'`
- `Orientation` — `'horizontal'` / `'vertical'` (Slider, RadioButton)
- `Scale` — scale type (Slider)

### Layout

```matlab
% Prompt and widget on the same row
mask.getParameter('p1').DialogControl.PromptLocation = 'left';

% Control on the same row as the previous one
mask.getDialogControl('myControl').Row = 'current';

% Edit parameter and a compact button side by side
mask.addParameter('Type', 'edit', 'Name', 'myEdit', 'Prompt', 'Value:');
mask.addDialogControl('Type', 'pushbutton', 'Name', 'myBtn', 'Prompt', 'Go');
mask.getParameter('myEdit').DialogControl.PromptLocation = 'left';
btn = mask.getDialogControl('myBtn');
btn.Row = 'current';              % same row as the edit
btn.HorizontalStretch = 'off';    % button stays compact instead of filling half the row

% Radio button and a group side by side
mask.addParameter('Type', 'radiobutton', 'Name', 'timeDomain', ...
    'Prompt', 'Time domain:', 'TypeOptions', {{'Continuous-time', 'Discrete-time'}});
mask.addDialogControl('Type', 'group', 'Name', 'discreteGroup', 'Prompt', 'Discrete-time settings');
mask.getDialogControl('discreteGroup').Row = 'current';
```

### Evaluate Property — Behavior

When `Evaluate = 'on'`:
- Numeric string `'5'` → evaluates to `5`
- String values are resolved hierarchically: **parent mask workspace → model workspace → global workspace** (the data dictionary linked to the model, or the base workspace)
- Child block parameters should reference only parent mask parameters for speed

When `Evaluate = 'off'`:
- Value string used as-is without resolution
- Use for block paths, identifiers, or any non-evaluable text

**Pitfall:** If `Evaluate = 'on'` and the value is a block path like `'myModel/constant'`, MATLAB tries to evaluate it. Set `Evaluate = 'off'` for path strings. What the mask workspace holds for each parameter type: "Evaluated Values by Parameter Type" in `parameter-callbacks-mask-init.md`.

### Tunable Property — Options

| Value | Behavior |
|-------|----------|
| `'on'` | Can change during simulation. Only this block (and the blocks inside its mask) is re-evaluated. Run-time parameters are updated and the solver may be reset. No recompile. |
| `'off'` | A change during simulation gives a warning and the old value is put back. It takes effect on the next compile. |
| `'run-to-run'` | A change during simulation gives a warning and the old value is put back. Between Fast Restart runs it can change, and the mask is evaluated again without a recompile. |

**Warning:** In nested subsystems, a child block non-tunable parameter should NOT reference a parent block tunable parameter — creates false impression of tunability.

### ReadOnly — Side Effects

- Setting `ReadOnly = 'on'` forces `Enabled = 'off'` and `NeverSave = 'on'`
- Setting `ReadOnly = 'off'` does NOT restore them — reset them yourself, after turning ReadOnly off (`Enabled='on'` is ignored while ReadOnly is on):
```matlab
param.ReadOnly = 'off';
param.Enabled = 'on';
param.NeverSave = 'off';
```

----

Copyright 2026 The MathWorks, Inc.

----
