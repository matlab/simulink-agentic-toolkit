# Calling Convention Examples

Every example assumes `lsm = layout.LayoutStateManager.instance();` has run.

## Full layout — all subviewers (simplest)

```matlab
lsm = layout.LayoutStateManager.instance();
applySFAutolayout('myModel', lsm);
```

## Full layout — single subviewer

```matlab
chartSID = string(Simulink.ID.getSID(chart));
applySFAutolayout('myModel', lsm, dictionary, chartSID);
```

## Incremental layout — new objects only

```matlab
% Get SIDs
chartSID = Simulink.ID.getSID(chart);
newState1SID = Simulink.ID.getSID(newState1);
newState2SID = Simulink.ID.getSID(newState2);

% Build incMap: chart gets incremental, new objects listed
incMap = dictionary;
incMap(chartSID) = {{newState1SID, newState2SID}};

% Apply to the chart's own subviewer only — newState1 and newState2 are positioned; if both sit
% directly in the chart and have no children, existing elements stay put (otherwise the
% hierarchical fallback may move them)
applySFAutolayout('myModel', lsm, incMap, string(chartSID));
```

Without `viewerSID`, every other subviewer of the model gets a full layout, including this chart's subcharts, since none of the listed objects is drawn in them. If the new objects sit inside a subchart, key by the chart as above but pass the subchart's SID as `viewerSID`.

## Mixed mode — several charts in one call

`incMap` is a dictionary rather than a plain object list precisely so one call can treat different charts differently. Charts you key get incremental layout in the subviewer that holds their listed objects; charts you leave out, and subcharts of a keyed chart with nothing listed, get a full layout.

```matlab
incMap = dictionary;
incMap(chartASID) = {{newState1SID, newState2SID}};   % chart A: incremental
incMap(chartBSID) = {{newJunctionSID}};               % chart B: incremental

% chart C is not a key, so it gets a full layout
applySFAutolayout('myModel', lsm, incMap);
```

Omit `viewerSID` for this — it narrows the call to one subviewer, which defeats the purpose. This is the form to use when an edit round touched some charts and left others untouched but messy.

## Incremental layout — single subviewer

Key by the parent chart; target the subchart with `viewerSID`.

```matlab
chartSID    = string(Simulink.ID.getSID(subchartState.Chart));   % key
subchartSID = string(Simulink.ID.getSID(subchartState));         % target
newObjSID   = Simulink.ID.getSID(newObj);

incMap = dictionary;
incMap(chartSID) = {{newObjSID}};
applySFAutolayout('myModel', lsm, incMap, subchartSID);
```

## Layout an AtomicSubchart or AtomicBox

Pass the object's own SID. The function resolves the backend chart internally.

```matlab
% AtomicSubchart
asSID = string(Simulink.ID.getSID(atomicSubchart));
applySFAutolayout('myModel', lsm, dictionary, asSID);

% AtomicBox (same pattern)
abSID = string(Simulink.ID.getSID(atomicBox));
applySFAutolayout('myModel', lsm, dictionary, abSID);
```

For incremental layout of an AtomicSubchart or AtomicBox, key the incMap by the **backend chart**, not the object:

```matlab
backendSID = string(Simulink.ID.getSID(atomicSubchart.Subchart));  % key
asSID      = string(Simulink.ID.getSID(atomicSubchart));           % target

incMap = dictionary;
incMap(backendSID) = {{Simulink.ID.getSID(newObj)}};
applySFAutolayout('myModel', lsm, incMap, asSID);
```

AtomicSubchart and AtomicBox therefore use three different handles for three different jobs:

| Job | Handle |
|-----|--------|
| `viewerSID` (argument 4) | the object's own SID |
| `incMap` key | the backend chart — `.Subchart` |
| Editability check (Step 4) | the backend chart — `.Subchart.Locked` / `.Subchart.Iced` |

----

Copyright 2026 The MathWorks, Inc.

----
