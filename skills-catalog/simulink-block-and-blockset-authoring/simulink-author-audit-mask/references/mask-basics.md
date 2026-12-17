# Mask Basics — Create, Inspect, Dialog from a Script, Mask-Level Properties, Icons, Reuse, Internationalization

Load when creating or deleting a mask, querying mask state, working with the mask dialog from a script, looking up mask-level properties, giving a mask an icon, reusing a mask on several blocks, or localizing dialog text.

## Create and Inspect a Mask

### Create, Get, Delete, Copy

```matlab
maskObj = Simulink.Mask.create(blockPath);           % block path or block handle
maskObj = Simulink.Mask.get(blockPath);
maskObj.delete();
destMask = Simulink.Mask.create('model/DestBlock');  % dest must have mask first
destMask.copy(srcMask);                              % copies srcMask's definition INTO destMask
blk = maskObj.getOwner();                            % returns the block object of the mask's owner block/BD
```

Mask parameter values are block parameters of the masked block: set and read them by parameter name (`value@p` gives the evaluated value). To list the blocks under the mask: `find_system(blockPath, 'LookUnderMasks', 'all', 'FollowLinks', 'on')`.

`Simulink.Mask.create` errors if the block already has a mask — use the get-or-create guard in SKILL.md (Author Workflow step 2). Subsystem Reference blocks cannot be masked: `system-masks.md`.

In callback and mask init code, `gcb` refers to the block that owns the code. In a script, `gcb` returns the last-selected block, so use explicit block paths there.

### Query Mask State

```matlab
maskObj.isSimpleMask();                  % true if mask has no parameters and no init code (icon/help/text don't count)
maskObj.isMaskWithDialog();              % true if the dialog has content: parameters, controls such as text, or description/help
maskObj.isMaskOnLinkBlock();             % true if mask-on-mask on a linked block
maskObj.numParameters();                 % number of parameters
```

### Find Masked Blocks by MaskType

`MaskType` is the mask's `Type`. The search must look under masks; otherwise blocks inside masked subsystems are missed:

```matlab
blks = find_system(mdl, 'LookUnderMasks', 'all', 'FollowLinks', 'on', 'MaskType', 'MyCustomFilter');
```

## Working with the Mask Dialog from a Script

When you open the mask dialog or act on it from a script — for example to check your work — use documented APIs only (SKILL.md, "Documented APIs Only"): the `Simulink.Mask` and dialog-control methods, `open_system(blk, 'mask')` and `close_system(blk)`; parameter values as in SKILL.md "Who Runs the Code". These cannot click buttons, edit cells, press Apply / OK / Cancel or read which tab is shown; say so and leave those checks to the user (table below).

| To check | From a script | Notes |
|---|---|---|
| Values and callback effects | Set the value, then read it back (`value@p` for the evaluated value) and `maskObj.getParameter(name).Visible` / `Enabled` / `TypeOptions` | Setting a value runs the parameter callback, dialog open or closed |
| Mask init results | Update the model, then `maskObj.getWorkspaceVariables()` | |
| Behavior with the dialog open | `open_system(blk, 'mask')`, then set a value | Changes are pending: reading the value already returns the new one. `close_system(blk)` closes the dialog without Apply and reverts them, including what the callbacks changed |
| Clicks, typing, Apply / OK / Cancel | Not possible | Tell the user what to check by hand in the dialog |

Close every mask dialog you open (`close_system(blk)`) before you close, reload or rebuild its model (`bdclose`, `close_system(mdl)`, `new_system` with the same name).

## Mask-Level Properties

