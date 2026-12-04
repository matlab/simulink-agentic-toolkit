# MATLAB API Reference for SLDD Import

## Key Functions

The skill's floor is R2023b. "Available From" is listed only where a function is newer than that floor.

| Function / Class | Purpose | Available From |
|---|---|---|
| `Simulink.data.dictionary.open` | Open an existing SLDD (errors if the file is missing) | |
| `Simulink.data.dictionary.create` | Create a new SLDD | |
| `getSection` | Get Design Data or Configurations section | |
| `addEntry` | Add entry to a section | |
| `Simulink.data.connect` | Connect to an existing SLDD via DataConnection (does not create the file) | R2024a |
| `Simulink.dictionary.archdata.open` | Open Architecture Data handle (System Composer) | |
| `Simulink.Parameter` / `Simulink.Signal` | Design Data objects | |
| `Simulink.LookupTable` / `Simulink.Breakpoint` | Table-based Design Data objects | |
| `Simulink.Bus` / `Simulink.AliasType` / `Simulink.NumericType` | Type definitions | |
| `Simulink.VariantExpression` / `Simulink.VariantControl` / `Simulink.VariantBank` | Variant objects | |
| `Simulink.VariantConfigurations` | Variant configurations in Design Data (older releases: `Simulink.VariantConfigurationData`) | R2026b |
| `load_system` | Load the target model without opening a window (model-attachment preflight) | |
| `model_edit` (MCP tool, `configure` on `config:<model>`) | Dictionary attachment | |
| `ver` | Detect MATLAB/toolbox version | |

---

## DataConnection API (R2024a+)

The `Simulink.data.DataConnection` API provides a high-performance batch interface for reading and writing dictionary entries. Available since **R2024a**. Use this for script generation on R2024a+ instead of per-entry `addEntry` calls.

### Connection

```matlab
% Simulink.data.connect does NOT create a missing file — create it first
if ~isfile('myDict.sldd')
    Simulink.data.dictionary.create('myDict.sldd');
end
conn = Simulink.data.connect('myDict.sldd');
```

### Batch Assignment

```matlab
% Assign multiple variables in a single call (MUCH faster than per-entry addEntry)
names = {'Kp', 'Ki', 'Kd'};
values = {paramObj1, paramObj2, paramObj3};
set(conn, names, values);
```

The `values` cell array accepts pre-constructed Simulink objects:
- `Simulink.Parameter`
- `Simulink.Signal`
- `Simulink.Bus`
- `Simulink.LookupTable`
- `Simulink.Breakpoint`
- `Simulink.AliasType`
- `Simulink.NumericType`
- `Simulink.data.dictionary.EnumTypeDefinition`
- `Simulink.VariantExpression`
- `Simulink.VariantControl`
- `Simulink.VariantBank`
- `Simulink.VariantBankCoderInfo`
- `Simulink.VariantConfigurations` (R2026b+)

### Reading Variables

```matlab
% Read a single variable
val = get(conn, 'Kp');

% Read multiple variables
vals = get(conn, {'Kp', 'Ki', 'Kd'});

% Dot notation (single variable)
val = conn.Kp;
```

### Save and Discard

```matlab
saveChanges(conn);       % persist all in-memory changes to disk
discardChanges(conn);    % revert to on-disk state
```

### Other Operations

```matlab
varNames = who(conn);              % list all variable names
tf = exist(conn, 'VarName');       % check if variable exists
tf = hasUnsavedChanges(conn);      % check for dirty state
clear(conn, 'VarName');            % remove a variable
rename(conn, 'old', 'new');        % rename a variable
show(conn);                        % opens a window (Data Explorer, or Model Explorer where Data Explorer is not enabled) — offer it, don't call it: blocks with no display
clearAll(conn);                    % remove all variables — destructive, run last
```

### Complete Example — Batch Import

```matlab
function import_to_myDict(inputFile, targetSldd)
    % Name the function after its file (import_to_<dictname>.m) so it can be called
    % Parse source file
    data = jsondecode(fileread(inputFile));

    % Build objects
    names = cell(1, numel(data.params));
    values = cell(1, numel(data.params));
    for k = 1:numel(data.params)
        p = Simulink.Parameter;
        p.Value = data.params(k).value;
        p.DataType = data.params(k).dataType;
        p.CoderInfo.StorageClass = 'ExportedGlobal';
        names{k} = data.params(k).name;
        values{k} = p;
    end

    % Batch assign — connect requires an existing dictionary
    if ~isfile(targetSldd)
        Simulink.data.dictionary.create(targetSldd);
    end
    conn = Simulink.data.connect(targetSldd);
    set(conn, names, values);
    saveChanges(conn);
end
```

### Performance Note

> For better performance, when setting multiple variables in a connected data source, call the `set` function once with a vector of the variable names rather than calling the function for each variable individually.
— MathWorks documentation

---

## Dictionary Operations

`open` errors on a missing file, so create the target dictionary when it does not exist:

```matlab
if isfile('target.sldd')
    dictObj = Simulink.data.dictionary.open('target.sldd');
else
    dictObj = Simulink.data.dictionary.create('target.sldd');
end
dDataSect = getSection(dictObj, 'Design Data');
```

