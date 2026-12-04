# Client/Server Modeling

Service interfaces, client/server connections, and boundary delegation in software architecture models.

## Tools

Add client and server ports with `addPort` in `evaluate_matlab_code`, then set the service interface with `setInterface`. Connect a client port to a server port with `connect`. For components and data ports, use `model_edit` (see `software-architecture-workflow.md`, Phases 3 to 5).

`model_edit` cannot connect client/server ports. On a client or server port block, `configure` with `OutDataTypeStr="Bus: <Interface>"` returns `ok`, but if `Element` of the block has a value, it sets only the type of that element, not the interface of the port. The default value of `Element` is `f1`.

If `model_edit` added the client or server port (a `Function Element` or `Function Element Call` block), `setInterface` also works on that port. But the block keeps the default element `f1`, and the update diagram fails with "Bus element 'f1' ... must exist in bus object '<interface>'". In the scope of the component, use `model_edit` `configure` to set `Element` on the block to the name of the function element.

## Service Interfaces

A service interface defines the functions that a client calls on a server. The server runs the function and returns the results.

To create the dictionary, a service interface, its function elements, and their prototypes, see `software-architecture-workflow.md`, Phase 1.

### Function Prototypes

`setFunctionPrototype` sets the inputs and outputs of a function element. The syntax rules are:

- Put two or more outputs in square brackets: `[out1,out2]=funcName(in1,in2)`
- Write one output with no brackets: `out=funcName(in1)`
- No outputs: `funcName(in1,in2)`
- No inputs: `out=funcName()`
- Inout argument (the same name as an input and an output): `[a,c]=funcName(a,b)`. The function gets `a` and returns the changed `a`.
- `setFunctionPrototype` makes the function arguments from the prototype.

### Configuring Function Arguments

Get an argument that `setFunctionPrototype` made, and give it a type. The example uses `dict` and `clearElem` from `software-architecture-workflow.md`, Phase 1.

To give the argument its own type, use `createOwnedType`. Then set the properties of the type with the setters on the argument:

```matlab
arg = getFunctionArgument(clearElem, "faultCode");
ownedType = createOwnedType(arg, DataType="uint8");
arg.setMinimum("0");
arg.setMaximum("255");
```

In R2026a or later, you can also give the argument a value type from the dictionary. Then more than one argument can use the same set of properties:

```matlab
faultCodeType = addValueType(dict, "FaultCodeType", DataType="uint8");
faultCodeType.setUnits("count");
faultCodeType.setMinimum("0");
faultCodeType.setMaximum("255");
faultCodeType.setDescription("Fault code identifier");

arg = getFunctionArgument(clearElem, "faultCode");
arg.setType(faultCodeType);
```

An argument with a value type from the dictionary uses the properties of that type. On this argument, `setUnits`, `setMinimum`, `setMaximum`, `setComplexity`, `setDimensions`, and `setDescription` change nothing, and they give no error. Set these properties on the value type.

#### FunctionArgument Properties

| Property | Description |
|----------|-------------|
| `Name` | Argument name (from prototype) |
| `Interface` | Parent service interface |
| `Type` | Associated value type |
| `Dimensions` | Size specification |
| `Description` | Documentation string |

#### FunctionArgument Methods

`setName`, `setType`, `setDimensions`, `setUnits`, `setComplexity`, `setMinimum`, `setMaximum`, `setDescription`, `createOwnedType`, `destroy`

### ServiceInterface Object Reference

**Properties:** `Name`, `Elements`, `Description`, `Dictionary`, `Model`, `UUID`, `ExternalUID`

**Methods:** `addElement`, `getElement`, `removeElement`, `setName`, `setDescription`, `moveInterface`, `destroy`

**Stereotype methods:** `applyStereotype`, `getStereotypes`, `removeStereotype`, `changeStereotype`, `hasStereotype`, `setProperty`, `getProperty`, `getPropertyValue`, `getEvaluatedPropertyValue`, `hasProperty`

### FunctionElement Object Reference

**Properties:** `Name`, `Interface`, `FunctionPrototype`, `FunctionArguments`, `Asynchronous`, `ServerResponseNotRequired`, `UUID`, `ExternalUID`

**Methods:** `setFunctionPrototype`, `getFunctionArgument`, `setAsynchronous` (R2022b), `setServerResponseNotRequired` (R2026b), `setName`, `destroy`

### Common Mistakes

