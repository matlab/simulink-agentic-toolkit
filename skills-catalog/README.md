<!-- Copyright 2026 The MathWorks, Inc. -->
# Skills Catalog

The skills catalog organizes agent skills into groups. Each group is a directory containing one or more skills (each with a `SKILL.md` and `manifest.yaml`).

## Skill Groups

### [Model-Based Design Core](model-based-design-core/)

Core Model-Based Design (MBD) skills for building, testing, and specifying Simulink models


| Skill | Description |
|-------|---------------------------|
| `simulink-arrange-model-layout` | Fix, tidy, or rearrange block diagram layouts — reposition selected blocks without moving the rest, and group or expand subsystems |
| `simulink-build-model` | Best practices for structural model changes, for example, adding blocks, wiring, layout |
| `simulink-curate-library-knowledge-graph` | Curate the library knowledge index — define categories and improve descriptions for better agent block selection |
| `simulink-file-toolkit-bug-report` | Generate standalone bug reports for reproducing, investigating, and fixing issues |
| `simulink-draft-requirements` | Generate requirements. This needs Requirements Toolbox (.slreqx) with traceability links when available, falls back to structured YAML |
| `simulink-manage-project` | Manage MATLAB projects for Simulink workflows — path management, file registration, labels, and source control configuration |
| `simulink-setup-custom-libraries` | Register and configure custom Simulink block libraries so the agent prefers them over built-in blocks during model building |
| `simulink-sanitize-model` | Sanitize and anonymize a Simulink model for external sharing — strips proprietary content, anonymizes names, and produces a self-contained bundle |
| `simulink-simulate-model` | Run simulations for data exploration, parameter sweeps, and custom analysis |
| `generate-mbd-algorithm-specification` | Specify algorithms for Model-Based Design (MBD) including system specs, architecture specs, implementation and test plans |
| `generate-plant-model-specification` | Specify plant models for closed-loop simulation |
| `stateflow-apply-layout` | Arrange Stateflow diagrams — clean up after API edits or tidy an existing chart, subchart, or atomic subchart, with full, incremental, or per-subviewer layout |

### [Model-Based System Engineering](model-based-system-engineering/)

Model-Based System Engineering skills for System Composer architecture models

| Skill | Description |
|-------|---------------------------|
| `system-composer-build-architecture-model` | Build multi-layer system architecture models — components, interfaces, allocations, stereotypes, and requirements traceability (requires System Composer) |
| `simulink-manage-variant-configurations` | Explore, create, validate, and activate Simulink variant configurations |
| `system-composer-author-software-architecture` | Build System Composer software architecture models with functions, interfaces, and behavior models (requires System Composer) |

### [Verification, Validation, and Test](verification-validation-and-test/)

Skills for authoring custom Model Advisor checks and running compliance reviews against industry standards

| Skill | Description |
|-------|---------------------------|
| `model-advisor-author-check` | Author custom Model Advisor checks for Simulink and System Composer — DetailStyle callbacks, ResultDetail reporting, edit-time checks, and auto-fix support |
| `model-advisor-check-model-compliance` | Run Model Advisor against compliance standards (MISRA, MAB, JMAAB, ISO 26262, DO-178C, AUTOSAR, etc.) and summarize findings with fix suggestions |
| `fault-analyzer-inject-fault` | Add, configure, and simulate faults on Simulink model signals for robustness analysis and safety validation (requires Simulink Fault Analyzer) |
| `fault-analyzer-manage-safety-analysis` | Create and manage FMEA spreadsheets, fault trees, and safety analysis documents using Safety Analysis Manager (requires Simulink Fault Analyzer) |
| `design-verifier-resolve-design-errors` | Detect Simulink Design Verifier design errors (division-by-zero, overflow, dead logic, out-of-bounds), perform root cause analysis with cascade detection and locality scoring, and propose ranked fixes (requires Simulink Design Verifier and Simulink Check) |
| `simulink-collect-metrics` | Collect and interpret Simulink quality metrics using the metric.Engine API, including metric discovery, execution, report generation, and diagnostics (requires Simulink Check) |
| `simulink-explain-missing-coverage` | Explain why Simulink Coverage objectives went uncovered — separate provably-dead outcomes (SLDV) from reachable-but-untested ones, trace each to its controllable inputs (Model Slicer), and recommend a test, filter, or design review (requires Simulink Coverage, Design Verifier, Simulink Check) |
| `design-verifier-fix-incompatibility` | Make a Simulink model compatible with Simulink Design Verifier — diagnose incompatibilities, apply fixes to a copy, and optionally verify consistency (requires Simulink Design Verifier) |
| `simulink-test-model` | Test Simulink models via two paths — ephemeral Gherkin-based tests (`model_test`) for quick validation, or persistent Simulink Test cases authored from requirements or behavioral specs |
| `simulink-author-test-inputs` | Author input signals for Simulink Test cases (constants, waveforms, phased profiles, CSV logs, reactive Test Sequences), then attach and map them to the test case and check by simulation that they reach the behavior under test (requires Simulink Test) |