```matlab
% Open existing dictionary
dictObj = Simulink.data.dictionary.open('myDict.sldd');

% Create new dictionary
dictObj = Simulink.data.dictionary.create('myDict.sldd');

% Get the Design Data section (where all user entries live)
dDataSect = getSection(dictObj, 'Design Data');

% List all entries
entries = find(dDataSect);

% Get a specific entry
entry = getEntry(dDataSect, 'VarName');
val = getValue(entry);

% Update an existing entry
setValue(entry, newObj);

% Add a new entry
addEntry(dDataSect, 'NewVar', paramObj);

% Check for conflicts (list all names once, then compare)
existingNames = arrayfun(@(e) e.Name, find(dDataSect), 'UniformOutput', false);
isConflict = ismember('VarName', existingNames);

% Show dictionary in the UI: Data Explorer, or Model Explorer where Data Explorer is not enabled.
% Opens a window, which blocks when MATLAB has no display. Offer this command to the user; do not run it.
% show(dictObj);

% Save or discard changes
saveChanges(dictObj);
discardChanges(dictObj);

% Close dictionary — close only the dictionary you opened; never closeAll,
% which would also close (and can discard) the user's other dictionaries
close(dictObj);
```

---

## Creating Simulink.Parameter

```matlab
p = Simulink.Parameter;
p.Value = 5.0;                    % scalar — always store as double
p.Value = [1 2 3; 4 5 6];        % matrix — always store as double
p.DataType = 'single';           % or 'double', 'int32', 'uint8', 'boolean', 'auto', or custom type name
% NOTE: Value must be set BEFORE DataType. Store Value as a plain double
% (never cast with single(), int32(), etc.). The DataType property controls
% the type used in code generation and simulation. If you set DataType first,
% a subsequent setValue() round-trip can reset DataType to 'auto'.
p.Min = 0;
p.Max = 100;
p.Unit = 'rpm';
p.Description = 'Proportional gain';

% Storage class — built-in
p.CoderInfo.StorageClass = 'ExportedGlobal';
p.CoderInfo.Alias = 'mySymbol';   % Identifier

% Storage class — custom
p.CoderInfo.StorageClass = 'Custom';
p.CoderInfo.CustomStorageClass = 'Const';
p.CoderInfo.CustomAttributes.HeaderFile = 'params.h';
p.CoderInfo.CustomAttributes.DefinitionFile = 'params.c';
p.CoderInfo.CustomAttributes.Owner = 'ModelName';

addEntry(dDataSect, 'ParamName', p);
```

---

## Creating Simulink.Signal

```matlab
s = Simulink.Signal;
s.DataType = 'double';
s.Dimensions = [1 1];
s.Min = -100;
s.Max = 100;
s.Unit = 'V';
s.Description = 'Battery voltage measurement';

% Storage class (cannot use Define, Const, or ConstVolatile)
s.CoderInfo.StorageClass = 'ExportedGlobal';
s.CoderInfo.Alias = 'battVolt';

addEntry(dDataSect, 'BatteryVoltage', s);
```

---

## Creating Simulink.Bus

```matlab
bus = Simulink.Bus;
bus.Description = 'Vehicle state information bus';

% Create elements
elem1 = Simulink.BusElement;
elem1.Name = 'speed';
elem1.DataType = 'double';
elem1.Unit = 'm/s';
elem1.Dimensions = [1 1];
elem1.Min = 0;
elem1.Max = 300;

elem2 = Simulink.BusElement;
elem2.Name = 'wheelSpeeds';
elem2.DataType = 'double';
elem2.Dimensions = [1 4];

elem3 = Simulink.BusElement;
elem3.Name = 'isMoving';
elem3.DataType = 'boolean';

bus.Elements = [elem1, elem2, elem3];

addEntry(dDataSect, 'VehicleState', bus);
```

---

## Creating Simulink.LookupTable

```matlab
lut = Simulink.LookupTable;

% Table data
lut.Table.Value = [0.1 0.2 0.35; 0.4 0.5 0.6; 0.7 0.8 0.9];
lut.Table.DataType = 'single';
lut.Table.FieldName = 'Efficiency';
lut.Table.Unit = '%';

% Breakpoints (explicit values)
lut.BreakpointsSpecification = 'Explicit values';
lut.Breakpoints(1).Value = [1000 2000 3000];
lut.Breakpoints(1).DataType = 'single';
lut.Breakpoints(1).FieldName = 'RPM';
lut.Breakpoints(1).Unit = 'rpm';

lut.Breakpoints(2).Value = [20 50 80];
lut.Breakpoints(2).DataType = 'single';
lut.Breakpoints(2).FieldName = 'Load';
lut.Breakpoints(2).Unit = '%';

% Storage class
lut.CoderInfo.StorageClass = 'ExportedGlobal';

addEntry(dDataSect, 'EngineEfficiency', lut);
```

---

## Creating Simulink.Breakpoint

```matlab
bp = Simulink.Breakpoint;
bp.Breakpoints.Value = [-40 -20 0 20 40 60 80 100 120];
bp.Breakpoints.DataType = 'single';
bp.Breakpoints.FieldName = 'Temperature';
bp.Breakpoints.Unit = 'degC';

% Storage class
bp.CoderInfo.StorageClass = 'Custom';
bp.CoderInfo.CustomStorageClass = 'Const';

addEntry(dDataSect, 'TemperatureBP', bp);
```

---

## Creating Simulink.data.dictionary.EnumTypeDefinition

