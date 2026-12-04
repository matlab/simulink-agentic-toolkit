# Architecture Data API Reference

MATLAB API for the Architecture Data section of Simulink Data Dictionaries.
Requires System Composer license.


## Key Facts

- Architecture Data is NOT a separate SLDD section — it is a custom file part (`Architecture.xml`) layered on the Design Data section
- Entries created via `archdata.add*()` are ALSO visible in `find(getSection(dd, 'Design Data'))` — shared underlying store
- Name conflicts must be checked against the Design Data section regardless of target
- Architecture Data entries do NOT have CoderInfo or storage classes — they use **DataScope/HeaderFile** for types and **MappedTo/HeaderFile/Identifier** for constants
- Constants must be scalar numeric (`isscalar(v) && isnumeric(v)`) — `logical` (true/false) is NOT accepted
- `archdata.open()` always works on any existing SLDD — auto-initializes the Architecture.xml part if not present
- Creation methods — name the exact one for each entry: `addAliasType`, `addNumericType`, `addEnumType`, `addStructType`, `addValueType`, `addDataInterface`, `addServiceInterface`, `addPhysicalInterface`, `addConstant`

## Core Object

All operations go through `Simulink.dictionary.ArchitecturalData`:

```matlab
% Open existing dictionary (auto-initializes Architecture Data if not present)
archObj = Simulink.dictionary.archdata.open('target.sldd');

% Create new dictionary with Architecture Data
archObj = Simulink.dictionary.archdata.create('new.sldd');
```

## Listing Entries

```matlab
typeNames = archObj.getDataTypeNames();       % cell array of all type names
constNames = archObj.getConstantNames();      % cell array of all constant names
ifaceNames = archObj.getInterfaceNames();     % cell array of all interface names
```

## Retrieving Entries

```matlab
dt = archObj.getDataType('TypeName');         % returns AliasType, NumericType, EnumType, StructType, or ValueType
c  = archObj.getConstant('ConstName');        % returns Constant
iface = archObj.getInterface('IfaceName');    % returns DataInterface, ServiceInterface, or PhysicalInterface

% Generic lookup (returns any entry regardless of category)
entry = archObj.findEntryByName('AnyName');
```

## Removing Entries

Two equivalent approaches:

```matlab
% Option 1: remove* methods on archObj (by name)
archObj.removeDataType('TypeName');
archObj.removeConstant('ConstName');
archObj.removeInterface('IfaceName');

% Option 2: destroy() on the object itself
dt = archObj.getDataType('TypeName');
dt.destroy();
```

Both are needed for overwrite workflows — `add*` methods throw on duplicate names:
```
Error: 'target.sldd' already contains an entry with the name 'TypeName'.
```

## Save / Discard / Close

```matlab
archObj.isDirty();          % returns true if unsaved changes exist
archObj.show();             % opens Architecture Data in a window; offer it, don't call it (blocks with no display)
archObj.showChanges();      % shows pending changes
archObj.save();             % persists all changes (types, constants, interfaces)
archObj.discardChanges();   % reverts all uncommitted changes
archObj.close();            % closes the dictionary handle — call last; the handle is unusable afterwards
```

Save is atomic — one save persists everything across both Design Data and Architecture Data.

---

## Type Creation

### AliasType

```matlab
dt = archObj.addAliasType('Pressure_T', BaseType='single');
```

Only accepted name-value: `BaseType` (string or another type object).

Properties (set after creation):
| Property | Type | Valid Values |
|----------|------|--------------|
| Name | string | (assigned at creation) |
| BaseType | string or type object | `'single'`, `'double'`, `'int32'`, `'fixdt(1,32,16)'`, or another archdata type object |
| Description | string | free text |
| DataScope | string | `'Auto'`, `'Exported'`, `'Imported'` |
| HeaderFile | string | e.g. `'app_types.h'` |
| CppNamespace | string | **Never set** |

### NumericType

```matlab
% Minimal (defaults to Double)
nt = archObj.addNumericType('MyNumeric');

% From existing Simulink.NumericType object
nt = archObj.addNumericType('Q15', SimulinkNumericType=numTypeObj);
```

