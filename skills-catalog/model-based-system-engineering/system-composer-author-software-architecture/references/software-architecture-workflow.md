# Software Architecture Workflow

End-to-end workflow for building a software architecture model from scratch (top-down approach).

## Phase 0: Propose Architecture Design

Before building, propose the full architecture design and confirm with the user:

1. **Components** — names, roles, responsibilities
2. **Data interfaces** — interface names and their elements (signals/fields)
3. **Service interfaces** — interface names, function elements, and prototypes
4. **Ports and connectivity** — which component gets which ports (in/out/client/server), and how they connect

Do not assume the decomposition or interface design — the user may have specific components, signals, or service contracts in mind.

## Phase 1: Dictionary and Interfaces

Create a shared interface dictionary first — this is required before Simulink behavior creation.

```matlab
%% Create shared dictionary
dict = systemcomposer.createDictionary("SWInterfaces.sldd");

%% Data interfaces (for data flow between components)
sensorIface = addInterface(dict, "SensorData");
addElement(sensorIface, "temperature");
addElement(sensorIface, "pressure");

%% Service interfaces (for client/server function calls)
diagSvc = addServiceInterface(dict, "DiagService");
readElem = addElement(diagSvc, "readFault");
setFunctionPrototype(readElem, "[code,status]=readFault(sensorId)");
clearElem = addElement(diagSvc, "clearFault");
setFunctionPrototype(clearElem, "result=clearFault(faultCode)");

save(dict);
```

## Phase 2: Create Model and Link Dictionary

```matlab
%% Create software architecture model
model = systemcomposer.createModel("MySWArch", "SoftwareArchitecture");
linkDictionary(model, "SWInterfaces.sldd");
arch = model.Architecture;
```

## Phase 3: Add Components

Use `model_edit`. A component is a `SubSystem` block. Call `model_edit` with `model="MySWArch"`, `scope="root"`, and `layout_mode="full"`:

```json
[{"op":"add_block","type":"SubSystem","name":"SensorManager","ref":"sm"},
 {"op":"add_block","type":"SubSystem","name":"DiagEngine","ref":"de"},
 {"op":"add_block","type":"SubSystem","name":"BodyController","ref":"bc"}]
```

The response gives the block ID of each `ref` in `created`, for example `sm: blk_1`. The next calls use these IDs. The examples below use `blk_1` (SensorManager), `blk_2` (DiagEngine), and `blk_3` (BodyController).

**Child components.** Use this step only if the design has a parent component. Call `model_edit` with the parent's block ID as the `scope`, and add `SubSystem` blocks in the same way. A parent component gets no behavior model (Phase 7). This example has no parent component.

## Phase 4: Add Ports and Assign Interfaces

**Data ports, with `model_edit`.** In the scope of each component, add an `Out Bus Element` or `In Bus Element` block. The block name becomes the port name. Set the data interface with `configure` and `OutDataTypeStr`.

Scope `blk_1` (SensorManager):

```json
[{"op":"add_block","type":"simulink/Ports & Subsystems/Out Bus Element","name":"SensorOut","ref":"p"},
 {"op":"configure","target":"#p","params":{"OutDataTypeStr":"Bus: SensorData"}}]
```

Scope `blk_3` (BodyController):

```json
[{"op":"add_block","type":"simulink/Ports & Subsystems/In Bus Element","name":"SensorIn","ref":"p"},
 {"op":"configure","target":"#p","params":{"OutDataTypeStr":"Bus: SensorData"}}]
```

**Client and server ports, with `evaluate_matlab_code`.** Add these ports with `addPort`, and set the service interface with `setInterface`. A port from `addPort` needs no more steps. `model_edit` cannot connect these ports (Phase 5). First get the components that `model_edit` made:

```matlab
%% Get the components that model_edit made
model = systemcomposer.loadModel("MySWArch");
arch = model.Architecture;
sensorMgr = model.lookup(Path="MySWArch/SensorManager");
diagEngine = model.lookup(Path="MySWArch/DiagEngine");
bodyCtrl = model.lookup(Path="MySWArch/BodyController");
diagSvc = getInterface(model.InterfaceDictionary, "DiagService");

%% Client/server ports
addPort(diagEngine.Architecture, "DiagProvider", "server");
addPort(bodyCtrl.Architecture, "DiagClient", "client");
diagEngine.getPort("DiagProvider").setInterface(diagSvc);
bodyCtrl.getPort("DiagClient").setInterface(diagSvc);
```

## Phase 5: Connect Components

**Data connection, with `model_edit`.** Scope `root`. Use the block IDs and the port names:

```json
[{"op":"connect","target":"blk_1.SensorOut -> blk_3.SensorIn"}]
```

**Client/server connection, with `evaluate_matlab_code`:**

```matlab
connect(bodyCtrl.getPort("DiagClient"), diagEngine.getPort("DiagProvider"));
```

