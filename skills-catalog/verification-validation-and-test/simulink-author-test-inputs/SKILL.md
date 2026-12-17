---
name: simulink-author-test-inputs
description: >
  Author input signals for a Simulink Test case, then attach and map them to it. Only
  for a test case: for a Dataset or External Inputs passed to a plain sim() run, use
  simulink-simulate-model instead. Use when a test needs authored inputs,
  needs to exercise dynamic or transient behavior, needs to reproduce a drive cycle or
  operating scenario, needs to reach a requirement's trigger, needs to press buttons or
  switch modes at set times, or needs to exercise branches or a model region the user
  points at. Supports constants, waveforms (step, ramp, sine, chirp, pulse, noise),
  phased profiles ("hold at 0 for 5 s, then ramp to 60"), CSV log import, and Test
  Sequences that react to model outputs. Not for creating the test case or its
  assessments (simulink-test-model), explaining why coverage is missing
  (simulink-explain-missing-coverage), raising a coverage percentage or generating inputs
  with Design Verifier (Design Verifier test generation), or a frequency-response estimate.
license: https://www.mathworks.com/content/dam/mathworks/license/pmrl/license.md
metadata:
  author: MathWorks
  version: "1.0"
---

# Author Test Inputs

A test with a constant or single-step input verifies that a model *runs*, not that
it *behaves*. Real defects live in the dynamics — resonance, overshoot, rate-limit
saturation, filter lag, thermal short-cycling — and you only excite those with
dynamic stimulus. This skill picks the signal shape that exposes a model's failure
modes, generates it as a dense time series, attaches it to the test case, and
re-measures coverage to confirm the input actually exercised more of the model.

## When to Use

- A test case needs authored inputs: `const`/`step` or a waveform (sine, chirp, pulse)
- Finding resonance / bandwidth: sweep a chirp and watch the output band
- Thermal or slow-plant behavior: step a setpoint plus a slow environmental swing
- Reproducing behavior under a recorded or synthetic **CSV drive cycle**
- Inputs must exercise a region of the model the user points at
- **Building inputs that reach a requirement's trigger condition** ("when brake is applied
  while cruising…") → the requirement-driven workflow below

## When NOT to Use

- Authoring or editing the test case / assessments / sim config / baselines → use
  `simulink-test-model` (`test_create`/`test_edit`)
- Selecting which tests to run after a change → not this skill (test selection)
- Comparing against a baseline → that's a `test_edit` baseline concern, not input authoring
- Capturing expected outputs / the "shall" clause of a requirement → that's a `test_edit`
  **assessment**; this skill only builds the input that *reaches* the trigger, not the check
- Drafting or authoring the requirement itself (the `.slreqx`/`.yaml` artifact, the EARS
  "shall" statement, or model→requirement `Implement` links) → use `simulink-draft-requirements`;
  this skill only *reads* an existing requirement's trigger to build an input that reaches it
  (`Verifies`, not `Implement`)
- Building a `Simulink.SimulationData.Dataset` for a plain `sim()` / External Inputs /
  Signal Editor run with no test case → `simulink-simulate-model`, or
  `simulink-author-input-signals` to synthesize the waveform
- Injecting a *fault* (stuck / noise / gain / offset) onto an interior signal or a block's port
  to simulate a sensor/actuator failure for robustness or FMEA/safety analysis → use
  `fault-analyzer-inject-fault` (Simulink Fault Analyzer); this skill's `noise` Kind is a
  disturbance at a **root inport**, not a corrupted wire
- Explaining *why* a coverage objective is missing on a result you already have (dead code vs
  untested, what scenario would close a gap, whether to filter/justify) → use
  `simulink-explain-missing-coverage`; that skill *diagnoses* an existing coverage result and
  describes a scenario in words, this skill *authors the stimulus vectors* that realize it and
  only *re-measures* coverage to confirm the input moved it
- Auto-**generating** test cases to close structural-coverage gaps (SLDV TestGeneration —
  Decision/Condition/MCDC, `sldvrun` in TestGeneration mode) → Simulink Design Verifier test
  generation, not this skill. SLDV *solves* for the vectors; here the agent designs them.
  Loaded on an SLDV ask anyway? Don't run `sldvrun`; hand off, then author and run what you can reach.
- **Importing** a solved SLDV `sldvData` result into Test Manager (`sltest.import.sldvData`) →
  not this skill; it owns the input stimulus, not test cases built from a solved result
- Estimating a frequency response or Bode plot as data (`frestimate`) → use
  `simulink-estimate-frequency-response`; a chirp here is a test input checked by assessments