### [Simulink Simulation](simulink-simulation/)

Skills for constructing simulation input datasets, configuring simulation workflows and running multiple simulations

| Skill | Description |
|-------|---------------------------|
| `simulink-author-input-signals` | Create populated input signal datasets for Simulink models using createInputDataset scaffolds with correct metadata |
| `simulink-create-data-inspector-run` | Import data into the Simulation Data Inspector from files, workspace variables, or a simulation |
| `simulink-check-rapid-accelerator-compatibility` | Check a Simulink model for Rapid Accelerator mode incompatibilities — static analysis of blocks, configurations, and data types with BLOCKER/WARNING severity classification |
| `simulink-run-parallel-simulations` | Run multiple Simulink simulations in parallel — parameter sweeps, Monte Carlo studies, and batch campaigns |

### [Physical Modeling](physical-modeling/)

Model, simulate, and analyze multidomain physical systems with the Simscape product family

| Skill | Description |
|-------|---------------------------|
| `simscape-diagnose-simulation-error` | Diagnose Simscape simulation errors — min step size violations, transient initialization failures, and index reduction |
| `simscape-write-language-code` | Write and validate Simscape Language source files (.ssc) — components, domains, or functions |

### [Code Generation](code-generation/)

Skills for code generation

| Skill | Description |
|-------|---------------------------|
| `simulink-author-classic-autosar-swc` | Author, configure, and validate Classic AUTOSAR software components in Simulink (requires AUTOSAR Blockset and Embedded Coder) |
| `simulink-configure-code-interfaces` | Configure how Simulink model elements map to generated C/C++ code — storage classes and data objects (Data Interface) or service functions with Component deployment (Service Interface); code mappings, dictionary linking, deployment types, and function prototypes |
| `simulink-customize-a2l` | Customize A2L calibration files generated from Simulink models (requires Embedded Coder) |
| `simulink-configure-model-for-code-generation` | Configure Simulink models for Embedded Coder (ERT), Simulink Coder (GRT rapid-prototyping), or AUTOSAR code generation — target selection, hardware config, MISRA compliance across model reference hierarchies (requires Embedded Coder or Simulink Coder) |
| `simulink-optimize-embedded-code` | Optimize Simulink Embedded Coder generated code for runtime, RAM, ROM, stack usage, and MISRA compliance (requires Embedded Coder) |
| `simulink-convert-to-single-precision` | Convert a double-precision Simulink system or subsystem to single precision (requires Fixed-Point Designer) |
| `simulink-code-inspector-check-compatibility` | Verify Simulink model compatibility with SLCI code inspection and fix incompatibilities (requires Simulink Code Inspector) |
| `simulink-code-inspector-trace-inspection-failure` | Trace SLCI code inspection failures to root-cause incompatibilities or known limitations (requires Simulink Code Inspector) |
| `simulink-code-inspector-reduce-model` | Reduce a Simulink model to a minimal, compilable reproduction of SLCI inspection failures for debugging and bug reports (requires Simulink Code Inspector) |

### [Code Verification](code-verification/)

Skills for checking the code generated from Simulink models with Polyspace

| Skill | Description |
|-------|---------------------------|
| `polyspace-analyze-generated-code` | Check the code generated from a Simulink model with Polyspace Bug Finder or Code Prover — defects, run-time errors, MISRA C/C++, CERT C/C++, CWE, AUTOSAR C++14 — and trace each finding to its block (requires Embedded Coder, Polyspace Bug Finder, and Polyspace Code Prover) |

### [Simulink Modeling](simulink-modeling/)

Configure and integrate C/C++ and Python code into Simulink models via C Function and Python Code blocks, and import external data into Simulink Data Dictionaries

| Skill | Description |
|-------|---------------------------|
| `simulink-configure-c-function-block` | Configure Simulink C Function blocks programmatically using the SymbolSpec API |
| `simulink-integrate-python-code` | Run and integrate Python code inside a Simulink model with the Python Code block |
| `simulink-import-data-into-data-dictionary` | Import external data files (for example JSON, Excel, or CSV) into a Simulink Data Dictionary — guided field mapping, validation, Design Data and Architecture Data routing, and code generation property selection |

