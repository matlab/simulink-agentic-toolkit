# Model Attachment

Attach a Simulink Data Dictionary to a model after a successful import. Skip this entire procedure if no model was specified by the user.

## Preflight — during Phase 1 (Ingest)

Both checks below run in **Phase 1**, before any mapping is confirmed or any entry is written, and their result is reported alongside the data sample. A dictionary conflict discovered after Phase 4 is too late for the user to act on.

### 1. Check if model is loaded:

```matlab
bdIsLoaded('modelName')
```

- If `0` (not loaded): load it with `load_system('modelName')`. Use `load_system`, not `open_system`: the preflight only needs the model in memory, and `open_system` opens an editor window, which blocks when MATLAB has no display. If this fails (model not on path), inform the user: "Model 'modelName' could not be opened — import will proceed without attachment. ([error])" Continue with import; skip attachment at the end.
- If `1` (already loaded): no action needed.

### 2. Check current dictionary attachment:

`model_query_params` cannot read `DataDictionary`: its `config:` target reads the active configuration set, and `DataDictionary` is a model-level parameter (it returns `PARAM_NOT_FOUND`). Read it with `get_param` through `evaluate_matlab_code`:

```matlab
get_param('modelName', 'DataDictionary')
```

- **Empty string** (`''`): model has no dictionary attached. Proceed — will attach after import.
- **Same as target dictionary** (string comparison on base filename): inform the user: "modelName already uses target.sldd — no attachment change needed." Skip attachment at the end; import proceeds normally.
- **Different dictionary**: warn the user, naming both: "modelName currently uses otherDict.sldd — it stays attached unless you confirm replacing it with target.sldd." Do not wait: keep the existing attachment, import and save, then skip attachment and end by asking whether to replace it. A request to import, to attach, or not to ask is not a yes; an explicit instruction to replace the attached dictionary is — then attach without asking.
  - User instructs the replacement (in the request or a follow-up) → attach target.sldd (step 3), then save the model (step 4).
  - Otherwise → inform: "Import completed and saved. modelName keeps its existing dictionary, otherDict.sldd."

## After Successful Import Execution

### 3. Attach the dictionary:

Use the `model_edit` tool with a `configure` operation on the model's `config:` target:

- `model`: `modelName.slx`
- `scope`: `root`
- `operations`: `[{"op":"configure","target":"config:modelName","params":{"DataDictionary":"target.sldd"}}]`
- `layout_mode`: `incremental`

Use the dictionary's base filename (no path components). Confirm the attachment by reading `DataDictionary` back as in step 2.

If the attachment fails unexpectedly, inform the user: "Dictionary attachment failed: [error]. The import completed successfully — you can attach manually with `set_param('modelName', 'DataDictionary', 'target.sldd')`."

### 4. Save the model and report:

Save the model with `save_system('modelName')` (the dictionary was already saved in Phase 4), then report:

```
Import complete. target.sldd is now attached to modelName.
Saved: target.sldd and modelName.slx.
```

If the save fails, say the attachment is not saved and give the error.

## Rules

- Save the model after a successful attachment; never save it when the attachment was skipped or failed
- Attachment only occurs after import execution completes (not on user abort or total failure where no items were imported). Partial success is sufficient.
- If `load_system` or the attachment fails, always complete the import — attachment is a convenience feature that must not block the core workflow
- Simulink libraries are treated identically to models (they support the `DataDictionary` parameter)

----

Copyright 2026 The MathWorks, Inc.

----
