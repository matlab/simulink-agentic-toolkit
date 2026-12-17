# Mask Parameters — Types, Values, Promotion, Passing Values to Children, Popup Values, Data Types

Load when adding or changing mask parameters, setting or reading their values, promoting child parameters, deciding how a child block gets a mask value, giving popup options values, or adding a data type selector.

## Parameter Types

| Type | Description | Widget |
|------|-------------|--------|
| `edit` | Text input field | Edit box |
| `checkbox` | Boolean toggle | Checkbox |
| `popup` | Dropdown selection (non-editable) | Popup menu |
| `combobox` | Dropdown with editable text | Combo box |
| `listbox` | Multi-select list | Listbox |
| `slider` | Numeric slider | Slider widget |
| `dial` | Rotary dial | Dial widget |
| `spinbox` | Numeric spinner | Spinbox |
| `radiobutton` | Radio button group | Radio buttons |
| `unidt(...)` | Data type selector; the type string lists the offered data types ("Data Type Parameter" below) | Data type control |
| `min` / `max` | Design minimum / maximum associated with a data type parameter | Edit box |
| `customtable` | Tabular structured data (`custom-table.md`) | Table widget |
| `unit` | Unit selector | Unit control |
| `promote` | Promoted parameter from child block | Varies (inherits child type) |

## Add, Insert, Remove, Get Parameters

```matlab
mask = Simulink.Mask.get(blockPath);

mask.addParameter('Type', 'edit', 'Name', 'gain', 'Prompt', 'Gain:', 'Value', '1');
mask.addParameter('Type', 'checkbox', 'Name', 'enableLog', 'Prompt', 'Enable logging', 'Value', 'off');
mask.addParameter('Type', 'popup', 'Name', 'method', 'Prompt', 'Method:', ...
    'TypeOptions', {{'Option1', 'Option2', 'Option3'}}, 'Value', 'Option1');
mask.addParameter('Type', 'combobox', 'Name', 'freq', 'Prompt', 'Frequency:', ...
    'TypeOptions', {{'100', '200', '500'}}, 'Value', '100');
mask.addParameter('Type', 'slider', 'Name', 'volume', 'Prompt', 'Volume');
mask.addParameter('Type', 'dial', 'Name', 'angle', 'Prompt', 'Angle');
mask.addParameter('Type', 'spinbox', 'Name', 'count', 'Prompt', 'Count');
mask.addParameter('Type', 'radiobutton', 'Name', 'mode', 'Prompt', 'Mode:', ...
    'TypeOptions', {{'Auto', 'Manual'}}, 'Value', 'Auto');
mask.addParameter('Type', 'listbox', 'Name', 'signals', 'Prompt', 'Signals:', ...
    'TypeOptions', {{'Sig1', 'Sig2', 'Sig3'}});
mask.addParameter('Type', 'customtable', 'Name', 'tableData', 'Prompt', 'Configuration Table', 'Value', '{}');
mask.addParameter('Type', 'promote', 'Name', 'childGain', 'TypeOptions', {'Gain/Gain'});   % 'ChildBlock/Param'

% Insert at a specific index
mask.insertParameter(2, 'Type', 'edit', 'Name', 'newParam', 'Prompt', 'New:');

% Remove by name or index
mask.removeParameter('paramName');
mask.removeParameter(2);
mask.removeAllParameters();

% Get parameters
param = mask.Parameters(1);              % by index
param = mask.getParameter('paramName');  % by name
n = mask.numParameters();                % count
names = mask.getParameterNamesWithAttribute('Tunable', 'off');
names = mask.getParameterNamesWithAttribute('Hidden', 'on');
```

**TypeOptions forms:**
- For `promote` on a subsystem mask: `'ChildBlock/Parameter'` — `{'Gain/Gain'}`. A bare `{'Gain'}` does not resolve on a subsystem (warning; the parameter falls back to `edit`). A bare name only works when masking the block that owns the parameter
- For `popup`, `combobox`, `listbox`, `radiobutton`: a cell array of options — `{'Option1', 'Option2'}`; the nested form `{{...}}` is also accepted

Parameter properties (Evaluate, Tunable, Visible, Hidden, ReadOnly, ...) and dialog layout: `dialog-and-properties.md`.

## Get and Set Parameter Values

