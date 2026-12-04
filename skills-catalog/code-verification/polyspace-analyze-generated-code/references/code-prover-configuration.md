# Configure Code Prover for Generated Code

Model-link analysis configures Code Prover from the model. Change these
settings only when the user asks for it.

## What model-link sets automatically

| Setting | Value from the model |
|---|---|
| `CodeProverVerification.MainGenerator` | `true` (Polyspace generates `main`) |
| `CodeProverVerification.FunctionsCalledBeforeLoop` | `<model>_initialize` |
| `CodeProverVerification.FunctionsCalledInLoop` | `custom=<model>_step` (one per rate for multirate models) |
| `CodeProverVerification.FunctionsCalledAfterLoop` | `<model>_terminate` |
| `CodeProverVerification.VariablesWrittenBeforeLoop` | Tunable parameters |
| `CodeProverVerification.VariablesWrittenInLoop` | Root inputs (`<model>_U`) |
| `InputsStubbing.DataRangeSpecifications` | `generated_drs.xml` in the results folder |

## Ranges for inputs, parameters, and outputs

The generated data range specifications use the design Min/Max of root
Inports, tunable parameters (`Simulink.Parameter` Min/Max), and Outports.
Choose what is used with `pslinkoptions`, then build the options from it:

| Property | Values | Default |
|---|---|---|
| `InputRangeMode` | `'DesignMinMax'` (design ranges), `'FullRange'` (full range of the type) | `'DesignMinMax'` |
| `ParamRangeMode` | `'None'` (constant value from the code), `'DesignMinMax'` (design ranges) | `'None'` |
| `OutputRangeMode` | `'None'`, `'DesignMinMax'` (adds assertions on outputs) | `'None'` |

```matlab
linkOpts = pslinkoptions(modelName);
linkOpts.ParamRangeMode = 'DesignMinMax';  % analyze parameters over their Min/Max
opts = polyspace.ModelLinkOptions(modelName, linkOpts);
opts.ResultsDir = resultsFolder;
proj.Configuration = opts;
```

With the default `ParamRangeMode = 'None'`, Code Prover only analyzes the
current parameter values. Use `'DesignMinMax'` when the user asks to prove the
code for all parameter values.

To use a hand-written specification file instead of the generated one:

```matlab
opts.InputsStubbing.DataRangeSpecifications = char(drsFile);
```

## Concurrency: one entry point per task

Declare each task as an entry point. Keep the generated `main`, and remove the
step functions from the generated loop so each one runs only as a task:

```matlab
opts.Multitasking.EnableMultitasking = true;
opts.Multitasking.EntryPoints = {'myModel_step0', 'myModel_step1'};
opts.CodeProverVerification.FunctionsCalledInLoop = 'none';
```

- Do not set `MainGenerator = false`: without a `main`, the analysis stops
  with "User should provide a main routine".
- With entry points, Polyspace disables `-functions-called-before-loop` and
  `-functions-called-after-loop` (warning in the log), so `<model>_initialize`
  and `<model>_terminate` are not analyzed; the log lists `<model>_initialize`
  as uncalled. Tell the user. In R2026b there is no model-link setting that
  calls `<model>_initialize` before the tasks: `-main-generator-calls` conflicts
  with the loop option that model-link always adds.
- These properties take text values (`'none'`, `''`), not empty cell arrays.
- Other `Multitasking` properties: `CriticalSectionBegin`, `CriticalSectionEnd`,
  `TemporalExclusion`, `CyclicTasks`, `Interrupts`.

----

Copyright 2026 The MathWorks, Inc.

----