### [Control Systems](control-systems/)

Control system design and analysis skills for Simulink models

| Skill | Description |
|-------|---------------------------|
| `simulink-linearize-model` | Linearize Simulink models to obtain LTI or LPV representations (requires Simulink Control Design) |
| `simulink-estimate-frequency-response` | Obtain frequency response from Simulink models using simulation-based estimation (requires Simulink Control Design) |
| `simulink-design-motor-control` | Implement motor control with FOC, sensorless, six-step, and field weakening for PMSM, BLDC, induction, and SynRM motors (requires Motor Control Blockset) |

### [Simulink Environment Fundamentals](simulink-environment-fundamentals/)

Core Simulink environment capabilities, including discovering shipped example models

| Skill | Description |
|-------|---------------------------|
| `simulink-find-example-model` | Search the full catalog of shipped MathWorks example models with the `invokeModelFinder` helper — find, show, or open an example that demonstrates a concept |

### [Signal Processing](signal-processing/)

Signal processing skills for Simulink models using DSP System Toolbox

| Skill | Description |
|-------|---------------------------|
| `simulink-build-streaming-dsp-model` | Build frame-based streaming DSP models in Simulink — correct block selection, frame configuration, tunable filters (R2023b+), buffering/multirate, variable-rate decimation (requires DSP System Toolbox) |

### [Real-Time Simulation and Testing](real-time-simulation-and-testing/)

Configure, deploy, and run Simulink models on real-time target computers with Simulink Real-Time

| Skill | Description |
|-------|---------------------------|
| `simulink-instrument-real-time-application` | Set up signal capture for a Simulink Real-Time application with `slrealtime.Instrument` — canvas test-pointing and streaming badges, signal adds, destination routing to file log, SDI, or MATLAB callbacks, and `generateScript` persistence (requires Simulink Real-Time) |
| `simulink-run-real-time-application` | Build, deploy, run, monitor, tune, and stop Simulink Real-Time applications — `slbuild`, `load`/`start`/`stop`, stop time and start options, root-inport and Playback stimulation, parameter tuning, signal reads, recording, and file-log import (requires Simulink Real-Time) |
| `simulink-configure-real-time-target` | Manage Simulink Real-Time target computer definitions — credentials, network configuration, TLS material, startup applications, and lifecycle operations such as reboot, status, and connection checks (requires Simulink Real-Time) |
| `simulink-configure-real-time-model` | Configure a Simulink model for Simulink Real-Time code generation — system target file selection, fixed-step solver settings, and SLRT build options (requires Simulink Real-Time) |

### [Simulink Block and Blockset Authoring](simulink-block-and-blockset-authoring/)

Author the appearance of custom Simulink blocks, such as dynamic SVG block icons

| Skill | Description |
|-------|---------------------------|
| `simulink-create-block-icon` | Create and register dynamic SVG icons on Simulink blocks — visibility conditions, live text, equations, shaped frames, first-fit sizing, resize behavior, and port labels, authored the MathWorks-recommended IconEditor way and editable in the IconEditor |
| `simulink-author-audit-mask` | Create, modify, audit, and debug Simulink block masks — parameters (including custom tables), dialog layouts, callbacks, mask initialization, constraints, promotion, self-modifiable and variant masks, and tunability in generated code; review a mask against audit rules with severity and fix |

---

### [Aerospace](aerospace/)

Aerospace skills for Simulink models using Aerospace Blockset

| Skill | Description |
|-------|---------------------------|
| `simulink-compose-multi-vehicle-system` | Create multi-vehicle aerospace simulations from actor models, trajectories, and coordination (requires Aerospace Blockset R2026b) |

### [RF and Mixed-Signal](rf-and-mixed-signal/)

Physics-based RF system modeling and simulation in Simulink with RF Blockset Circuit Envelope and Idealized Baseband

| Skill | Description |
|-------|---------------------------|
| `simulink-model-rf-system` | Build, measure, and simulate RF systems in Simulink with RF Blockset Circuit Envelope and Idealized Baseband, from rfbudget specs or measured S-parameter data through system-level EVM/ACLR/BER (requires RF Blockset and RF Toolbox) |

## Adding Skills

See [CONTRIBUTING.md](../CONTRIBUTING.md) for guidelines on adding skills to the catalog.
