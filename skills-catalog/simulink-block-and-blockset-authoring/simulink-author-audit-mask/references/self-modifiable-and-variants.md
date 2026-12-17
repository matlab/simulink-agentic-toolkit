# Self-Modifiable Masks and the Variant Alternative

Load when a mask must change the block structure (blocks, ports, lines), or when choosing between a self-modifiable mask and variants.

## Self-Modifiable Masks

### Enable a Self-Modifiable Mask

```matlab
mask = Simulink.Mask.get(blockPath);
mask.SelfModifiable = 'on';
```

### What It Does

When a masked subsystem is marked as self-modifiable, the mask initialization code is allowed to alter the internal structure of the subsystem — adding/removing blocks, ports, and lines. This works even on **linked library blocks** without breaking the library link. Put the structural code in a callback file (`MaskInitialization`), as in the examples below. Library masks also need `SelfModifiable='on'` for some non-structural changes on linked instances (`mask-flavours.md`). System masks: "Self-Modifiable Subsystem-File Masks" in `system-masks.md`.

### When to Use

- Design variations change dynamically based on mask parameter values
- Variations are large and complex to manage using other Simulink features
- Dynamically add/remove ports based on parameter values
- Add/delete blocks inside the subsystem based on parameter values
- Number of internal blocks changes based on mask parameters

### When NOT to Use — Prefer Variants

Self-modifiable masks are costly. Prefer Simulink Variants when:
- Variations are known in advance and are few
- Variations can be expressed as variant subsystem branches
- You need to preserve tunability in generated code
- Performance matters — self-modifiable masks rerun their init (and rebuild structure) on every update diagram and simulation

### Example 1: Dynamically Add Blocks (SumOfNaturalNumbers)

A library block that calculates the sum of kth powers of the first n natural numbers. The mask init dynamically creates n Constant blocks and sets the power value. The library `myLib` has a Subsystem block `SumOfNaturalNumbers`:

```matlab
mask = Simulink.Mask.create('myLib/SumOfNaturalNumbers');
mask.SelfModifiable = 'on';
mask.addParameter('Type', 'edit', 'Name', 'n', 'Prompt', 'Numbers (n):', 'Value', '3');
mask.addParameter('Type', 'edit', 'Name', 'k', 'Prompt', 'Power (k):', 'Value', '2');
mask.CallbackFile = 'sumOfNumbersCallback';
```

Then save the library.

**Callback file `sumOfNumbersCallback.m`:**
```matlab
classdef sumOfNumbersCallback
    %SUMOFNUMBERSCALLBACK Self-modifiable mask: n Constant blocks 1^k..n^k summed.

    methods (Static)
        function MaskInitialization(maskInitContext)
            maskBlk = getfullname(maskInitContext.BlockHandle);
            n = maskInitContext.MaskWorkspace.get('n');   % evaluated value
            findOpts = {'SearchDepth', 1, 'LookUnderMasks', 'all', 'FollowLinks', 'on'};

            % Skip the rebuild when the structure already matches n (init runs on every update)
            oldConsts = find_system(maskBlk, findOpts{:}, 'BlockType', 'Constant');
            oldSum = find_system(maskBlk, findOpts{:}, 'Name', 'Sum');
            if numel(oldConsts) == n && ~isempty(oldSum)
                return;
            end

            % Clean up: lines first (leftover lines block add_line), then dynamic blocks
            delete_line(find_system(maskBlk, findOpts{:}, 'FindAll', 'on', 'Type', 'line'));
            oldBlocks = [oldConsts; oldSum];
            for i = 1:numel(oldBlocks)
                delete_block(oldBlocks{i});
            end

            % Add n Constant blocks 1^k..n^k (k referenced by name — stays tunable)
            for i = 1:n
                blkName = [maskBlk '/Const' num2str(i)];
                add_block('simulink/Sources/Constant', blkName);
                set_param(blkName, 'Value', [num2str(i) '^k']);
            end

            % Sum block with n inputs, connected to the output
            add_block('simulink/Math Operations/Sum', [maskBlk '/Sum'], 'Inputs', repmat('+', 1, n));
            for i = 1:n
                add_line(maskBlk, ['Const' num2str(i) '/1'], ['Sum/' num2str(i)]);
            end
            add_line(maskBlk, 'Sum/1', 'Out1/1');
        end
    end
end
```

### Example 2: Dynamically Add Ports (AvgSensors)

A library block that calculates the average of multiple sensor inputs. The number of inports changes dynamically based on the mask parameter. Add a Subsystem block `AvgSensors` to `myLib`:

```matlab
mask = Simulink.Mask.create('myLib/AvgSensors');
mask.SelfModifiable = 'on';
mask.addParameter('Type', 'edit', 'Name', 'numSensors', ...
    'Prompt', 'Number of sensors:', 'Value', '3');
mask.CallbackFile = 'numberOfSensors';
```

Then save the library.

