# Constraints — Parameter, Cross-Parameter, Port, Cross-Port, Cross-Port-Parameter, Common, and Shared

Load when validating mask parameter values or port signals.

## Why Use Constraints?

Constraints validate parameter values and port signals in one consistent way, with consistent error messages and no duplicate validation code. **Do not write validation code in mask initialization — use constraints.**

## Choosing a Constraint Type

| Constraint | Validates | Executes when |
|---|---|---|
| Parameter | One parameter's value (type, size, sign, range, custom rule) | Dialog focus change / Apply, a value set on the mask parameter, update diagram / sim / codegen |
| Cross-parameter | A MATLAB expression over several parameters | Apply, a value set on a mask parameter, update diagram / sim / codegen |
| Port | One port's signal (data type, dimension, complexity, fixed point) | Update diagram / sim / codegen |
| Cross-port | Signal attributes match across ports | Update diagram / sim / codegen |
| Cross-port-parameter | Signal attributes of ports match parameter values | Update diagram / sim / codegen |
| Common | Predefined parameter constraints shipped with Simulink | Same as parameter constraint |
| Shared (XML) | Parameter or port constraints reused across masks | Same as the constraint kind it holds |

Every section below follows the same layout: **Create** → **Rules / values** → **Example** → **Notes**.

---

## Parameter Constraints

### Which Parameters Support Constraints

Constraints can be associated only with:
- `edit` parameters
- `combobox` parameters. With `Evaluate` on, the value is checked like an edit parameter (numeric rules apply). With `Evaluate` off (the default for a combobox), the value is text and numeric rules reject it; use `'DataTypes', {'string'}` or `'DataTypes', {}` with a `CustomConstraint`
- promoted parameters whose underlying block parameter is edit-like (string, numeric expression, data type, scaling) or a combobox

Associating any other type (`popup`, `checkbox`, `radiobutton`, …) errors at association time:
`Constraints can be set to 'Edit' or 'ComboBox' parameters only.` (`Simulink:Masking:ConstraintsNotSupportedType`). Popup and radio button values are already limited by `TypeOptions`, so they need no constraint.

**Custom table parameters:** constraints do not apply. Restrict values by specifying the column types within the custom table instead (`custom-table.md`).

### Create

```matlab
mask.addParameterConstraint('Name', 'positiveReal', ...
    'Parameters', {'gain'}, ...
    'Rules', {'DataTypes', {'double', 'single'}, ...
              'Sign', {'positive'}, ...
              'Finiteness', {'finite'}, ...
              'Complexity', {'real'}});
```

**Important:** All rule values must be **cell arrays**, even for single values (e.g., `{'positive'}` not `'positive'`). Duplicate values in one rule are rejected.

### Rules / Values

| Rule | Allowed values (always cell arrays; combine several in one cell) |
|---|---|
| `DataTypes` | `'numeric'` (any numeric type), `'double'`, `'single'`, `'half'`, `'int8'`, `'uint8'`, `'int16'`, `'uint16'`, `'int32'`, `'uint32'`, `'int64'`, `'uint64'`, `'boolean'`, `'string'`, `'enum(ClassName)'` |
| `Dimension` | `'scalar'`, `'row vector'`, `'column vector'`, `'2-D matrix'`, `'n-D matrix'` (n ≥ 3) |
| `Complexity` | `'real'`, `'complex'` |
| `Sign` | `'positive'`, `'negative'`, `'zero'`, or a combination such as `{'positive','zero'}` (`nonnegative`/`nonpositive` are not valid) |
| `Finiteness` | `'finite'`, `'inf'`, `'-inf'`, `'nan'`, or a combination. Allow Inf but not NaN: `{'finite','inf'}` (`nonnan`/`noninf` are not valid) |
| `Fraction` | `'integer'`, `'decimal'` |
| `Minimum` | Minimum value |
| `Maximum` | Maximum value |
| `CustomConstraint` | Custom MATLAB expression or function (see below) |
| `CustomErrorMessage` | Error message (string or message catalog ID). Only with `CustomConstraint`; on its own it errors |

