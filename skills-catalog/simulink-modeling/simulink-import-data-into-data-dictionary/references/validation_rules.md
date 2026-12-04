# Validation Rules

Apply **every** rule below to every entry before presenting the Phase 3 import table. Flag each violation individually, per entry, with a specific message. An entry with a blocking error is never written; the valid entries are imported and each skipped entry is listed with its error. Rule 20 is a warning only.

## Design Data rules

1. **Name** must be non-empty
2. **Value** must be present for Parameters, LookupTables, and Breakpoints
3. **Value parseability** — must be parseable as numeric
4. **Storage class** must be valid (see `references/storage_classes.md`)
5. **Signal restrictions** — Signals cannot use Define, Const, or ConstVolatile
6. **GRT warning** — custom storage classes require ERT-based system target file
7. **Storage class coherence** — identifier with Auto is invalid
8. **Custom type existence** — every DataType that is not a built-in type must be defined somewhere: in the target dictionary (Design Data or Architecture Data), earlier in the same import batch, or as a class on the MATLAB path (e.g. an enum class). MATLAB accepts an undefined name such as `DataType = 'Speed_T'` without error, and it only fails when a model compiles, so this check is the only place it is caught.
9. **LookupTable dimensions** — breakpoint lengths must match table dimensions
10. **Enum enumerator uniqueness** — names and values must be unique. A duplicate name errors in MATLAB, but a duplicate value is accepted silently and the later enumeral becomes an alias of the earlier one (e.g. `REVERSE = 1` after `DRIVE = 1` resolves to `DRIVE`), so check values explicitly.
11. **Enum defaultValue validity** — must match a defined enumerator name
12. **Enum storageType range** — values must fit the specified type

## Architecture Data rules (additional)

13. **Scalar constant check** — must be scalar numeric, not logical
14. **No Parameters/Signals/LUT/BP in Arch Data**
15. **No StorageClass on Arch Data entries** — Architecture Data types and constants have no StorageClass property (setting one errors). When the source gives one, flag it and propose the equivalent: on a type, `ExportedGlobal` → DataScope `'Exported'` and `ImportedExtern` → DataScope `'Imported'`, keeping any header file as HeaderFile; on a constant, `Define` → MappedTo `'Define'` (plus HeaderFile). Any other storage class on a constant (e.g. `ExportedGlobal`, `Const`) has no MappedTo equivalent, because MappedTo is only `'Auto'`, `'Define'`, or `'CompilerFlag'`. Say so and ask: keep it as a constant with one of those, or move it to Design Data as a `Simulink.Parameter` with that storage class.

## Variant class rules (additional)

16. **VariantExpression Condition** — must be a non-empty string
17. **VariantControl ActivationTime** — must be one of: `'update diagram'`, `'update diagram analyze all choices'`, `'code compile'`, `'startup'`, `'runtime'`
18. **VariantControl Numeric value scalar** — when ValueType = 'Numeric', value must be scalar
19. **VariantBank VariantConditions non-empty** — must contain at least one condition
20. **VariantBank CoderInfo reference (WARNING only)** — if AllChoicesCoderInfo or ActiveChoiceCoderInfo references a name not found in the dictionary or import batch, emit a **warning** (NOT a blocking error): "Referenced VariantBankCoderInfo 'X' not found — import will proceed but the reference may be unresolved." Do NOT block the import for this.
21. **VariantBankCoderInfo Qualifier** — if provided, must be one of: `'None'`, `'Const'`, `'Volatile'`, `'ConstVolatile'`
22. **VariantConfigurations non-empty** — must have at least one configuration entry
23. **No StorageClass on variant classes** — VariantExpression, VariantControl, VariantBank, VariantBankCoderInfo, and VariantConfigurations do NOT have CoderInfo or StorageClass. Exception: embedded Simulink.Parameter inside a VariantControl with ValueType='Simulink.Parameter'.

## Verify Advice in MATLAB

Before recommending code-generation settings, construct the object with them through `evaluate_matlab_code` and report the outcome:

- **Design Data and variant objects:** in memory only, with the release-appropriate class, e.g. `p = Simulink.Parameter(1); p.CoderInfo.StorageClass = 'Custom'; p.CoderInfo.CustomStorageClass = 'Const';`. An error means an invalid name, attribute, or value — say so and recommend a valid one.
- **Architecture Data:** in a scratch dictionary created under `tempname`, never in the user's dictionaries — follow `references/archdata_api.md` → *Scratch-Dictionary Check*.
- Construction validates names, attributes, and values, **not** the signal restrictions (a `Simulink.Signal` accepts `Define` and fails only at code generation) — still apply the Phase 3 rules. Never save during a check.

----

Copyright 2026 The MathWorks, Inc.

----