```matlab
enumDef = Simulink.data.dictionary.EnumTypeDefinition;

% The constructor creates a default member 'enum1' with value 0.
% Remove it before adding your own members:
removeEnumeral(enumDef, 1);

% Add enumeration members: appendEnumeral(obj, name, intValue, description)
appendEnumeral(enumDef, 'KEYOFF', 0, 'Key off state');
appendEnumeral(enumDef, 'CRANK', 1, 'Cranking');
appendEnumeral(enumDef, 'KEYON', 2, 'Key on, engine not running');
appendEnumeral(enumDef, 'RUN', 255, 'Engine running');

% Set properties
enumDef.Description = 'Ignition mode states';
enumDef.DefaultValue = 'KEYOFF';          % Must match a defined member name
enumDef.StorageType = 'int32';            % Underlying integer: int8/int16/int32/uint8/uint16/uint32
enumDef.DataScope = 'Exported';           % 'Auto', 'Exported', or 'Imported'
enumDef.HeaderFile = 'IgnitionModes.h';   % Header file for generated code
enumDef.AddClassNameToEnumNames = false;  % Prefix members with class name in code

% Add to dictionary
addEntry(dDataSect, 'IgnitionModes', enumDef);
```

### EnumTypeDefinition Properties

| Property | Type | Default | Description |
|---|---|---|---|
| Description | char | `''` | Type documentation |
| DefaultValue | char | `''` (first member) | Default enumerator name |
| StorageType | char | `''` (native int) | Underlying integer type |
| DataScope | char | `'Auto'` | `'Auto'`, `'Exported'`, `'Imported'` |
| HeaderFile | char | `''` | Header file for type declaration |
| AddClassNameToEnumNames | logical | `false` | Prefix members with class name |

### EnumTypeDefinition Object Functions

| Function | Syntax | Description |
|---|---|---|
| appendEnumeral | `appendEnumeral(obj, name, intValue, description)` | Add a member |
| removeEnumeral | `removeEnumeral(obj, index)` | Remove member at 1-based index |

**Important notes:**
- The constructor always creates a default member `'enum1'` with value 0. Remove it with `removeEnumeral(obj, 1)` before adding your own members.
- Enumerator names must be valid MATLAB identifiers.
- Integer values must be unique within the enumeration.
- `DefaultValue` must match the name of an already-defined enumerator.
- Enums do NOT have `CoderInfo` — they use `DataScope` and `HeaderFile` directly on the object.

---

## Creating Simulink.AliasType

```matlab
alias = Simulink.AliasType;
alias.BaseType = 'single';
alias.Description = 'Pressure measurement type';

addEntry(dDataSect, 'Pressure_T', alias);
```

---

## Creating Simulink.NumericType

```matlab
numType = Simulink.NumericType;
numType.DataTypeMode = 'Fixed-point: binary point scaling';
numType.Signedness = 'Signed';
numType.WordLength = 16;
numType.FractionLength = 15;
numType.IsAlias = true;
numType.Description = 'Q15 fixed-point format';

addEntry(dDataSect, 'FixedPoint_Q15', numType);
```

---

## Setting Storage Classes

### Built-in storage classes

Set `CoderInfo.StorageClass` directly:

```matlab
obj.CoderInfo.StorageClass = 'Auto';
obj.CoderInfo.StorageClass = 'Model default';
obj.CoderInfo.StorageClass = 'ExportedGlobal';
obj.CoderInfo.StorageClass = 'ImportedExtern';
obj.CoderInfo.StorageClass = 'ImportedExternPointer';
```

### Custom storage classes

Set `StorageClass = 'Custom'` and then set `CustomStorageClass`:

```matlab
obj.CoderInfo.StorageClass = 'Custom';
obj.CoderInfo.CustomStorageClass = 'Const';       % or Define, Volatile, etc.
```

### Custom attributes (vary by custom storage class)

Each custom storage class exposes only its own attributes; setting any other one errors with `Unrecognized property`. Same set for `Simulink.Parameter` and `Simulink.Signal`:

| Custom storage class | `CustomAttributes` |
|---|---|
| ExportToFile, Const, Volatile, ConstVolatile | HeaderFile, DefinitionFile, Owner, PreserveDimensions |
| ImportFromFile | HeaderFile, PreserveDimensions |
| GetSet | HeaderFile, PreserveDimensions, GetFunction, SetFunction |
| Define | HeaderFile |
| Struct, BitField | StructName |

```matlab
% ExportToFile / Const / Volatile / ConstVolatile
obj.CoderInfo.CustomAttributes.HeaderFile = 'myHeader.h';
obj.CoderInfo.CustomAttributes.DefinitionFile = 'mySource.c';
obj.CoderInfo.CustomAttributes.Owner = 'MyModel';
obj.CoderInfo.CustomAttributes.PreserveDimensions = true;
```
```matlab
% GetSet
obj.CoderInfo.CustomAttributes.HeaderFile = 'accessors.h';
obj.CoderInfo.CustomAttributes.GetFunction = 'get_$N';
obj.CoderInfo.CustomAttributes.SetFunction = 'set_$N';
```
```matlab
% Struct / BitField
obj.CoderInfo.CustomAttributes.StructName = 'myStruct';
```
```matlab
% Define
obj.CoderInfo.CustomAttributes.HeaderFile = 'defines.h';
```

### Identifier (Alias)

`Alias` cannot be set while `StorageClass` is `'Auto'` — set a storage class first:
```matlab
obj.CoderInfo.StorageClass = 'ExportedGlobal';
obj.CoderInfo.Alias = 'myCSymbolName';
```

---

## Normalized Intermediate Format

This is the internal format produced after the user confirms field mapping. It is the contract between the mapping step and the import engine.

```json
{
  "source": {"file": "path/to/file", "format": "xlsx", "sheet": "Parameters"},
  "entries": [
    {
      "name": "O2limit",
      "objectType": "Simulink.Parameter",
      "value": "0.96",
      "dataType": "single",
      "storageClass": "Custom",
      "customStorageClass": "ConstVolatile",
      "identifier": "",
      "customAttributes": {"HeaderFile": "const"},
      "min": null,
      "max": null,
      "unit": "",
      "description": "O2 sensor limit",
      "dimensions": [1, 1]
    }
  ]
}
```