Only accepted name-value: `SimulinkNumericType`.

Properties:
| Property | Type | Notes |
|----------|------|-------|
| Name | string | |
| DataTypeMode | string | `'Double'`, `'Single'`, `'Fixed-point: binary point scaling'`, `'Fixed-point: slope and bias scaling'` |
| Signedness | string | `'Signed'`, `'Unsigned'` (fixed-point modes only) |
| WordLength | integer | e.g. 16 |
| FractionLength | integer | e.g. 15 (binary point mode) |
| Slope | double | (slope/bias mode) |
| Bias | double | (slope/bias mode) |
| IsAlias | logical | `true` to make it a named type in generated code |
| DataTypeOverride | string | `'Inherit'` (default) |
| Description | string | |
| DataScope | string | `'Auto'`, `'Exported'`, `'Imported'` |
| HeaderFile | string | |
| CppNamespace | string | **Never set** |

### EnumType

```matlab
et = archObj.addEnumType('SystemState');
```

No name-value pairs accepted at creation. A default enumeral `enum1=0` is created automatically.

Properties:
| Property | Type | Notes |
|----------|------|-------|
| Name | string | |
| DefaultValue | string | must match an existing enumeral name |
| StorageType | string | `'Native Integer'` (default), `'int8'`, `'int16'`, `'int32'`, `'uint8'`, etc. |
| Description | string | |
| AddClassNameToEnumNames | logical | |
| IsTunableInCode | logical | |
| DataScope | string | `'Auto'`, `'Exported'`, `'Imported'` |
| HeaderFile | string | |
| CppNamespace | string | **Never set** |

Enumeral management:
```matlab
% Add enumerals (value can be integer or string)
e = et.addEnumeral('OFF', 0, 'System off');     % name, value, description
e = et.addEnumeral('ON', 1);                    % description optional

% Must add new enumerals BEFORE removing the last existing one
% (enum must always have at least one enumeral)
et.removeEnumeral('enum1');

% Query
names = et.getEnumeralNames();                  % cell array
enumeral = et.getEnumeral('OFF');               % Enumeral object with Name, Value, Description
```

### ValueType

```matlab
vt = archObj.addValueType('SensorReading');
```

No name-value pairs at creation.

Properties:
| Property | Type | Notes |
|----------|------|-------|
| Name | string | |
| DataType | string | `'double'` (default), `'single'`, `'int32'`, etc. |
| Dimensions | string | `'1'` (default), `'3'`, `'[2 3]'` |
| DimensionsMode | string | |
| Minimum | string | e.g. `'-5'`, `'[]'` (none) |
| Maximum | string | e.g. `'100'` |
| Unit | string | e.g. `'m/s'` |
| Complexity | string | `'real'` (default), `'complex'` |
| Description | string | |

ValueType has NO DataScope/HeaderFile — it is used as the Type of elements in StructTypes, DataInterfaces, and FunctionArguments.

### StructType

```matlab
% Empty (add elements after)
st = archObj.addStructType('Point2D');

% From Simulink.Bus object
st = archObj.addStructType('Point2D', SimulinkBus=busObj);
```

Only accepted name-value: `SimulinkBus`.

Properties:
| Property | Type | Notes |
|----------|------|-------|
| Name | string | |
| Description | string | |
| PreserveElementDimensions | logical | |
| Elements | StructElement array | |
| DataScope | string | `'Auto'`, `'Exported'`, `'Imported'` |
| HeaderFile | string | |
| CppNamespace | string | **Never set** |

Element management:
```matlab
se = st.addElement('fieldName');
se.Type.DataType = 'single';
se.Type.Dimensions = '3';
se.Description = 'optional';
se.Dimensions = '1';          % element-level dimension

% Can also set Type to a named ValueType
se.Type = myValueTypeObj;
% Or by string reference
se.Type = "ValueType: MyValueType";

se2 = st.getElement('fieldName');
st.removeElement('fieldName');
```

StructElement properties: `Name`, `Type` (ValueType object), `Description`, `Dimensions`, `Owner`.

Conversion:
```matlab
st.convertToDataInterface();   % converts StructType → DataInterface
```

---

