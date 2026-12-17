# Flavours of Mask — S-Function, MATLAB Function, Library, Mask on Link, Auto-Generated

Load when masking something other than a plain subsystem, or when working with library blocks and their linked instances.

## Overview

| Mask Type | Description | Use Case |
|-----------|-------------|----------|
| Regular mask | Mask on a subsystem or block | Standard block interface creation |
| Mask on link | Mask on a library-linked block | Custom interface on top of library block (adds memory overhead) |
| System mask | Mask on a model or subsystem block diagram | Interface for Model blocks and Subsystem Reference blocks (`system-masks.md`) |
| Auto-generated mask | Mask from Simscape, FMI, or the System object of a MATLAB System block | Created from the component definition or the System object class (on a MATLAB System block, `MaskType` is the class name and each public property is a mask parameter; `Simulink.Mask.create` errors because the block is already masked); change the definition or the class, not the mask |
| Self-modifiable mask | Mask that modifies its own block structure | Dynamic port/block changes based on parameter values (`self-modifiable-and-variants.md`) |

## Mask on S-Function Block

S-Function blocks require parameters as a comma-separated list. Mask provides a proper named-parameter interface:

```matlab
mask = Simulink.Mask.create([mdl '/MySFunc']);
mask.addParameter('Type', 'edit', 'Name', 'gain', 'Prompt', 'Gain:', 'Value', '1');
mask.addParameter('Type', 'edit', 'Name', 'offset', 'Prompt', 'Offset:', 'Value', '0');
```

The S-Function block's `Parameters` value is the mask parameter names: `'gain, offset'`.

## Mask on MATLAB Function Block

Create mask parameters with the **same name** as the MATLAB Function block's input parameters:

```matlab
% MATLAB Function block has parameters: threshold, scaleFactor
mask = Simulink.Mask.create([mdl '/MyMatlabFcn']);
mask.addParameter('Type', 'edit', 'Name', 'threshold', 'Prompt', 'Threshold:', 'Value', '0.5');
mask.addParameter('Type', 'edit', 'Name', 'scaleFactor', 'Prompt', 'Scale Factor:', 'Value', '1.0');
```

The mask parameters automatically map to the MATLAB Function block's workspace parameters when names match.

## Library Blocks

The most common real-world workflow: create a library, add a masked block, save it, and use it in a model.

1. Create the library `myLib` (`evaluate_matlab_code`) and add a subsystem `MyBlock` containing In1 → Gain → Out1 with `model_edit`.
2. Create the mask, then save the library (it is locked the next time it is loaded):

```matlab
mask = Simulink.Mask.create('myLib/MyBlock');
mask.Type = 'MyGainBlock';
mask.Description = 'Gain block with configurable gain value';
mask.addParameter('Type', 'promote', 'Name', 'gainValue', 'TypeOptions', {'Gain/Gain'});
```

3. Use it in a model: add a linked instance of `myLib/MyBlock`. Each instance holds its own `gainValue` (for example `'5'`).

To list the contents of a masked or linked block: `find_system(blk, 'LookUnderMasks', 'all', 'FollowLinks', 'on')`.

### What Linked Instances Need from the Library Mask

Set `SelfModifiable = 'on'` on the library mask when its code changes anything on a linked instance (otherwise the instance errors and the link stays resolved with the library's values):

| Mask code on the library block | With `SelfModifiable = 'off'` on a linked instance | Details |
|---|---|---|
| A parameter callback changes another parameter's `TypeOptions` | `InvalidParameterPropertySet` ("... is linked"); options stay the library's | "Dialog Options That Change" in `parameter-callbacks-mask-init.md` |
| Mask init sets a child parameter with `set_param` | `SetParamLinkChangeErr` when a value is set on the mask parameter and at update/simulation; the child keeps its library value | "Passing Mask Parameter Values to Child Blocks" in `parameters.md` |
| Mask init adds, deletes, or replaces blocks | errors | `self-modifiable-and-variants.md` |
| A parameter callback changes custom-table column properties, or a table's `ReadOnly` / `Hidden` | "... is linked" error part-way through the callback | "Library Links" in `custom-table.md` |

Workspace resolution and promotion need no `SelfModifiable`. Changing a parameter's `Visible` from a callback works on linked instances without it.

## Mask on Link (Library-Linked Block)

Creating a mask on a library-linked block adds an additional mask layer:
- Increases memory footprint and slows simulation
- Use judiciously; prefer promoting parameters from library mask when possible
- Useful when you need a custom interface on top of an existing library block without modifying the library

## Mask on a Built-In Block or a Stateflow Chart Block

A built-in block (for example a Gain) or a Stateflow chart block can be masked like a subsystem: `Simulink.Mask.create(blk)`, then add parameters and reference them in the block's own parameters.

- **Name collisions.** A mask parameter cannot have the name of one of the block's own parameters, including hidden aliases that are not listed in `ObjectParameters` or `DialogParameters`. On a Gain block, `Gain`, `K` and `k` all fail with only "Invalid inputs specified for method 'addParameter'" (reading `K` on a Gain block returns the gain). Before adding a parameter, read the name as a parameter of the block; if it returns a value instead of an error, choose another name (for example `Kg`).
- **Stateflow chart blocks.** The mask is on the chart block. Chart data that reads a mask parameter is defined inside the chart (Stateflow internals), which is model building, not mask authoring.

## Auto-Generated Mask for Simscape

Simscape components (`.ssc` files) have auto-generated masks where component variables are translated to mask parameters automatically. Change the component file, not the mask.

----

Copyright 2026 The MathWorks, Inc.

----