## Phase 6: Add Functions

Create only functions for periodic or event-driven execution. Do not create initialization functions. A function from `addFunction` is a scheduled entry point. A periodic function runs at each period. An aperiodic function (`Period` set to `"-1"`) runs when a caller calls it. For the initialization order, use `arch.Initialization` (Phase 9).

```matlab
%% Functions are scheduled execution entry points
funcs1 = addFunction(sensorMgr.Architecture, "sensorRead_10ms");
funcs2 = addFunction(diagEngine.Architecture, "diagRun_50ms");
funcs3 = addFunction(bodyCtrl.Architecture, "bodyRun_10ms");
```

### Function Object Properties

| Property | Description |
|----------|-------------|
| `Name` | Function name |
| `Period` | Sample time (string) |
| `ExecutionOrder` | Execution order (integer, read-only). To change it, use `increaseExecutionOrder` or `decreaseExecutionOrder`. |
| `Component` | Owning component (read-only, set by `addFunction` target) |
| `Parent` | Parent architecture |
| `Model` | Parent model |

### Setting Function Period

Each function has a `Period` property controlling its sample time:

```matlab
%% Periodic functions — set period in seconds
funcs1.Period = "0.01";   % 10ms
funcs2.Period = "0.05";   % 50ms
funcs3.Period = "0.01";   % 10ms
```

Period values:
- `"0.01"`, `"0.05"`, etc. — periodic execution at the specified rate
- `"-1"` — aperiodic (event-driven, triggered by function calls). Use for legitimate event-driven execution, NOT for initialization. For the initialization order, use `arch.Initialization` (Phase 9).
- Can also use MATLAB variable names as strings (e.g., `"Ts"`)

Add all functions, and set their `Period`, before you call `createSimulinkBehavior` on the component (Phase 7). After the component has a behavior model:

- `addFunction` on the component gives "Adding a function to behavior components is not supported."
- A change of `Period` on a periodic function gives "Unable to set the period of function <name> because it has a periodic sample time." You can still change `Period` of an aperiodic function (`"-1"`).

To change `Period`, use the handle from `addFunction`, or get the function from `arch.Functions` of the root architecture. The functions in `comp.Architecture.Functions` are read-only. A change gives "Modifying a function of a component architecture is not supported."

### Multi-Rate Functions

A single component can have multiple functions at different rates. Execution order is global across all components:

```matlab
%% Multi-rate: fast loop (10 ms) and slow loop (50 ms) on SensorManager
fastFuncs = addFunction(sensorMgr.Architecture, ["sensorScale_10ms", "sensorCheck_10ms"]);
slowFunc = addFunction(sensorMgr.Architecture, "sensorLog_50ms");
fastFuncs(1).Period = "0.01";
fastFuncs(2).Period = "0.01";
slowFunc.Period = "0.05";
```

### Function Groups (R2026a)

Group functions by period to reduce the number of scheduled entries. A function group is itself a `systemcomposer.arch.Function` object with a `ComponentFunctions` property listing its members. Call `createFunctionGroup` on the root architecture (`arch`). A call on a component architecture gives an error. `createFunctionGroup` and `add` make the function handles that you give them invalid. After these calls, get the member handles from `sensorGroup.ComponentFunctions`. `add` has no output argument.

```matlab
%% Create a function group from functions with the same period
sensorGroup = arch.createFunctionGroup("SensorFast_10ms", [funcs1, funcs3]);

%% Add a function to an existing group
newFunc = addFunction(sensorMgr.Architecture, "sensorFilter_10ms");
newFunc.Period = "0.01";
sensorGroup.add(newFunc);   % newFunc is now invalid

%% Inspect group members
members = sensorGroup.ComponentFunctions;
{members.Name}

%% Remove a function from a group (use a handle from ComponentFunctions)
sensorGroup.remove(members(strcmp({members.Name}, "bodyRun_10ms")));

%% Dissolve a group entirely (functions remain, sensorGroup is invalid after this)
sensorGroup.ungroup();
```

### Automatic Execution Ordering

When `OrderFunctionsByDependency` is `"on"`, the framework orders the functions by their data flow dependencies. Then `increaseExecutionOrder` and `decreaseExecutionOrder` give an error. Set and read the setting with `set_param` and `get_param` in `evaluate_matlab_code`. `OrderFunctionsByDependency` is a model parameter, not a parameter of the configuration set. Thus `model_query_params` cannot read it with the target `config:<model>`.

```matlab
%% Enable auto-ordering (respects data flow dependency chain)
set_param("MySWArch", OrderFunctionsByDependency="on");
get_param("MySWArch", "OrderFunctionsByDependency")   % check the setting

%% Disable to allow manual reordering
set_param("MySWArch", OrderFunctionsByDependency="off");
funcs = arch.Functions;
names = string({funcs.Name});
increaseExecutionOrder(funcs(names == "diagRun_50ms"));   % runs later
decreaseExecutionOrder(funcs(names == "bodyRun_10ms"));   % runs earlier
```

