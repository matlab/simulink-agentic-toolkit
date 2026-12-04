# Generated Simulink Behavior Models

`createSimulinkBehavior` makes a Simulink behavior model for a component of a software architecture model.

## Tools

| Task | Tool |
|---|---|
| Make the behavior model (`createSimulinkBehavior`), link a model file (`linkToModel`), save, and run the update diagram | `evaluate_matlab_code` |
| Find the generated blocks and their block IDs | `model_read` with `depth` set to `"inf"` |
| Read block parameters, for example `PortName` and `Element` | `model_query_params` |
| Add, delete, configure, and connect blocks in the behavior model | `model_edit` |

To build the logic inside a function-call subsystem or a Simulink Function block, use the `simulink-build-model` skill.

## Before You Create a Behavior Model

Check these conditions on the component:

1. The component is a leaf: it has no child components. To check, call `model_read` on the architecture model with `depth` `"1"` or more. A component with child components has a `Components` list.
2. The architecture model links to a shared interface dictionary (`.sldd`), and the ports use interfaces from that dictionary.
3. The component has no physical ports and no Stateflow chart behavior. A reference component must not link to a model that contains FMU blocks.
4. You added all the functions of the component, and you set their `Period`. After the component has a behavior model, `addFunction` on the component fails, and the `Period` of a periodic function cannot change (see `software-architecture-workflow.md`, "Setting Function Period").

Use only discrete-time blocks in a behavior model. A continuous block, for example Integrator or Transfer Fcn, gives an error at the update diagram:

- In an export-function model, the update diagram of the behavior model fails: "Export-function model '<model>' does not support block '<block>' because the block has continuous states."
- In a rate-based model, the update diagram of the behavior model passes. The update diagram of the architecture model fails: "The Model block '<block>' references model '<model>', which contains a block with a continuous or fixed-in-minor-step sample time that is not supported in software architecture models."

Use discrete equivalents, for example Unit Delay or Discrete Filter. The generated behavior model has a fixed-step solver.

## Create the Behavior Model

```matlab
% Syntax forms of createSimulinkBehavior, not a script
createSimulinkBehavior(comp, modelName)
createSimulinkBehavior(comp, modelName, BehaviorType=behavior)
```

| Argument | Values | Default |
|----------|--------|---------|
| `Type` | `"ModelReference"` only. In a software architecture model, the Simulink behavior of a component is always a referenced model, so you do not need to set `Type`. | `"ModelReference"` |
| `BehaviorType` | `"RateBased"`, `"ExportFunction"` | Selected from the component. See `export-function-models.md`, "Choose the BehaviorType". |

After `createSimulinkBehavior`, run the update diagram on the architecture model, and save the architecture model with its behavior models (see `software-architecture-workflow.md`, Phases 7 and 8).

## Find the Generated Blocks

Call `model_read` on the behavior model, for example `DiagBehavior.slx`, with `scope` set to `"root"` and `depth` set to `"inf"`. The result gives the block IDs for `model_edit` and `model_query_params`. The block names come from the architecture:

| Architecture element | Generated block | Block name |
|---|---|---|
| Component function | Function-call subsystem, and an Inport that triggers it | Subsystem: function name + `_alg`, for example `sensorRead_10ms_alg`. Inport: function name. |
| Function element on a server port | Simulink Function block | Function element name, for example `readFault` |
| Function element on a client port, `"ExportFunction"` | Function-call subsystem with a Function Caller block inside, and an Inport that triggers it | Subsystem: `call` + element name, for example `callreadFault`. Inport: `call` + element name + `Port`. Function Caller block: element name + ` Caller`. |
| Function element on a client port, `"RateBased"` | Function Caller block at the root | Element name + ` Caller` |
| Server port or client port | Function Element block or Function Element Call block | `Function Element1`, `Function Element Call1`, and so on |
| Data input port | In Bus Element block | `Bus Element In1`, `Bus Element In2`, and so on |
| Data output port | Out Bus Element block | `Bus Element Out1`, `Bus Element Out2`, and so on |