| Property | Description | Values |
|----------|-------------|--------|
| `Type` | Mask type identifier | string |
| `Description` | Mask description text | string |
| `Help` | Help text (HTML supported) | string |
| `Initialization` | MATLAB code run at mask init | string |
| `SelfModifiable` | Allow mask init to change the block's contents (`self-modifiable-and-variants.md`); also required on library masks for some linked-instance changes (`mask-flavours.md`) | `'on'` / `'off'` |
| `Display` | Icon drawing commands (create icons with **simulink-create-block-icon**) | string |
| `SaveImageFileWithModel` | Save icon image in model | `'on'` / `'off'` |
| `BlockDVGIcon` | SVG (DVG) icon registered on the block (read to detect an icon; created with **simulink-create-block-icon**) | string |
| `IconFrame` | Show icon frame | `'on'` / `'off'` |
| `IconOpaque` | Icon opacity | `'opaque'` / `'transparent'` / `'opaque-with-ports'` |
| `RunInitForIconRedraw` | Run mask init before an icon redraw ("RunInitForIconRedraw" in `parameter-callbacks-mask-init.md`) | `'on'` / `'off'` / `'analyze'` |
| `IconRotate` | Rotate icon with block | `'none'` / `'port'` |
| `PortRotate` | Port rotation behavior | `'default'` / `'physical'` |
| `IconUnits` | Icon coordinate units | `'autoscale'` / `'normalized'` / `'pixels'` |
| `SkipCallbackOptimization` | Run all parameter callbacks every time the dialog opens, not only when a value changes (set by the library author; linked instances inherit it) | `'on'` / `'off'` |
| `CallbackFile` | External MATLAB callback file | filepath string |
| `SaveCallbackFileWithModel` | Save callback file with model | `'on'` / `'off'` |
| `Parameters` | Mask parameters array | array |
| `ParameterConstraints` | Parameter constraint objects | array |
| `CrossParameterConstraints` | Cross-parameter constraints | array |
| `PortConstraints` | Port constraint objects | array |
| `CrossPortConstraints` | Cross-port constraints | array |
| `CrossPortParameterConstraints` | Cross-port-parameter constraints | array |
| `PortIdentifiers` | Port identifier objects | array |
| `BaseMask` | Base mask for inheritance | Simulink.Mask array |

### Mask Type, Description, and Help

```matlab
mask.Type = 'MyCustomFilter';          % unique identifier; find_system uses this
mask.Description = 'Configurable digital filter.';  % shown at top of dialog
mask.Help = '<p>Help text with <b>HTML</b> support.</p>';  % shown on Help button click
mask.set('Type', 'MyCustomFilter', 'Description', 'Configurable digital filter.');  % several properties at once
```

## Mask Icons

Create the icon with the icon editor (an SVG icon) — the preferred way; use the **simulink-create-block-icon** skill.

Masks also support drawing commands in `mask.Display`, including `port_label` to show port names on the icon:

```matlab
mask.Display = sprintf('disp(''Filter'');\nport_label(''input'', 1, ''u'');\nport_label(''output'', 1, ''y'');');
mask.Display = 'text(0.5, 0.5, sprintf(''k = %g'', k), ''horizontalAlignment'', ''center'');';   % shows mask parameter k
```

An icon that shows mask parameter values or init variables needs mask init to run before the icon redraws: "RunInitForIconRedraw" in `parameter-callbacks-mask-init.md`.

### Promote Child Block Icon to Masked Subsystem

Use `block_icon` in the mask display commands to show a child block's icon on the parent masked Subsystem face:

```matlab
mask.Display = 'block_icon(''Assertion'')';
```

The argument is the name of the child block inside the subsystem (not the full path). It can be combined with other drawing commands:

```matlab
mask.Display = sprintf('block_icon(''MyFilter'');\nport_label(''input'', 1, ''In'');');
```

## Reuse a Mask on Several Blocks

- **Whole mask** on several blocks: put the masked block in a library and use links (`mask-flavours.md`), or copy the definition with `destMask.copy(srcMask)`.
- **Part of a mask repeats** across blocks (a group of settings, a box of controls): use a **Mask Part Reference** (R2024b+) — define the part once in an XML file and reference it from each mask ("Mask Part Reference" in `dialog-and-properties.md`). It is not a way to share a complete mask.

A complete mask definition is exported to or imported from XML only in the Mask Editor (Export/Import); the mask object has no export method.

## Internationalization (i18n)

Masking supports i18n for widget prompts, parameter type options, mask description, and error messages.

Reference a message catalog ID of the form `<Component>:<CatalogFile>:<Key>`. It maps to the entry `<Key>` in `resources/<Component>/<language>/<CatalogFile>.xml`, one file per language:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- resources/myComponent/en/myCatalog.xml -->
<rsccat version="1.0" locale="en" product="myComponent">
  <message>
    <entry key="gainPrompt">Gain:</entry>
  </message>
</rsccat>
```

```matlab
getString(message('myComponent:myCatalog:gainPrompt'))   % check the ID resolves -> 'Gain:'
mask.getParameter('p1').Prompt = 'myComponent:myCatalog:gainPrompt';
```

The mask stores the ID (`Prompt` and the block's `MaskPrompts` return the ID); the dialog shows the localized text. Values set and read programmatically are always English strings, regardless of locale.

----

Copyright 2026 The MathWorks, Inc.

----
