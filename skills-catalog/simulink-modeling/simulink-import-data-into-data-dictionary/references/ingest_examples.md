# Ingest Examples

Format examples for presenting data to the user during Phase 1. Always show specific entry names and values — never generic patterns.

## Format Tips

Apply these when reading the file (SKILL.md Phase 1, step 1).

- **JSON**: parse and show top-level keys, array lengths, and a few sample entries.
- **Excel**: list sheet names, and show column headers and the first 2-3 rows per sheet. With multiple sheets, list ALL sheet names, show column headers for EACH sheet and 1-2 sample rows per sheet with actual values, and state which sheets you will import.
- **CSV**: show column headers and the first 2-3 rows.
- **XML**: identify the schema/namespace, list element types, and show the hierarchy. Map string types as below (*XML String Type Translation*).
- **Other text formats**: show a raw content sample and ask the user to describe the structure. MAT-files and other binary formats are handled as in SKILL.md → *Input* → *Source formats*.
- **Real-world spreadsheets**: rows with a name but no other values (e.g. `--- Idle control ---`) and blank rows are section separators. List them and never create entries for them. When rows share a stem and their values are vectors or a matrix (`X_BP`, `X_Table`, …), propose one `Simulink.LookupTable` built from them, after checking that the table dimensions match the breakpoint lengths. Keep non-ASCII descriptions as they are.
- **Import order dependencies**: if the data contains types that other entries reference, note that the referenced types must be created first.
- **String types**: map a bounded string (e.g. a DDS `string` with `stringMaxLength="N"`) to `stringtype(N)`, and an unbounded one to `string`. Explain the generated C code: Embedded Coder declares a `char` array with room for the terminator, e.g. `char vin[18];` for `stringtype(17)`. Do not map strings to `int8` arrays.

## Simple Parameters (JSON)

```
File: params.json (JSON)
Structure: { "variables": [...] } — 4 entries
Fields per entry: name, value, codename, type, storageClass

All entries:
  [1] name="Kp", value=2.5
  [2] name="Ki", value=0.1, codename="ki_gain"
  [3] name="Kd", value=0.05
  [4] name="SampleTime", value=0.01
```

## Buses (show bus names AND element names)

```
File: bus_defs.json (JSON)
Structure: { "buses": [...] } — 2 buses

Bus 1: "VehicleState" — 5 elements:
  - speed (double, "m/s")
  - acceleration (double, "m/s^2")
  - heading (single, "rad")
  - wheelSpeeds (double, dimensions [1,4])
  - isMoving (boolean)

Bus 2: "SensorData" — 3 elements:
  - temperature (single, "degC", min=-40, max=150)
  - pressure (single, "kPa")
  - timestamp (uint32)
```

## Lookup Tables

```
File: lut_data.json (JSON)
Structure: { "lookupTables": [...], "breakpoints": [...] }

Lookup Tables (1):
  [1] "EngineEfficiency" — 5x5 table
      Breakpoints: RPM (5 values: 1000-5000), Load (5 values: 0-100)
      StorageClass: ExportedGlobal

Standalone Breakpoints (1):
  [1] "TemperatureBP" — 6 values: [-40, -20, 0, 20, 40, 60]
      StorageClass: Const
```

## Custom Types

```
File: types.json (JSON)
Structure: { "types": [...], "variables": [...] }

Types (4):
  [1] "Pressure_T" — AliasType, baseType=single
  [2] "Temperature_T" — AliasType, baseType=single
  [3] "FixedPoint_Q15" — NumericType, signed, 16-bit, 15 frac bits
  [4] "Counter_T" — NumericType, unsigned, 8-bit, 0 frac bits

Variables (2) — these reference the custom types above:
  [1] "AmbientPressure", dataType=Pressure_T, value=101.325
  [2] "AmbientTemp", dataType=Temperature_T, value=25.0

Note: Types should be created before parameters that reference them.
```

## Enumerations

```
File: types.xml (XML — DDS type definitions)
Structure: <dds> → <types> — enums, structs, constants

Enums (1):
  [1] "IgnitionModes" — 4 enumerators:
      KEYOFF=0, CRANK=1, KEYON=2, RUN=255
      Underlying type: int32

Note: Enums map to Simulink.data.dictionary.EnumTypeDefinition objects.
```

## CSV/Excel

```
File: basic_params.csv (CSV)
Columns: Name, Value, DataType, Description
Rows: 5 total

Sample data:
  Row 1: Name="ThrottleGain", Value="1.5", DataType="single", Description="Throttle position gain"
  Row 2: Name="BrakeDeadband", Value="0.02", DataType="double", Description="Brake pedal deadband"
```

## Variant Expressions

```
Variant Expressions (3):
  [1] "HighPerf" — Condition: "PERF_MODE == 1"
  [2] "LowPower" — Condition: "PERF_MODE == 0"
  [3] "Debug"    — Condition: "DEBUG_EN == true"
```

## Variant Controls

```
Variant Controls (2):
  [1] "PERF_MODE" — ValueType: Numeric, Value: 1, ActivationTime: code compile
  [2] "MOTOR_PARAMS" — ValueType: Simulink.Parameter, Value: {value=2.5, DataType=single, StorageClass=ExportedGlobal}, ActivationTime: update diagram
```

## Variant Banks and Coder Info

```
Variant Bank Coder Info (1):
  [1] "EngineCoderInfo" — HeaderFile: "engine_params.h", DefinitionFile: "engine_params.c"
      PreStatement: "#pragma section .cal", PostStatement: "#pragma section"
      Qualifier: "Const"

Variant Banks (1):
  [1] "EngineParamBank" — Conditions: {'V==1','V==2','V==3'}
      AllChoicesCoderInfo: "EngineCoderInfo"
      ActiveChoiceCoderInfo: "EngineCoderInfoPtr"
      Description: "Engine calibration parameter bank"
```

## Variant Configurations

```
Variant Configurations (1):
  [1] "SystemConfigs" — 2 configurations, 1 constraint
      Configurations: "Config1" (MODE=1, COOLING=2), "Config2" (MODE=2, COOLING=0)
      Constraint: "CoolingConstraint"
      PreferredConfiguration: "Config1"
      Target: Design Data (R2026b+) or Configurations (pre-R2026b)
```

## Notes on Variant Classes

Variant objects do NOT have CoderInfo or StorageClass properties (unlike Parameters/Signals). Do not ask about storage class selection for them. The exception is the embedded `Simulink.Parameter` inside a VariantControl with ValueType='Simulink.Parameter' — that embedded Parameter does have CoderInfo.

**Code generation guidance for variant classes:** When the user asks what generated code a variant class produces, read `matlab_api.md` for the code generation examples. Key patterns:
- **VariantBank** generates a struct type, a const struct array[N], and a pointer to the active element — NOT individual scalar variables.
- **VariantControl** generates a `#define` (code compile), a tunable global (startup/runtime), or nothing (update diagram).
- **VariantExpression** and **VariantConfigurations** do not directly produce generated code.

## XML String Type Translation

When string types are present in XML, include this explanation:

```
String type: "color" (string, maxLength=100) will be mapped to stringtype(100).
In generated C code (Embedded Coder) this becomes: char color[101];  (100 characters + terminator)
An unbounded string maps to string, which has no fixed C size.
```

Verified in MATLAB: a `Simulink.Bus` element of type `stringtype(17)` generates `char vin[18];` in the bus `typedef`.

----

Copyright 2026 The MathWorks, Inc.

----