The number in a block name, for example `Function Element1`, does not always agree with the order of the elements in the interface. To find the element of a block, read its `Element` parameter with `model_query_params`.

## Generated Blocks for Each Port Kind

### Server Port

For each function element of the service interface, `createSimulinkBehavior` makes a Simulink Function block and a Function Element block at the root:

```
Root:
├── Function Element block "Function Element1"   (server port DiagProvider, one element)
├── Function Element block "Function Element2"   (server port DiagProvider, the other element)
├── Simulink Function block "readFault"
│   ├── ArgIn "sensorId"
│   ├── ArgOut "code"
│   └── ArgOut "status"
└── Simulink Function block "clearFault"
    ├── ArgIn "faultCode"
    └── ArgOut "result"
```

- The trigger port of each Simulink Function block has `FunctionName` set to the function element name, and `ScopeName` set to the server port name.
- The ArgIn and ArgOut blocks are not connected. Add the logic between them with `model_edit`, in the scope of the Simulink Function block. For example, use `add_block` for a Gain block, then `connect` the ArgIn block to the Gain block and the Gain block to the ArgOut block.
- Do not delete the Function Element blocks. The `Element` parameter of each block gives its function element.

### Client Port

The location of the Function Caller block depends on `BehaviorType`. Component functions do not change it.

With `"ExportFunction"` (the default), each function element gets a function-call subsystem:

```
Root:
├── Function Element Call block "Function Element Call1"   (PortName = client port name)
├── Inport "callreadFaultPort"
└── Function-call subsystem "callreadFault"
    ├── Trigger port (function call)
    └── Function Caller block "readFault Caller"   (input sensorId, outputs code and status, not connected)
```

The architecture also adds an aperiodic function for each called function element to `arch.Functions`, for example `CliComp_callgetLevelPort`.

With `"RateBased"`, the Function Caller block is at the root, with no function-call subsystem:

```
Root:
├── Function Element Call block "Function Element Call1"   (PortName = client port name)
└── Function Caller block "readFault Caller"
```

The inputs and outputs of the Function Caller block are not connected. Connect them to the logic of the component with `model_edit`:

- `"ExportFunction"`: in the scope of the subsystem `call<element>`. This subsystem has only the trigger port and the Function Caller block, with no Inport or Outport blocks.
- `"RateBased"`: in the scope `root`.

The `FunctionPrototype` of a generated Function Caller block has the client port name as a prefix, for example `[code,status] = DiagClient.readFault(sensorId)`. Do not delete the prefix. The prefix connects the caller to the client port.

### Data Port

For each data port, `createSimulinkBehavior` makes one composite Bus Element block. The block carries the full interface as a bus:

```
Root:
├── Bus Element In1    (PortName = SensorIn, OutDataTypeStr = Bus: SensorData)
├── Bus Element In2    (PortName = IMUIn, OutDataTypeStr = Bus: IMUData)
└── Bus Element Out1   (PortName = CmdOut, OutDataTypeStr = Bus: CommandData)
```

| Parameter | Value in the generated block |
|----------|-------|
| `BlockType` | `Inport` or `Outport` |
| `IsBusElementPort` | `on`. This parameter is read-only. It identifies a Bus Element block. |
| `PortName` | The name of the architecture port, for example `SensorIn` |
| `Element` | Empty. The block carries the full bus. |
| `OutDataTypeStr` | `Bus: <interface name>`. The linked dictionary gives the bus type. |

To read these parameters, call `model_query_params` on the block IDs with `params` set to `["PortName","Element","OutDataTypeStr"]`.

The generated blocks are not connected. In an export-function model, connect them to the function-call subsystems (see "Route Data into Function-Call Subsystems").

### Component Function

For each component function, `createSimulinkBehavior` makes a function-call subsystem `<function>_alg` and an Inport `<function>` that triggers it. The subsystem has one `In1` and one `Out1`, with a line from `In1` to `Out1`.

## Edit the Behavior Model with the SATK Tools

### Decompose a Data Port Block into Per-Element Blocks

