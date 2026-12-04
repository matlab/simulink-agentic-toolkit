# Renames in Software Architecture Models with Behavior Models

## Which Renames Need a Change in the Behavior Model

Rename a port through the ArchitecturePort, `comp.Architecture.getPort(name)`. On a component with a behavior model, the ComponentPort from `comp.getPort(name)` does not accept a new name. The error is `Unable to modify port names for reference component.` On a component with no behavior model, the two views accept a new name. For the two views, see "Boundary Delegation" in `client-server-modeling.md`.

A port rename also works from the behavior model side: set the `PortName` of the root Function Element or Function Element Call block. System Composer then renames the architecture port. The behavior model needs the same update as for a rename in the architecture model.

Most renames in the architecture model or in the dictionary also change the linked behavior models. 4 renames need a manual change in the behavior model. A test on R2026b gave these results:

| Rename | Manual change in the behavior model |
|--------|-------------------------------------|
| Client port on a component with a behavior model | Yes. See "Rename a Client Port". |
| Server port on a component with a behavior model | Yes. See "Rename a Server Port". |
| Server port on a parent component | No. The port of the child component does not change. |
| Data port on a leaf component or on a parent component | No. The `PortName` of the Bus Element block changes. |
| Component (leaf, parent, client, or server) | No. The link to the behavior model stays. |
| Function element of a service interface | Yes. See "Rename a Function Element". |
| Service interface | No |
| Data interface | No. The type of the Bus Element blocks changes to `Bus: <NewName>`. |
| Behavior model file | Yes. See "Rename a Behavior Model File". |
| Architecture model file | No |

After each rename, run the update diagram.

## Renames with the SATK Tools

Use the SATK tools for the changes in the behavior models of the components. Use `evaluate_matlab_code` only for the steps that no SATK tool can do:

- the update diagram of the architecture model
- the rename of a function element in the interface dictionary
- the `connect` call when a client/server connection is missing
- the save of the models

"Rename a Client Port", "Rename a Server Port", and "Rename a Function Element" give the steps for each rename.

**Update diagram.** To run the update diagram on the architecture model, use this code in `evaluate_matlab_code`. `modelName` is the name of the architecture model:

```matlab
set_param(modelName, SimulationCommand="update");
```

**Find and read the blocks.** To get the IDs of the blocks in a behavior model, call `model_read` on the behavior model with `depth` set to `inf`. The result has the port blocks at the root of the behavior model, the subsystems, and the blocks in each subsystem. To read the parameters of these blocks, call `model_query_params` with the block IDs. Give the names of the parameters, for example `["FunctionPrototype"]`. Do not use `["all"]`, because the result has several hundred lines for each block.

**`model_edit` scope.** Call `model_edit` with the scope of the parent of the block. For a port block at the root of the behavior model, the scope is `root`. For a FunctionCaller block or a trigger port in a subsystem, the scope is the ID of the subsystem.

**Port of a component with no behavior model:** call `model_edit` with the ID of the component as the scope. `configure` the port block with the new `PortName`. `model_read` gives the ID of the port block. The connections and the interface of the port stay.

## Connectors and Port Renames

On a component with a behavior model, a client or server port rename can delete the connector of the port. A test on R2026b gave this result after a load of the model from disk, when the update diagram did not run before the rename. The rename in the architecture model, the rename from the behavior model side, and the rename with `model_edit` gave the same result. The update diagram after the rename gives no error for the missing connector.

Thus, for a client or server port rename:

1. Before you rename the client or server port, run the update diagram on the architecture model. Then the rename keeps the connections of the port.
2. Before you rename the port, call `model_read` on the architecture model, and record the client/server connections of the port.
3. After you rename the port, call `model_read` on the architecture model again. The result must list the connections from step 2, with the new port name. If a connection is missing, connect the two ports again with `connect` in `evaluate_matlab_code`.

"Rename a Client Port" and "Rename a Server Port" include these steps.

## Rename a Client Port

When you rename a client port in the architecture model, and the component has a linked behavior model, you must also update the behavior model. This is the expected behavior.

**What the rename changes**

| Item | After the rename |
|------|------------------|
| Component port and architecture port | New name |
| Connector to the server port | Stays if the update diagram ran before the rename. If not, the rename can delete it (see "Connectors and Port Renames"). |
| `PortName` of the "Function Element Call" Inport in the behavior model | New name (automatic) |
| `FunctionPrototype` of each FunctionCaller in the behavior model | **Old name. Update it.** |

**Error until you update the behavior model**

The update diagram gives this error: `Block "<path>" is unable to call the function "<function>" with scope name "<old port name>" because the function definition is not found.` The same applies to `ExportFunction` and `RateBased` behavior models.

**Steps**

