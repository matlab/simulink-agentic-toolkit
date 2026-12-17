# System Masks — Model and Subsystem Reference

Load when creating, changing, or auditing a mask on a model or subsystem file (Model blocks, Subsystem Reference blocks), or a masked block inside a referenced subsystem. A mask is a system mask when its owner is a block diagram (`strcmp(bdroot(blk), blk)`). Block-mask rules in `audit-rules.md` still apply unless a rule here overrides them.

## Create a System Mask

A system mask is created on a model or subsystem block diagram, not on a block. It defines the interface of a reusable component, like function parameters in MATLAB:
- **Model** (referenced by Model blocks): `Simulink.Mask.create(model)`. Model workspace variables marked as arguments (`ParameterArgumentNames`) become mask parameters ("Model System Masks" below); each Model block shows them in its dialog with its own instance values.
- **Subsystem file** (referenced by Subsystem Reference blocks): `Simulink.Mask.create(subBD)`. Every Subsystem Reference block shows the mask and holds its own values.

A Subsystem Reference block cannot be masked directly: `Simulink.Mask.create(ssRefBlock)` throws `Simulink:SubsystemReference:CannotMaskSubsystemReferenceBlock` (or `Simulink:Masking:CannotMaskAlreadyMaskedBlock` when the referenced file already has a system mask). Create the system mask on the subsystem file instead.

## gcb / gcs in System Mask Code

When a subsystem file has a system mask and is referenced by a Subsystem Reference (SSRef) block, `gcb` and `gcs` behave differently from regular block masks:

| Context | `gcb` returns | `gcs` returns |
|---------|---------------|---------------|
| **Regular block mask** (callback/init) | The block path: `'Model/MySubsystem'` | The parent system: `'Model'` |
| **System mask on standalone BD** (opened directly) | The BD name: `'mySubBD'` | The BD name: `'mySubBD'` |
| **System mask via SSRef** (callback/init triggered from top model) | The **SSRef block path in the top model**: `'TopModel/Subsystem Reference'` | The **top model name**: `'TopModel'` |

```matlab
%% Setup: subsystem BD 'mSubBD' has a system mask with init code

%% WRONG — hardcoded BD name breaks in SSRef context:
% When opened standalone: gcb = 'mSubBD'    → 'mSubBD/Integrator' works
% When via SSRef:         gcb = 'Top/SSRef1' → 'mSubBD/Integrator' targets
%                                               the BD directly, NOT the instance!
mask.Initialization = "replace_block('mSubBD/Integrator', 'Integrator', 'DiscreteIntegrator', 'noprompt');";

%% RIGHT — gcb-relative path works in BOTH contexts:
% When opened standalone: gcb = 'mSubBD'     → [gcb '/Integrator'] = 'mSubBD/Integrator'     ✓
% When via SSRef:         gcb = 'Top/SSRef1'  → [gcb '/Integrator'] = 'Top/SSRef1/Integrator' ✓
mask.Initialization = "replace_block([gcb '/Integrator'], 'Integrator', 'DiscreteIntegrator', 'noprompt');";

% Structural changes like this need SelfModifiable='on' on the subsystem file's mask.
% To pass a VALUE to a child, do not use set_param at all: set the child parameter
% to the mask parameter name once (workspace resolution), e.g. Gain = 'k'.
```

**Rule: always build paths from `gcb` in system mask init and callback code; never hardcode the subsystem BD name.**
- A hardcoded `set_param('myBD/Block', ...)` edits the shared file regardless of which instance ran the code. Use `[gcb '/Block']`.
- Never build child paths from `gcs` — in SSRef context it is the top model.
- Code that tests `contains(gcb, 'myBD')` fails in SSRef context. Use `bdroot(gcb)` for the root model, or `get_param(gcb, 'ReferencedSubsystem')` for the referenced file.
- Two SSRef blocks referencing the same file each see their own block path as `gcb` — each instance is independent.

## Model System Masks

### Supported Parameter Types

