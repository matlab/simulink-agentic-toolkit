# Script reference — full parameter detail

Invoke every script through `evaluate_matlab_code` with `project_path`
set to `SKILL_DIR/scripts`. Never read the script source at runtime; SKILL.md plus
this page are the invocation contract.

## `generateInputs`

`result = generateInputs(spec, outFile, StopTime=t, SampleTime=dt)`

`spec` is a struct array, one element per inport:

| Field | Required | Meaning |
|---|---|---|
| `Inport` | yes | Inport index or block name |
| `Name` | yes | Signal name written into the dataset |
| `Kind` | yes | Waveform kind (`const`, `step`, `ramp`, `sine`, `chirp`, `square`, `sawtooth`, `pulse`, `noise`, `piecewise`, `callTimes`) |
| `Args` | per kind | Kind-specific parameters |
| `DataType` | no | Cast applied to the generated samples. Ignored in scaffold mode, where the type comes from the model |
| `Fields` | no | Bus inports in scaffold mode only. One sub-spec (`Name`, `Kind`, `Args`) per bus field |

Returns a struct with `file`, a per-signal `signals` array (`kind`, `min`, `max`,
`samples`), and a `message`. In scaffold mode it also carries `model`.

### Scaffold mode: `Model=`

`result = generateInputs(spec, outFile, Model="sut")`

Builds the dataset from the **compiled model's real interface** rather than from the
spec. It calls `createInputDataset(model)` once to get one element per inport carrying
the actual data type (fixed-point included), signal width, units, bus shape and
function-call detection, then replaces each element's placeholder samples in place and
keeps that metadata.

Reach for it whenever interface fidelity is the thing that will bite: bus inports,
function-call inports, fixed-point ports, vector ports. Without `Model=` the dataset is
built purely from the spec, the type is whatever `DataType` says, and buses and
function-call ports are not discoverable at all.

Each spec entry's `Inport` is matched to a root inport by index or by block name. An
`Inport` that matches no root inport, or two entries for one port, is an error. A port
with no spec entry keeps its placeholder, and `result.message` names every such port,
so check it before attaching.

Three behaviours worth knowing before you use it:

- **Unmatched ports are left alone.** A port with no matching spec entry keeps its
  scaffold placeholder and is reported as `scaffold-default` in the summary. Driving two
  of six inports is a legitimate call, not a half-failure.
- **It needs a model that compiles.** `createInputDataset` is what fails otherwise, and
  the error says so and tells you to omit `Model=` and build from the spec instead.
- **Check the summary, not just the exit.** Ports that could not be driven are named
  there rather than raised as errors.

#### Bus inports

In scaffold mode a bus inport arrives as a struct with one timeseries per field. Supply
`Fields` to drive them individually:

```matlab
spec(1).Inport = 1;
spec(1).Name   = "SensorBus";
spec(1).Kind   = "const";          % fallback for any field not named in Fields
spec(1).Args   = struct(Value=0);
spec(1).Fields = [ struct(Name="speed",  Kind="ramp",  Args=struct(From=0, To=30, StartTime=0, StopTime=10)), ...
                   struct(Name="braking", Kind="pulse", Args=struct(Lo=0, Hi=1, AtTime=4, Width=1)) ];
```

Omit `Fields` and the port's own `Kind`/`Args` is applied to every field of the bus.

Two shapes are deliberately **not** driven, and both are reported rather than silently
skipped:

- An **array of buses** keeps its scaffold default and is flagged
  `bus-array-unsupported[N]-left-at-scaffold-default`. The 1-D waveform synthesizer has
  no meaning across actors. Use a Test Sequence or a hand-authored dataset for that port.
- A **multi-dimensional bus field** (a 3-vector position or a matrix, which the scaffold
  shapes `[dim x 1 x nTime]`) stays at its scaffold default. Scalar and vector-over-time
  fields are driven normally.

#### Function-call inports

A function-call inport needs call *times*, not a waveform. Use `Kind="callTimes"`, which
is valid only in scaffold mode:

```matlab
spec(2).Inport = 3;
spec(2).Name   = "trigger";
spec(2).Kind   = "callTimes";
spec(2).Args   = struct(Times=[1 2.5 4 7]);   % or Period=0.5 with an optional Stop
```

### The `piecewise` kind

Bespoke multi-phase cycles are a **kind of `generateInputs`**, not a separate script.
Set `Kind="piecewise"` with:

- `Args.Start` — the opening value
- `Args.Segments` — struct array, each with `Duration`, `To`, and `Shape`: `"ramp"`
  (linear to `To`) or `"hold"` (jump to `To` and stay; `"step"` means the same). Any other
  `Shape` errors with `generateInputs:UnknownShape`

The time grid auto-extends to cover the whole cycle, and a `piecewise` inport can be
mixed with waveform kinds in the same `spec` (one inport `sine`, another
`piecewise`). Pass `WriteCsv=true` to also emit a reviewable CSV.

## `csvToDataset`

