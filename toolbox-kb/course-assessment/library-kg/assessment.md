---
type: Simulink Block Category
title: Assessment
description: Blocks for MATLAB Grader and courseware auto-assessment templates (6 blocks)
tags: [toolbox-kb, course-assessment, grader, course, assessment, student, template]
status: stable
sources:
  - resource: matlab:assessmentBlocks
source: toolbox_kb
managed_by: satk
library: Course Assessment
kb_folder: course-assessment
category: assessment
block_count: 6
generated: { by: satk-toolbox-build/1, at: "2026-12-13T20:24:14Z" }
---

# Assessment

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Constant | assessmentBlocks/Constant | R2023a+ | Provide a constant value for course assessment grading templates — use as a placeholder signal source in auto-graded student assignment models |
| Terminator | assessmentBlocks/Terminator | R2023a+ | Terminate an unconnected signal in course assessment models — use to suppress unconnected port warnings in auto-graded student assignment templates |
| MATLAB Model Check | assessmentBlocks/MATLAB Model Check | R2023a+ | Check a model with a MATLAB function for a course lesson task and report pass or fail — use in Simulink course assessments that grade model structure |
| MATLAB Signal Check | assessmentBlocks/MATLAB Signal Check | R2023a+ | Check an input signal with a MATLAB function for a course lesson task — use in Simulink course assessments that grade signal results |
| Signal Assessment | assessmentBlocks/Signal Assessment | R2023a+ | Compare an input signal with the expected result within a tolerance — use in Simulink course assessments that grade signal values |
| Stateflow Model Check | assessmentBlocks/Stateflow Model Check | R2023a+ | Check a Stateflow chart's states, transitions, actions, and data for a course lesson task — use in Stateflow course assessments |
