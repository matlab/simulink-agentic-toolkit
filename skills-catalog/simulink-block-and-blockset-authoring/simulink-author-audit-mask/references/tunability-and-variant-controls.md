# Mask Parameter Tunability and Variant Controls from Masks

Load when mask parameters must stay tunable in generated code, or when mask parameters drive variant controls.

## Mask Parameter Tunability

### Code Generation Tunability Defaults

The model's **Default parameter behavior** (`DefaultParameterBehavior`) decides:

| Setting | Mask parameters in generated code |
|---------|-----------------------------------|
| `'Tunable'` (the usual Simulink Coder / GRT setting) | **Tunable** |
| `'Inlined'` (typical with Embedded Coder templates and efficiency objectives) | **Inlined** (non-tunable) |

To make specific parameters tunable when the model inlines parameters: reference a `Simulink.Parameter` workspace variable with non-auto storage class:
```matlab
% In base or model workspace:
myParam = Simulink.Parameter;
myParam.Value = 5;
myParam.CoderInfo.StorageClass = 'ExportedGlobal';
% Then set mask parameter value to 'myParam'
```

### Mask Code That Inlines Values

- `set_param` from mask init that copies a value into a child block **inlines** it — the expression dependency is lost. Pass values by promotion or workspace resolution instead ("Passing Mask Parameter Values to Child Blocks" in `parameters.md`).
- A value computed in mask init (`force = mass * acceleration;`, inner Gain uses `force`) is also inlined. That is normal and fine when it does not need to be tunable — and necessary when the computation is involved or calls Simulink APIs.

### Keeping a Computed Value Tunable

When a computed value must stay tunable, keep the expression instead of the value:

```matlab
% Derived mask parameter (Behavior object, R2026b and later; check with isprop), remove the init line:
mask = Simulink.Mask.get(blk);
p = mask.addParameter('Type', 'edit', 'Name', 'force', 'Value', 'mass*acceleration');
p.Behavior.Derived = 'on';

% Otherwise (R2023b and later): function-handle assignment in a callback-file MaskInitialization
ws = maskInitContext.MaskWorkspace;
ws.set('force', @()forceCallbacks.computeForce(mass, acceleration));   % computeForce: static method, plain MATLAB (code-generation compatible)
```

Simple expressions: remove the init line; the child block parameter's value is the expression of the masked parent's parameters — the Gain's `Gain` is `'mass*acceleration'`.

Each form keeps `mass` and `acceleration` as tunable parameters, and the generated code computes `mass * acceleration`. Derived parameters exist when `isprop(p,'Behavior') && isprop(p.Behavior,'Derived')` ("Behavioral Properties" in `dialog-and-properties.md`).

### Deferred Evaluation with @() — Rules

```matlab
ws = maskInitContext.MaskWorkspace;
ws.set('force', @()file.func(mass, acceleration));   % creates a new variable — expression kept
ws.set('k', @()file.func(mass, acceleration));       % changes existing mask parameter k — expression kept
ws.set('k', 5);                                      % plain value — stored as a value, not tunable
```

`@()` tells Simulink to retain the expression rather than evaluating and storing the result, both for a new mask workspace variable and for an existing mask parameter. The form is available from R2023b and needs callback-file mode.

The factory (`file.func` above) must be a **static method of the callback-file class** whose body is **code-generation compatible** (the MATLAB subset supported for code generation): plain MATLAB operations only — no Simulink APIs such as `get_param`, `set_param`, `Simulink.Mask` / mask-object methods, or `find_system`. Only then can the expression be kept in generated code and the result stay tunable. A factory that calls `get_param` still simulates correctly, but code generation silently inlines the value (`/* Expression: force */`) — no error or warning, so check the generated code (Audit Step 4 in SKILL.md shows how).

Values computed from a custom table cannot stay tunable this way: "Tunability" in `custom-table.md`.

## Variant Controls from Masks

Two workflows connect mask parameters to Variant Subsystem (VSS) choice blocks through a variant control (VC, `Simulink.VariantControl`) and optional variant variable (VV, `Simulink.VariantVariable`):

| Workflow | Where VC/VV Live | Mask Role | Best For |
|----------|-----------------|-----------|----------|
| **Workflow 1 — Mask Init** | Mask workspace (created via `@()` in mask init) | Mask parameter drives VC value; mask init creates `Simulink.VariantControl` / `Simulink.VariantVariable` | Per-instance variant selection on reusable library blocks |
| **Workflow 2 — External Workspace** | Base workspace or model workspace | Mask parameter is **not** used; VC/VV are authored in base/model workspace or data dictionary | Model-level variant configuration shared across instances |

### Workflow 1 — Variant Control Created in Mask Initialization (R2026a+)

The mask parameter (typically a popup whose options are an enumeration) supplies the value; mask init creates the `Simulink.VariantControl` and optional `Simulink.VariantVariable` in the mask workspace using `@()` deferred evaluation.

**Step 1 — Create mask parameters:**
```matlab
mask = Simulink.Mask.get(blockPath);
members = [Simulink.Mask.EnumerationMember('AlgoA', 'Algorithm A', 1), ...
           Simulink.Mask.EnumerationMember('AlgoB', 'Algorithm B', 2)];
enumOpts = Simulink.Mask.EnumerationTypeOptions('EnumerationMembers', members, ...
    'EnumNameInGeneratedCode', 'AlgoTypes');
mask.addParameter('Type', 'popup', 'Name', 'algoType', ...
    'Prompt', 'Algorithm:', 'TypeOptions', enumOpts);
```