Get each function by its name from `arch.Functions`. Do not use an index, because the list can change. A client port adds an aperiodic function to the list, and a function group replaces its members with the group. `Name` is a `char` value, so compare with `string({funcs.Name})`. `increaseExecutionOrder` moves a function later in the order, and `decreaseExecutionOrder` moves it earlier. For a function that is already first or last, the call gives only a warning. To change the order of the functions inside a function group, use the handles from `group.ComponentFunctions`.

## Phase 7: Simulink Behavior (Leaf Components)

Create a Simulink behavior only on a leaf component. If the component has child components, `createSimulinkBehavior` gives the error "Unable to create Simulink behavior for component because it contains child components." To check, call `model_read` on the architecture model with `depth` set to `"1"` or more. A component that has child components has a `Components` list. A component that already has a behavior model is in `ReferenceComponents`. With `depth` `"0"`, the child components are not visible.

```matlab
%% Server components use ExportFunction
createSimulinkBehavior(diagEngine, "DiagEngineBehavior", BehaviorType="ExportFunction");

%% Other components can use RateBased or ExportFunction.
%% A client of an asynchronous service needs ExportFunction.
createSimulinkBehavior(sensorMgr, "SensorManagerBehavior");
createSimulinkBehavior(bodyCtrl, "BodyControllerBehavior");
```

## Phase 8: Update Diagram and Save

`model_edit` applies a layout after each call. Thus you do not need `Simulink.BlockDiagram.arrangeSystem`.

```matlab
%% Update diagram — populates arch.Initialization
set_param("MySWArch", SimulationCommand="update");

%% Save after the update diagram, with the referenced behavior models
save_system("MySWArch", SaveDirtyReferencedModels="on");
```

Save after the update diagram. The update diagram can make a behavior model dirty, for example the behavior model of a component with a stereotype. Then `save_system` without `SaveDirtyReferencedModels="on"` fails with an error about dirty referenced models.

**Important:** `arch.Functions` lists the functions after `addFunction`. It does not need the update diagram. `arch.Initialization` is empty until the update diagram. `ExecutionOrder` is read-only. To change the function order, use `increaseExecutionOrder` and `decreaseExecutionOrder`.

Always run the update diagram after the build, also when the model has no behavior models. The update diagram finds interfaces that do not agree on the two ends of a connection. If the model has no behavior models and no root ports, and it has no other problem, the update diagram gives this error: "Architecture model '<model>' contains no components or all components are virtual. Adding behavior to components or root inputs or outputs may resolve this issue." This error does not show a problem in the model.

## Phase 9: Set Initialization Order (Optional)

After updating the diagram, each component with Simulink behavior gets an `InitializeFunction` entry. `InitializeFunction` properties: `Component`, `Order`, `Model`, `Parent`, `UUID` (no `Name` — use `Component.Name`).

The initialization order and the function order are two separate lists. `decreaseExecutionOrder` does not change the initialization order. To change the initialization order, use `increaseOrder` and `decreaseOrder` on `arch.Initialization`.

`OrderFunctionsByDependency` does not block the initialization order. When the setting is `"on"`, `increaseExecutionOrder` and `decreaseExecutionOrder` give an error, but `increaseOrder` and `decreaseOrder` on `arch.Initialization` work.

```matlab
initFuncs = arch.Initialization;
%% Inspect initialization order
for i = 1:numel(initFuncs)
    fprintf("%d. %s\n", initFuncs(i).Order, initFuncs(i).Component.Name);
end

%% Select the entries by component name, not by index
names = arrayfun(@(f) string(f.Component.Name), initFuncs);

%% Move a component earlier in initialization
decreaseOrder(initFuncs(names == "SensorManager"));
%% Move a component later in initialization
increaseOrder(initFuncs(names == "BodyController"));
```

Each call moves the entry one place. For an entry that is already first or last, the call gives only a warning.

## Phase 10: Verify

```matlab
%% Unconnected component ports in all layers, and root boundary ports (R2025a+)
ports = getUnconnectedPorts(arch);
{ports.Name}
```

Examine the structure with the `model_read` MCP tool: `model` `MySWArch`, `scope` `root`, `depth` `1`. It shows the components, their ports, and the connections. The result has `SimulinkSubdomain: SoftwareArchitecture`. A component with a behavior model is in `ReferenceComponents`, with no ports, but its connections are in `Connections`. It does not show the functions.

Also check for unconnected ports with the `model_check` MCP tool. Set `model` to `MySWArch`, `scope` to `root`, and `checks` to `["unconnected_ports"]`. For the ports that `model_check` reports but that are not a problem, see "Verification" in `SKILL.md`.

----

Copyright 2026 The MathWorks, Inc.

----