**Callback file `numberOfSensors.m`:**
```matlab
classdef numberOfSensors
    %NUMBEROFSENSORS Self-modifiable mask: n sensor inports averaged.

    methods (Static)
        function MaskInitialization(maskInitContext)
            maskBlk = getfullname(maskInitContext.BlockHandle);
            n = maskInitContext.MaskWorkspace.get('numSensors');   % evaluated value
            findOpts = {'SearchDepth', 1, 'LookUnderMasks', 'all', 'FollowLinks', 'on'};

            % Clean up: lines first (leftover lines block add_line), then dynamic blocks
            delete_line(find_system(maskBlk, findOpts{:}, 'FindAll', 'on', 'Type', 'line'));
            oldBlocks = [find_system(maskBlk, findOpts{:}, 'BlockType', 'Inport'); ...
                find_system(maskBlk, findOpts{:}, 'Name', 'Sum'); ...
                find_system(maskBlk, findOpts{:}, 'Name', 'Average')];
            for i = 1:numel(oldBlocks)
                delete_block(oldBlocks{i});
            end

            % Add n inports, a Sum and an averaging Gain
            for i = 1:n
                inName = [maskBlk '/Sensor' num2str(i)];
                add_block('simulink/Sources/In1', inName);
                set_param(inName, 'Port', num2str(i));
            end
            add_block('simulink/Math Operations/Sum', [maskBlk '/Sum'], 'Inputs', repmat('+', 1, n));
            add_block('simulink/Math Operations/Gain', [maskBlk '/Average'], 'Gain', ['1/' num2str(n)]);

            % Connect inports -> Sum -> Average -> output
            for i = 1:n
                add_line(maskBlk, ['Sensor' num2str(i) '/1'], ['Sum/' num2str(i)]);
            end
            add_line(maskBlk, 'Sum/1', 'Average/1');
            if isempty(find_system(maskBlk, findOpts{:}, 'BlockType', 'Outport'))
                add_block('simulink/Sinks/Out1', [maskBlk '/Out1']);
            end
            add_line(maskBlk, 'Average/1', 'Out1/1');
        end
    end
end
```

### Using Self-Modifiable Library Blocks in a Model

Add both library blocks to a model as linked instances (`SumBlock`, `AvgBlock`). Setting `n = 5`, `k = 3` on `SumBlock` and `numSensors = 4` on `AvgBlock` runs each mask init, which rebuilds the block's contents. To check the rebuilt contents, list them with `find_system(blk, 'SearchDepth', 1, 'LookUnderMasks', 'all', 'FollowLinks', 'on')`.

### Key Points for Self-Modifiable Mask Init Code

- Always clean up before re-creating — mask init runs multiple times. Delete the lines first (leftover lines make `add_line` fail), then the dynamic blocks
- Search with `'SearchDepth', 1, 'LookUnderMasks', 'all', 'FollowLinks', 'on'` — without the last two, `find_system` finds nothing inside a masked or linked block and the second run fails with BlockAlreadyExists
- Get the block path from `maskInitContext.BlockHandle` and parameter values from `maskInitContext.MaskWorkspace` (evaluated, so expressions and variables work)
- Use external callback files (not inline init code) for maintainability

### Limitations

- **Tunability:** child parameter values set from mask init are inlined in generated code. When they must stay tunable, pass them by promotion or workspace resolution (`parameters.md`) and keep init for structure only.
- **Readability:** Complex structural logic written in MATLAB code is harder to understand than a visual variant subsystem.

## Variant Alternative — Mask Parameter as Variant Control

When design variations are known and finite, use variant blocks controlled by a mask popup parameter whose options are an enumeration Simulink creates from the mask (no class file; "Popup Values" in `parameters.md`):

```matlab
% 1. Create masked subsystem with popup parameter (integer member values -> the parameter is an enumeration member)
mask = Simulink.Mask.create('myLib/VariantBlock');
members = [Simulink.Mask.EnumerationMember('Continuous', 'Continuous', 0), ...
           Simulink.Mask.EnumerationMember('Discrete', 'Discrete', 1)];
enumOpts = Simulink.Mask.EnumerationTypeOptions('EnumerationMembers', members, ...
    'EnumNameInGeneratedCode', 'TimeDomainForVariant');
mask.addParameter('Type', 'popup', 'Name', 'TimeDomain', ...
    'Prompt', 'Time domain:', 'TypeOptions', enumOpts);

% 2. Inside the subsystem, use Variant Start/End blocks:
%    - Variant Start block: Variant control mode = 'expression'
%    - Variant control expressions:
%      TimeDomain == TimeDomainForVariant.Continuous
%      TimeDomain == TimeDomainForVariant.Discrete
%    - Variant End block: match the same Variant Start End Tag
```

Variant controls and variant parameters created in mask init (per-instance selection that stays in generated code): `tunability-and-variant-controls.md`.

----

Copyright 2026 The MathWorks, Inc.

----