- Building a 3-D driving scene (RoadRunner, OpenSCENARIO) from recorded logs → use
  `matlab-scenario-builder` (MATLAB Agentic Toolkit); this skill turns signal-level data into inport time series

## Prerequisites

**Simulink Test** and the `simulink-test-model` skill. Every waveform is generated
in base MATLAB. Optional: Simulink Coverage (workflow step 6) and Requirements Toolbox
(requirement-driven workflow).

## Signal Vocabulary

One generator per driven inport, materialized into a dense timeseries at the chosen
sample step.

| Kind | Args | Use for |
|------|------|---------|
| `const` | `Value` | hold a baseline input |
| `step` | `From`, `To`, `StepTime` | setpoint change, transient response |
| `ramp` | `From`, `To`, `StartTime`, `StopTime` | slew, gradual load |
| `sine` | `Amp`, `Freq` (Hz), `Offset`, `Phase` | oscillatory excitation, environmental swing |
| `chirp` | `Amp`, `F0`, `F1`, `T1`, `Offset` | frequency sweep — find resonance/bandwidth |
| `square` | `Amp`, `Freq`, `Duty` (%), `Offset` | on/off actuation, clock |
| `sawtooth` | `Amp`, `Freq`, `Width` (0–1; 0.5=triangle), `Offset` | scan, triangle |
| `pulse` | `Lo`, `Hi`, and `AtTime`(+`Width`) for one press, or `Period`(+`Width`) for a train | single button press at a time, or a repeating event train |
| `noise` | `Mean`, `Std`, `Seed` | disturbance, robustness (seeded = reproducible) |
| `piecewise` | `Start`, `Segments` (`Duration`,`To`,`Shape`) | bespoke multi-phase profile ("idle→accel→cruise→brake") — no formula |
| CSV | (via `csvToDataset`) | recorded/synthetic drive cycle from an existing file |
| reactive | (via `buildTestSequence`) | closed-loop stimulus that reacts to model outputs |

> Open-loop stimulus lands in a dataset `.mat` by default. A Test Sequence block can
> carry open-loop stimulus too, but only on explicit request (see **Open-loop stimulus
> in a Test Sequence block**); never offer it as a general substitute for the `.mat`.

## Workflow

1. **Understand the component.** `model_overview` + `model_read` on the SUT — list
   inports, data types, and classify the dynamics (thermal / oscillatory / logic /
   control loop). This decides the stimulus.
2. **Choose the stimulus.** Match shape to failure mode:
   thermal → `step` setpoint + slow `sine` environment; control loop → `chirp` +
   `noise`; logic → `pulse` train. State *why* this signal exposes this model.
3. **Generate.** Call `generateInputs(spec, outFile, StopTime=, SampleTime=)` (or
   `csvToDataset` for a recorded cycle). Sample fast enough to avoid aliasing —
   `SampleTime <= 1/(10*maxFreq)`. Bus, function-call, fixed-point or vector inports:
   add `Model="sut"` ([scaffold mode](references/script-reference.md)).
4. **Attach + map.** Create the test case with `simulink-test-model`
   (`test_create(TestFile=<absolute>, TestName=..)`), load it
   (`tc = getTestCaseByName(getTestSuiteByName(sltest.testmanager.load(file), suite), name)`),
   then `attachInputsToTestCase(tc, outFile)`: it **attaches, maps *and* saves** the
   `.mat` (attach alone leaves inports on defaults). These steps use the Simulink Test
   API because `model_test` runs Gherkin tests only: it cannot attach or map a `.mat`,
   return a `TestCase`, or build a Test Sequence harness. Assessments go through
   `test_edit(..., LoggedSignals=.., Assessments=..)`; see *Hand-off calls* under *Scripts*.
5. **Run to confirm the input reaches the model.** `test_run` — read the signal
   ranges to verify the stimulus drove the SUT into the intended behavior. The
   pass/fail verdict belongs to `simulink-test-model`, not this skill.
6. **Verify it moved coverage.** No test file? Create one (step 4); don't stop to ask.
   Enable decision coverage
   (`test_edit(..., Coverage=struct(Level="testcase", RecordCoverage=true, MetricSettings="d"))`),
   run old and new input, report both decision-coverage numbers. If a branch is
   still uncovered, loop to step 2; after two tries with no movement, hand the result
   to `simulink-explain-missing-coverage` to check for dead logic.

## Workflow — requirement-driven (build inputs that reach a requirement's trigger)

