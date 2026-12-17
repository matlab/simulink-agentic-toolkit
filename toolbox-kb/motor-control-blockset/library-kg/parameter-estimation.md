---
type: Simulink Block Category
title: Parameter estimation
description: "Blocks that identify motor electrical and mechanical parameters (Rs, Ld, Lq, Rr, inertia, friction) from measured data (10 blocks)"
tags: [toolbox-kb, motor-control-blockset, estimator, parameter identification, Rs, Ld, Lq, inertia, commissioning]
status: stable
sources:
  - resource: matlab:mcbacimparamestlib
source: toolbox_kb
managed_by: satk
library: Motor Control Blockset
kb_folder: motor-control-blockset
category: parameter-estimation
block_count: 10
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:33:04Z" }
---

# Parameter estimation

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Id0 Estimator | mcbacimparamestlib/Id0 Estimator | R2023a+ | Identify the zero-current bias of the d-axis in an induction motor during commissioning — use as one step of the ACIM parameter identification workflow |
| Mechanical Parameter Estimator | mcbacimparamestlib/Mechanical Parameter Estimator | R2023a+ | Identify motor inertia and viscous friction from a spin-down or acceleration test — use to obtain mechanical plant parameters for speed-loop tuning |
| Parameter Estimation Configurator | mcbacimparamestlib/Parameter Estimation Configurator | R2023a+ | Sequence and configure the motor parameter identification tests (signal injection, dwell times, ramps) — use as the top-level orchestrator of the commissioning workflow |
| Rr L Estimator | mcbacimparamestlib/Rr L Estimator | R2023a+ | Estimate the rotor resistance and rotor inductance of an induction motor from injected test signals — use during ACIM commissioning to obtain rotor-side equivalent-circuit values |
| Rs Estimator | mcbacimparamestlib/Rs Estimator | R2023a+ | Estimate stator resistance by injecting a DC current and measuring the resulting voltage — use during commissioning of PMSM, induction, or SynRM drives |
| Ld Estimator | mcbpmsmparamestlib/Ld Estimator | R2023a+ | Estimate the d-axis inductance of a PMSM from high-frequency current injection — use during commissioning to obtain the inductance needed for accurate current-loop tuning and MTPA lookups |
| Lq Estimator | mcbpmsmparamestlib/Lq Estimator | R2023a+ | Estimate the q-axis inductance of a PMSM from high-frequency current injection — use during commissioning to characterize saliency and populate MTPA tables |
| Mechanical Parameter Estimator | mcbpmsmparamestlib/Mechanical Parameter Estimator | R2023a+ | Identify motor inertia and viscous friction from a spin-down or acceleration test — use to obtain mechanical plant parameters for speed-loop tuning |
| Parameter Estimation Configurator | mcbpmsmparamestlib/Parameter Estimation Configurator | R2023a+ | Sequence and configure the motor parameter identification tests (signal injection, dwell times, ramps) — use as the top-level orchestrator of the commissioning workflow |
| Rs Estimator | mcbpmsmparamestlib/Rs Estimator | R2023a+ | Estimate stator resistance by injecting a DC current and measuring the resulting voltage — use during commissioning of PMSM, induction, or SynRM drives |
