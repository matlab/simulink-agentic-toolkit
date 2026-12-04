# Export-Function and Rate-Based Models

`createSimulinkBehavior` makes one of two kinds of behavior model for a software architecture component:

- **Rate-based model.** The blocks run at the sample times that you set. Blocks that have a `Sample time` parameter, for example Inport, Subsystem, and Delay, set these rates.
- **Export-function model.** The model has independent functions. You can integrate the code generated from these functions with an external environment and scheduler.

For the blocks that `createSimulinkBehavior` generates, and for the edits with the SATK tools, see `generated-behavior-models.md`.

## Choose the BehaviorType

If you do not set `BehaviorType`, `createSimulinkBehavior` selects it from the component:

| Component | Default `BehaviorType` |
|---|---|
| Has functions (from `addFunction`) | `"ExportFunction"` |
| Has a server port | `"ExportFunction"` |
| Has a client port | `"ExportFunction"` |
| Has only data ports, or no ports | `"RateBased"` |

These rules also apply when you set `BehaviorType`:

- **Server port.** A component with a server port is always an export-function model. If you set `BehaviorType="RateBased"`, MATLAB gives the warning "Component <component> will be created as an export-function model because of the following reasons: ... Server ports are only supported in export-function models." Then it makes an export-function model.
- **Client port.** The default model puts the Function Caller block in a function-call subsystem. To put the Function Caller block at the root, set `BehaviorType="RateBased"`. You can do this only if all the services are synchronous. A client of an asynchronous service (`setAsynchronous(true)`) needs `"ExportFunction"`.

## Functions in an Export-Function Model

An export-function model has two kinds of functions at the root:

- **Callable services.** A client calls a service when it needs the result. A Simulink Function block defines each service. For each function element of the service interface on a server port, `createSimulinkBehavior` makes one Simulink Function block.
- **Scheduled component functions.** An external scheduler calls these functions at a period or at an event. A function-call subsystem defines each function. For each function that `addFunction` adds to the component, `createSimulinkBehavior` makes one function-call subsystem.

In a software architecture, a Function Caller block on a client port calls a service. An external scheduler, for example the scheduler in the generated code, calls a component function.

## Blocks at the Root of an Export-Function Model

This table lists the root blocks that `createSimulinkBehavior` generates:

| Block at the root | Generated from |
|---|---|
| Function-call subsystem | A component function (`addFunction`) |
| Simulink Function block | A function element of the service interface on a server port |
| In Bus Element and Out Bus Element blocks | A data port of the component |
| Inport that sends a function-call trigger | A component function, or a function element on a client port |
| Function Element and Function Element Call blocks | A server port or a client port with a service interface |

You can also add Initialize Function, Reset Function, and Terminate Function blocks for initialization logic. `createSimulinkBehavior` does not generate them. The Simulink documentation also allows other blocks at the root (see "Blocks Allowed at Top Level of Export-Function Models"). Examples are Merge, Data Store Memory, virtual blocks, and blocks with a constant sample time.

Put all the logic inside the function-call subsystems or the Simulink Function blocks. Do not add logic blocks at the root, for example Gain, Sum, Unit Delay, or an atomic or conditionally executed subsystem. A logic block at the root gives this error at the update diagram:

```
Placing nonvirtual block "<model>/<block>" of type "<type>" at the root level of export-function model "<model>" is not supported.
```

## Data Flow in an Export-Function Model

All the data goes through a function-call subsystem:

```
In Bus Element → function-call subsystem (input → logic → output) → Out Bus Element
```

Do not connect an In Bus Element block to an Out Bus Element block at the root. An export-function model gives outputs only when a caller or a scheduler calls a function. A line at the root does not obey this rule. The update diagram then gives the error "... the root-level Inport block must be connected to an exported function or one of the following blocks: ...". This rule also applies to data that goes through with no change, for example the same interface on an input port and an output port.

For the `model_edit` steps that connect the data port blocks to a function-call subsystem, see `generated-behavior-models.md`, "Route Data into Function-Call Subsystems".

## Rate-Based Models

A rate-based model has no rule for the root. You can put logic blocks at the root, because the sample times of the blocks control the execution, not function calls.

The rules for discrete-time blocks apply to the two kinds of model. See `generated-behavior-models.md`, "Before You Create a Behavior Model".

## Related Information

- The generated blocks, their names, the edits with the SATK tools, and the common errors: `generated-behavior-models.md`
- Service interfaces and function prototypes: `client-server-modeling.md`
- When to call `createSimulinkBehavior` in a full build: `software-architecture-workflow.md`, Phase 7

----

Copyright 2026 The MathWorks, Inc.

----