Use when the goal is a requirement, e.g. *"When the brake is applied while cruise control
is active, the throttle shall drop to zero within 0.5 s."* This skill owns the **input**:
generate stimulus that drives the model into the trigger state. The **"shall" clause is
NOT this skill** — it becomes a `test_edit` assessment.

1. **Read the requirement.** Use `vnv.internal.agentic.common.requirements.readRequirements`
   (from `simulink-test-model`; Requirements Toolbox) to get the trigger, the expected
   behavior, and the Implement link → component.
2. **Understand the component** (as above); the inport list is the ports table below.
3. **Extract structured triggers → spec.** Split the requirement into the *trigger*
   (precondition to reach) and the *expected behavior* (the check). Express the trigger as
   a `triggers` struct array, then call `requirementToSpec(triggers, ports)` to get a
   complete `generateInputs` spec that reaches it. Trigger conditions:
   `ramp_to` (cross/reach a value), `step` (setpoint change: hold, then jump to a value),
   `event_on`/`event_off` (toggle a mode), `pulse`
   (momentary event), `hold` (precondition held throughout), `sweep` (operating range).
   Untriggered ports are held at a default so every inport is driven.
4. **Generate.** `generateInputs(result.spec, outFile, StopTime=result.stopTime)`.
5. **Attach + map + trace + assess.** Attach and map exactly as in the main workflow
   (`attachInputsToTestCase`). Create the `req:Verifies` trace with
   `test_edit(TestFile=, TestCaseName=, RequirementIDs="SR-012", ReqSetPath=<absolute>)`
   (or `test_create(RequirementID=, ReqSetPath=)`); it needs no `InputFile=`.
   `ReqSetPath` is the set the user named, never a copy. Show the link with
   `destination(lk)` per `slreq.outLinks` result (`.id`, `.artifact`). The
   **"shall" clause** becomes a `test_edit` assessment, passed with its `LoggedSignals`.
   > **Link at the test-case level, not to Test Sequence steps.** A requirement
   > linked only to a *step* is **excluded** from requirement-scoped coverage.
6. **Run + verify** as in main workflow steps 5-6.

**Reachability fallback:** if a trigger is buried behind logic you can't reach with an
open-loop stimulus, say so and defer to Simulink Design Verifier test generation, which
*solves* for the input vectors. Don't fake a stimulus that doesn't actually reach it.

**Trigger references a model OUTPUT, not an inport?** `requirementToSpec` builds
*open-loop* inport stimulus — it can only drive signals that are inports. If a
trigger condition references a computed/feedback signal ("when measured speed
exceeds 60"), it's **reactive**: author it with `buildTestSequence` (a Test
Sequence that reads the output and reacts), not `requirementToSpec`.

## Scripts

Invoke every script via `evaluate_matlab_code` with `project_path` set
to `SKILL_DIR/scripts`. Full field lists, enumerated option values and return shapes
are in [references/script-reference.md](references/script-reference.md); the
signatures and the routing rules are here.

| Script | Use it for | Signature |
|---|---|---|
| [generateInputs](scripts/generateInputs.p) | Materialize a per-inport signal spec into a Simulink Test input `.mat` (`inpDS` dataset) | `result = generateInputs(spec, outFile, StopTime=t, SampleTime=dt)` |
| [csvToDataset](scripts/csvToDataset.p) | Convert a recorded CSV into that same `.mat` | `result = csvToDataset(csvFile, outFile, TimeColumn=, Columns=)` |
| [buildTestSequence](scripts/buildTestSequence.p) | Author a **reactive** (closed-loop) stimulus as a Test Sequence block | `result = buildTestSequence(blockPath, seqSpec, CreateModel=, ExistingBlock=)` |
| [attachInputsToTestCase](scripts/attachInputsToTestCase.p) | Attach **and map** an authored input file to a test case's root inports | `result = attachInputsToTestCase(tc, inputFile, MapMode=, CustomFunction=, Replace=)` |
| [requirementToSpec](scripts/requirementToSpec.p) | Turn structured trigger conditions into a `generateInputs` spec that *reaches* the trigger | `result = requirementToSpec(triggers, ports, StopTime=, TailTime=, DefaultValue=)` |

`csvToDataset` exists because `map()` **cannot** read an attached CSV.
`requirementToSpec` does no NLP: the agent reads the requirement and supplies the
triggers. `buildTestSequence` is for stimulus that must react to the model's own
outputs, which an open-loop time series cannot do; `ExistingBlock=true` authors into a
block a harness already created and returns its entry step as `result.entryStep`.

Four mistakes that silently produce a wrong test:

> **Bespoke multi-phase cycles are the `piecewise` Kind, not a separate script.**
> "Idle 5s, accelerate to 60 over 10s, cruise 20s, brake to 0 in 3s" is one `spec`
> entry with `Kind="piecewise"`, `Args.Start` and `Args.Segments`, and it can be mixed
> with waveform Kinds in the same `spec`.

> **Hand-off calls.** `simulink-test-model` tools are called fully qualified
> (`vnv.internal.agentic.test_create`/`test_edit`/`test_run`) with `project_path` set to
> `SKILL_DIR/../simulink-test-model/scripts` (same group); this skill's scripts use
> `SKILL_DIR/scripts`. Its approval gate holds: the user's request for this input approves
> the calls that create the test case, attach it and record coverage; propose first
> before adding assessments or changing other configuration. `test_edit` and
> `test_run` reload the test file from disk, so map and save first. Never also pass
> `test_edit(InputFile=…)`: `attachInputsToTestCase` is the one attach.

> **`pulse` names two different things.** A `requirementToSpec` *trigger Condition*
> `"pulse"` (a momentary event) maps to the `generateInputs` **`piecewise`** Kind, not
> to `generateInputs`' own `pulse` Kind. Same word, different code path.

Excel inputs need a `Type:` row per non-double inport; prefer the MAT path.

Never read the script source at runtime: this file plus
[references/script-reference.md](references/script-reference.md) are the contract.

## Examples

[references/examples.md](references/examples.md) works three open-loop cases
end-to-end, each with the assessment its stimulus makes checkable: a thermostat
(`sldemo_househeat`), a cruise-control grade sweep, and the requirement-driven SR-012
trigger-and-trace flow. The reactive example is in the next section.

## Reactive Stimulus (closed-loop)

Open-loop time series (`generateInputs`) cannot express stimulus that reacts to the
model's outputs. For that, use `buildTestSequence` to author a **Test Sequence
block** whose steps and transitions react to signals — e.g. "ramp throttle until
speed exceeds 60, then hold":

```matlab
seq.Symbols = struct( ...
  'Name',  {"speed","throttle"}, 'Kind', {"Data","Data"}, 'Scope', {"Input","Output"});
seq.Steps = struct( ...
  'Name',   {"RampUp","Hold"}, ...
  'Action', {"throttle = min(1, et*0.1);", "throttle = 0.5;"});
seq.Transitions = struct('From',"RampUp", 'Condition',"speed > 60", 'To',"Hold");
buildTestSequence("MyModel/TS", seq);   % steps may use et, sin, square, etc.
```

Step actions use the Test Sequence action language, including temporal operators
(`et`, `after`, `duration`) and the native signal functions (`sin`, `square`, …).

**Multiple scenarios in one block.** When you want several stimulus variants
(nominal vs. fault, cold-start vs. warm) selectable from one Test Sequence block,
use the `Scenarios` field instead of separate blocks. Author each scenario's steps
scenario-relative; the builder qualifies the paths:

```matlab
seq.Symbols = struct('Name',{"vehSp","throt"}, 'Kind',{"Data","Data"}, 'Scope',{"Input","Output"});
seq.Scenarios = struct( ...
  'Name',  {"Nominal", "Fault"}, ...
  'Steps', {struct('Name',{"RampUp","Hold"}, 'Action',{"throt = min(1, et*0.1);","throt = 0.5;"}), ...
            struct('Name',"Cut", 'Action',"throt = 0;")}, ...
  'Transitions', {struct('From',"RampUp",'Condition',"vehSp > 60",'To',"Hold"), struct([])}, ...
  'Active', {false, true});      % Fault active at the end
buildTestSequence("MyModel/TS", seq);   % -> block in scenario mode, 2 scenarios
```

**Test Sequence in a harness (the runnable chain).** "No input file, no `map()`" is
*not* "no wiring." A Test Sequence must sit inside a **harness** on the SUT before any
test runs it. When none exists yet, **run the whole chain** instead of stopping at a
hand-off, and never substitute a `CreateModel=true` stand-in model for the SUT harness:

1. Create the harness with a Test Sequence source:
   `sltest.harness.create(SUT, 'Source','Test Sequence')` (`simulink-test-model`'s
   `test_create` has no Test Sequence source option). That auto-generates a
   `<harness>/Test Sequence` block whose symbols already match the SUT interface
   (an `Output`-scope symbol per SUT inport, an `Input`-scope symbol per outport) and
   a single entry step named `Run`.