`result = csvToDataset(csvFile, outFile, TimeColumn=, Columns=)`

Converts a CSV (column 1 = time, remaining columns = named signals) into the same
`inpDS` `.mat` that `generateInputs` writes. Needed because `addInput` accepts MAT
and Excel but **not** CSV.

| Argument | Default | Meaning |
|---|---|---|
| `csvFile` | required | CSV with a header row: a time column plus one column per signal |
| `outFile` | required | `.mat` to write; holds one `inpDS` `Simulink.SimulationData.Dataset` |
| `TimeColumn` | first column | Name of the time column |
| `Columns` | every non-time column | Names of the signal columns to convert, as a string array |

Time must increase strictly; a non-monotonic column errors
(`csvToDataset:NonMonotonicTime`). A missing file, a missing time column or an
unknown name in `Columns` also error, each with its own identifier.

Returns `file`, `source`, `time_column`, `time_monotonic` (true; the call errors
otherwise), a per-signal `signals` array (`name`, `min`, `max`, `samples`) and a
`message` that states the time check and the next step.

```matlab
r = csvToDataset("drive_cycle.csv", "drive_cycle.mat", Columns=["speed","torque"]);
attachInputsToTestCase(tc, r.file);
```

## `buildTestSequence`

`result = buildTestSequence(blockPath, seqSpec, CreateModel=, ExistingBlock=)`

Builds a Test Sequence block from a declarative spec using the
`sltest.testsequence.*` API. `ExistingBlock=true` authors into a block that already
exists (for example one created inside a harness by `simulink-test-model`)
instead of creating a new one: it reuses the existing symbols, discovers the
pre-existing entry step, and returns it as `result.entryStep`. Mutually exclusive
with `CreateModel`.

Returns `block`, `symbols`, `steps`, `transitions`, a `message`, plus `entryStep`
when `ExistingBlock=true` and `scenarios`/`activeScenario` in scenario mode.

### `seqSpec.Symbols`

Struct array with `Name`, `Kind` (`Data` | `Message` | `Function Call` | `Trigger`)
and `Scope` (`Input` | `Output` | `Local` | `Constant` | `Parameter` |
`Data Store Memory`). Optional `DataType`, `InitialValue`, `Description` and `Size`
are applied through `editSymbol` when present.

### `seqSpec.Steps`

Struct array with `Name` and `Action`, where `Action` is MATLAB action language and
may use `et`, `sin`, `square` and the rest.

**Sub-steps (hierarchy).** Nest a step either with a dotted `Name`
(`"Warmup.phase1"`) **or** with an optional `Parent` field. Use one, never both:
supplying both double-prepends the parent. A parent step must appear before its
children.

**When-decomposition.** A `when` branch is a parent-plus-children shape, not a lone
step:

- the **parent** step gets `IsWhenStep=true` and **no** `WhenCondition` (it is the container)
- each **child** gets `IsWhenStep=true` and its own `WhenCondition`
- the **last child is the else/default branch and must carry no `WhenCondition`**

A standalone step with a `WhenCondition` and no when-parent errors with
`Stateflow:reactive:NonWhenChildInvalidWhenConditionRTT`.

### `seqSpec.Transitions`

Struct array with `From`, `Condition`, `To`. `From` and `To` use the same dotted
step path as the steps themselves.

### `seqSpec.Scenarios`

Optional struct array that authors the block in **scenario mode**: one block holding
several named scenarios (`Nominal`, `Fault`, and so on) where only the active one
runs. Each element takes `Name`, its own `Steps` (same shape as above), optional
`Transitions`, and optional `Active` (logical, which scenario is left active;
defaults to the first).

When `Scenarios` is present, top-level `Steps` and `Transitions` are ignored, and
step and transition paths are auto-qualified with the scenario name. **Author them
scenario-relative** (`"Drive.Accel"`, not `"Nominal.Drive.Accel"`). Symbols stay
shared at block level.

Optional `seqSpec.ScenarioControlSource` (`"Block"` default, or `"Workspace"`) sets
who picks the active scenario at run time. Once it is `"Workspace"`,
`activate`/`getActiveScenario` are rejected, because the workspace owns selection.

## `attachInputsToTestCase`

`result = attachInputsToTestCase(tc, inputFile, MapMode=, CustomFunction=, Replace=, Save=)`

| Argument | Meaning |
|---|---|
| `tc` | An `sltest.testmanager.TestCase` object |
| `MapMode` | `"BlockName"` (0, default), `"BlockPath"` (1), `"SignalName"` (2), `"PortOrder"` (3), `"Custom"` (4) |
| `CustomFunction` | `"+pkg/fcn"`, required when `MapMode="Custom"` |
| `Replace` | Remove existing inputs, and the iterations `addInput` created for them, before attaching |
| `Save` | Save the test file after mapping (default `true`). Leave it on: `test_edit` and `test_run` reload the file from disk, which drops an unsaved mapping |