To rename a client port on a component with a behavior model, rename the port in the behavior model with the SATK tools. For the update diagram, the reads, and the `model_edit` scope, see "Renames with the SATK Tools". The example renames the client port `DiagClient` of the component `ECUClient` to `DiagClientNew`. The server port at the other end of the connection is `DiagProvider` on the component `DiagServer`.

1. Run the update diagram on the architecture model, so that the rename keeps the connections of the client port.
2. Call `model_read` on the architecture model. Record the client/server connections of the client port `DiagClient`.
3. Call `model_read` on the behavior model of `ECUClient`, with `depth` set to `inf`. Record the IDs of the Function Element Call blocks of the client port, and of the FunctionCaller blocks. Then call `model_query_params` on the FunctionCaller blocks with `["FunctionPrototype"]`.
4. Call `model_edit` on the behavior model with the scope `root`. `configure` one Function Element Call block of the client port with `PortName` set to `DiagClientNew`. The other Function Element Call blocks of the port, and the port of the architecture model, also get the new name.
5. For each FunctionCaller block, call `model_edit` on the behavior model with the ID of its function-call subsystem as the scope (`root` for a `RateBased` behavior model). `configure` the FunctionCaller block with the new port name before the dot in `FunctionPrototype`. For example, `[faultCode,status] = DiagClient.readFault(sensorId)` becomes `[faultCode,status] = DiagClientNew.readFault(sensorId)`. Do not change the function name after the dot.
6. Run the update diagram on the architecture model again. It must give no error.
7. Call `model_read` on the architecture model. The result must list each connection from step 2, with the client port name `DiagClientNew`. If a connection is missing, connect the client port to the server port again in `evaluate_matlab_code`:

   ```matlab
   model = systemcomposer.loadModel(modelName);
   client = model.lookup(Path=modelName + "/ECUClient");
   server = model.lookup(Path=modelName + "/DiagServer");
   connect(client.getPort("DiagClientNew"), server.getPort("DiagProvider"));
   ```

8. Save the architecture model and the behavior model in `evaluate_matlab_code`:

   ```matlab
   save_system(modelName, SaveDirtyReferencedModels="on");
   ```

## Rename a Server Port

When you rename a server port on a component with a behavior model, you must also update the behavior model. This is the expected behavior.

**What the rename changes**

| Item | After the rename |
|------|------------------|
| Component port and architecture port | New name |
| Connections to the client ports | Stay if the update diagram ran before the rename. If not, the rename can delete them (see "Connectors and Port Renames"). |
| `PortName` of each Function Element block in the behavior model | New name (automatic) |
| `ScopeName` of the trigger port in each Simulink Function block of the behavior model | **Old name. Update it.** |

**Error until you update the behavior model**

The update diagram gives this error: `Because Simulink function "<path>" has function visibility set to "port", it must have an associated Function Element block "<old port name>.<function>" placed at the model root level.`

**Steps**

To rename a server port on a component with a behavior model, rename the port in the behavior model with the SATK tools. For the update diagram, the reads, and the `model_edit` scope, see "Renames with the SATK Tools". The example renames the server port `DiagProvider` of the component `DiagServer` to `DiagProviderNew`. The client port at the other end of the connection is `DiagClient` on the component `ECUClient`. A server port can have connections to more than one client port.

1. Run the update diagram on the architecture model, so that the rename keeps the connections of the server port.
2. Call `model_read` on the architecture model. Record all the client/server connections of the server port `DiagProvider`.
3. Call `model_read` on the behavior model of `DiagServer`, with `depth` set to `inf`. Record the IDs of these blocks:
   - the Function Element blocks of the server port
   - the Simulink Function blocks
   - the trigger port in each Simulink Function block

   Then call `model_query_params` on the trigger ports with `["ScopeName"]`.
4. Call `model_edit` on the behavior model with the scope `root`. `configure` one Function Element block of the server port with `PortName` set to `DiagProviderNew`. The other Function Element blocks of the port, and the port of the architecture model, also get the new name.
5. For each Simulink Function block, call `model_edit` on the behavior model with the ID of the Simulink Function block as the scope. `configure` its trigger port with `ScopeName` set to `DiagProviderNew`.
6. Run the update diagram on the architecture model again. It must give no error.
7. Call `model_read` on the architecture model. The result must list each connection from step 2, with the server port name `DiagProviderNew`. If a connection is missing, connect the client port to the server port again in `evaluate_matlab_code`. Do this for each client port of a missing connection:

   ```matlab
   model = systemcomposer.loadModel(modelName);
   client = model.lookup(Path=modelName + "/ECUClient");
   server = model.lookup(Path=modelName + "/DiagServer");
   connect(client.getPort("DiagClient"), server.getPort("DiagProviderNew"));
   ```

8. Save the architecture model and the behavior model in `evaluate_matlab_code`:

   ```matlab
   save_system(modelName, SaveDirtyReferencedModels="on");
   ```

## Rename a Function Element

When you rename a function element in a service interface, the interface dictionary changes, but the behavior models do not change. You must update the behavior model of each component with a port of this service interface.