### Field semantics:

- **name** — dictionary entry name (MATLAB variable name)
- **objectType** — which Simulink class to instantiate
- **value** — string representation of the numeric value; parsed with `str2double` for scalars or `str2num` for arrays/matrices
- **dataType** — Simulink data type; `"auto"` or empty means unset
- **storageClass** — `"Auto"`, `"Model default"`, `"ExportedGlobal"`, `"ImportedExtern"`, `"ImportedExternPointer"`, or `"Custom"`
- **customStorageClass** — only when storageClass is `"Custom"`; one of: Define, ExportToFile, ImportFromFile, GetSet, Struct, BitField, Const, Volatile, ConstVolatile
- **identifier** — maps to `CoderInfo.Alias`; empty string means unset
- **customAttributes** — object with keys matching the custom storage class attributes
- **min, max** — numeric or null
- **unit** — string or empty
- **description** — string or empty
- **dimensions** — array like `[1,1]`, `[3,3]`, `[1,4]`; inferred from value when not explicit

### Normalized form for Simulink.Bus

```json
{
  "name": "VehicleState",
  "objectType": "Simulink.Bus",
  "description": "Vehicle state information bus",
  "elements": [
    {
      "name": "speed",
      "dataType": "double",
      "unit": "m/s",
      "dimensions": [1, 1],
      "min": null,
      "max": null,
      "complexity": "real",
      "description": ""
    },
    {
      "name": "wheelSpeeds",
      "dataType": "double",
      "unit": "rad/s",
      "dimensions": [1, 4],
      "min": null,
      "max": null,
      "complexity": "real",
      "description": ""
    },
    {
      "name": "isMoving",
      "dataType": "boolean",
      "unit": "",
      "dimensions": [1, 1],
      "min": null,
      "max": null,
      "complexity": "real",
      "description": ""
    }
  ]
}
```

**Field semantics (Bus-specific):**

- **elements** — ordered array of bus elements; maps to `bus.Elements`
- **elements[].name** — element name; maps to `elem.Name`
- **elements[].dataType** — element data type; maps to `elem.DataType`. Can be a primitive (`double`, `single`, `int32`, `uint8`, `boolean`), a custom type name, or another bus name (nested bus)
- **elements[].unit** — engineering unit; maps to `elem.Unit`
- **elements[].dimensions** — always a `[rows, cols]` array; scalar `1` normalizes to `[1, 1]`; maps to `elem.Dimensions`
- **elements[].min, elements[].max** — numeric bounds or null; maps to `elem.Min`, `elem.Max`
- **elements[].complexity** — `"real"` (default) or `"complex"`; maps to `elem.Complexity`
- **elements[].description** — element description; maps to `elem.Description`

Buses do not have `value`, `storageClass`, or `CoderInfo`. They are type definitions. Use `DataScope` on the bus object for visibility control.

### Normalized form for Simulink.data.dictionary.EnumTypeDefinition

```json
{
  "name": "IgnitionModes",
  "objectType": "Simulink.data.dictionary.EnumTypeDefinition",
  "description": "Ignition mode states",
  "enumerals": [
    {"name": "KEYOFF", "value": 0, "description": "Key off state"},
    {"name": "CRANK", "value": 1, "description": "Cranking"},
    {"name": "KEYON", "value": 2, "description": "Key on, engine not running"},
    {"name": "RUN", "value": 255, "description": "Engine running"}
  ],
  "defaultValue": "KEYOFF",
  "storageType": "int32",
  "dataScope": "Exported",
  "headerFile": "IgnitionModes.h",
  "addClassNameToEnumNames": false
}
```

**Field semantics (EnumTypeDefinition-specific):**

- **enumerals** — ordered array of enumerator definitions; each added via `appendEnumeral(obj, name, value, description)`
- **enumerals[].name** — enumerator name; must be a valid MATLAB identifier
- **enumerals[].value** — underlying integer value; must be unique within the enum
- **enumerals[].description** — optional description string for the enumerator
- **defaultValue** — name of the default enumerator; maps to `enumDef.DefaultValue`. Must match a defined member name. If empty, defaults to the first member.
- **storageType** — underlying integer type (`'int8'`, `'int16'`, `'int32'`, `'uint8'`, `'uint16'`, `'uint32'`, or `''` for native); maps to `enumDef.StorageType`
- **dataScope** — `'Auto'`, `'Exported'`, or `'Imported'`; maps to `enumDef.DataScope`
- **headerFile** — header file for the type declaration; maps to `enumDef.HeaderFile`
- **addClassNameToEnumNames** — boolean; when true, generated code prefixes members with the type name (e.g., `IgnitionModes_KEYOFF`); maps to `enumDef.AddClassNameToEnumNames`

Enums do NOT have `value`, `storageClass`, `CoderInfo`, `min`, `max`, or `unit`. They are type definitions with their own property set.

**Construction order:** When creating the object, first remove the default `'enum1'` member with `removeEnumeral(obj, 1)`, then append all members, then set properties (especially `DefaultValue` must be set after the target member exists).

### Normalized form for Simulink.LookupTable

```json
{
  "name": "EngineEfficiency",
  "objectType": "Simulink.LookupTable",
  "description": "Engine efficiency map (RPM vs Load)",
  "storageClass": "ExportedGlobal",
  "customStorageClass": "",
  "table": {
    "value": [[0.15, 0.22, 0.30], [0.20, 0.28, 0.36], [0.25, 0.33, 0.40]],
    "dataType": "single",
    "fieldName": "Efficiency",
    "unit": ""
  },
  "breakpoints": [
    {
      "value": [1000, 2000, 3000],
      "dataType": "single",
      "fieldName": "RPM",
      "unit": "rpm"
    },
    {
      "value": [0, 50, 100],
      "dataType": "single",
      "fieldName": "Load",
      "unit": "%"
    }
  ],
  "breakpointsSpecification": "Explicit values",
  "structTypeInfo": "Unspecified"
}
```

