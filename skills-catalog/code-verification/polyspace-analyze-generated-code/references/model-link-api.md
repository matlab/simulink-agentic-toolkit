# Configure Polyspace Model-Link Analysis Options

## `polyspace.ModelLinkOptions`
Customizes a Polyspace analysis of generated code. Assign this to the `Configuration` field of a `polyspace.Project`, before starting the analysis.

Constructor, for the current model only:
```matlab
opts = polyspace.ModelLinkOptions(modelName);
```

For the current model and all its referenced models:
```matlab
lopts = pslinkoptions(modelName);
lopts.ModelRefVerifDepth = 'All';
opts = polyspace.ModelLinkOptions(modelName, lopts);
```

Each property maps to a corresponding Polyspace analysis option. The reference identifies properties that affect only Bug Finder or only Code Prover.

Use the nested option groups to configure the relevant concern:

- `Advanced` supplies extra analysis flags and a post-analysis command.
- `BugFinderAnalysis` selects defect checkers and Bug Finder behavior.
- `ChecksAssumption` configures Code Prover run-time-check assumptions.
- `CodeProverVerification` configures Code Prover verification entry points,
  generated `main`, and loop behavior.
- `CodingRulesCodeMetrics` enables coding-rule checks and code metrics.
- `EnvironmentSettings` configures include paths, preprocessing, source
  encoding, and compiler-error handling.
- `InputsStubbing` defines input ranges, result scope, and stubs.
- `Macros` defines and undefines preprocessor macros.
- `MergedComputingSettings` controls batching and fast analysis.
- `MergedReporting` controls report generation, format, and templates.
- `Multitasking` configures task, interrupt, concurrency, and temporal
  exclusion settings.
- `Precision` configures Code Prover precision, context sensitivity, and
  analysis time limits.
- `Scaling` configures Code Prover inlining and loop limiting.
- `TargetCompiler` describes compiler, language, target, and data-type
  behavior.
- `VerificationAssumption` configures Code Prover assumptions for volatile
  fields, null pointers, and floating-point rounding.
- Other properties set analysis metadata and paths, including `Author`,
  `ImportComments`, `Prog`, `ResultsDir`, `Sources`, and `Version`.

### `pslinkoptions`
Creates a Polyspace options object for a Simulink model, generated code, or
an S-Function. Pass it to `polyspace.ModelLinkOptions` to seed a
`polyspace.Project` configuration; this skill always runs through
`polyspace.Project`.
The available properties are a subset of Polyspace analysis options; use
`polyspace.ModelLinkOptions` for project configuration properties that
`pslinkoptions` does not expose.

Syntax:
```matlab
% TEMPLATE — not executable
opts = pslinkoptions(codegen)
opts = pslinkoptions(model)
opts = pslinkoptions(sfunc)
```

Inputs:

- `codegen` is `'ec'` for Embedded Coder or `'tl'` for TargetLink. The
  returned object contains options specific to that code generator.
- `model` is the name of a Simulink model. The returned object reflects the
  model's configured Polyspace options, or the defaults for its selected code
  generator.
- `sfunc` is a character vector containing the path to an S-Function.

**Important**: `pslinkoptions` inherits checker settings from the model. 
Inspect `ModelLinkOptions.CodingRulesCodeMetrics`, to avoid unintended settings.

Example:
```matlab
% After code generation: read a model's current settings, change one,
% and seed the project configuration.
lopts = pslinkoptions('myModel');
lopts.ModelRefVerifDepth = 'All';
opts = polyspace.ModelLinkOptions('myModel', lopts);
```

#### `ModelRefMinMaxVerif` (Embedded Coder only)
Controls the Min/Max interface check for referenced-model step functions. The
ranges come from the **Minimum** and **Maximum** signal attributes of the
referenced model's Inport and Outport blocks.

- `'CheckAndConstrain'` (default) checks the ranges and discards out-of-range
  values in subsequent analysis.
- `'Check'` checks the ranges but retains out-of-range values for subsequent
  analysis.
- `'None'` disables the check.

### `CodingRulesCodeMetrics`
```matlab
% MISRA C:2012
opts.CodingRulesCodeMetrics.EnableMisraC3 = true;
opts.CodingRulesCodeMetrics.MisraC3Subset = "all";

% CERT C and CWE security checks (Bug Finder only)
opts.CodingRulesCodeMetrics.EnableCertC = true;
opts.CodingRulesCodeMetrics.CertC = "all";
opts.CodingRulesCodeMetrics.EnableCwe = true;
opts.CodingRulesCodeMetrics.Cwe = "cwe-658-659";

% Code metrics and project-specific type/pragma handling
opts.CodingRulesCodeMetrics.CodeMetrics = true;
opts.CodingRulesCodeMetrics.BooleanTypes = {'boolean1_t', 'boolean2_t'};
opts.CodingRulesCodeMetrics.AllowedPragmas = {'pragma_01', 'pragma_02'};
```

----

Copyright 2026 The MathWorks, Inc.

----
