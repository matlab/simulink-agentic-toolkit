# Custom Table Parameters

Load when a mask needs a `customtable` parameter (multi-row, multi-column data), when writing callbacks that react to table edits, or when auditing code that uses the custom table API.

## Mental Model

A custom table has two layers. Every API belongs to one of them.

| | Parameter (value + column schema) | Dialog table (rows, cells, selection) |
|---|---|---|
| What it is | A cell-array string, e.g. `"{'Car','Private','10','off'; 'Bus','Commercial','50','on'}"`, plus the column definitions | Row and cell objects built from the value when the dialog opens |
| Exists | Always | **Only while the mask dialog is open** |

| API group | APIs | With the dialog closed |
|---|---|---|
| Value / schema | the mask parameter value, `tableParam.Value`, `addRow`, `insertRow`, `removeRow`, `swapRows`, `setValue`, `getValue`, `getNumberOfRows`, `addColumn`, `insertColumn`, `removeColumn`, `getColumn`, `getNumberOfColumns`, `Columns(i).<Prop>` | Work on the stored value/schema |
| Dialog-only (UI state) | `getTableCell`, `setTableCell`, `getChangedCells`, `getSelectedRows` | **Silent no-op or `[]`** — no error |
| Dialog-open only | `setData` | **Silent no-op** — value unchanged |

Use dialog-only APIs and `setData` only in parameter callbacks or code that runs while the dialog is open.

## Best Practices

**Value and rows**
- **Read and write the whole value as the mask parameter value.** Use `tableParam.Value = ...` only when the table callback must not run. Avoid `setData`.
- **Cell and row edits change the parameter value, not just the dialog.** `setValue`, `addRow`, `insertRow`, `removeRow`, `swapRows`, and a `Value` set through `setTableCell` all write the stored value (pending until Apply while the dialog is open).
- **Supply one value per column, including invisible (`Visible = 'off'`) columns, when adding rows.** `addRow` / `insertRow` / setting the value on the mask parameter error otherwise.
- **Validate tables in mask initialization** — constraints do not support custom tables (see **Validation**).
- **Add and remove rows only in response to a user action** — typically mask action buttons ("Add row", "Remove selected" using `getSelectedRows`). Never add or remove rows unconditionally in init or callbacks: they run repeatedly (dialog open, Apply, update), so the table grows or shrinks on every run.