Notes on the values:
- **`boolean`** accepts logical values (`true`, `false`); `1` is rejected as double.
- **`string`** accepts string values (`"abc"`) on evaluated parameters, and also works on text parameters (`Evaluate = 'off'`).
- **Enum:** give the enumeration class name: `{'enum(MyColor)'}`. Values must be instances of that class (`MyColor.Red`); others fail with `Value of the parameter is not an instance of the class 'MyColor'`.
- **`n-D matrix`** means 3 or more dimensions; a 2-D value fails with `Supported dimensions for the parameter only include n-D matrix (n>=3)`.
- **`decimal`** rejects whole numbers (`2` fails: `The parameter supports only decimal values`).

### Custom Constraint Rule — The `value` Tag

```matlab
mask.addParameterConstraint('Name', 'evenCheck', ...
    'Parameters', {'nChannels'}, ...
    'Rules', {'CustomConstraint', 'mod(value,2)==0', ...
              'CustomErrorMessage', 'Number of channels must be even'});
```

In a `CustomConstraint` expression, write `value` for the parameter the constraint is associated with. When the constraint runs, `value` is replaced with that parameter's evaluated value: with the rule `'value > 10'`, the entry `kBase` (a workspace variable equal to `5`) is rejected and `2*kBase+1` is accepted. For a text parameter (`Evaluate = 'off'`), `value` is the text as entered (`'ischar(value) && numel(value) <= 3'`).

**Don'ts for custom rules:**
- Don't validate multiple parameters — use a cross-parameter constraint
- Don't read the parameter with `get_param` in the expression — write `value`

### Example — failure message

```matlab
mask.addParameter('Name', 'flag', 'Value', 'true');
mask.addParameterConstraint('Name', 'isBool', 'Parameters', {'flag'}, ...
    'Rules', {'DataTypes', {'boolean'}});
set_param(blk, 'flag', '1');
% Invalid setting in block 'm/S' for parameter 'flag'.
% Supported data types for the parameter include boolean. However, the parameter data type is double.
```

---

## Cross-Parameter Constraints

### Create

```matlab
mask.addCrossParameterConstraint('Name', 'minLessMax', ...
    'MATLABexpression', 'minVal < maxVal', ...
    'ErrorMessage', 'Minimum must be less than maximum');
```

### Rules / Values

| Property | Value |
|---|---|
| `Name` | Valid MATLAB name |
| `MATLABexpression` | Expression over parameter names; each name is replaced by its evaluated value |
| `ErrorMessage` | Message shown when the expression is false |

### Notes

When the rule fails, setting the value on the mask parameter throws a generic "Invalid setting" error; the custom message is in the error's cause (`e.cause{1}.message`).

---

## Port Identifiers (Required for Port, Cross-Port, and Cross-Port-Parameter Constraints)

Port, cross-port, and cross-port-parameter constraints refer to ports by **port identifier name**, so create the identifiers first. Each identifier is a `Simulink.Mask.PortIdentifier` (`Name`, `Type`, `IdentifierType`, `Identifier`).

```matlab
mask.addPortIdentifier('Name', 'in1',  'Type', 'Input',  'IdentifierType', 'index', 'Identifier', '1');
mask.addPortIdentifier('Name', 'out1', 'Type', 'Output', 'IdentifierType', 'name',  'Identifier', 'Out1');
```

| Property | Values |
|---|---|
| `Type` | `'Input'`, `'Output'` |
| `IdentifierType` | `'index'`, `'name'` (lowercase) |
| `Identifier` | For `index`: `'2'`, a range `'2:4'`, an open range `'3:end'`, or a list `'2,4,5'`. For `name`: the port block name |

---

## Port Constraints

### Create

Two equivalent forms. **Name-value form:** `Rule` is a **cell array** of rule name-value pairs. Passing a `struct` stores an empty rule, so the constraint never fires.

```matlab
mask.addPortConstraint('Name', 'dblIn', ...
    'Rule', {'DataType', {'double'}}, ...              % cell array, not struct
    'ParameterConditions', {'Name', 'mode', 'Values', {'strict'}}, ...  % optional
    'DiagnosticLevel', 'error', ...                    % 'error' (default) | 'warning'
    'DiagnosticMessage', 'Input 1 must be double');
mask.addPortConstraintAssociation('dblIn', {'in1'}); % port identifier names
```

**Object form:** needed for `FixedPointConstraint`, which cannot be set as a name-value pair.

