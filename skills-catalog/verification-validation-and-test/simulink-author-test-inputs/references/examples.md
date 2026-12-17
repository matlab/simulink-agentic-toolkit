# Worked examples

## `sldemo_househeat` — thermostat, slow thermal plant

Failure mode: temperature overshoot and short-cycling under a setpoint change plus a
daily outdoor swing. Both are invisible with a constant input.

```matlab
spec = struct( ...
  'Inport', {1, 2}, ...
  'Name',   {"Tset", "Tout"}, ...
  'Kind',   {"step", "sine"}, ...
  'Args',   {struct('From',65,'To',72,'StepTime',60), ...
             struct('Amp',15,'Freq',1/86400,'Offset',45)});
generateInputs(spec, "househeat_inputs.mat", StopTime=1200, SampleTime=1);
% then (hand-off calls are fully qualified, project_path = SKILL_DIR/../simulink-test-model/scripts):
%   vnv.internal.agentic.test_create(TestFile=f, TestName="Overshoot")   % f = absolute .mldatx path
%   tc = getTestCaseByName(getTestSuiteByName(sltest.testmanager.load(f), "Test Suite"), "Overshoot");
%   attachInputsToTestCase(tc, "househeat_inputs.mat")    % attach + map + save
%   assessments via test_edit(TestFile=f, TestCaseName="Overshoot", LoggedSignals=.., Assessments=..):
%     Troom <= 75 when t > 300 (no overshoot);  Troom in [71 73] when t > 600 (settles)
```

## Cruise control — PI loop, dynamics and limits

Failure mode: resonance and rate-limit saturation under a varying road grade.

```matlab
spec = struct( ...
  'Inport', {1, 2, 3}, ...
  'Name',   {"SetSpeed", "Grade", "Gust"}, ...
  'Kind',   {"const", "chirp", "noise"}, ...
  'Args',   {struct('Value',60), ...
             struct('Amp',4,'F0',0.05,'F1',2,'T1',30), ...
             struct('Mean',0,'Std',0.5,'Seed',7)});
generateInputs(spec, "cc_inputs.mat", StopTime=30, SampleTime=0.01);
% assessments: Speed in [58 62] across the sweep (no resonance);  Throttle in [0 1] (rate limiter holds)
```

## Requirement-driven — reach a trigger, then trace

Requirement SR-012: *"When the brake is applied while cruise control is active, the
throttle shall drop to zero within 0.5 s."* The agent extracts the trigger (brake
applied while cruising) and `requirementToSpec` builds inputs that reach it.

```matlab
% ports = model's inports (from Step-1 introspection): Name / Index / DataType
ports = struct("Name",{"enable","brake","set","inc","dec","speed"}, ...
    "Index",{1,2,3,4,5,6}, ...
    "DataType",{"boolean","boolean","boolean","boolean","boolean","double"});

% triggers = the agent's reading of SR-012 (cruise active, at speed, then brake)
triggers = struct( ...
    "Signal",   {"enable", "speed",   "set",   "brake"}, ...
    "Condition",{"hold",   "ramp_to", "pulse", "event_on"}, ...
    "Value",    {1,        60,        [],      []}, ...
    "AtTime",   {[],       10,        10,      15}, ...
    "Width",    {[],       [],        1,       []});

r = requirementToSpec(triggers, ports);          % -> spec + stopTime (20 s)
generateInputs(r.spec, "SR012_inputs.mat", StopTime=r.stopTime);
% create + load tc as in the first example, then:
% attachInputsToTestCase(tc, "SR012_inputs.mat")          % attach + map + save
% vnv.internal.agentic.test_edit(TestFile=f, TestCaseName=n, RequirementIDs="SR-012", ...
%     ReqSetPath=reqAbs, LoggedSignals=.., Assessments=..)  % req:Verifies trace + the "shall"
%   "shall" as an assessment: throt == 0 when t > 15.5      (no InputFile= needed for the trace)
```

----

Copyright 2026 The MathWorks, Inc.

----