**Columns** (library authors especially)
- **Keep the column set fixed.** Adding or removing columns at run time is possible only from mask init of a self-modifiable mask, and is discouraged: the logic is hard to follow and can leave the value inconsistent with the columns (row lengths, popup options).
- **Change column properties instead of columns.** Toggling `Columns(i).Visible` or changing `TypeOptions` / `Enabled` is much safer than adding or removing columns. Invisible columns still take part in everything (value, evaluation, mask workspace); code that reads the table must expect them.
- **When the table layout depends on another parameter:** if the layouts differ in a few columns, toggle those columns' `Visible` from the controlling parameter's callback. If they differ substantially, use the **multi-table approach** — one `customtable` parameter per layout, only one active at a time. Use it only when the column structures are very different, and for at most 3–4 layouts; otherwise use one table with the superset of columns and toggle column `Visible`.
  - From the controlling parameter's callback, set `Visible = 'off'` on every inactive table and `Visible = 'on'` on the active one. Change no other attribute.
  - **Don't use `ReadOnly` or `Hidden` to deactivate a table.** On a library-linked instance, attribute changes made by a callback are not saved — after reload the library's values apply until a callback runs again. That is harmless for `Visible`, which only affects the dialog and is re-applied when the dialog opens, but unsafe for `ReadOnly` and `Hidden`, which reach beyond the dialog. Both also error on linked instances unless the mask is self-modifiable, and `ReadOnly = 'on'` forces `NeverSave = 'on'` (the table's data is not saved) and `Enabled = 'off'`.
  - **Caveat — the inactive table is still live.** Its value is saved, evaluated, and in the mask workspace, and users can still set its value on the mask parameter from the command line. All mask code must therefore work on the active table only.
  - **Resolve the active table in one place — don't hardcode table names.** Map the controlling parameter to the active table's name in one helper, and use it in mask init, table callbacks, and button callbacks:
    ```matlab
    function name = activeTable(sensorType)        % static method of the callback-file class
        if strcmp(sensorType, 'Analog')
            name = 'analogTable';
        else
            name = 'digitalTable';
        end
    end

    % Mask init (sensorType has Evaluate = 'off')
    ws  = maskInitContext.MaskWorkspace;
    tbl = ws.get(my_cb.activeTable(ws.get('sensorType')));

    % Callbacks
    activeName   = my_cb.activeTable(get_param(callbackContext.BlockHandle, 'sensorType'));
    tableControl = maskObj.getDialogControl(activeName);
    ```
  - Keep valid data in every table: an evaluation error in an invisible table makes mask init skip without any error.
  - Toggling a table's `Visible` works on library-linked instances, self-modifiable or not.
  - After a model loads, a linked instance shows the library's `Visible` values until a callback runs. Update, simulation, and code generation run the parameter callbacks before mask init, so compiled results always see the right state — but code that reads `Visible` right after load does not. Never branch on `Visible`; branch on the controlling parameter (the `activeTable` helper).
- **On library links,** column property changes from a callback work only when the mask is self-modifiable; otherwise only parameter-level `Visible` works — see **Library Links**.

**Cells**
- **Keep `Type` and `TypeOptions` uniform down a column.** Change them on the column (`Columns(i).TypeOptions`), not per cell. Per-cell `Type` / `TypeOptions` only if absolutely necessary.
- **Use `setTableCell` mainly for per-cell `Enabled`** — e.g. making a cell read-only based on another cell in its row. Otherwise avoid `getTableCell` / `setTableCell`.

## Create the Table and Columns

```matlab
maskObj      = Simulink.Mask.get(blk);
tableParam   = maskObj.addParameter('Name', 'vehicleDetails', 'Type', 'customtable', 'Prompt', 'Vehicles', 'Value', '{}');
tableControl = maskObj.getDialogControl('vehicleDetails');   % Simulink.dialog.parameter.CustomTable
```

Set `Value` to `'{}'` when you create the table. Otherwise it starts as `'[]'`, which evaluates to a 0×0 double instead of an empty cell — code that expects a cell needs a special case.

All table operations go through `tableControl`, except whole-value get/set (`tableParam.Value`, or the mask parameter value). Evaluation is controlled per column, not on the parameter.

All examples use this layout:

| Col | Name | Type | Notes |
|---|---|---|---|
| 1 | Vehicle | edit | |
| 2 | Class | popup | options change via callback |
| 3 | Count | edit | `Evaluate = 'on'`; read-only unless Interstate is checked (callback) |
| 4 | Interstate | checkbox | drives column 3 `Enabled` and column 2 options |

**Column types:** `edit`, `popup`, `combobox`, `checkbox`. Define columns before adding rows.

```matlab
tableControl.addColumn('Name', 'Vehicle',    'Type', 'edit');
tableControl.addColumn('Name', 'Class',      'Type', 'popup', 'TypeOptions', {'Private', 'Commercial'});
tableControl.addColumn('Name', 'Count',      'Type', 'edit',  'Evaluate', 'on');
tableControl.addColumn('Name', 'Interstate', 'Type', 'checkbox');

tableControl.insertColumn(2, 'Name', 'Size', 'Type', 'combobox', 'TypeOptions', {'S', 'M', 'L'});   % same name-value pairs as addColumn
tableControl.removeColumn(2);
n = tableControl.getNumberOfColumns();
```

**Column properties** — `Name`, `Type`, `Enabled`, `Visible`, `Width`, `Evaluate`, `TypeOptions` (popup/combobox only); all settable after creation:

```matlab
col = tableControl.getColumn(2);                                  % or tableControl.Columns(2)
tableControl.Columns(1).Width       = 150;
tableControl.Columns(2).TypeOptions = {'Private', 'Commercial', 'Gov'};
tableControl.Columns(3).Visible     = 'off';
tableControl.Columns(4).Enabled     = 'off';                       % cells in this column not editable
```

`Visible` is the only visibility control for a column, and cells have none. A column has no `Hidden` (a mask parameter has both `Visible` and `Hidden`). A column with `Visible = 'off'` is only removed from the dialog: it stays in the value, is evaluated, and appears in the mask workspace. To make a single cell non-editable, use per-cell `Enabled`.

Changing a column's `Type` does not convert existing cell values — update the value yourself.

**Table options** (saved with the model):

```matlab
tableControl.ShowFilter  = 'on';   % filter box above the table   (default 'on')
tableControl.Sortable    = 'on';   % sort by clicking a header    (default 'off')
tableControl.Multiselect = 'on';   % select multiple rows         (default 'on')
```

On library-linked instances, column changes error — see **Library Links**.

## Read and Write the Value

**Format:** a MATLAB cell-array literal as a string. Columns separated by `,`, rows by `;`. Every cell is a quoted string, including numbers and checkbox states (`'on'` / `'off'`). Empty table: `'{}'`. Escape `'` inside cell text as `''`.

Example value of `vehicleDetails`: `"{'Car','Private','10','off'; 'Bus','Commercial','50','on'}"`. Set it like any mask parameter value, or through the mask object:

```matlab
tableParam.Value = "{'Car','Private','10','off'}";
% In a callback or mask init — the value as an N×M cell of char:
data = eval(get_param(gcb, 'vehicleDetails'));
```

Parse with `eval` and compare cells — never string-compare. The value's formatting depends on the last setter (`{'a','b'}` vs `{ 'a', 'b' }`).

**Row and cell operations** (`[row col]`, 1-based; work with the dialog open or closed):

```matlab
tableControl.addRow('Van', 'Private', '15', 'off');          % one value per column, in column order
tableControl.insertRow(2, 'Jeep', 'Private', '5', 'off');
tableControl.removeRow(2);
tableControl.swapRows(1, 2);
n   = tableControl.getNumberOfRows();
val = tableControl.getValue([2 1]);
tableControl.setValue([1 3], '20');
```

**Validation:** setting the value on the mask parameter rejects a row with the wrong number of values; `addRow` / `insertRow` check the argument count. Popup values are **not** checked against `TypeOptions` — by any setter. If they matter, check them in mask init (see **Validation**).

| Context | Use | Avoid |
|---|---|---|
| Script / command line (dialog closed) | the mask parameter value, `tableParam.Value`, row/cell ops | `setData`, dialog-only APIs |
| Parameter callback | row/cell ops, `setTableCell` | — |
| Mask initialization | Read the workspace variable only | Writing the table (same rule as any own-parameter `set_param` — `audit-rules.md`) |

## Mask Workspace Value

The workspace variable is an N×M cell:
- Columns with `Evaluate = 'on'` hold evaluated values: edit/popup `'10'` → `10`; checkbox `'on'` / `'off'` → logical `true` / `false`.
- Columns with `Evaluate = 'off'` hold char — checkbox `'on'` / `'off'`, popup option text (not an index).
- Invisible columns (`Visible = 'off'`) are included.

```matlab
% Mask initialization
counts     = cell2mat(vehicleDetails(:, 3));          % evaluated column
interstate = strcmp(vehicleDetails(:, 4), 'on');      % checkbox column with Evaluate 'off'; with 'on', use cell2mat
```

## Validation

Mask constraints do not support custom tables:
- **Parameter constraints** (`addParameterConstraint`) accept only `edit` and `combobox` parameters — associating a table errors.
- **Common constraints** (`ConstraintName = 'CommonConstraints:...'`) attach without error but reject every table value ("cannot be cell array").
- **Cross-parameter constraints** are for relations between several parameters — do not use one to validate a table.

Validate a table in **mask initialization**. This is the exception to the general rule "never validate in mask init" (`audit-rules.md`). Read the evaluated table from the mask workspace, check every row, and `error` with a message that names the row:

```matlab
function MaskInitialization(maskInitContext)
    vehicles = maskInitContext.MaskWorkspace.get('vehicleDetails');
    for r = 1:size(vehicles, 1)                    % empty table: nothing to check
        count = vehicles{r, 3};                    % evaluated column
        if ~(isnumeric(count) && isscalar(count) && count >= 0)
            error('Row %d (%s): Count must be a non-negative number.', r, vehicles{r, 1});
        end
    end
    ...                                            % computations after validation
end
```

| Change | Result with an invalid row |
|---|---|
| Dialog edit + Apply | Apply fails with the message; the change stays pending; Cancel reverts it |
| Value set on the mask parameter | Rejected with the message; the value is rolled back — except for a table still at its `'[]'` default, which keeps the rejected value (create tables with `'Value', '{}'`) |
| `tableParam.Value`, `setValue`, row ops | Stored without a check — the next update or simulation fails with the message |

- **Numeric columns: `Evaluate = 'on'`.** Expressions and workspace variables work (`'2*k'`), and init receives numbers to range-check. A cell that cannot be evaluated (`'abc'`) is reported at update by Simulink ("Variable 'abc' does not exist"), not by your check — do not switch numeric columns to `Evaluate = 'off'` to parse the text yourself; that drops expression support.
- Validate first, then compute. Validation only reads the table; it never fixes the value (writing the table from init is an audit error).
- Checkbox columns with `Evaluate = 'off'` hold `'on'` / `'off'` — compare with `strcmp`.

## Tunability

A value computed from a custom table cannot stay tunable in generated code. The table's workspace value is a cell array, and deferred evaluation of it (`ws.set('total', @()cb.f(tbl))`) is not supported for code generation. Instead:
- Compute a plain value in mask init (`ws.set('total', cb.f(ws.get('tbl')))`) — builds, but the value is inlined.
- Keep numbers that must stay tunable in separate numeric mask parameters, not in the table.

## When the Table Callback Fires

| Trigger | Dialog closed | Dialog open |
|---|---|---|
| Value set on the mask parameter | fires | fires |
| `tableParam.Value = ...` | silent | silent |
| `setValue`, `addRow`, `insertRow`, `removeRow`, `swapRows` | silent (value still changes) | fires |
| `setData`, `setTableCell` | no-op | fires |
| UI cell edit | — | fires |
| Dialog opens | — | fires (also re-runs callbacks deferred while closed) |

## Dialog Open: Changes Are Pending Until Apply

With the dialog open, every table change — a value set on the mask parameter, `setValue`, row ops, `setData`, `setTableCell`, UI edits, callbacks run on open — goes into the dialog's pending state:
- `get_param` already returns the pending value; it is not committed.
- OK or Apply in the dialog commits it; Cancel or closing without Apply reverts all of it, including values set on the mask parameter. `close_system(blk)` closes the dialog without Apply.
- Commit script changes by making them with the dialog closed ("Working with the Mask Dialog from a Script" in `mask-basics.md`).

## Dialog-Only APIs

**`getChangedCells`** — effectively "last changed cell":
- After a UI edit: one `[row col]` (the UI changes one cell at a time) — `changedCells{1}(1)` is the row, `changedCells{1}(2)` the column.
- After any programmatic change (single- or multi-cell, dialog open or closed) and on dialog open: `[]` — a 0×0 **double**, not a cell. Treat it as "unknown change — re-process the whole table".

**`getTableCell` / `setTableCell`** — per-cell UI overrides:

```matlab
c = tableControl.getTableCell([1 2]);   % cell object: Value, Type, Enabled, TypeOptions
tableControl.setTableCell([1 2], 'TypeOptions', {'Interstate Bus', 'Gov goods'}, 'Value', 'Interstate Bus');   % try to avoid — prefer Columns(2).TypeOptions
tableControl.setTableCell([2 3], 'Enabled', 'off');                                                            % typical use: per-cell read-only
```

- A cell inherits `Type`, `Enabled`, `TypeOptions` from its column; `setTableCell` overrides them for one cell.
- **Overrides are not saved** — lost when the dialog closes, even after Apply. Only `Value` is kept.
- With the dialog closed, `setTableCell` no-ops and the callback is **deferred and re-run when the dialog opens**. Because callbacks also run on every open, a callback that always computes its overrides restores them each time.
- A `Value` set this way persists even if it is not in the column's `TypeOptions` — keep popup values valid yourself.
- An invalid index errors with the dialog open; it silently no-ops with the dialog closed.

**`getSelectedRows`** — row indices selected in the dialog, as a 1×N double (e.g. `[1 3]`). With `Multiselect = 'off'` the UI allows one row, so N ≤ 1. Nothing selected: `zeros(1,0)`; dialog closed: `[]`. Use `isempty` for both.

## Callback Pattern — Per-Cell Read-Only Driven by Another Cell (preferred)

A row's Count cell (column 3) is editable only when its Interstate checkbox (column 4) is checked. Handles UI edits (one row), programmatic changes, and dialog open (all rows):

```matlab
classdef my_table_cb
    methods(Static)
        function vehicleDetails(callbackContext)
            maskObj      = Simulink.Mask.get(callbackContext.BlockHandle);
            tableControl = maskObj.getDialogControl('vehicleDetails');
            changedCells = tableControl.getChangedCells();
            if isempty(changedCells)
                rows = 1:tableControl.getNumberOfRows();   % programmatic change or dialog open
            elseif changedCells{1}(2) == 4
                rows = changedCells{1}(1);                 % UI edit of the Interstate checkbox
            else
                return;                                    % UI edit of a column we don't react to
            end
            for r = rows
                enabled = 'off';
                if strcmp(tableControl.getValue([r 4]), 'on')
                    enabled = 'on';                        % set both states — avoids sticky read-only cells
                end
                tableControl.setTableCell([r 3], 'Enabled', enabled);
            end
        end
    end
end
```

- **No dialog-open guard.** Do not return early when the dialog seems not to be open: during the callbacks run on dialog open it does not count as open yet, so the guard skips exactly the run that restores the overrides.
- **Empty `getChangedCells` → all rows.** Programmatic changes and dialog open never say which cell changed.
- **Set both states.** Setting only `'off'` leaves a cell read-only after the box is unchecked.

## Callback Pattern — Per-Cell Options Driven by Another Cell (try to avoid)

Column 2 options of a row follow its column 4 checkbox. Try to avoid per-cell `TypeOptions` — keep options uniform down a column (`Columns(2).TypeOptions`) and use this only if absolutely necessary. Same structure as the preferred pattern above:

```matlab
classdef my_table_cb
    methods(Static)
        function vehicleDetails(callbackContext)
            maskObj      = Simulink.Mask.get(callbackContext.BlockHandle);
            tableControl = maskObj.getDialogControl('vehicleDetails');
            changedCells = tableControl.getChangedCells();
            if isempty(changedCells)
                rows = 1:tableControl.getNumberOfRows();   % programmatic change or dialog open
            elseif changedCells{1}(2) == 4
                rows = changedCells{1}(1);                 % UI edit of the Interstate checkbox
            else
                return;                                    % UI edit of a column we don't react to
            end
            for r = rows
                my_table_cb.updateClassOptions(tableControl, r);
            end
        end

        function updateClassOptions(tableControl, r)
            if strcmp(tableControl.getValue([r 4]), 'on')
                opts = {'Interstate Bus', 'Gov goods'};
            else
                opts = {'Private', 'Commercial'};          % restore — avoids sticky state
            end
            val = tableControl.getValue([r 2]);
            if ~ismember(val, opts)
                val = opts{1};                             % keep the user's choice while still valid
            end
            tableControl.setTableCell([r 2], 'TypeOptions', opts, 'Value', val);   % per-cell TypeOptions: try to avoid
        end
    end
end
```

- **No dialog-open guard, and empty `getChangedCells` → all rows** — as in the preferred pattern above.
- **Restore branch.** Without it, unchecking leaves the row on the alternate options.
- **Keep valid values.** Resetting `Value` unconditionally overwrites user choices in rows that did not change.

Expect: if a row's value is invalid for its computed options, the open-time run changes it, so the dialog opens with unapplied changes.

## Action Buttons — Add and Remove Rows

Add and remove rows from mask action buttons, never unconditionally from init or callbacks. With a callback file, each button's callback is a static method named after the button:

```matlab
maskObj.CallbackFile = 'my_table_cb';
maskObj.addDialogControl('Type', 'pushbutton', 'Name', 'addRowButton',     'Prompt', 'Add row');
maskObj.addDialogControl('Type', 'pushbutton', 'Name', 'removeRowsButton', 'Prompt', 'Remove selected');
maskObj.getDialogControl('removeRowsButton').Row = 'current';   % both buttons on one row
```

```matlab
classdef my_table_cb
    methods(Static)
        function addRowButton(callbackContext)
            maskObj      = Simulink.Mask.get(callbackContext.BlockHandle);
            tableControl = maskObj.getDialogControl('vehicleDetails');
            tableControl.addRow('New', 'Private', '0', 'off');   % default for every column, including invisible ones
        end

        function removeRowsButton(callbackContext)
            maskObj      = Simulink.Mask.get(callbackContext.BlockHandle);
            tableControl = maskObj.getDialogControl('vehicleDetails');
            rows = tableControl.getSelectedRows();
            if isempty(rows)
                return;                                          % nothing selected: zeros(1,0)
            end
            for r = sort(rows, 'descend')
                tableControl.removeRow(r);                       % highest index first — lower indices stay valid
            end
        end
    end
end
```

- **Remove in descending order.** Removing row 2 first would shift row 4 to row 3.
- **Supply every column in `addRow`,** including invisible ones — the call errors otherwise.
- **Changes are pending until Apply** — Cancel discards added and removed rows ("Dialog Open: Changes Are Pending Until Apply").
- To insert after the selection instead of appending, use `insertRow(rows(end) + 1, ...)` when `rows` is not empty; it also works after the last row (index N+1).

## Checking a Custom Table from a Script

Use public APIs only, and tell the user what to check by hand ("Working with the Mask Dialog from a Script" in `mask-basics.md`). Table-specific checks:

| To check | From a script | Notes |
|---|---|---|
| Value changes | Set the parameter value, or `setValue` and row ops — dialog open or closed | The table callback fires for a parameter-value set, and for `setValue` and row ops only with the dialog open ("When the Table Callback Fires"); it sees `getChangedCells` = `[]` |
| A user edit with the dialog open | `open_system(blk, 'mask')`, then set the parameter value or `setValue` | Fires the table callback like an edit, but `getChangedCells` returns `[]`, not `{[row col]}` — the single-cell branch needs a real UI edit |
| Per-cell state after the dialog opens | `open_system(blk, 'mask')`, then `getTableCell([r c])` | Callbacks have already run on open |
| Button callbacks | Call the static method: `my_table_cb.addRowButton(struct('BlockHandle', h))` | With the dialog closed `getSelectedRows` returns `[]` |
| Row selection | Not possible | `getSelectedRows` reflects only selections made in the UI — the user checks selection-based buttons by hand |
| Validation | Set the parameter value to a table with a bad row; the set is rejected and the init message is in the error's `cause` | A cell that cannot be evaluated (`'abc'`) is accepted with the dialog closed and fails at update |

## Library Links

The column schema and table options belong to the library block; a linked instance owns only its value.

| Operation on a linked instance | From a script / command line | From a parameter callback | From the instance's mask init |
|---|---|---|---|
| Value and row/cell edits (`set_param`, `tableParam.Value`, `addRow`, `setValue`, ...) | Works | Works | Do not write the table from init |
| Adding/removing columns (`addColumn`, `insertColumn`, `removeColumn`) | **Errors** ("...is linked"), even when the mask is self-modifiable | — | Works only when the mask is self-modifiable; errors otherwise (discouraged — see **Best Practices**) |
| Column properties (`Columns(i).Visible`, `TypeOptions`, `Enabled`, ...) | **Errors**, even when the mask is self-modifiable | Works only when the mask is self-modifiable; errors otherwise. Not saved — lost on reload, re-applied when callbacks run on dialog open | — |
| Table parameter `Visible` | — | Works, self-modifiable or not. Not saved — re-applied when callbacks run on dialog open | — |
| Table parameter `ReadOnly` or `Hidden` | — | Errors unless the mask is self-modifiable; when it works, not saved — the library's values apply after reload until a callback runs. Don't change them on linked instances | — |
| Table options (`ShowFilter`, `Sortable`, `Multiselect`) | No error, but **lost on save and reload** — the library's settings come back | — | — |

To change columns or table options, unlock the library and edit the library block; instances pick up the change when the link refreshes.

## Audit Rules

When auditing a mask with a `customtable` parameter, check these in addition to `audit-rules.md`. Severity levels as defined there. The correct code for each fix is in the sections above (callback patterns, action buttons, validation).

| Issue | Severity | What's Wrong | Fix |
|-------|----------|--------------|-----|
| Dialog-only APIs (`getTableCell`, `setTableCell`, `getChangedCells`, `getSelectedRows`) or `setData` in scripts or mask init | Error | With the dialog closed they silently no-op or return `[]` — nothing happens, no error | Scripts: `set_param` / `tableParam.Value` / row and cell ops. Dialog-only APIs only in parameter callbacks |
| `setData` in callbacks | Info | Works only while the dialog is open | `set_param`, or row and cell ops |
| Code relying on `tableParam.Value = ...` to run the table callback | Warning | `.Value` never fires the callback | `set_param` |
| Table callback that sets per-cell overrides returns early when the dialog seems not to be open (a dialog-open guard) | Error | Skips the dialog-open run — the dialog does not count as open yet — so per-cell overrides are never restored | Remove the guard; `setTableCell` with the dialog closed safely no-ops |
| `changedCells{1}` indexed without an `isempty` check | Error | Programmatic changes and dialog open return `[]` (a double) — indexing errors | `if isempty(changedCells)`, process all rows |
| Table callback handles only UI edits (ignores empty `getChangedCells`) | Error | Values set on the mask parameter, row ops, and dialog open are never processed; overrides are missing after reopening | Treat `[]` as "re-process the whole table" |
| Per-cell override set in one branch only | Error | Sticky state — e.g. a cell stays read-only after the controlling box is unchecked | Set both states every time |
| Per-cell `Type` / `TypeOptions` via `setTableCell` | Warning | Not saved; recomputed on every dialog open; options differ within a column | `Columns(i).TypeOptions`; reserve `setTableCell` for per-cell `Enabled` |
| Resetting a cell `Value` unconditionally while re-processing all rows | Warning | Overwrites user choices in rows that did not change | Reset only when the value is invalid for the new options |
| `addRow` / `insertRow` / `removeRow` unconditional in init or callbacks | Error | They run repeatedly (dialog open, Apply, update) — the table grows or shrinks on every run | Action buttons |
| Removing selected rows in ascending order | Error | Each removal shifts later indices — wrong rows removed or index error | `for r = sort(rows, 'descend')` |
| `addRow` / `insertRow` / `set_param` value omitting invisible columns | Error | Every row needs one value per column, including `Visible = 'off'` ones — the call errors | Supply all columns |
| `addColumn` / `insertColumn` / `removeColumn` in mask init | Warning | Possible only with a self-modifiable mask; hard to follow; can leave the value inconsistent with the columns | Fixed columns with `Visible` toggles, or the multi-table approach |
| Library mask whose callbacks change column properties, with `SelfModifiable='off'` | Error | On linked instances the change errors ("... is linked") — part-way through the callback | `SelfModifiable='on'` on the library mask |
| Multi-table approach toggling `ReadOnly` or `Hidden` on tables | Warning (Error on library blocks) | On linked instances the change is not saved — stale after reload until a callback runs; errors unless self-modifiable; `ReadOnly` also stops the table's data from being saved | Toggle `Visible` only |
| Multi-table approach: mask code using a hardcoded table name, or reading the inactive table | Error | The inactive table stays editable from the command line; code that reads it computes from data the user cannot see | Resolve the active table through one helper |
| `customtable` created without `'Value', '{}'` | Info | The value starts as `'[]'` (a double), not an empty cell | `'Value', '{}'` in `addParameter` |
| Multi-table approach with more than 3–4 layouts, or layouts that differ in a few columns | Info | Many parameters to keep in sync | One table with the superset of columns; toggle column `Visible` |
| String-comparing a table value (`strcmp(get_param(blk,'tbl'), "{...}")`) | Warning | Formatting depends on the last setter (`{'a','b'}` vs `{ 'a', 'b' }`) | `eval` and compare cells |
| Checkbox column with `Evaluate='off'` used as logical (`if tbl{r,4}`) | Error | The cell is the char `'on'` / `'off'` — both nonempty, so always true | `strcmp(tbl{r,4}, 'on')`, or set the column's `Evaluate='on'` |
| Parameter constraint or `CommonConstraints:*` on a `customtable` parameter | Error | Parameter constraints error on tables; common constraints reject every table value | Validate in mask initialization |
| Cross-parameter constraint used to validate a single table | Warning | Cross-parameter constraints are for relations between several parameters | Validate in mask initialization |
| Callback treating `get_param` of the table as committed while the dialog is open | Warning | It returns the pending value; Cancel reverts it | Act on committed data in mask init, or account for Cancel |

**Don't flag:**

| Pattern | Why it is fine |
|---|---|
| The inactive table's value can still be set on its mask parameter (multi-table approach) | Known limitation of `Visible`-only deactivation; fine when mask code uses only the active table |
| A table callback with **no** dialog-open guard | The absence is correct — the guard is the bug |
| Per-cell `Enabled` via `setTableCell` | Legitimate use; flag per-cell `Type` / `TypeOptions` only |
| `SelfModifiable='on'` on a library mask whose callbacks change column properties | Required for linked instances |
| `error(...)` validation of a custom table in mask init (`audit-rules.md` flags init validation in general) | Constraints do not support custom tables — init is the supported place |

----

Copyright 2026 The MathWorks, Inc.

----