**Field semantics (LookupTable-specific):**

- **table.value** — 2D array (for 2-D table) or 1D array (for 1-D table); maps to `lut.Table.Value`. Dimensions must be `[len(BP1) x len(BP2)]` for a 2-D table
- **table.dataType** — data type of table values; maps to `lut.Table.DataType`
- **table.fieldName** — struct field name for the table data in generated code; maps to `lut.Table.FieldName`
- **table.unit** — engineering unit; maps to `lut.Table.Unit`
- **breakpoints** — ordered array, one per dimension; `breakpoints[0]` is rows, `breakpoints[1]` is columns
- **breakpoints[].value** — 1D array of breakpoint values; maps to `lut.Breakpoints(i).Value`
- **breakpoints[].dataType** — maps to `lut.Breakpoints(i).DataType`
- **breakpoints[].fieldName** — struct field name in generated code; maps to `lut.Breakpoints(i).FieldName`
- **breakpoints[].unit** — maps to `lut.Breakpoints(i).Unit`
- **breakpointsSpecification** — `"Explicit values"` (breakpoint data stored inline) or `"Reference"` (breakpoints reference a shared `Simulink.Breakpoint` object); maps to `lut.BreakpointsSpecification`
- **structTypeInfo** — `"Unspecified"` (default), `"Create"`, or a named struct type; maps to `lut.StructTypeInfo`
- **storageClass** / **customStorageClass** — same as Parameter; maps to `lut.CoderInfo.StorageClass` / `lut.CoderInfo.CustomStorageClass`

**Dimension validation:** `length(breakpoints[0].value)` must equal `size(table.value, 1)` and `length(breakpoints[1].value)` must equal `size(table.value, 2)`.

### Normalized form for Simulink.Breakpoint

```json
{
  "name": "TemperatureBP",
  "objectType": "Simulink.Breakpoint",
  "description": "Temperature breakpoints for thermal model",
  "storageClass": "Custom",
  "customStorageClass": "Const",
  "breakpoints": {
    "value": [-40, -20, 0, 20, 40, 60, 80, 100, 120],
    "dataType": "single",
    "fieldName": "Temperature",
    "unit": "degC"
  },
  "structTypeInfo": "Unspecified"
}
```

**Field semantics (Breakpoint-specific):**

- **breakpoints** — a single object (not an array); maps to `bp.Breakpoints`
- **breakpoints.value** — 1D array of breakpoint values; maps to `bp.Breakpoints.Value`
- **breakpoints.dataType** — maps to `bp.Breakpoints.DataType`
- **breakpoints.fieldName** — struct field name in generated code; maps to `bp.Breakpoints.FieldName`
- **breakpoints.unit** — maps to `bp.Breakpoints.Unit`
- **structTypeInfo** — maps to `bp.StructTypeInfo`
- **storageClass** / **customStorageClass** — same as Parameter; maps to `bp.CoderInfo.StorageClass` / `bp.CoderInfo.CustomStorageClass`

A standalone `Simulink.Breakpoint` is used for shared breakpoint sets that multiple lookup tables reference via `BreakpointsSpecification = 'Reference'`.

---

## Value Parsing

```matlab
% Scalar
val = str2double('5.0');

% Vector or matrix (MATLAB syntax string)
val = str2num('[1 2 3; 4 5 6]');   %#ok<ST2NM>

% If value is already numeric (from JSON decode)
val = entry.value;  % use directly
```

---

## Creating Simulink.VariantExpression

```matlab
ve = Simulink.VariantExpression;
ve.Condition = 'PERF_MODE == 1';

addEntry(dDataSect, 'HighPerf', ve);
```

### VariantExpression Properties

| Property | Type | Required | Description |
|---|---|---|---|
| Condition | char | Yes | Logical expression (e.g., `'PERF_MODE == 1'`, `'DEBUG_EN == true'`) |

**Important notes:**
- VariantExpression does NOT have CoderInfo or StorageClass — it is a named condition alias, not a tunable parameter.
- The Condition string is not syntax-validated by MATLAB at creation time — errors surface at model compile time.
- Condition must be non-empty.

### VariantExpression Code Generation

VariantExpression does not directly produce generated code. It is a **named alias** for a condition, allowing reuse across multiple Variant Subsystem/Source/Sink blocks.

When a variant block references the expression, the Condition string appears in the generated code based on the **block's** activation time:

```c
/* Block activation time = "code compile": */
#if PERF_MODE == 1    /* ← Condition string from VariantExpression "HighPerf" */
  /* HighPerf subsystem code */
#elif PERF_MODE == 0
  /* LowPower subsystem code */
#endif

/* Block activation time = "startup" or "runtime": */
if (PERF_MODE == 1) {    /* ← same Condition string, runtime evaluation */
  /* HighPerf subsystem code */
}
```

---

## Creating Simulink.VariantControl

### VariantControl with ValueType = Numeric (default)

```matlab
vc = Simulink.VariantControl;
vc.Value = 1;
vc.ActivationTime = 'code compile';

addEntry(dDataSect, 'PERF_MODE', vc);
```

### VariantControl with ValueType = Simulink.Parameter

