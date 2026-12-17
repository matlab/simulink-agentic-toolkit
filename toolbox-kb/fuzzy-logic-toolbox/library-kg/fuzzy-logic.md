---
type: Simulink Block Category
title: Fuzzy logic
description: Fuzzy inference systems and fuzzy control blocks (20 blocks)
tags: [toolbox-kb, fuzzy-logic-toolbox, fuzzy, fis, membership, rules, inference]
status: stable
sources:
  - resource: matlab:fuzblock
source: toolbox_kb
managed_by: satk
library: Fuzzy Logic Toolbox
kb_folder: fuzzy-logic-toolbox
category: fuzzy-logic
block_count: 20
generated: { by: satk-toolbox-build/1, at: "2026-12-14T12:55:46Z" }
---

# Fuzzy logic

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| FIS Tree | fuzblock/FIS Tree | R2024a+ | Evaluate a hierarchical tree of fuzzy inference systems — use for complex multi-stage fuzzy controllers with cascaded decision layers |
| Fuzzy Logic  Controller | fuzblock/Fuzzy Logic  Controller | R2023a+ | Evaluate a fuzzy inference system in Simulink — use for implementing fuzzy-rule-based control, decision making, or expert system logic |
| Fuzzy Logic  Controller  with Ruleviewer | fuzblock/Fuzzy Logic  Controller  with Ruleviewer | R2023a+ | Evaluate a FIS with live rule viewer display — use for debugging fuzzy logic by visualizing rule firing and inference in real time |
| Fuzzy PID Controller | fuzblock/Fuzzy PID Controller | R2024b+ | Implement a PID controller with fuzzy gain scheduling — use for adaptive control where PID gains vary based on fuzzy rules applied to error and error rate |
| Membership  Functions | fuzblock/Membership  Functions | R2023a+ | Evaluate membership functions for fuzzy set operations — use for fuzzification, computing degrees of membership, or custom fuzzy logic pipelines |
| Diff. Sigmoidal MF | fuzblock/Membership Functions/Diff. Sigmoidal MF | R2023a+ | Evaluate a membership function formed by the difference of two sigmoids with slope and inflection parameters for fuzzification |
| Gaussian MF | fuzblock/Membership Functions/Gaussian MF | R2023a+ | Evaluate a Gaussian membership function defined by mean and standard deviation for fuzzification |
| Gaussian2 MF | fuzblock/Membership Functions/Gaussian2 MF | R2023a+ | Evaluate a membership function combining two Gaussian curves with separate means and standard deviations for left and right sides |
| Generalized Bell MF | fuzblock/Membership Functions/Generalized Bell MF | R2023a+ | Evaluate a generalized bell membership function with width, shape, and center parameters for fuzzification |
| Linear S-shaped MF | fuzblock/Membership Functions/Linear S-shaped MF | R2023a+ | Evaluate a linear S-shaped saturation membership function that rises linearly from 0 to 1 between two points |
| Linear Z-shaped MF | fuzblock/Membership Functions/Linear Z-shaped MF | R2023a+ | Evaluate a linear Z-shaped saturation membership function that falls linearly between two points |
| Pi-shaped MF | fuzblock/Membership Functions/Pi-shaped MF | R2023a+ | Evaluate a Pi-shaped membership function defined by left and right feet and shoulder points |
| Probabilistic OR | fuzblock/Membership Functions/Probabilistic OR | R2023a+ | Compute the probabilistic OR, 1-prod(1-x), of a vector input signal for fuzzy logic operations |
| Probabilistic Rule Agg | fuzblock/Membership Functions/Probabilistic Rule Agg | R2023a+ | Compute the element-wise probabilistic OR of two row-vector inputs for fuzzy rule aggregation |
| Prod. Sigmoidal MF | fuzblock/Membership Functions/Prod. Sigmoidal MF | R2023a+ | Evaluate a membership function formed by the product of two sigmoids with slope and inflection parameters for fuzzification |
| S-shaped MF | fuzblock/Membership Functions/S-shaped MF | R2023a+ | Evaluate an S-shaped membership function whose values increase from 0 to 1 between two points |
| Sigmoidal MF | fuzblock/Membership Functions/Sigmoidal MF | R2023a+ | Evaluate a sigmoidal membership function with slope and inflection-point parameters for fuzzification |
| Trapezoidal MF | fuzblock/Membership Functions/Trapezoidal MF | R2023a+ | Evaluate a trapezoidal membership function defined by base feet and top shoulder points for fuzzification |
| Triangular MF | fuzblock/Membership Functions/Triangular MF | R2023a+ | Evaluate a triangular membership function defined by two base points and a peak location for fuzzification |
| Z-shaped MF | fuzblock/Membership Functions/Z-shaped MF | R2023a+ | Evaluate a Z-shaped membership function whose values decrease from 1 to 0 between two points |