2. **Author into that block** with `ExistingBlock=true` — do **not** re-declare the
   harness symbols (reuse them):

   ```matlab
   ts = "myHarness/Test Sequence";
   seq.Steps = struct('Name',{"RampUp","Hold"}, 'Action',{"u = 5;","u = 10;"});
   seq.Transitions = struct('From',"RampUp", 'Condition',"y > 8", 'To',"Hold");
   r = buildTestSequence(ts, seq, ExistingBlock=true);   % r.entryStep == "Run"
   ```
3. Wire the pre-existing entry step into your first step, or it never executes:
   `sltest.testsequence.addTransition(ts, r.entryStep, "true", "RampUp");`
4. Point a test case at the harness and run it with `test_run` (`simulink-test-model`).

**Open-loop stimulus in a Test Sequence block (by explicit request only).** The
default home for open-loop, time-based stimulus is a dataset `.mat` from
`generateInputs` — attach + `map()`, no harness, nothing to wire. A Test Sequence
block is *not* inherently closed-loop, so if the user **explicitly asks for one** to
carry open-loop stimulus, author it with `buildTestSequence`; don't force it, and
don't offer it as a general alternative to the `.mat`. Three legitimate reasons to ask:
(1) **editable phased steps** the user wants to tweak in the Test Sequence Editor GUI;
(2) **scenario mode** (Nominal/Fault variants in one block via `seqSpec.Scenarios`) —
a Test-Sequence-only feature a dataset can't express; (3) the harness is **already
Test-Sequence-sourced** and they'd rather add steps than attach a file. The steps are
purely time-based (`et`, `sin`, `square`, `after`) with time-based transitions and
**no output guards** — that's what keeps it open-loop.

Two caveats that still apply:
- It **runs only inside a harness** (the chain above). A `.mat` needs no harness, so
  this is strictly more wiring; mention the trade-off when the user asks.
- On the `CreateModel=true` / new-block path, the fresh block has a default entry step
  `step_1` with no path to your steps. **Wire it or nothing runs:**
  `sltest.testsequence.addTransition(block, "step_1", "true", "<firstStep>");` —
  otherwise every authored step is "unreachable" and the output never moves. (Unlike
  `ExistingBlock=true`, the new-block path does **not** return `result.entryStep`, so
  wire `step_1` explicitly.)

## Conventions

- Always state *why* a signal shape exposes this model's dynamics — never attach a waveform without a hypothesis. (Sample rate and `noise` seeding are in **Common Mistakes** below.)
- The point is coverage/behavior, not decoration: verify the input moved decision coverage or triggered the targeted assessment.
- CSV time must increase monotonically; the shim rejects non-monotonic time loudly.
- **Boolean/stepped signals are held (ZOH) automatically** — a momentary button press keeps a
  crisp edge, so latches (cruise `set`, `brake`) fire correctly. Only continuous shapes
  (`ramp`/`sine`/`chirp`/`sawtooth`, double `piecewise`) interpolate linearly. You don't set
  this; the generator picks it by kind + type.
- **One button press at a time T → `pulse` with `AtTime`** (e.g. `Args=struct("AtTime",8,"Width",1)`).
  Use `Period` only for a *repeating* train. For a sequence of presses/holds on one signal, use `piecewise`.
- **Building a multi-signal `spec`:** if the per-signal `Args` have different fields, a single
  `struct(...,{...})` literal errors ("dimensions not consistent"). Build it element-by-element
  instead: `spec = struct("Inport",{},...); spec(1) = struct(...); spec(2) = struct(...);`.

## Common Mistakes

| Mistake | Why It's Wrong | Correct Approach |
|---------|---------------|------------------|
| Testing a dynamic model with only `const`/`step` | Never excites resonance, lag, or limits | Match a waveform to the dynamics (chirp, sine, pulse) |
| Under-sampling a high-frequency signal | Aliasing — the model sees the wrong input | `SampleTime <= 1/(10*maxFreq)` |
| Unseeded `noise` | Test outcome flips run to run (flaky) | Always set `Seed` |
| Attaching a CSV directly to `test_edit` | `map()` can't read CSV | Convert with `csvToDataset` first |
| Declaring success on pass alone | A rich input that didn't move coverage proved nothing | Re-measure decision coverage (workflow step 6) and compare |
| Expecting closed-loop reaction from a time series | Open-loop inputs can't react to outputs | Use `buildTestSequence` for reactive stimulus |
| Attaching an input file but never mapping it | `addInput` attaches only — inports keep defaults and the data is silently ignored | Map signals to inports with `attachInputsToTestCase` (or `map()`) after attaching |

----

Copyright 2026 The MathWorks, Inc.

----