The restrictions apply to **model** system masks (Model Reference). On a model, `addParameter` with an unsupported type or with plain-string options throws `Simulink:Masking:Methods_Invalid_InputTypes`. Changing an existing parameter's `Type` to an unsupported type throws `UnsupportedParameterTypeOnSystemMask`, and assigning plain strings to an existing parameter's `TypeOptions` throws `PlainTypeOptionsNotAllowedOnSystemMask`. **Subsystem-file** system masks (Subsystem Reference) accept plain popups and comboboxes.

| Model system mask — accepted | Model system mask — throws |
|-----------|---------------------------|
| `edit`, `checkbox`, `slider`, `spinbox`, `dial` | `combobox`, `listbox`, `textarea`, `sysobject` |
| `popup`, `radiobutton` with `Simulink.Mask.EnumerationTypeOptions` | `popup`, `radiobutton` with plain-string TypeOptions |

Derived parameters (`p.Behavior.Derived`) are not supported on **model** system masks ("Unable to set Derived property … not supported for system masks"). Subsystem-file system masks accept them.

```matlab
% On a model system mask — these work:
sysMask.addParameter('Type', 'edit', 'Name', 'p1', 'Value', '10');
sysMask.addParameter('Type', 'checkbox', 'Name', 'p2', 'Value', 'on');
sysMask.addParameter('Type', 'slider', 'Name', 'p4');
enumOpts = Simulink.Mask.EnumerationTypeOptions('ExternalEnumerationClass', 'MyEnumClass');
sysMask.addParameter('Type', 'popup', 'Name', 'p3', 'TypeOptions', enumOpts);

% On a model system mask — these throw Methods_Invalid_InputTypes:
sysMask.addParameter('Type', 'combobox', 'Name', 'c1', 'TypeOptions', {'A','B'});   % ERROR
sysMask.addParameter('Type', 'popup', 'Name', 'c2', 'TypeOptions', {'A','B'});      % ERROR (plain strings)
```

Enumeration options from an external class or from inline members: "Popup Values" in `parameters.md`.

### Mask Parameters from Model Arguments

When a model already has workspace variables marked as arguments (`ParameterArgumentNames`), `Simulink.Mask.create` creates mask parameters from them:

```matlab
% Model workspace variable 'Gain' = 10, marked as an argument (the model's ParameterArgumentNames is 'Gain')
mdlWS = get_param(model, 'ModelWorkspace');
mdlWS.assignin('Gain', 10);

% Create system mask — creates 'Gain' parameter with Value='10'
sysMask = Simulink.Mask.create(model);
param = sysMask.getParameter('Gain');
% param.Value == '10' (workspace value, not variable name)
```

| Workspace Variable Type | Mask Parameter Value |
|---|---|
| Plain numeric (`10`) | `'10'` |
| `Simulink.Parameter(10)` | `'10'` (extracts `.Value`); ClassObject preserves the Simulink.Parameter |
| Matrix (`[1 2; 3 4]`) | `mat2str([1 2; 3 4])` = `'[1 2;3 4]'` |
| Logical (`true`) | `'true'` |
| Enum (`MyEnum.Red`) | `char(MyEnum.Red)` = `'Red'` |

Parameters created from arguments get Prompt `'<Name>:'`, `Evaluate='on'` and `Tunable='on'`.

Arguments added **after** the system mask exists are synchronized the same way — setting `ParameterArgumentNames` creates the mask parameter with the workspace value, for all value types above, and it persists across save and reopen:

```matlab
modelName = 'mySysMaskModel';   % model that already has a system mask
mdlWS = get_param(modelName, 'ModelWorkspace');
mdlWS.assignin('Gain', 10);
% then the model's ParameterArgumentNames = 'Gain' → mask parameter 'Gain' created, Value '10'
```

**Enum model arguments** do not become a popup — they become an `edit` parameter with Value `'Red'`. To get a drop-down, change the existing parameter's type and give it the enum value as its ClassObject — the options come from the enum class and the current value is kept. This needs ClassObject, available after R2026b ("ClassObject Property" below); in R2026b and earlier, changing the type to `popup` errors with `Unrecognized style 'popup'`:

```matlab
mdlWS.assignin('E', MyEnum.Red);                 % the model's ParameterArgumentNames = 'E'
sysMask = Simulink.Mask.create(model);           % 'E' is Type 'edit', Value 'Red'
p = sysMask.getParameter('E');
p.Type = 'popup';
p.ClassObject = mdlWS.getVariable('E');          % options MyEnum.*, Value 'MyEnum.Red', still linked to the workspace
```

The same works when the workspace variable is a `Simulink.Parameter` of enum type (`DataType = 'Enum: MyEnum'`): setting it as the ClassObject fills the options, and the workspace keeps the `Simulink.Parameter` (DataType, Description, ...) with its `.Value` synced. Setting a ClassObject of another enum class switches the options to that class.

Do not remove and re-add the parameter: removing a model system mask parameter deletes its workspace variable, and a re-added popup starts at the first enum member (the old value and any `'Value'` passed to `addParameter` are lost).

A model system mask popup with inline members (`EnumerationMembers`, `parameters.md` "Popup Values") stores the char `'<EnumNameInGeneratedCode>.<member>'` in the model workspace, and its `Value` is the member's descriptive name.

### Model Workspace Sync

- Adding a parameter to a model system mask creates the model workspace variable and adds it to `ParameterArgumentNames`; removing the parameter deletes both.
- Edits made in the model workspace (`assignin`, `evalin`, changing a `Simulink.Parameter`'s `Value`) update the mask parameter's Value and `MaskValues`.
- Setting an enum value as the ClassObject of a popup or radiobutton fills in its TypeOptions and Value from the enum class.
- Copying a model system mask to another model's system mask keeps ClassObject; the copy is independent of the source.

### ClassObject Property — Link to the Model Workspace Variable

In releases after R2026b, **model** system mask parameters have a `ClassObject` property (subsystem-file system masks and block masks throw `ClassObjectNotAllowed`): it links the mask parameter Value with the corresponding model workspace variable, in both directions. R2026b and earlier have the property but ignore an assignment, so `isprop(param, 'ClassObject')` does not tell you whether it works. Check by setting it and reading it back (for a numeric parameter, `param.ClassObject = Simulink.Parameter(str2double(param.Value))`; still empty means not available). If it is not available, tell the user that mask parameters cannot be linked to model workspace variables in their release, and stop; the ClassObject rules below do not apply.

```matlab
% Set ClassObject via Name-Value pair during creation
sysMask.addParameter('Type', 'edit', 'Name', 'K', 'Value', '10', ...
    'ClassObject', Simulink.Parameter(10));

% Set or read ClassObject on an existing parameter
param = sysMask.getParameter('K');
param.ClassObject = Simulink.Parameter(42);
co = param.ClassObject;   % the Simulink.Parameter object (or [])

% ALLOWED: scalar Simulink.Parameter (also mpt.Parameter), Simulink.LookupTable, Simulink.Breakpoint;
% plain double, single, integer types, logical, char, string, struct, and numeric/logical/char arrays and matrices.
% A parameter added without ClassObject gets a double workspace variable.
param.ClassObject = 42;
param.ClassObject = [1 2; 3 4];

% REJECTED:
param.ClassObject = Simulink.Signal;                                % UnSupportedTypeInClassObject
param.ClassObject = [Simulink.LookupTable, Simulink.LookupTable];   % ClassObjectMustBeScalar (any object array)
```

When a parameter has a ClassObject, changing either side updates the other:

| Mask parameter type | You set the mask `Value` to… | ClassObject becomes… |
|---|---|---|
| `edit` | `'42'` | `42` — or, if the ClassObject is a `Simulink.Parameter`, its `.Value` becomes `42` |
| `checkbox` | `'on'` / `'off'` | `true` / `false` |
| `slider` / `dial` / `spinbox` | `'7'` | `7` |
| `popup` / `radiobutton` with enum options | `'MyEnum.Red'` (external enum class) or the descriptive name (inline members) | the enum value |

The reverse also holds: assigning the ClassObject (or a `Simulink.Parameter`'s `.Value`) rewrites the mask `Value` in the text form shown in the middle column — for example `param.ClassObject.Value = 99` makes `Value` `'99'`.

Special cases:
- **Struct:** `Value` holds a constructor string such as `struct('a',10,'b',12)`, nested structs included.
- **Matrix:** `Value` holds the `mat2str` text, e.g. `'[1 2;3 4]'`; ClassObject holds the matrix.
- **Expression:** if `Value` is a MATLAB expression rather than a literal, it is not synced; the expression is kept as-is.
- **`Simulink.Parameter`:** the object is kept — changing `Value` updates its `.Value` instead of replacing it.

### Instance Values on Model Blocks

A Model block referencing a model with a system mask exposes its parameters per instance. This instance's value is the Model block's mask parameter value (`K` is `'7'` on the block).

- **Prefer the mask parameter** (`K`): the block's dialog and the simulation agree at once. The Model block's `ParameterArgumentValues` and `InstanceParameters` also set the value simulation uses, but bypass the mask; for a mask parameter, their entry is the parameter name (`'K'`).
- Writing a literal through `ParameterArgumentValues` or `InstanceParameters` sets the value simulation uses, and it is saved — but in the same session the block's dialog keeps showing the old value and a value set on the `K` mask parameter is ignored. After the top model is saved and reopened, the dialog shows the written value and setting a value on `K` works again. Do not mix the two ways in one session.
- Instance values are stored in the top model, not in the referenced model; a variable with the same name in the top model's workspace or the base workspace is ignored.
- When the system mask parameter's Value is an expression (for example `'myVar'`), a Model block shows the workspace value (ClassObject) as its default, not the expression.
- Several Model blocks referencing the same model each get their own independent set of instance values.
- Model blocks that were loaded before the system mask was created do not show its parameters (setting a value on `K` errors "ModelReference block does not have a parameter named 'K'"; an update diagram does not fix it). Run `Simulink.ModelReference.refresh(mb)` for each Model block, or reopen the top model.
- Enum values are set as `'MyEnum.Red'`, struct values as a constructor string: `'struct(''lo'',-1,''hi'',1.5)'`.

### SelfModifiable on a Model System Mask

Not allowed — `SelfModifiable='on'` throws `Invalid_MaskSelfModifiable_Flag_SystemMask`. Structural init (`add_block`, `delete_block`, `add_line`, `set_param` on children) fails with `Bad_Init_Commands`; only non-structural init works.

## Subsystem-File System Masks

### Self-Modifiable Subsystem-File Masks — Per-Instance Structure

`SelfModifiable='on'` is allowed on a subsystem file's mask: each Subsystem Reference instance gets its own internal structure. General self-modifiable guidance (cleanup before rebuild, `find_system` options, variants vs self-modifiable): `self-modifiable-and-variants.md`.

- Each Subsystem Reference instance runs the mask init. Blocks added, deleted, or replaced and port-count changes stay in that instance; other instances and the subsystem file are unchanged. Port connections survive a replace.
- Instance changes mark only the **top model** dirty, and persist across save, close, and reopen of the top model.
- The same init also runs on the subsystem file itself. Branch on `get_param(gcb, 'Type')` — `'block'` for an instance (paths `[gcb '/X']`), `'block_diagram'` for the file. Changes made on the file do not reach instances that already hold their own structure, so make init idempotent and reversible: restore the default structure in the "no change" branch. Running the mask on the file marks both the file and the top model dirty.
- `SelfModifiable` defaults to `'off'` and is saved with the file; exporting to R2022b resets it to `'off'`.

Example — Continuous or Discrete integrator per instance. The subsystem file `myPlant` contains In1 → Integrator named `test` → Out1:

```matlab
subBD = 'myPlant';
sysMask = Simulink.Mask.create(subBD);
sysMask.SelfModifiable = 'on';
sysMask.addParameter('Type', 'popup', 'Name', 'time', ...
    'TypeOptions', {'Continuous', 'Discrete'}, 'Value', 'Continuous');
sysMask.CallbackFile = 'replaceIntegratorMaskInit';
```

Then save the subsystem file.

```matlab
% replaceIntegratorMaskInit.m — CallbackFile class (format: parameter-callbacks-mask-init.md);
% a plain function called from the Initialization text, e.g. 'replaceIntegrator();', also works
classdef replaceIntegratorMaskInit
    methods (Static)
        function MaskInitialization(~)
            switch get_param(gcb, 'time')
                case 'Continuous'
                    replace_block([gcb '/test'], 'DiscreteIntegrator', 'Integrator', 'noprompt');
                case 'Discrete'
                    replace_block([gcb '/test'], 'Integrator', 'DiscreteIntegrator', 'noprompt');
            end
        end
    end
end
```

Use it: in the top model, add a Subsystem Reference block with `ReferencedSubsystem = 'myPlant'`, and set its `time` to `'Discrete'` — that instance's `test` block becomes a Discrete-Time Integrator; other instances and the file keep theirs.

### Rules for Self-Modifiable System Mask Init

| Rule | Error if violated |
|---|---|
| `SelfModifiable` must be `'on'` on the subsystem file | `Bad_Init_Commands` + `UnableToModifyWithoutSelfModifyingMask` |
| The subsystem file's mask must not reach into a **masked child** to change that child's content — the child's own self-modifiable mask must do it. A masked subsystem *above* the Subsystem Reference block may still set parameters inside it | `Bad_Init_Commands` + `ContentMustModifiedByNearestParentMaskedBlock` |
| Content must not be changed from model callbacks (InitFcn, etc.) | `CallbackEvalErr` + `UnableToModifyByModelCallback` |
| An outer subsystem file's mask must not edit **inside** a nested Subsystem Reference (it may delete, re-add, re-reference, and wire the nested block itself). Setting `ReferencedSubsystem` already triggers the error | `Bad_Init_Commands` + `UnableToModifyByOutsideAncestorBlockCallback` |
| A linked library block inside the subsystem file edits its own content: its **own** `SelfModifiable` decides — `'off'` errors even when the file's mask is `'on'`; `'on'` works even when the file's mask is `'off'` | `Bad_Init_Commands` + `SetParamLinkChangeErr` |
| A masked block **inside** a referenced subsystem must not change its own contents from init (`set_param` on inner blocks, `add_block` / `delete_block`). Fix, in this order: **values** — workspace resolution (set the inner parameter to an expression of the mask parameter once, remove the `set_param`); **known configurations** — a Variant Subsystem controlled by the mask parameter; **only if a structural change is truly needed** — make the inner block a linked library block with its own `SelfModifiable='on'` (turning `SelfModifiable` on for a block that is not a library link still errors) | `Bad_Init_Commands` + `UnableToModifyWithoutSelfModifyingMask` |

## Copy Mask Workflows

**Block mask → system mask:** unsupported parameter types are **converted to edit**:

```matlab
blkMask = Simulink.Mask.get([srcModel '/Gain']);
sysMask = Simulink.Mask.get(tgtModel);
sysMask.copy(blkMask);
% combobox → edit, listbox → edit
% edit, checkbox, popup, slider remain unchanged
```

**Model system mask → block mask:** `ClassObject` is **cleared** on all copied parameters (block masks do not support ClassObject):

```matlab
sysMask = Simulink.Mask.get(srcModel);
blkMask = Simulink.Mask.get([tgtModel '/Gain']);
blkMask.copy(sysMask);
% All params copied, but ClassObject is empty on block mask params
```

**Subsystem-file system mask → model:** copying creates a model workspace variable for each parameter, with the parameter's value; types are preserved (double, string, logical, `Simulink.Parameter`, base workspace variables).

----

Copyright 2026 The MathWorks, Inc.

----