## Constant Creation

```matlab
c = archObj.addConstant('MaxPressure', Value=101.325);
c = archObj.addConstant('IntConst', Value=int32(42));
```

Only accepted name-value: `Value` (NOT `DataType`).

The `DataType` is inferred from the MATLAB class of `Value`:
- `double` → `'double'`
- `single(3.14)` → `'single'`
- `int32(42)` → `'int32'`
- All integer types: `int8`, `int16`, `int32`, `int64`, `uint8`, `uint16`, `uint32`, `uint64`
- `logical` (true/false) → **REJECTED** with error: "The value for constant must be scalar and numeric"

Properties (set after creation):
| Property | Type | Notes |
|----------|------|-------|
| Name | string | |
| Value | numeric scalar | |
| DataType | string | read-only, inferred from Value class |
| Description | string | |
| MappedTo | string | `'Auto'` (default), `'Define'`, `'CompilerFlag'` |
| HeaderFile | string | e.g. `'cal.h'` (used with MappedTo=Define) |
| Identifier | string | C symbol name override (default = entry name) |

Note: `MappedTo`, `HeaderFile`, and `Identifier` are accessible as properties but do NOT appear in `properties(c)` output — they are hidden/dynamic properties.

---

## Interface Creation

### DataInterface

```matlab
% Empty
di = archObj.addDataInterface('SensorIface');

% From Simulink.Bus
di = archObj.addDataInterface('SensorIface', SimulinkBus=busObj);
```

Properties:
| Property | Type | Notes |
|----------|------|-------|
| Name | string | |
| Description | string | |
| Elements | DataElement array | |
| DataScope | string | `'Auto'`, `'Exported'`, `'Imported'` |
| HeaderFile | string | |
| CppNamespace | string | **Never set** |

Element management:
```matlab
de = di.addElement('temperature');
de.Type.DataType = 'single';
de.Type.Dimensions = '1';
de.Type.Minimum = '-40';
de.Type.Maximum = '150';
de.Type.Unit = 'degC';
de.Description = 'Sensor temperature';
de.Dimensions = '1';

de2 = di.getElement('temperature');
di.removeElement('temperature');
```

DataElement properties: `Name`, `Type` (ValueType object), `Description`, `Dimensions`, `Owner`.

Conversion — two alternatives; each consumes `di`, so do not call one after the other on the same object:
```matlab
di.convertToStructType();      % converts DataInterface → StructType
```
```matlab
di.moveToDesignData();         % moves to Design Data as Simulink.Bus
```

### ServiceInterface

```matlab
% Empty
si = archObj.addServiceInterface('SensorSvc');

% From Simulink.ServiceBus
si = archObj.addServiceInterface('SensorSvc', SimulinkServiceBus=sbObj);
```

Properties:
| Property | Type | Notes |
|----------|------|-------|
| Name | string | |
| Description | string | |
| Elements | FunctionElement array | |
| CppNamespace | string | **Never set** |

**No DataScope or HeaderFile** — ServiceInterfaces are not directly exported as code artifacts.

FunctionElement management:
```matlab
fe = si.addElement('readTemperature');
```

FunctionElement properties:
| Property | Type | Notes |
|----------|------|-------|
| Name | string | derived from FunctionPrototype (function name) |
| FunctionPrototype | string | e.g. `'y1 = readTemp(u1)'`, `'[y1,y2] = read(u1,u2)'` |
| Asynchronous | logical | default false |
| ServerResponseNotRequired | logical | default false (R2026b+) |
| FunctionArguments | FunctionArgument array | auto-generated from prototype |

FunctionArgument access — argument names come from `FunctionPrototype`, so set the prototype first:
```matlab
fe.FunctionPrototype = 'y1 = readTemperature(u1)';
arg = fe.getFunctionArgument('u1');
arg.Type.DataType = 'single';
arg.Dimensions = '3';
arg.Description = 'Input signal';
```

FunctionArgument properties: `Name`, `Type` (ValueType object), `Description`, `Dimensions`, `Owner`.

#### Constructing a ServiceInterface from Simulink.ServiceBus