**What the rename changes**

| Item | After the rename |
|------|------------------|
| Function element in the interface dictionary | New name |
| Client/server connections | Stay |
| `Element` of the Function Element block (server) and of the Function Element Call block (client) | **Old name. Update it.** |
| `FunctionName` of the trigger port in the Simulink Function block (server) | **Old name. Update it.** The `FunctionPrototype` of the trigger port changes when you update `FunctionName`. |
| Function name in the `FunctionPrototype` of the FunctionCaller block (client) | **Old name. Update it.** |
| Names of the Simulink Function blocks and FunctionCaller blocks | Old name. This gives no error. |

**Error until you update the behavior models**

The update diagram gives this error: `Bus element '<old function name>' accessed by block '<path>' must exist in bus object '<service interface>'.`

**Two fixes**

If you find this error, and the user did not ask for the rename, two fixes are possible:

- Update the behavior models to the new name, with the steps below.
- Rename the function element in the interface dictionary back to the old name. This is one change, and the behavior models do not change.

Give the two fixes to the user, and ask which name to keep.

**Steps**

To rename a function element, rename it in the interface dictionary with `evaluate_matlab_code`. Then update the behavior models with the SATK tools. For the update diagram, the reads, and the `model_edit` scope, see "Renames with the SATK Tools". The example renames the function element `readFault` of the service interface `DiagService` to `readFaultNew`. The server component is `DiagServer` with the server port `DiagProvider`. The client component is `ECUClient` with the client port `DiagClient`.

1. Rename the function element in the interface dictionary, and save the dictionary, in `evaluate_matlab_code`:

   ```matlab
   dict = systemcomposer.openDictionary("DiagInterfaces.sldd");
   svc = getInterface(dict, "DiagService");
   svc.getElement("readFault").Name = "readFaultNew";
   save(dict);
   ```

2. For each component with a port of `DiagService`, call `model_read` on its behavior model, with `depth` set to `inf`. Record the IDs of the blocks that use the function element. Then call `model_query_params` on these blocks:
   - Server behavior model: `["Element"]` on the Function Element blocks, and `["FunctionName"]` on the trigger ports in the Simulink Function blocks.
   - Client behavior model: `["Element"]` on the Function Element Call blocks, and `["FunctionPrototype"]` on the FunctionCaller blocks.
3. In the behavior model of `DiagServer`:
   - Call `model_edit` with the scope `root`. `configure` the Function Element block with `Element` equal to `readFault`: set `Element` to `readFaultNew`.
   - Call `model_edit` with the ID of the Simulink Function block of `readFault` as the scope. `configure` its trigger port with `FunctionName` set to `readFaultNew`.
4. In the behavior model of `ECUClient`:
   - Call `model_edit` with the scope `root`. `configure` the Function Element Call block with `Element` equal to `readFault`: set `Element` to `readFaultNew`.
   - Call `model_edit` with the ID of the function-call subsystem of the FunctionCaller block as the scope (`root` for a `RateBased` behavior model). `configure` the FunctionCaller block with the new function name after the dot in `FunctionPrototype`. For example, `[faultCode,status] = DiagClient.readFault(sensorId)` becomes `[faultCode,status] = DiagClient.readFaultNew(sensorId)`. Do not change the port name before the dot.
5. Run the update diagram on the architecture model. It must give no error.
6. Save the architecture model and the behavior models in `evaluate_matlab_code`:

   ```matlab
   save_system(modelName, SaveDirtyReferencedModels="on");
   ```

## Rename a Behavior Model File

When you save a behavior model with a new name and delete the old file, the component still refers to the old behavior model. No SATK tool links a component to a model, so use `evaluate_matlab_code`.

**What the rename changes**

| Item | After the rename |
|------|------------------|
| Reference of the component to the behavior model | **Old file name. Link the component to the new model.** |
| Interfaces of the component ports | None, until you link the component to the new model |

**Error until you link the component**

The update diagram gives this error: `Unable to find model '<old model name>' referenced by '<path>'.`

**Steps**

The example links the component `DiagServer` to the renamed behavior model `DiagServerBehaviorNew`.

1. In `evaluate_matlab_code`, link the component to the new behavior model, and check the interfaces of its ports. Then run the update diagram on the architecture model, and save the architecture model:

   ```matlab
   model = systemcomposer.loadModel(modelName);
   comp = model.lookup(Path=modelName + "/DiagServer");
   linkToModel(comp, "DiagServerBehaviorNew");

   % Each port of the component must have its interface again
   assert(all(arrayfun(@(p) strlength(p.ArchitecturePort.InterfaceName) > 0, comp.Ports)));
   set_param(modelName, SimulationCommand="update");
   save_system(modelName, SaveDirtyReferencedModels="on");
   ```

----

Copyright 2026 The MathWorks, Inc.

----