- Setting prototype AFTER assigning to a port — the port won't see the updated signature. Set prototype first, then assign interface to port.
- Forgetting to save the dictionary after adding service interfaces — `linkDictionary` on the model won't pick up unsaved changes.
- Using data interface methods on a service interface — `addElement` on a ServiceInterface creates a `FunctionElement`, not a `DataElement`.

## Connections at the Same Level

To get an interface from the linked dictionary, use `getInterface(model.InterfaceDictionary, name)`. For a service interface, it returns a `systemcomposer.interface.ServiceInterface` object. For a data interface, it returns a `systemcomposer.interface.DataInterface` object.

For the steps to add client and server ports and connect them, see `software-architecture-workflow.md`, Phase 4 (ports and interfaces) and Phase 5 (connection). `connect` accepts the client port and the server port in either order.

One server port can serve many client ports. Connect each client port to the same server port with `connect`.

A component can have data ports and client/server ports. Add the data ports with `model_edit`, and the client/server ports with `addPort` (see `software-architecture-workflow.md`, Phase 4).

## Boundary Delegation

A parent component can have a port, and a child component can do the work of that port. Connect the **ArchitecturePort** of the parent (the internal view of the boundary port) to the ComponentPort of the child. `parentComp.getPort("Name")` returns a **ComponentPort** (the external view). `parentComp.Architecture.getPort("Name")` returns the **ArchitecturePort**.

The example parent component `ECU` (block ID `blk_1`) has the data ports `SensorIn` and `CmdOut` and the server port `DiagProvider`. In the scope of the parent, the boundary data ports are Bus Element blocks: `model_read` with the parent's scope gives their IDs, here `blk_2` (`SensorIn`) and `blk_3` (`CmdOut`).

### Data Ports, with model_edit

1. Scope `blk_1`: add the child component.

   ```json
   [{"op":"add_block","type":"SubSystem","name":"Controller","ref":"ch"}]
   ```

2. Scope of the child (from `created`, here `blk_5`): add its data ports, and set the interface on each port.

   ```json
   [{"op":"add_block","type":"simulink/Ports & Subsystems/In Bus Element","name":"SensorIn","ref":"i"},
    {"op":"configure","target":"#i","params":{"OutDataTypeStr":"Bus: SensorData"}},
    {"op":"add_block","type":"simulink/Ports & Subsystems/Out Bus Element","name":"CmdOut","ref":"o"},
    {"op":"configure","target":"#o","params":{"OutDataTypeStr":"Bus: CommandData"}}]
   ```

3. Scope `blk_1`: connect the boundary ports to the child. The boundary input block has the output `y1`, and the boundary output block has the input `u1`.

   ```json
   [{"op":"connect","target":"blk_2.y1 -> blk_5.SensorIn"},
    {"op":"connect","target":"blk_5.CmdOut -> blk_3.u1"}]
   ```

### Client or Server Port, with evaluate_matlab_code

```matlab
model = systemcomposer.loadModel("MyModel");
parentComp = model.lookup(Path="MyModel/ECU");
diagSvc = getInterface(model.InterfaceDictionary, "DiagService");
parentArch = parentComp.Architecture;
child = model.lookup(Path="MyModel/ECU/Controller");
addPort(child.Architecture, "DiagProvider", "server");
child.getPort("DiagProvider").setInterface(diagSvc);
connect(parentArch.getPort("DiagProvider"), child.getPort("DiagProvider"));
```

For a client port, use the same steps with `"client"`.

Get the ArchitecturePort by name, with `parentArch.getPort(name)`. Do not use an index into `parentArch.Ports`, because the index can select the incorrect port when the parent has more than one port.

A parent can delegate its server port to one child, while its children connect to each other with client/server connections at the same level. An example is a coordinator component that has one server port for many internal services.

### Why `[]` Does Not Work

`connect(arch, [], comp)` is for data ports. It matches the ports by name or interface, and the directions must agree (arch in → comp in, comp out → arch out). For client/server ports, it returns with no error, but it makes **no connection**. The ports stay unconnected.

### Why `connect(parentComp.getPort(...), child.getPort(...))` Does Not Work

`parentComp.getPort(...)` returns a ComponentPort (external view). If you connect two ComponentPorts with the same direction (two server ports or two client ports), MATLAB gives the error "incompatible directions". You must use the ArchitecturePort (internal view) from `parentArch.getPort(...)`.

### Find a Missing Delegation

Unconnected client/server ports often show a missing boundary delegation. Call `getUnconnectedPorts` on the architecture of the parent. A missing delegation shows only in that call.

----

Copyright 2026 The MathWorks, Inc.

----