Let Simulink create the enumeration from the mask (`EnumerationMembers`, "Popup Values" in `parameters.md`): no class file to write or ship with the model. Give the members integer values so the parameter evaluates to the enumeration member (`AlgoTypes.AlgoA`); conditions such as `vAlgo == AlgoTypes.AlgoA` then work, and generated code declares `typedef enum { AlgoTypes_AlgoA = 1, AlgoTypes_AlgoB } AlgoTypes;`. Use `ExternalEnumerationClass` only when the enumeration class already exists and is shared with other code.

**Step 2 — Write callback file:**
```matlab
classdef myMaskCallbacks
    methods(Static)
        function MaskInitialization(maskInitContext)
            ws = maskInitContext.MaskWorkspace;
            % Variant Control — value comes from mask parameter
            ws.set('vAlgo', @()myMaskCallbacks.createVC(algoType));
            % Variant Variable — value depends on VC condition
            ws.set('pGain', @()myMaskCallbacks.createVV());
        end

        function out = createVC(algoType)
            out = Simulink.VariantControl('Value', algoType, ...
                'ActivationTime', 'startup');
        end

        function out = createVV()
            out = Simulink.VariantVariable('Choices', {...
                'vAlgo == AlgoTypes.AlgoA', 0.25, ...
                'vAlgo == AlgoTypes.AlgoB', 0.75});
        end
    end
end
```

**Step 3 — Assign callback file:**
```matlab
mask.CallbackFile = 'myMaskCallbacks';
```

**Key mechanics:**
- `@()` preserves the expression for re-evaluation when variant conditions change — required for tunability
- The mask parameter name (`algoType`) is referenced as a bare variable inside the `@()` function arguments — the mask init framework resolves it from the mask workspace
- `Simulink.VariantVariable` specifies condition-value pairs — the active value depends on which control condition matches
- Child blocks inside the VSS reference `vAlgo` and `pGain` by name from the mask workspace

**Writing the `@()` call:**
- Pass mask parameters as-is — `@()fn(maskParam)`, not `@()fn(maskParam + 1)`; do arithmetic inside the factory function
- Every mask parameter passed must have `Tunable` on (or run-to-run) and `Evaluate='on'`
- Pass at least one mask parameter to the `VariantControl` factory (a `VariantVariable` factory may take none)
- Make the factory a static, code-generation compatible method of the callback-file class (see "Deferred Evaluation with @() — Rules" above)
- Use plain numeric or enum values for the `VariantControl` `Value` and the `VariantVariable` choices, not `Simulink.Parameter` objects
- Set the Variant Subsystem's activation time to `'inherit from Simulink.VariantControl'` so it follows the control created in mask init (a fixed `'startup'` on the block warns that it expects to inherit)
- With startup or runtime activation time, make each variant choice atomic (`TreatAsAtomicUnit='on'`); reference the `VariantControl` (or a dialog mask parameter) in the conditions, not a plain variable created in init

**What generated code keeps (startup activation):** the model initialize function selects the variant variable's value from the variant control (`if (... == AlgoTypes_AlgoB) pGain = 0.75; else pGain = 0.25;`). Whether the choice can still be switched at startup depends on the model's *Default parameter behavior*:
- `'Tunable'`: the mask parameter (`<block>_algoType`) is in the parameter structure; changing it before startup switches the choice.
- `'Inlined'` (the Embedded Coder default): the variant control becomes a `const` value (`ConstP`); the choice is fixed when the code is generated. Making it switchable is a model setting — tell the user, do not change it (When NOT to Use in SKILL.md).

**Multiple mask parameters as function arguments:**

A single `@()` factory function can accept multiple mask parameters:
```matlab
ws.set('vc', @()myCallbacks.createVC(maskDlgParam1, maskDlgParam2));
```

### Workflow 2 — Variant Control from Base/Model Workspace

When variant configuration is model-level (not per-instance), define `Simulink.VariantControl` and `Simulink.VariantVariable` directly in the base workspace, model workspace, or data dictionary:

```matlab
% In base workspace or model workspace:
vc = Simulink.VariantControl('Value', int32(1), 'ActivationTime', 'startup');
vv = Simulink.VariantVariable('Choices', {'vc == 1', 10, 'vc == 2', 20});
```

The VSS block's variant conditions reference these workspace variables directly. No mask initialization is involved. The mask (if present) may have unrelated parameters but does **not** create the variant control.

**When to use each:**
- **Workflow 1** when different instances of the same masked block need independent variant selections (e.g., library block reused 3 times with different algorithm choices)
- **Workflow 2** when the variant choice applies model-wide or comes from an external calibration file
- A dialog mask parameter used directly in the variant conditions (no variant control object): "Variant Alternative" in `self-modifiable-and-variants.md`

### Activation Time Rules

| Activation Time | Simulation | Code Gen | VariantVariable Supported | Notes |
|----------------|-----------|----------|--------------------------|-------|
| `'startup'` | Yes | Yes | Yes | Active choice fixed before simulation starts |
| `'update diagram'` | Yes | Yes | Yes | Active choice fixed at diagram update |
| `'update diagram analyze all choices'` | Yes | Yes | Yes | All choices analyzed; one active at update |
| `'runtime'` | Yes | Yes | **No** — compute the value in mask init from the control's value and set it as a plain constant | Active choice can change during simulation. Full support from R2026b |
| `'code compile'` | **Error** | **Error** | No | **Not supported for mask workspace variants** |

----

Copyright 2026 The MathWorks, Inc.

----