```matlab
vc = Simulink.VariantControl;
vc.ValueType = 'Simulink.Parameter';
vc.Value.Value = 2.5;
vc.Value.DataType = 'single';
vc.Value.CoderInfo.StorageClass = 'ExportedGlobal';
vc.ActivationTime = 'update diagram';

addEntry(dDataSect, 'MOTOR_PARAMS', vc);
```

### VariantControl Properties

| Property | Type | Required | Description |
|---|---|---|---|
| Value | numeric or Simulink.Parameter | Yes | The control variable value |
| ActivationTime | char | Yes | When active choice is determined |

**ValueType** is not a stored property — setting it changes the type of the `Value` property:
- Default (Numeric): `Value` is a scalar number
- `'Simulink.Parameter'`: `Value` becomes an embedded Simulink.Parameter object with full CoderInfo

**Valid ActivationTime values:**
- `'update diagram'` — resolved before simulation/codegen; only active variant code is generated
- `'update diagram analyze all choices'` — same as above but all choices are analyzed for compatibility
- `'code compile'` — resolved at C compile time via preprocessor `#if`/`#elif`
- `'startup'` — resolved once at model initialization
- `'runtime'` — can switch during execution (checked every time step)

**Important notes:**
- VariantControl itself does NOT have CoderInfo or StorageClass.
- When ValueType = 'Simulink.Parameter', the **embedded Parameter** has CoderInfo that controls how the control variable appears in generated code.
- When ValueType = 'Numeric', the value must be scalar.

### VariantControl Code Generation

The ActivationTime and ValueType together determine what C code is produced:

**ValueType = Numeric:**

```c
/* ActivationTime = "code compile": */
#define MODE_SELECT 1
#if MODE_SELECT == 1
  /* active variant subsystem code */
#elif MODE_SELECT == 2
  /* alternative variant code */
#endif

/* ActivationTime = "startup" or "runtime": */
int32_t MODE_SELECT = 1;   /* in model parameter structure */
if (MODE_SELECT == 1) {
  /* active variant code */
}

/* ActivationTime = "update diagram": */
/* No code generated — variant resolved before code generation */
/* Only the active choice appears in generated code */
```

**ValueType = Simulink.Parameter:**

The embedded Parameter's CoderInfo/StorageClass controls how the control variable appears:

Previews use ERT's default C types (`int32_t`, `double`); a model that uses coder typedefs shows `int32_T`, `real_T`.

```c
/* StorageClass = ExportedGlobal, DataType = int32: */
int32_t SENSOR_MODE = 1;              /* standalone global variable */

/* StorageClass = Custom, CustomStorageClass = Define: */
#define SENSOR_MODE (1)                /* preprocessor macro */

/* StorageClass = Custom, CustomStorageClass = Const: */
const int32_t SENSOR_MODE = 1;        /* read-only global */

/* StorageClass = ImportedExtern: */
extern int32_t SENSOR_MODE;           /* defined in external code */

/* StorageClass = Auto: */
/* in model parameter structure (default) */
```

The ActivationTime still controls WHEN the variant is resolved (compile-time vs startup vs runtime), regardless of the StorageClass on the embedded Parameter.

---

## Creating Simulink.VariantBankCoderInfo

```matlab
vbci = Simulink.VariantBankCoderInfo;
vbci.HeaderFile = 'engine_params.h';
vbci.DefinitionFile = 'engine_params.c';
vbci.PreStatement = '#pragma section .cal';
vbci.PostStatement = '#pragma section';
vbci.Qualifier = 'Const';

addEntry(dDataSect, 'EngineCoderInfo', vbci);
```

### VariantBankCoderInfo Properties

| Property | Type | Required | Default | Description |
|---|---|---|---|---|
| HeaderFile | char | No | `''` | Header file for extern declarations |
| DefinitionFile | char | No | `''` | Source file for definitions |
| PreStatement | char | No | `''` | Code inserted before the data definition (e.g., pragma) |
| PostStatement | char | No | `''` | Code inserted after the data definition (e.g., pragma) |
| Qualifier | char | No | `'None'` | Type qualifier: `'None'`, `'Const'`, `'Volatile'`, `'ConstVolatile'` |

**Important notes:**
- VariantBankCoderInfo is NOT attached to a parameter — it is a standalone dictionary entry referenced by name from VariantBank objects.
- All properties are optional; unset properties retain their defaults.
- Only set properties that are provided in the source data.

---

## Creating Simulink.VariantBank

```matlab
vb = Simulink.VariantBank;
vb.Name = 'EngineParamBank';
vb.VariantConditions = {'V == 1', 'V == 2', 'V == 3'};
vb.Description = 'Engine calibration parameter bank';
vb.AllChoicesCoderInfo = 'EngineCoderInfo';
vb.ActiveChoiceCoderInfo = 'EngineCoderInfoPtr';

addEntry(dDataSect, 'EngineParamBank', vb);
```

### VariantBank Properties

| Property | Type | Required | Description |
|---|---|---|---|
| Name | char | Yes | Name of the variant parameter bank |
| VariantConditions | cell array of char | Yes | Condition labels (at least one required) |
| Description | char | No | Human-readable description |
| AllChoicesCoderInfo | char | No | Name of a VariantBankCoderInfo entry (for the struct array) |
| ActiveChoiceCoderInfo | char | No | Name of a VariantBankCoderInfo entry (for the active-choice pointer) |

**Important notes:**
- VariantBank does NOT have CoderInfo or StorageClass itself.
- `AllChoicesCoderInfo` and `ActiveChoiceCoderInfo` are **name strings** pointing to VariantBankCoderInfo entries in the same dictionary — not embedded objects.
- VariantConditions must contain at least one condition expression.
- Condition expression syntax is NOT validated at creation time.
- VariantBankCoderInfo entries must be created BEFORE VariantBank entries that reference them.