Returns `mapped` (logical), `mappingStatus`, `inputCount`, `mapMode` and `modeInt`,
`saved` and `testFile`, a `message`, and a `warning` if any signal stayed unmapped.
`mapped` is `true` only when Simulink Test's own `MappingStatus` says "Successfully
mapped", whatever `map()` returned. Two cases come back `false`:

- **Failed to map:** usually a type mismatch, such as a double signal feeding a boolean
  inport. Regenerate with `generateInputs(..., Model="sut")` so the types come from the
  model.
- **Mapped with warnings:** at least one root inport has no signal in the file and keeps
  its default. Add a signal for every root inport (`Model="sut"` scaffolds them all) and
  attach again with `Replace=true`.

Excel input files attach and map on every platform (verified on macOS, R2025b): a
sheet from `tc.createInputDataFile("in.xlsx")`, or one with a time column and one
column per signal named after its inport. A boolean or other non-double inport needs a
`Type:` row under its header (for example `Type: boolean`); without it the mapping
fails with "Make sure the input port data types match". The MAT dataset path needs no
such row, so prefer it.

### Why the mapping step matters

`test_edit`/`addInput` only *attaches* a file. It does not map the file's signals to
the model's inports, so until the signals are mapped the inports keep their defaults
and the authored data is **silently ignored**. This helper does the attach and the
mapping in one call and reports whether the mapping succeeded.

A `buildTestSequence` Test Sequence is its own stimulus source and needs no input
file and no signal mapping, but it still has to live inside a harness to reach a
runnable test.

### Attach once, through this helper

`test_edit(..., InputFile=…)` also calls `addInput` but never maps. Don't use it for an
authored input: this helper is the one attach, and it maps and saves in the same call.
`InputFile=` and the requirement trace are independent in `test_edit`, so the
requirement flow needs no `InputFile=` either.

### Hand-off to `simulink-test-model` (v2.0)

Call its tools fully qualified, with `project_path` set to **its** `scripts/` folder,
`SKILL_DIR/../simulink-test-model/scripts` (both skills install in the same group; this
skill's scripts use `SKILL_DIR/scripts`). Pass `TestFile` and `ReqSetPath` as
absolute paths. In order:

1. **Create:** `vnv.internal.agentic.test_create(TestFile=f, TestName=n)`, adding
   `RequirementID=`/`ReqSetPath=` to trace at creation. It returns a confirmation, not
   a `TestCase`.
2. **Get the `TestCase`:** `tf = sltest.testmanager.load(f);`
   `tc = getTestCaseByName(getTestSuiteByName(tf, "Test Suite"), n);`
3. **Attach, map and save:** `attachInputsToTestCase(tc, matFile)`.
4. **Configure:** `vnv.internal.agentic.test_edit(TestFile=f, TestCaseName=n, ...)` with
   `StopTime=` (always finite), `LoggedSignals=` **together with** `Assessments=`,
   `RequirementIDs=`/`ReqSetPath=` for the `req:Verifies` trace, and
   `Coverage=struct(Level="testcase", RecordCoverage=true, MetricSettings="d")` for
   decision coverage.
5. **Run:** `vnv.internal.agentic.test_run(f, TestCaseName=n)`. It does not report
   coverage; read it from the latest result set:
   `rs = sltest.testmanager.getResultSets(); cov = getCoverageResults(rs(end));`
   then `decisioninfo(cov, model)`.

`test_edit` and `test_run` close and reload the test file, so anything changed in
memory and not saved is lost. That is why this helper saves by default.

## `requirementToSpec`

`result = requirementToSpec(triggers, ports, StopTime=, TailTime=, DefaultValue=)`

Turns structured trigger conditions into a complete `generateInputs` spec that
*reaches* the trigger. It does no NLP: the agent reads the requirement and supplies
the triggers, and this script deterministically maps them to signal shapes while
holding untriggered ports at a default.

`triggers` is a struct array with `Signal`, `Condition` (one of `ramp_to`, `step`,
`event_on`, `event_off`, `pulse`, `hold`, `sweep`), plus the fields that condition
needs (`Value`, `AtTime`, `Width`, `From`, `Amp`, `F0`, `F1`, …). Omitting a required
field (`Value`, `AtTime`, `Width`) is defaulted **and reported in
`result.warnings`**.

`ports` is the model's inport list (`Name`, `Index`, `DataType`) from Step-1
introspection.

Returns `result.spec` (feed straight to `generateInputs`), `result.stopTime`
(auto-sized to the last event plus the tail), `result.notes` (per-signal mapping),
and `result.warnings`.

### The `pulse` name overlap

Two different things share the word. A `requirementToSpec` **trigger condition**
`"pulse"` (a momentary event) maps to the `generateInputs` **`piecewise` kind**, not
to `generateInputs`' own `pulse` kind. They share a word, not a code path. Do not
hand-translate a `requirementToSpec` `pulse` trigger into a `generateInputs` `pulse`
spec.

----

Copyright 2026 The MathWorks, Inc.

----