Setting a value runs the parameter callback and mask init. `value@<name>` gives the evaluated value and `options@<name>` the popup options; inside mask init, read values from the mask workspace instead. `MaskNames`, `MaskValues`, `MaskPrompts` and `MaskStyles` are index-based: read them only, and make changes through `maskObj.getParameter(name)`. A block has a mask when `Simulink.Mask.get(blockPath)` is not empty.

**Where a mask parameter's value is evaluated:** in the context that contains the masked block — the parent mask's workspace (if the block is inside a masked block), then the model workspace, then the base workspace or data dictionary. The block's own mask workspace is not used, so another parameter of the same mask never shadows the name: with `maxSpeed = 'maxSpeedCal'`, a sibling mask parameter `maxSpeedCal = 5` and a base variable `maxSpeedCal = 1`, `value@maxSpeed` is `1`; inside a masked block whose mask has `maxSpeedCal = 7`, it is `7`.

`maskObj.getParameter('p').Value = ...` changes a value silently (no callback, no init). What each way of setting a value runs: "Callbacks and Init When a Value Is Set" in `parameter-callbacks-mask-init.md`; batching several values: `audit-rules.md`.

## Parameter Promotion

```matlab
% Promote a child block parameter to the parent mask ('ChildBlock/Param')
mask.addParameter('Type', 'promote', 'Name', 'childGain', 'TypeOptions', {'Gain/Gain'});

% System mask on a subsystem file (Subsystem Reference): same 'ChildBlock/BlockParameter' form
sysMask = Simulink.Mask.create(subBD);
sysMask.addParameter('Type', 'promote', 'TypeOptions', 'Constant/Value', ...
    'Name', 'Value', 'Prompt', 'Value');
sysMask.addParameter('Type', 'promote', 'TypeOptions', 'AND/Operator', ...
    'Name', 'Operator', 'Prompt', 'Operator');
sysMask.addParameter('Type', 'promote', 'TypeOptions', 'Out1/Unit', ...
    'Name', 'Unit', 'Prompt', 'Unit');
% Supported promoted types: edit, slider, checkbox, popup, min, max, unit, unidt (data type)

% System mask on a model (Model block): promote from blocks inside the referenced model
sysMask.addParameter('Type', 'promote', 'TypeOptions', 'Gain/Gain', ...
    'Name', 'GainValue', 'Prompt', 'Gain:');
sysMask.addParameter('Type', 'promote', 'TypeOptions', 'SubSys/Gain/Gain', ...      % nested
    'Name', 'NestedGain', 'Prompt', 'Nested Gain:');
sysMask.addParameter('Type', 'promote', 'TypeOptions', 'MaskedBlock/MaskParam', ... % from a masked block
    'Name', 'FromMasked', 'Prompt', 'From Masked:');

% Promotion info: pass the CHILD block and its parameter; returns the masked block and mask parameter
[maskBlk, maskParam] = Simulink.Mask.getPromotedInfo([blockPath '/Gain'], 'Gain', 0);

% Promotable parameters (block: child block path; level: search depth)
mask.getPromotableParameters(block, level);
mask.isPromotable(block, paramName);
```

**Promotion rules:**
- One-to-one: each child parameter maps to one parent mask parameter
- Many-to-one: multiple child parameters promoted to a single parent parameter (user provides one value for all)
- Cannot change `Evaluate` property of a promoted parameter
- Can only **lower** tunability (tunable child → non-tunable parent is OK; reverse is NOT)
- Callback order: child parameter callback executes first, then parent parameter callback (child callbacks of built-in blocks: "Promoted Parameter Callbacks" in `parameter-callbacks-mask-init.md`)
- Promoting the same child parameter twice warns `Simulink:Masking:Promote_Parameter_AlreadyPromoted`
- Removing a promoted parameter and re-adding it preserves the promotion binding; promoted values and TypeOptions persist across save and reopen
- Promoted parameter changes on a Subsystem Reference instance are stored with that block in the top model; they don't change or lock the subsystem file

## Passing Mask Parameter Values to Child Blocks

Preferred: **promotion** or **workspace resolution** — both keep the value tunable in generated code.

**Approach 1 — Parameter promotion (preferred for direct pass-through).** Declarative, tracked by Simulink, tunability fully preserved, inherits the child parameter's type and constraints:

```matlab
mask = Simulink.Mask.create('model/MySub');
mask.addParameter('Type', 'promote', 'Name', 'constVal', 'TypeOptions', {'Constant/Value'});
```

**Approach 2 — Workspace resolution.** The mask parameter is a variable in the mask workspace; the child references it by name:

```matlab
mask = Simulink.Mask.create('model/MySub');
mask.addParameter('Type', 'edit', 'Name', 'K', 'Prompt', 'Constant Value:', 'Value', '5');
```

The child block parameter's value is the name of the masked parent's parameter: the Constant's `Value` is `'K'`, set once at authoring time.

With `Evaluate = 'on'` (default), `K` resolves from the mask workspace, so the Constant outputs whatever the user sets on the dialog; the symbolic reference keeps it tunable. Use this when the child needs an expression of mask parameters (`'2*K'`), or when the child parameter does not map cleanly to promotion.

**Approach 3 — `set_param` from mask initialization.** Works and is used by many blocks, but the value is inlined in generated code, init reruns on every change, and the model is marked dirty — acceptable when tunability does not matter. For a non-numeric choice (for example a Logical Operator's `Operator`), give the mask parameter `Evaluate='off'` so init receives the text instead of the index. Do not set child parameters from a parameter callback — callbacks also run on Cancel. On a **library block** this needs `SelfModifiable = 'on'` on the library mask; otherwise every linked instance errors with `SetParamLinkChangeErr` and the child keeps its library value ("What Linked Instances Need from the Library Mask" in `mask-flavours.md`). Promotion and workspace resolution need no `SelfModifiable`.

**Decision rule:** promotion for direct pass-through; workspace resolution when promotion isn't sufficient; `set_param` from mask init only when the value does not need to be tunable. Computed values that must stay tunable: `tunability-and-variant-controls.md`.

## Popup Values — Index, User-Specified Members, Enumeration Class

By default, the evaluated value of a popup is the **index** of the selected option. Four ways to give the options values:

1. **Plain options** — a cell array of strings (`'TypeOptions', {'a', 'b'}`): the evaluated value is the index
2. **Options with values, no enumeration** — `EnumerationMembers` with a display name and a value each, but no member names and no `EnumNameInGeneratedCode`: the evaluated value is the member's value; no enumeration is created (below)
3. **Options from user-specified values** — `EnumerationMembers` with a name, a display name, and a value each, and `EnumNameInGeneratedCode`; Simulink creates the enumeration for you (below)
4. **Options from an external enumeration class** — `ExternalEnumerationClass` names an existing enumeration class file (for example a `Simulink.IntEnumType` subclass)

**Options with values, no enumeration:**

```matlab
members = [Simulink.Mask.EnumerationMember('', 'Low', 0.2), Simulink.Mask.EnumerationMember('', 'High', 0.5)];
mask.addParameter('Type', 'popup', 'Name', 'f', 'Prompt', 'Factor:', ...
    'TypeOptions', Simulink.Mask.EnumerationTypeOptions('EnumerationMembers', members));
```

- The evaluated value is the member's `Value` as a double, also for integer values (`value@f` is `0.5` when `f` is `'High'`); a child can use the parameter directly (`Gain = 'f'`)
- Set the parameter by display name (`'High'`); setting it by value (`'0.5'`) errors
- Generated code keeps the value as a tunable mask parameter (`/* Mask Parameter: <block>_f */ 0.5`); no enumeration type is declared

**Options from user-specified values:**

```matlab
% Simulink.Mask.EnumerationMember(MemberName, DescriptiveName, Value)
typeOptions = Simulink.Mask.EnumerationMember.empty(3, 0);
typeOptions(1) = Simulink.Mask.EnumerationMember('alpha', 'XFactorAlpha', 0.001);
typeOptions(2) = Simulink.Mask.EnumerationMember('beta', 'XFactorBeta', 0.0001);
typeOptions(3) = Simulink.Mask.EnumerationMember('gamma', 'XFactorGamma', 0.00001);

enumObj = Simulink.Mask.EnumerationTypeOptions('EnumerationMembers', typeOptions, ...
    'EnumNameInGeneratedCode', 'XFactor');
mask.addParameter('Type', 'popup', 'Name', 'xfactor', 'Prompt', 'XFactor:', 'TypeOptions', enumObj);
```

- Simulink creates an enumeration class named by `EnumNameInGeneratedCode` (`XFactor`, a `Simulink.IntEnumType` with members `alpha`, `beta`, `gamma`) while the model is loaded — no class file to write
- The dialog shows the descriptive names; set the parameter by descriptive name (`'XFactorBeta'`; `'beta'` errors)
- The evaluated value depends on the member values. Non-integer values: the member's `Value` as a double (`value@xfactor` is `1.0000e-04`), so a child can use the parameter directly (`Gain = 'xfactor'`). All-integer values: the enumeration member (`value@algoType` → `AlgoTypes.AlgoA`, class `AlgoTypes`), so variant conditions can compare it with `AlgoTypes.AlgoA`
- **Generated code** keeps the choice as an enumeration: `typedef enum { XFactor_alpha = 1, XFactor_beta, ... } XFactor;`, each block instance's parameter becomes its own tunable mask parameter of that type (`/* Mask Parameter: <block>_xfactor */`), and the member values are a table (`XFactorValues`) indexed by it. With plain options, a child that gets the value through `set_param` or an init mapping sees an inlined number instead
- The same popup is how to give options non-integer values **and** an enumeration in generated code without an enumeration class file or any workspace definition

**Options from an external enumeration class:**

```matlab
enumOpts = Simulink.Mask.EnumerationTypeOptions('ExternalEnumerationClass', 'AlgoTypes');
mask.addParameter('Type', 'popup', 'Name', 'algoType', 'Prompt', 'Algorithm:', 'TypeOptions', enumOpts);
```

| `EnumerationTypeOptions` property | Description |
|----------|-------------|
| `ExternalEnumerationClass` | Name of an existing enumeration class |
| `EnumNameInGeneratedCode` | Enumeration name for the created class and in generated code |
| `EnumerationMembers` | Array of `Simulink.Mask.EnumerationMember` (`MemberName`, `DescriptiveName` shown in the popup, `Value`) |

Model system masks accept popups and radio buttons only with enumeration options (`system-masks.md`). Variant controls driven by an enumeration popup: `tunability-and-variant-controls.md`.

## Data Type Parameter

A data type parameter gives the dialog a data type selector for a child block's output data type. Create it with a `unidt(...)` type string; the child uses the selected type when its data type field names the parameter:

```matlab
maskObj = Simulink.Mask.get(blk);
maskObj.addParameter('Name', 'k', 'Type', 'edit', 'Value', '3');
maskObj.addParameter('Name', 'DataType', 'Type', 'unidt({i=Inherit: Inherit via internal rule}{b=double|single})');
maskObj.getParameter('DataType').Value = 'single';
```

The child block parameters' values are the names of the masked parent's parameters: the Gain's `Gain` is `'k'` and its `OutDataTypeStr` is `'DataType'`.

- Type string groups: `{i=...}` lists inherit rules, `{b=...}` built-in types, `{u=...}` user-defined type names; `{a=<this parameter>|<min>|<max>|<value>}` associates design minimum, maximum and value parameters (optional). Setting `Type` on an existing parameter works too (`p.Type = 'unidt(...)'`)
- The selected type is resolved at update diagram, not when it is set. Setting a value on the mask parameter checks only that it is one the selector offers (`'int8'` here errors with "Invalid data type specification"; `.Value` warns and keeps the previous value); a user-defined name (`{u=myType}`) is accepted even if `myType` does not exist, and the update fails with "'myType' does not resolve to a valid data type"
- Offer only inherit rules the child supports — otherwise the update fails with "Invalid setting in '<child>' for parameter 'OutDataTypeStr'". The Gain block rejects `Inherit: auto`; the Data Type Conversion block rejects `Inherit: auto` and `Inherit: Inherit via internal rule` (it accepts `Inherit: Inherit via back propagation`)
- `Evaluate` cannot be turned off
- With an `{a=...}` association, set the data type with `maskObj.getParameter('DataType').Value`. Until the model is saved and reloaded, setting a value of `'single'` on the `DataType` mask parameter writes `'single'` into the associated value parameter (`k`) and leaves the data type unchanged
- `min` / `max` parameters are design ranges, not validation (a value above `max` updates without error) — use constraints (`constraints.md`)

## Released Libraries — Changing Options or Removing Parameters

Users' models store instance values of library mask parameters. When a released library block changes:
- **Changed TypeOptions:** models with an old value saved show a warning at load. Use a forwarding table to map old values to new ones.
- **Removed parameter:** models with instance data for it show warnings at load. Use a forwarding table with a transform function that removes the parameter from the instance data.

Changing options at run time from a callback (including on linked instances): "Dialog Options That Change" in `parameter-callbacks-mask-init.md`.

----

Copyright 2026 The MathWorks, Inc.

----
