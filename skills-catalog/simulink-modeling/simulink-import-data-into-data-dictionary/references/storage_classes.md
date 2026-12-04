# Storage Class Reference

## Built-in Storage Classes (GRT and ERT)

| Storage Class | Identifier | Supports Parameter | Supports Signal | Code Result (ERT) |
|---|---|---|---|---|
| **Auto** | N/A | Yes | Yes | Literal inlined (e.g., `5.0`); no variable in code |
| **Model default** | supported | Yes | Yes | Parameter: struct member `ModelName_P.VarName`; Signal: DWork `ModelName_DW.VarName` |
| **ExportedGlobal** | supported | Yes | Yes | `double VarName = value;` standalone extern global in public header |
| **ImportedExtern** | supported | Yes | Yes | `extern double VarName;` in private header — definition from elsewhere |
| **ImportedExternPointer** | supported | Yes | Yes | `extern double *VarName;` in private header — pointer dereferenced at use |

## Custom Storage Classes (ERT only)

Custom storage classes are **ignored** under GRT targets with the warning: "Ignoring custom storage classes specified by Simulink data objects because the current target is not an ERT-based target."

| Storage Class | Identifier | Supports Parameter | Supports Signal | Custom Attributes | Code Result (ERT) |
|---|---|---|---|---|---|
| **Define** | supported | Yes | **No** | HeaderFile | `#define VarName value` in specified header |
| **ExportToFile** | supported | Yes | Yes | HeaderFile, DefinitionFile, Owner, PreserveDimensions | `double VarName = value;` with file placement control |
| **ImportFromFile** | supported | Yes | Yes | HeaderFile, PreserveDimensions | `extern double VarName;` with HeaderFile control |
| **GetSet** | supported | Yes | Yes | HeaderFile, PreserveDimensions, GetFunction, SetFunction | `get_VarName()` / `set_VarName(val)` function calls |
| **Struct** | supported | Yes | Yes | StructName | `structInstance.VarName` in custom named struct typedef |
| **BitField** | supported | Yes | Yes | StructName | Same as Struct for non-integer types; bit-field for booleans/integers |
| **Const** | supported | Yes | **No** | HeaderFile, DefinitionFile, Owner, PreserveDimensions | `const double VarName = value;` |
| **Volatile** | supported | Yes | Yes | HeaderFile, DefinitionFile, Owner, PreserveDimensions | `volatile double VarName = value;` |
| **ConstVolatile** | supported | Yes | **No** | HeaderFile, DefinitionFile, Owner, PreserveDimensions | `const volatile double VarName = value;` |

## Signal Storage Class Restrictions

Signals are **written** by the model step function. Storage classes that produce read-only code are not valid for signals:
- **Define** — produces `#define` (compile-time constant, cannot be written)
- **Const** — produces `const` qualifier (cannot be assigned)
- **ConstVolatile** — produces `const volatile` qualifier (cannot be assigned)

These will cause a build error if applied to a signal.

## Identifier Behavior

The Identifier field (stored as `CoderInfo.Alias`) renames the C symbol in generated code. When empty, the MATLAB variable name is used. The Identifier applies consistently regardless of storage class.

**Auto** does not support Identifier because no variable exists in generated code (value is inlined).

## Objects Without CoderInfo

`Simulink.Bus`, `Simulink.AliasType`, and `Simulink.NumericType` do not have CoderInfo. They use `DataScope` instead:
- **Auto** — Simulink determines scope
- **Exported** — Type definition is generated (exported)
- **Imported** — Type definition is external (user provides)

They also have a `HeaderFile` property for specifying where the type declaration lives.

---

## Storage Class Decision Tree

```
Q1: What is this data's role?
├── Parameter (read by model) → Q2
├── Signal (computed by model) → Q2 (restricted: no Define/Const/ConstVolatile)
└── Type definition (Bus/Alias/Numeric) → DataScope only

Q2: Who owns the memory?
├── This model defines and owns it → Q3
├── Another model/code defines it → ImportedExtern / ImportFromFile
└── It should be a compile-time constant → Q4

Q3: How should it appear in generated code?
├── Optimized away (not tunable) → Auto
├── Inside the model's parameter struct → Model default
├── As a standalone global variable → ExportedGlobal / ExportToFile
├── Inside a named struct with other related vars → Struct / BitField
└── Accessed via get/set functions → GetSet

Q4: What kind of constant?
├── A #define (preprocessor) → Define
├── A const variable → Const
├── A volatile const (hardware registers) → ConstVolatile
└── A volatile variable (ISR shared) → Volatile

Q5 (optional): Control file placement?
├── Yes → set HeaderFile / DefinitionFile / Owner
└── No → leave defaults

Q6 (optional): Custom C symbol name?
├── Yes → set Identifier (CoderInfo.Alias)
└── No → uses MATLAB variable name
```

