---
type: Simulink Block Category
title: Math operations
description: HDL-optimized scalar math functions (19 blocks)
tags: [toolbox-kb, fixed-point-designer-hdl-support, exp, log, sqrt, divide, cordic, sigmoid, tanh, power, reciprocal, modulo]
status: stable
sources:
  - resource: matlab:embeddedMatrixLib
source: toolbox_kb
managed_by: satk
library: Fixed-Point Designer HDL Support
kb_folder: fixed-point-designer-hdl-support
category: math-operations
block_count: 19
generated: { by: satk-toolbox-build/1, at: "2026-12-13T19:49:43Z" }
---

# Math operations

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Euler to NED Transformation HDL Optimized | embeddedMatrixLib/Coordinate Transformations/Euler to NED Transformation HDL Optimized | R2023a+ | Convert Euler angles to NED frame optimized for HDL — use for coordinate rotation in FPGA-based navigation |
| CORDIC Sigmoid HDL Optimized | embeddedMatrixLib/Math Operations/CORDIC Sigmoid HDL Optimized | R2024a+ | Compute sigmoid activation using CORDIC for HDL — use for neural network inference on FPGA with fixed-point |
| CORDIC Square Root HDL Optimized | embeddedMatrixLib/Math Operations/CORDIC Square Root HDL Optimized | R2024a+ | Compute square root using CORDIC for HDL — use for implementing sqrt in FPGA without multipliers |
| Complex Divide HDL Optimized | embeddedMatrixLib/Math Operations/Complex Divide HDL Optimized | R2023a+ | Divide complex numbers optimized for HDL — use for implementing complex division in FPGA signal processing |
| Divide by Constant HDL Optimized | embeddedMatrixLib/Math Operations/Divide by Constant HDL Optimized | R2023a+ | Divide by a compile-time constant optimized for HDL — use for efficient constant division without a divider circuit |
| Hyperbolic Tangent HDL Optimized | embeddedMatrixLib/Math Operations/Hyperbolic Tangent HDL Optimized | R2023a+ | Compute tanh optimized for HDL — use for neural network activation or nonlinear control on FPGA |
| Modulo by Constant HDL Optimized | embeddedMatrixLib/Math Operations/Modulo by Constant HDL Optimized | R2023a+ | Compute modulo by a constant optimized for HDL — use for efficient remainder computation without a divider |
| Normalized Reciprocal HDL Optimized | embeddedMatrixLib/Math Operations/Normalized Reciprocal HDL Optimized | R2023a+ | Compute normalized reciprocal optimized for HDL — use for division by normalizing the dividend first |
| Real Divide HDL Optimized | embeddedMatrixLib/Math Operations/Real Divide HDL Optimized | R2023a+ | Divide real numbers optimized for HDL — use for general-purpose fixed-point division on FPGA |
| Real Reciprocal HDL Optimized | embeddedMatrixLib/Math Operations/Real Reciprocal HDL Optimized | R2023a+ | Compute 1/x optimized for HDL — use for reciprocal computation in FPGA signal processing |
| Exp HDL Optimized | embeddedMatrixLib/Math Operations/Exp HDL Optimized | R2026b+ | Compute the base-e exponential with an HDL-optimized implementation — use for exp in fixed-point HDL designs |
| Log10 HDL Optimized | embeddedMatrixLib/Math Operations/Log10 HDL Optimized | R2026b+ | Compute the base-10 logarithm with an HDL-optimized implementation — use for log10 in fixed-point HDL designs |
| Log2 HDL Optimized | embeddedMatrixLib/Math Operations/Log2 HDL Optimized | R2026b+ | Compute the base-2 logarithm with an HDL-optimized implementation — use for log2 in fixed-point HDL designs |
| Logarithm HDL Optimized | embeddedMatrixLib/Math Operations/Logarithm HDL Optimized | R2026b+ | Compute an arbitrary-base logarithm with an HDL-optimized implementation — use for logarithms of any base in fixed-point HDL designs |
| Natural Logarithm HDL Optimized | embeddedMatrixLib/Math Operations/Natural Logarithm HDL Optimized | R2026b+ | Compute the natural (base-e) logarithm with an HDL-optimized implementation — use for ln in fixed-point HDL designs |
| Pow10 HDL Optimized | embeddedMatrixLib/Math Operations/Pow10 HDL Optimized | R2026b+ | Compute the base-10 exponential (10^u) with an HDL-optimized implementation — use for 10^u in fixed-point HDL designs |
| Pow2 HDL Optimized | embeddedMatrixLib/Math Operations/Pow2 HDL Optimized | R2026b+ | Compute the base-2 exponential (2^u) with an HDL-optimized implementation — use for 2^u in fixed-point HDL designs |
| Power HDL Optimized | embeddedMatrixLib/Math Operations/Power HDL Optimized | R2026b+ | Compute an arbitrary-base exponential with an HDL-optimized implementation — use for b^u in fixed-point HDL designs |
| Real Reciprocal Square Root HDL Optimized | embeddedMatrixLib/Math Operations/Real Reciprocal Square Root HDL Optimized | R2026b+ | Compute y = 1/sqrt(\|u\|) for a real input with optimized HDL code — use for vector normalization in fixed-point HDL designs |