### VariantBank + VariantBankCoderInfo Code Generation

When parameters are attached to a VariantBank with N conditions, generated code produces:
1. A **struct type** containing all bank parameters as fields
2. A **struct array[N]** with one element per variant condition (controlled by AllChoicesCoderInfo)
3. A **pointer** to the currently active element (controlled by ActiveChoiceCoderInfo)

**Example:** VariantBank "EngineBank" with conditions `{'V==1', 'V==2', 'V==3'}`, parameters `Kp` and `Ki` attached, AllChoicesCoderInfo referencing a VariantBankCoderInfo with `Qualifier='Const'`, `HeaderFile='engine_cal.h'`, `DefinitionFile='engine_cal.c'`, `PreStatement='#pragma section .cal'`, `PostStatement='#pragma section'`:

```c
/* In engine_cal.h (HeaderFile): */
typedef struct {
  double Kp;
  double Ki;
} EngineBank_Type;

extern const EngineBank_Type EngineBank[3];            /* AllChoices: struct array */
extern const EngineBank_Type *EngineBank_ActiveChoice; /* ActiveChoice: pointer */

/* In engine_cal.c (DefinitionFile): */
#pragma section .cal                         /* ← PreStatement */
const EngineBank_Type EngineBank[3] = {      /* ← Qualifier=Const applied */
  { 1.0, 0.1 },   /* V == 1 */
  { 2.0, 0.2 },   /* V == 2 */
  { 3.0, 0.3 }    /* V == 3 */
};
#pragma section                              /* ← PostStatement */

const EngineBank_Type *EngineBank_ActiveChoice = &EngineBank[0];
```

**VariantBankCoderInfo property effects on generated code:**
| Property | Effect |
|---|---|
| Qualifier = `'Const'` | `const` keyword on the struct array or pointer |
| Qualifier = `'Volatile'` | `volatile` keyword |
| Qualifier = `'ConstVolatile'` | `const volatile` keywords |
| HeaderFile | File where `extern` declaration is placed |
| DefinitionFile | File where data definition is placed |
| PreStatement | Code line inserted immediately before the data definition |
| PostStatement | Code line inserted immediately after the data definition |

---

## Creating Simulink.VariantConfigurations

**CRITICAL:** Always construct VariantConfigurations with the method-based API; never use the positional constructor.

### Version Detection

VariantConfigurations has version-dependent behavior — detect the MATLAB version before creating:

```matlab
v = ver('simulink');
release = v.Release;  % e.g., '(R2026b)'
% Parse year and letter from the release string
% Compare against R2026b threshold:
%   >= R2026b: class = Simulink.VariantConfigurations, target = Design Data
%   <  R2026b: class = Simulink.VariantConfigurationData, target = Configurations section
```

If `ver('simulink')` fails or returns unexpected format, ask the user which version they are running.

### Construction (Method-Based API)

```matlab
% R2026b+:
vcd = Simulink.VariantConfigurations;
targetSect = dDataSect;  % Design Data

% Pre-R2026b:
% vcd = Simulink.VariantConfigurationData;
% targetSect = getSection(dictObj, 'Configurations');

% Add configurations (MUST use methods — not constructor)
vcd.addConfiguration('Config1');
cv1 = struct('Name', 'MODE', 'Value', 1, 'Source', '');
vcd.addControlVariables('Config1', cv1);

vcd.addConfiguration('Config2');
cv2 = struct('Name', 'MODE', 'Value', 2, 'Source', '');
vcd.addControlVariables('Config2', cv2);

% Add constraints (condition must be a valid MATLAB logical expression)
vcd.addConstraint('CoolingConstraint', '~(MODE == 1) | (COOLING >= 1)');

% Set preferred configuration
vcd.setPreferredConfiguration('Config1');

% Add to dictionary
addEntry(targetSect, 'SystemConfigs', vcd);
```

### VariantConfigurations Properties (via methods)

| Method | Arguments | Description |
|---|---|---|
| `addConfiguration(name)` | char | Create a named configuration |
| `addControlVariables(configName, structArray)` | char, struct | Assign control variable values to a configuration |
| `addConstraint(name, condition)` | char, char | Add a named constraint (MATLAB logical expression) |
| `setPreferredConfiguration(name)` | char | Set which configuration is preferred/default |

**controlVariables struct fields:**
- `Name` — control variable name (char)
- `Value` — numeric value for this configuration
- `Source` — typically empty string (means "this dictionary/workspace")

**Important notes:**
- Never use the positional constructor.
- `addConstraint` validates the condition at call time; invalid expressions produce an error.
- Constraint conditions must use only control variable names and MATLAB logical operators.
- The class name is `Simulink.VariantConfigurations` on R2026b+ and `Simulink.VariantConfigurationData` on pre-R2026b.
- Section routing: Design Data (R2026b+) or Configurations (pre-R2026b).

### VariantConfigurations Code Generation

VariantConfigurations does **NOT** directly produce generated code. It is a configuration management tool that assigns values to variant control variables as named presets.

When a configuration is activated (e.g., "Config1"), it writes the specified values (MODE=1, COOLING=2) into the corresponding VariantControl objects. Those VariantControl objects then affect code generation through their own mechanisms (see VariantControl Code Generation above).

VariantConfigurations is purely an authoring/management convenience — it is not referenced in generated C code.

---

## Variant Class Import Ordering

During Phase 4, create variant entries in this order to ensure references resolve:

1. `Simulink.VariantBankCoderInfo` entries (referenced by VariantBank)
2. `Simulink.VariantExpression` entries
3. `Simulink.VariantControl` entries
4. `Simulink.VariantBank` entries (may reference CoderInfo by name)
5. `Simulink.VariantConfigurations` entries

---

## Normalized Intermediate Format — Variant Classes

### Simulink.VariantExpression

```json
{
  "name": "HighPerf",
  "objectType": "Simulink.VariantExpression",
  "condition": "PERF_MODE == 1"
}
```

**Field semantics:**
- **name** — dictionary entry name
- **objectType** — `"Simulink.VariantExpression"`
- **condition** — logical expression string (must be non-empty)

### Simulink.VariantControl (Numeric)

```json
{
  "name": "PERF_MODE",
  "objectType": "Simulink.VariantControl",
  "valueType": "Numeric",
  "value": "1",
  "activationTime": "code compile"
}
```

### Simulink.VariantControl (Simulink.Parameter)

```json
{
  "name": "MOTOR_PARAMS",
  "objectType": "Simulink.VariantControl",
  "valueType": "Simulink.Parameter",
  "activationTime": "update diagram",
  "parameter": {
    "value": "2.5",
    "dataType": "single",
    "storageClass": "ExportedGlobal",
    "customStorageClass": "",
    "identifier": "",
    "min": null,
    "max": null,
    "unit": "",
    "description": "",
    "dimensions": [1, 1]
  }
}
```

**Field semantics:**
- **valueType** — `"Numeric"` or `"Simulink.Parameter"`
- **value** — string representation of the numeric value (for Numeric type)
- **activationTime** — one of the 5 valid ActivationTime values
- **parameter** — (only when valueType = "Simulink.Parameter") embedded Parameter object using the same field semantics as `Simulink.Parameter` normalized format

The `parameter` sub-object reuses the existing Parameter field semantics. The embedded Parameter's `storageClass` controls how the control variable appears in generated code.

### Simulink.VariantBankCoderInfo

```json
{
  "name": "EngineCoderInfo",
  "objectType": "Simulink.VariantBankCoderInfo",
  "headerFile": "engine_params.h",
  "definitionFile": "engine_params.c",
  "preStatement": "#pragma section .cal",
  "postStatement": "#pragma section",
  "qualifier": "Const"
}
```

**Field semantics:**
- **headerFile** — header file path (empty string if unset)
- **definitionFile** — definition/source file path (empty string if unset)
- **preStatement** — code line before data definition (empty string if unset)
- **postStatement** — code line after data definition (empty string if unset)
- **qualifier** — `"None"`, `"Const"`, `"Volatile"`, or `"ConstVolatile"`

### Simulink.VariantBank

```json
{
  "name": "EngineParamBank",
  "objectType": "Simulink.VariantBank",
  "variantConditions": ["V == 1", "V == 2", "V == 3"],
  "description": "Engine calibration parameter bank",
  "allChoicesCoderInfo": "EngineCoderInfo",
  "activeChoiceCoderInfo": "EngineCoderInfoPtr"
}
```

**Field semantics:**
- **variantConditions** — array of condition expression strings (at least one required)
- **description** — optional description
- **allChoicesCoderInfo** — name of a VariantBankCoderInfo entry (controls struct array code gen); empty string if unset
- **activeChoiceCoderInfo** — name of a VariantBankCoderInfo entry (controls active-choice pointer code gen); empty string if unset

### Simulink.VariantConfigurations

```json
{
  "name": "SystemConfigs",
  "objectType": "Simulink.VariantConfigurations",
  "configurations": [
    {
      "name": "Config1",
      "controlVariables": [
        {"name": "MODE", "value": 1, "source": ""},
        {"name": "COOLING", "value": 2, "source": ""}
      ]
    },
    {
      "name": "Config2",
      "controlVariables": [
        {"name": "MODE", "value": 2, "source": ""},
        {"name": "COOLING", "value": 0, "source": ""}
      ]
    }
  ],
  "constraints": [
    {"name": "CoolingConstraint", "condition": "~(MODE == 1) | (COOLING >= 1)"}
  ],
  "preferredConfiguration": "Config1"
}
```

**Field semantics:**
- **configurations** — array of named configurations; each built via `addConfiguration(name)` then `addControlVariables(name, struct)`
- **configurations[].controlVariables** — array of `{name, value, source}` objects
- **constraints** — array of `{name, condition}` objects; each added via `addConstraint(name, condition)`
- **preferredConfiguration** — name of the preferred configuration; set via `setPreferredConfiguration(name)`

---

## Validation Helpers

```matlab
% Valid built-in storage classes
builtinClasses = {'Auto', 'Model default', 'ExportedGlobal', 'ImportedExtern', 'ImportedExternPointer'};

% Valid custom storage classes
customClasses = {'BitField', 'Const', 'ConstVolatile', 'Define', 'ExportToFile', 'GetSet', 'ImportFromFile', 'Struct', 'Volatile'};

% Signal-incompatible custom storage classes
signalInvalidCSC = {'Define', 'Const', 'ConstVolatile'};

% Valid enum storage types
enumStorageTypes = {'', 'int8', 'int16', 'int32', 'uint8', 'uint16', 'uint32'};

% Valid enum DataScope values
enumDataScopes = {'Auto', 'Exported', 'Imported'};

% Valid VariantControl ActivationTime values
variantActivationTimes = {'update diagram', 'update diagram analyze all choices', 'code compile', 'startup', 'runtime'};

% Valid VariantBankCoderInfo Qualifier values
variantBankQualifiers = {'None', 'Const', 'Volatile', 'ConstVolatile'};
```

----

Copyright 2026 The MathWorks, Inc.

----