---

## Code Generation Examples

### Auto (GRT/ERT)
```c
// Parameter GainParam = 5, storage class Auto
// No variable exists — value inlined
CodeGenExample_Y.Out1 = 5.0 * CodeGenExample_U.In1;
```

### Model default (GRT/ERT)
```c
// Parameter GainParam = 5, storage class Model default
// In header: struct P_CodeGenExample_T_ { double GainParam; };
CodeGenExample_Y.Out1 = CodeGenExample_P.GainParam * CodeGenExample_U.In1;
```

### Model default — Signal (ERT)
```c
// Signal TestSignal, storage class Model default
// Goes into DWork struct, not P struct
CodeGenExample_DW.TestSignal = 5.0 * CodeGenExample_U.In1;
CodeGenExample_Y.Out1 = CodeGenExample_DW.TestSignal;
```

### ExportedGlobal (GRT/ERT)
```c
// In .c:
double GainParam = 5.0;
// In .h:
extern double GainParam;
// Usage:
CodeGenExample_Y.Out1 = GainParam * CodeGenExample_U.In1;
```

### ImportedExtern (GRT/ERT)
```c
// In private.h:
extern double GainParam;
// No definition generated — must be linked from elsewhere
CodeGenExample_Y.Out1 = GainParam * CodeGenExample_U.In1;
```

### ImportedExternPointer (GRT/ERT)
```c
// In private.h:
extern double *GainParam;
// Usage (dereferenced):
CodeGenExample_Y.Out1 = *GainParam * CodeGenExample_U.In1;
```

### Define (ERT only)
```c
// In head.h:
#define GainParam 5.0
// Usage:
CodeGenExample_Y.Out1 = GainParam * CodeGenExample_U.In1;
```

### ExportToFile (ERT only)
```c
// Same as ExportedGlobal but with HeaderFile/DefinitionFile control
double GainParam = 5.0;
extern double GainParam;
```

### ImportFromFile (ERT only)
```c
// Same as ImportedExtern but with HeaderFile attribute
extern double GainParam;
```

### GetSet (ERT only)
```c
// Read:
CodeGenExample_Y.Out1 = get_GainParam() * CodeGenExample_U.In1;
// Signal write:
set_TestSignal(5.0 * CodeGenExample_U.In1);
```

### Struct (ERT only)
```c
// In .h:
typedef struct myParams_tag { double GainParam; } myParams_type;
extern myParams_type myParams;
// In .c:
myParams_type myParams = { 5.0 };
// Usage:
CodeGenExample_Y.Out1 = myParams.GainParam * CodeGenExample_U.In1;
```

### Const (ERT only)
```c
const double GainParam = 5.0;
```

### Volatile (ERT only)
```c
volatile double GainParam = 5.0;
```

### ConstVolatile (ERT only)
```c
const volatile double GainParam = 5.0;
```

### Identifier Override (any storage class except Auto)
```c
// Parameter GainParam, Identifier = "blastRadius", storage class ExportedGlobal
double blastRadius = 5.0;  // C symbol uses identifier, not MATLAB name
```

---

## Custom Attributes Detail

### HeaderFile / DefinitionFile / Owner / PreserveDimensions
- HeaderFile: Define, ExportToFile, ImportFromFile, Const, Volatile, ConstVolatile, GetSet
- DefinitionFile, Owner: ExportToFile, Const, Volatile, ConstVolatile
- PreserveDimensions: ExportToFile, ImportFromFile, Const, Volatile, ConstVolatile, GetSet

Setting an attribute the chosen class does not have errors with `Unrecognized property`. See the per-class table in `references/matlab_api.md`.

```matlab
p.CoderInfo.CustomAttributes.HeaderFile = 'params.h';
p.CoderInfo.CustomAttributes.DefinitionFile = 'params.c';
p.CoderInfo.CustomAttributes.Owner = 'ModelName';
p.CoderInfo.CustomAttributes.PreserveDimensions = true;
```

### StructName
Used by: Struct, BitField

```matlab
p.CoderInfo.CustomAttributes.StructName = 'myParams';
```

### GetFunction / SetFunction
Used by: GetSet

```matlab
p.CoderInfo.CustomAttributes.GetFunction = 'get_$N';
p.CoderInfo.CustomAttributes.SetFunction = 'set_$N';
```
(`$N` is replaced by the variable name or identifier at code generation time)

----

Copyright 2026 The MathWorks, Inc.

----