```matlab
sb = Simulink.ServiceBus;
fe = Simulink.FunctionElement;
fe.Prototype = 'y1 = readTemp(u1)';
arg1 = Simulink.BusElement; arg1.Name = 'y1'; arg1.DataType = 'single';
arg2 = Simulink.BusElement; arg2.Name = 'u1'; arg2.DataType = 'uint8';
fe.Arguments = [arg1; arg2];
sb.Elements = fe;
archObj.addServiceInterface('SensorSvc', SimulinkServiceBus=sb);
```

### PhysicalInterface

```matlab
% Empty
physIf = archObj.addPhysicalInterface('ActuatorPort');

% From Simulink.ConnectionBus
physIf = archObj.addPhysicalInterface('ActuatorPort', SimulinkConnBus=cbObj);
```

Properties:
| Property | Type | Notes |
|----------|------|-------|
| Name | string | |
| Description | string | |
| Elements | PhysicalElement array | |

**No DataScope, HeaderFile, or CppNamespace** — PhysicalInterfaces have the fewest properties.

PhysicalElement management:
```matlab
pe = physIf.addElement('MotorPort', Type='electrical.electrical');
% or set Type after creation:
pe = physIf.addElement('MotorPort');
pe.Type = 'electrical.electrical';
```

PhysicalElement properties: `Name`, `Type` (string — domain path), `Description`, `Owner`.

Type values are Simscape domain paths (auto-expanded with `foundation.` prefix):
- `'electrical.electrical'` → stored as `'foundation.electrical.electrical'`
- `'mechanical.translational'` → stored as `'foundation.mechanical.translational.translational'`

Note: When constructing from `Simulink.ConnectionBus`, the `Type` field from `ConnectionElement` may NOT transfer — set `Type` on each PhysicalElement after creation.

#### Constructing a PhysicalInterface from Simulink.ConnectionBus

```matlab
cb = Simulink.ConnectionBus;
ce = Simulink.ConnectionElement;
ce.Name = 'MotorPort';
ce.Type = 'Electrical';
cb.Elements = ce;
archObj.addPhysicalInterface('ActuatorPort', SimulinkConnBus=cb);
% Then set Type on each element (may not transfer from ConnectionBus):
pe = archObj.getInterface('ActuatorPort').getElement('MotorPort');
pe.Type = 'electrical.electrical';
```

---

## Code Generation Properties

### DataScope (types and DataInterfaces)

Controls whether a type definition is generated or expected from external code.

| Value | Meaning | Generated Code |
|-------|---------|----------------|
| `'Auto'` | Simulink decides visibility | (varies by usage context) |
| `'Exported'` | This project generates the typedef | `typedef` in HeaderFile |
| `'Imported'` | Type defined externally | `#include "HeaderFile"` only |

Applies to: AliasType, NumericType, EnumType, StructType, DataInterface.
Does NOT apply to: ValueType, ServiceInterface, PhysicalInterface, Constant.

### MappedTo (constants only)

Controls how a constant appears in generated code.

| Value | Meaning | Generated Code |
|-------|---------|----------------|
| `'Auto'` | Platform decides | (varies) |
| `'Define'` | `#define` in a header file | `#define Identifier Value` in HeaderFile |
| `'CompilerFlag'` | Compiler command-line define | `-DIdentifier=Value` (no file generated) |

### HeaderFile

- For types with DataScope=Exported: the file where the typedef is generated
- For types with DataScope=Imported: the file to `#include`
- For constants with MappedTo=Define: the file where `#define` is placed

### Identifier (constants only)

C symbol name override. If empty, the dictionary entry Name is used as the C identifier.

---

## DataScope Decision Tree

```
Q1: Who defines this type?
├── This project generates it → DataScope = 'Exported'
│   └── Q2: Which header file? → set HeaderFile
├── External code defines it → DataScope = 'Imported'
│   └── Q3: Which header declares it? → set HeaderFile
└── Let Simulink decide → DataScope = 'Auto'
```