```matlab
pc = Simulink.Mask.PortConstraint;
pc.Name = 'fxIn';
pc.DiagnosticLevel = 'warning';
pc.DiagnosticMessage = 'Input 1 must be fixed point with 8 to 16 bits';
rule = pc.Rule;                                     % Simulink.Mask.PortConstraintRule
rule.DataType = {'fixedpoint'};
fpc = rule.FixedPointConstraint;                    % Simulink.Mask.FixedPointConstraint
fpc.WordLength = '8:16';
rule.FixedPointConstraint = fpc;
pc.Rule = rule;
pc.addParameterCondition('Name', 'mode', 'Values', {'strict'});   % optional
mask.addPortConstraint(pc);
mask.addPortConstraintAssociation('fxIn', {'in1'});
```

### Rules / Values

**The spellings differ from parameter-constraint rules** (`2dmatrix`, not `2-D matrix`).

| Rule | Allowed values (cell arrays) |
|---|---|
| `DataType` | `'numeric'`, `'double'`, `'single'`, `'half'`, `'int8'`, `'uint8'`, `'int16'`, `'uint16'`, `'int32'`, `'uint32'`, `'int64'`, `'uint64'`, `'boolean'`, `'enum'`, `'string'`, `'bus'`, `'fixedpoint'` |
| `Dimension` | `'scalar'`, `'vector'`, `'rowvector'`, `'colvector'`, `'2dmatrix'`, `'2dsquarematrix'`, `'ndmatrix'` (`2dmatrix` and `2dsquarematrix` cannot be combined) |
| `Complexity` | `'real'`, `'complex'` |
| `FixedPointConstraint` | Only when `DataType` includes `'fixedpoint'` (otherwise reset). Properties: `Signedness` (`'none'`, `'signed'`, `'unsigned'`), `Scaling` (`'none'`, `'binary'`, `'nonbinary'`), `Bias` (`'none'`, `'zero'`, `'nonzero'`), `WordLength` (char: `'16'`, `'8:16'`, `'[8 16]'`) |

An empty rule (e.g. no `Dimension`) allows any value for that attribute.