To connect each element of an interface on its own, replace the composite block with one block for each element. All the blocks for one architecture port must share one root port. `PortName` is the name of that root port. Use `model_edit` in the scope `root` of the behavior model.

**Copy method (recommended).** A copy stays on the root port of the source block, and it keeps the bus type of the port. Thus you do not set `PortName`.

1. Set `Element` on the generated block.
2. For each other element, add a copy with `add_block`. Set `type` to `<behavior model>/<block name>`. Use the model name and the block name, not the block ID.
3. Set `Element` on each copy.

```json
[{"op":"configure","target":"blk_1","params":{"Element":"temperature"}},
 {"op":"add_block","type":"SensorBehavior/Bus Element In1","name":"pressure","ref":"p"},
 {"op":"configure","target":"#p","params":{"Element":"pressure"}}]
```

**Library method.** A new library block joins the root port that has the default name `InBus`. If no such port exists, the block makes a new `InBus` port.

1. Delete the composite block with `delete`.
2. Add one library block for each element, with `Element` set.
3. Set `PortName` on one of the new blocks. This renames the shared port.

```json
[{"op":"delete","target":"blk_1"},
 {"op":"add_block","type":"simulink/Ports & Subsystems/In Bus Element","name":"temperature","ref":"t","params":{"Element":"temperature"}},
 {"op":"add_block","type":"simulink/Ports & Subsystems/In Bus Element","name":"pressure","ref":"p","params":{"Element":"pressure"}},
 {"op":"configure","target":"#t","params":{"PortName":"SensorIn"}}]
```

The new port does not keep the bus type. The blocks have `OutDataTypeStr` set to `Inherit: auto`. The update diagram passes, because the architecture port has the interface.

`PortName` renames the whole port. It does not move a block to a different port. A change of `Port` (the port number) also does not join two ports, because it changes only their order. These steps fail with "The name 'SensorIn' already exists":

- Add a library block while the composite block for `SensorIn` is in the model, then set `PortName="SensorIn"`.
- Rename one library block to `SensorIn`, then add the next library block and set its `PortName="SensorIn"`.

After the decomposition, each block gives the type of its element (for example `double`), not the full bus. For Out Bus Element blocks, use the same steps with the library block `simulink/Ports & Subsystems/Out Bus Element`.

### Route Data into Function-Call Subsystems

In an export-function model, logic at the root is not allowed (see `export-function-models.md`, "Blocks at the Root of an Export-Function Model"). Thus connect the data port blocks to the function-call subsystems.

**Composite block, full bus.** In the scope `root`, connect the composite block to input 1 of the subsystem. Then connect the subsystem output to the Out Bus Element block. Inside the subsystem, use a Bus Selector to get the elements. Set `OutputSignals` of the Bus Selector to the element names, for example `"temperature,pressure"`. The `In1` block of the subsystem needs no bus type.

```json
[{"op":"connect","target":"blk_1.y1 -> blk_4.u1"},
 {"op":"connect","target":"blk_4.y1 -> blk_2.u1"}]
```

**Per-element blocks.**

1. In the scope of the subsystem, add one `Inport` for each other element, and add the logic. If you connect to an input that already has a line, `connect` replaces that line. Thus you can put a block between `In1` and `Out1` with no `disconnect` step.
2. In the scope `root`, connect each element block to its input of the subsystem. A new `Inport` adds an input after the existing inputs (`u2`, `u3`, and so on).
3. Run the update diagram on the behavior model and on the architecture model.

Scope `blk_4` (`controlLoop_alg`):

```json
[{"op":"add_block","type":"Inport","name":"pressure","ref":"ip"},
 {"op":"add_block","type":"Sum","name":"add","ref":"s","params":{"Inputs":"++"}},
 {"op":"connect","target":"blk_5.y1 -> #s.u1"},
 {"op":"connect","target":"#ip.y1 -> #s.u2"},
 {"op":"connect","target":"#s.y1 -> blk_7.u1"}]
```

Scope `root`:

```json
[{"op":"connect","target":"blk_1.y1 -> blk_4.u1"},
 {"op":"connect","target":"blk_11.y1 -> blk_4.u2"}]
```

### Renames

Some renames in the architecture model or in the interface dictionary do not change the behavior models: a client port, a server port, a function element, and a behavior model file. For the steps, see `renaming-with-behavior-models.md`.

## Common Errors

| Error | Cause | Fix |
|-------|-------|-----|
| "Unable to create Simulink behavior for component because it contains child components." | The component is not a leaf. | Create the behavior on each leaf component. |
| "Unable to create Simulink behavior ('<model>') for '<component>' component because '<architecture model>' has locally defined interfaces. Retry createSimulinkBehavior after saving the local interfaces into a shared dictionary." | The interfaces are in the architecture model, not in a shared dictionary. | Link a shared `.sldd` dictionary to the architecture model, and set the interfaces from that dictionary on the ports. |
| "Component <component> will be created as an export-function model because of the following reasons: ... Server ports are only supported in export-function models." (warning) | `BehaviorType="RateBased"` on a component with a server port. | Use `BehaviorType="ExportFunction"`, or do not set `BehaviorType`. |
| "Invalid data type specification in '<behavior model>/<function>/<argument>'." | Before R2026a: a function argument has a value type from the dictionary. | Use `createOwnedType` on the argument (see `client-server-modeling.md`, "Configuring Function Arguments"). |
| `Placing nonvirtual block "<model>/<block>" of type "<type>" at the root level of export-function model "<model>" is not supported.` | A logic block at the root of an export-function model. | Move the block into a function-call subsystem or a Simulink Function block. |
| `In the export-function model "<model>", the root-level Inport block must be connected to an exported function or one of the following blocks: ...` | A line at the root from an In Bus Element block to an Out Bus Element block. A second error says the same for the Outport block. | Route the data through a function-call subsystem. |
| "Export-function model '<model>' does not support block '<block>' because the block has continuous states." | A continuous block in an export-function model. | Use a discrete equivalent. |
| "The Model block '<block>' references model '<model>', which contains a block with a continuous or fixed-in-minor-step sample time that is not supported in software architecture models." | A continuous block in a rate-based model. | Use a discrete equivalent. |
| `'Input Port 1' of block "<model>/Bus Element Out1" specifies a bus object and must receive a bus that matches the specified bus object.` | A signal that is not a bus goes into a composite Out Bus Element block. | Decompose the block into per-element blocks, or connect a bus of the interface type. |
| "Bus element 'f1' accessed by block ... must exist in bus object ..." | A Function Element or Function Element Call block from `model_edit` keeps the default element `f1`. | Set `Element` on the block (see `client-server-modeling.md`, "Tools"). |
| "is unable to call the function ... with scope name ... because the function definition is not found" | A client port has a new name, but the Function Caller prototype has the old name as its prefix. | Update the prefix in each `FunctionPrototype`. See "Rename a Client Port" in `renaming-with-behavior-models.md`. |
| `has function visibility set to "port", it must have an associated Function Element block` | A server port has a new name, but the Simulink Function trigger port has the old name in `ScopeName`. | Update `ScopeName`. See "Rename a Server Port" in `renaming-with-behavior-models.md`. |
| "Bus element ... accessed by block ... must exist in bus object" | A function element has a new name, but the behavior models have the old name. | Update `Element`, `FunctionName`, and `FunctionPrototype`. Or rename the function element in the interface dictionary back to the old name. See "Rename a Function Element" in `renaming-with-behavior-models.md`. |
| "Unable to modify port names for reference component" | A rename through the component port (`comp.getPort(name).Name`) of a component with a behavior model. | Rename through `comp.Architecture.getPort(name).Name`. See "Which Renames Need a Change in the Behavior Model" in `renaming-with-behavior-models.md`. |
| "Unable to find model ... referenced by" | The behavior model file has a new name. | `linkToModel(comp, newName)`. See "Rename a Behavior Model File" in `renaming-with-behavior-models.md`. |

----

Copyright 2026 The MathWorks, Inc.

----