Code generation previews (ERT, whose default `DataTypeReplacement` emits C types such as `float`; a model that uses coder typedefs shows `real32_T`):
```
AliasType "Pressure_T", DataScope='Exported', HeaderFile='app_types.h'
→ In app_types.h: typedef float Pressure_T;

EnumType "SystemState", DataScope='Exported', HeaderFile='states.h'
→ In states.h: typedef enum { OFF=0, ON=1, ERROR=2 } SystemState;

StructType "Point2D", DataScope='Exported', HeaderFile='geometry.h'
→ In geometry.h: typedef struct { float x; float y; } Point2D;

DataInterface "SensorIface", DataScope='Exported'
→ typedef struct { float temperature; float pressure; } SensorIface;

Any type, DataScope='Imported', HeaderFile='external.h'
→ Generated code: #include "external.h" (no typedef generated)
```

## MappedTo Decision Tree

```
Q1: How should this constant appear in generated code?
├── As a #define in a header → MappedTo = 'Define'
│   └── Q2: Which header? → set HeaderFile
│   └── Q3: Custom C name? → set Identifier (optional)
├── As a compiler flag (-D) → MappedTo = 'CompilerFlag'
│   └── Q3: Custom C name? → set Identifier (optional)
└── Let platform decide → MappedTo = 'Auto'
```

Code generation previews:
```
Constant "MaxPressure"=101.325, MappedTo='Define', HeaderFile='cal.h'
→ In cal.h: #define MaxPressure 101.325

Constant "MaxPressure"=101.325, MappedTo='Define', Identifier='MAX_PRESS'
→ In header: #define MAX_PRESS 101.325

Constant "MaxPressure"=101.325, MappedTo='CompilerFlag'
→ Build system: -DMaxPressure=101.325 (no file generated)

Constant "MaxPressure"=101.325, MappedTo='CompilerFlag', Identifier='MAX_PRESS'
→ Build system: -DMAX_PRESS=101.325
```

---

## Overwrite Pattern

`add*` methods throw if the name already exists. To overwrite:

```matlab
% For types
dt = archObj.getDataType('ExistingType');
dt.destroy();
archObj.addAliasType('ExistingType', BaseType='double');

% For constants
archObj.removeConstant('ExistingConst');
archObj.addConstant('ExistingConst', Value=99);

% For interfaces
archObj.removeInterface('ExistingIface');
archObj.addDataInterface('ExistingIface', SimulinkBus=newBus);
```

## Scratch-Dictionary Check

Verify Architecture Data advice in a throwaway dictionary — never open, modify, or close the user's dictionaries for a check, and never save:

```matlab
scratchDir = tempname; mkdir(scratchDir);
scratchFile = fullfile(scratchDir, 'scratch_check.sldd');
Simulink.data.dictionary.create(scratchFile);
archObj = Simulink.dictionary.archdata.open(scratchFile);
t = archObj.addAliasType('Pressure_T', BaseType='double');
t.DataScope = 'Exported'; t.HeaderFile = 'app_types.h';
archObj.discardChanges(); archObj.close();
rmdir(scratchDir, 's');
```

## Error Messages

| Error | Cause |
|-------|-------|
| `'target.sldd' already contains an entry with the name 'X'` | Duplicate name — must destroy/remove first |
| `The value for constant 'X' must be scalar and numeric` | Logical or non-scalar value passed to addConstant |
| `Unable to remove enumeration member... must have at least one` | Tried to remove last enumeral |
| `Invalid argument name 'Y'. Use 'Z'.` | Wrong name-value pair for add* method |

## Additional Operations

Each move or convert call consumes the object it is called on — do not reuse that handle afterwards (`Invalid or deleted object`). Call one per entry.

```matlab
% Move entries between sections
dt.moveToDesignData();               % Architecture Data → Design Data
di1.moveToDictionary('other.sldd');  % moves the entry to a different dictionary file

% Convert between interface/struct
st.convertToDataInterface();  % StructType → DataInterface
di2.convertToStructType();    % DataInterface → StructType

% Import from workspace or file
archObj.importFromBaseWorkspace();
archObj.importFromFile('source.mat');   % MAT-files only — not .sldd

% Treat existing Design Data entry as architectural (R2026a+)
archObj.treatAsArchitecturalData('EntryName');
```

----

Copyright 2026 The MathWorks, Inc.

----