| Other property | Value |
|---|---|
| `DiagnosticLevel` | `'error'` (default) — update fails; `'warning'` — update finishes |
| `DiagnosticMessage` | Custom text. Shown as a **nested cause** under the default message, not in place of it |
| `ParameterConditions` | Optional. The constraint runs only when the named parameters have the listed values. Name-value: `{'Name','p1','Values',{...}}`; object: `pc.addParameterCondition('Name','p1','Values',{...})`. See [Parameter Conditions](#parameter-conditions) |

### Example — failure message

With `dblIn` on `in1`, an `int8` input and `mode = 'strict'`, update diagram fails (with `mode = 'loose'` the constraint is skipped and the update succeeds):
```
Data at 'Input Port 1' of block 'm/S' is invalid.
  Caused by: Expected data types for the port must be double. However, the port data type is int8.
      'Input 1 must be double'.
```
With the `fxIn` warning constraint, a 32-bit fixed-point or double input gives the warning and the update finishes; a 12-bit fixed-point input passes.

---

## Cross-Port Constraints

### Create

```matlab
mask.addCrossPortConstraint('Name', 'sameDT', ...
    'Rule', 'SameDataType', ...
    'ParameterConditions', {'Name', 'mode', 'Values', {'strict'}}, ...  % optional
    'Associations', {'in1', 'in2'}, ...                                 % port identifier names
    'DiagnosticLevel', 'error', ...
    'DiagnosticMessage', 'in1 and in2 must have the same data type');
```

### Rules / Values

| Property | Value |
|---|---|
| `Rule` | `'SameDataType'`, `'SameDimension'`, `'SameComplexity'` (default `'None'`) |
| `Associations` | Cell array of **port identifier names** |
| `ParameterConditions` | Optional; see [Parameter Conditions](#parameter-conditions) |
| `DiagnosticLevel` / `DiagnosticMessage` | Same as port constraints |

### Example — behavior

With `mode` a popup (`strict`/`loose`), `in1` double and `in2` int8:
- `mode = 'strict'` → update fails, listing both port types and `'in1 and in2 must have the same data type'`
- `mode = 'loose'` → constraint skipped, update succeeds

---

## Cross-Port-Parameter Constraints

Validate that port signal attributes match the attributes of a parameter's value.

### Create

```matlab
mask.addParameter('Name', 'k', 'Value', 'int8(2)');
mask.addCrossPortParameterConstraint('Name', 'kMatchesIn1', ...
    'Rule', 'SameDataType', ...
    'Associations', {'Parameters', {'k'}, 'PortIdentifiers', {'in1'}}, ...
    'ParameterConditions', {'Name', 'mode', 'Values', {'strict'}}, ...   % optional
    'DiagnosticLevel', 'error', ...
    'DiagnosticMessage', 'k must have the same data type as input 1');
```

**`Associations` is different from cross-port:** here it is a name-value cell, `{'Parameters', {...}, 'PortIdentifiers', {...}}`, and both values must be cell arrays. Object form: `Simulink.Mask.CrossPortParameterAssociation` with `Parameters` and `PortIdentifiers`.

```matlab
c = Simulink.Mask.CrossPortParameterConstraint;
c.Name = 'kMatchesIn1';
c.Rule = 'SameDataType';
a = Simulink.Mask.CrossPortParameterAssociation;
a.Parameters = {'k'};
a.PortIdentifiers = {'in1'};
c.Associations = a;
mask.addCrossPortParameterConstraint(c);
```

### Rules / Values

| Property | Value |
|---|---|
| `Rule` | `'SameDataType'`, `'SameDimension'`, `'SameComplexity'` (default `'None'`) |
| `Associations` | `{'Parameters', {paramNames}, 'PortIdentifiers', {portIdNames}}` or a `CrossPortParameterAssociation` object |
| `ParameterConditions` | Optional; see [Parameter Conditions](#parameter-conditions) |
| `DiagnosticLevel` / `DiagnosticMessage` | Same as port constraints |

### Example — behavior

`in1` double, `k = int8(2)` → update fails: "Data at Input Port 1 … is 'double'. Data at parameter 'k' … is 'int8'. 'k must have the same data type as input 1'." Set `k = 2` → update succeeds.

---

## Parameter Conditions

Port, cross-port, and cross-port-parameter constraints can be limited to certain parameter values.

| Form | Syntax |
|---|---|
| Name-value at creation, one condition | `'ParameterConditions', {'Name', 'p1', 'Values', {'1', '2'}}` |
| Name-value at creation, several | `'ParameterConditions', {{'Name','p1','Values',{'1'}}, {'Name','p2','Values',{'a'}}}` |
| After creation | `constraintObj.addParameterCondition('Name', 'p1', 'Values', {'1', '2'})` |

- In the name-value form, pass the cell, **not** a `Simulink.Mask.ParameterCondition` object (that errors with `Invalid inputs specified for method ...`).
- For popups, `Values` are the option strings (e.g. `{'strict'}`).
- Adding a second condition with the same `Name` errors (`ParameterConditionWithSameNameNotAllowed`).

---

## Common Constraints (Predefined by Simulink)

**If the required rules exactly match a common constraint below, associate the common constraint instead of creating a custom one.** A custom constraint with the same rules repeats an existing definition and adds to the model's memory footprint. Only exact matches count: a custom constraint that differs in one rule (for example, accepts `Inf` where the common constraint requires finite values) is correct.

```matlab
param = mask.getParameter('myParam');
param.ConstraintName = 'CommonConstraints:NumericScalar';
```

An unknown `CommonConstraints:` name is accepted when assigned, but the next value set on that parameter errors (`SharedConstraintDoesNotExistInFile`) — confirm a new association right away by setting the parameter's value.

| Name | DataTypes | Dimension | Complexity | Sign | Finiteness | Fraction |
|------|-----------|-----------|------------|------|------------|----------|
| `CommonConstraints:Numeric` | numeric | — | — | — | — | — |
| `CommonConstraints:NumericScalar` | numeric | scalar | real | — | finite | — |
| `CommonConstraints:NumericScalarPositive` | numeric | scalar | real | positive | finite | — |
| `CommonConstraints:NumericScalarPositiveInteger` | numeric | scalar | real | positive | finite | integer |
| `CommonConstraints:NumericScalarPositiveZero` | numeric | scalar | real | positive, zero | finite | — |

---

## Shared Constraints in an XML File (Reusable Across Masks)

A shared constraint file holds **parameter constraints and/or port constraints**. Create it with `Simulink.Mask.SharedConstraintFile` (R2023a+); `addConstraint` accepts either a `Simulink.Mask.Constraints` (parameter) or a `Simulink.Mask.PortConstraint` (port) object. They are listed in `scf.Constraints` and `scf.PortConstraints`.

Shared constraints are associated by name: `'<file>:<constraint>'`.

### Shared parameter constraint

```matlab
scf = Simulink.Mask.SharedConstraintFile('FileName', 'ipConstraints');   % ipConstraints.xml
c = Simulink.Mask.Constraints;
c.Name = 'validIP';
c.addParameterConstraintRule('DataTypes', {}, ...                        % {} for text values (see notes)
    'CustomConstraint', 'isValidIPv4(value)', ...
    'CustomErrorMessage', 'Enter a valid IPv4 address');
scf.addConstraint(c);
scf.saveConstraints();

p = mask.addParameter('Name', 'ip', 'Type', 'edit', 'Evaluate', 'off', 'Value', '10.0.0.1');
p.ConstraintName = 'ipConstraints:validIP';                               % associate by name
```

### Shared port constraint

```matlab
scf = Simulink.Mask.SharedConstraintFile('FileName', 'portCons');        % portCons.xml
pc = Simulink.Mask.PortConstraint;
pc.Name = 'dblIn';
pc.DiagnosticMessage = 'Input must be double';
r = pc.Rule;  r.DataType = {'double'};  pc.Rule = r;
scf.addConstraint(pc);
scf.saveConstraints();

mask.addPortIdentifier('Name', 'in2', 'Type', 'Input', 'IdentifierType', 'index', 'Identifier', '2');
mask.addPortConstraintAssociation('portCons:dblIn', {'in2'});            % '<file>:<constraint>'
```

### Notes

- A `Simulink.Mask.Constraints` rule defaults to `DataTypes = {'numeric'}`. For a text parameter (`Evaluate = 'off'`), pass `'DataTypes', {}`; otherwise every value is rejected ("the parameter data type is string").
- The XML file and any function a `CustomConstraint` calls (`isValidIPv4` here) must be on the MATLAB path wherever the model is used.
- To add to an existing file, create the object with the same `FileName`: it loads the constraints already in the file, and `saveConstraints` keeps them. `scf.removeConstraint(name)` removes one; call `saveConstraints` again afterwards.
- Shared constraints from older releases are in a MAT file: convert them with `Simulink.Mask.Constraints.convertMatToXML(matFileName, xmlFileName)`.

---

## Get/Remove Constraints

All constraint types follow the same pattern: `mask.get<Type>('name')`, `mask.remove<Type>('name')`, `mask.removeAll<Type>s()`.

| Type prefix | Example |
|-------------|---------|
| `ParameterConstraint` | `mask.getParameterConstraint('name')` |
| `CrossParameterConstraint` | `mask.removeCrossParameterConstraint('name')` |
| `PortConstraint` | `mask.removeAllPortConstraints()` |
| `CrossPortConstraint` | `mask.getCrossPortConstraint('name')` |
| `CrossPortParameterConstraint` | `mask.removeCrossPortParameterConstraint('name')` |
| `PortIdentifier` | `mask.getPortIdentifier('name')` |

```matlab
% Port constraint associations (local name or '<file>:<constraint>')
mask.addPortConstraintAssociation('constraintName', {'portIdentifierName'});
mask.getAllPortConstraintAssociations();
mask.removePortConstraintAssociation('constraintName');
mask.getAssociatedParametersOfConstraint('constraintName');
```

---

## Data Type Parameter vs Parameter Constraint (DataTypes rule) — When to Use What

| | Data type parameter (`unidt`, see `parameters.md`) | Parameter Constraint (DataTypes rule) |
|---|---|---|
| **Purpose** | Specify/convert datatype for a child block | Validate that user-entered value is a certain type |
| **When executes** | The type is resolved at update diagram; at edit time setting a value on the mask parameter only checks that the value is one the selector offers | Edit time (focus lost, Apply, a value set on the mask parameter) |
| **Effect** | Converts child block output to selected type | Throws error if value doesn't match — no conversion |
| **Use case** | "Control output datatype of a child block from mask dialog" | "Ensure user enters a double, not a string" |

- Need to **control what datatype a block uses at compile time**? → Use a data type parameter
- Need to **validate that a parameter value conforms to a type at edit time**? → Use parameter constraint with DataTypes rule

----

Copyright 2026 The MathWorks, Inc.

----
