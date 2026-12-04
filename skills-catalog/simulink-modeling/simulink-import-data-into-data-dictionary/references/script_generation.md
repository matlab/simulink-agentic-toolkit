# Script Generation

After Phase 4 (and model attachment if applicable) saves at least one created entry, generate a standalone MATLAB script that imports more files of the same format into data dictionaries. **Do not ask first** — the script is part of every successful import, and it is saved to disk like the dictionary. If MATLAB tool execution is unavailable or blocked, still generate the full script content in your response, based on the mapped entries and the version info provided by the user, and say it is unverified.

## Step 1: Decide Whether a Script Applies

- If **the import failed entirely** — no entry could be created, because every write failed or validation blocked every entry: do **not** generate or mention a script. Judge this from what MATLAB actually did, not from what the request says. (Skipped conflicting entries are not failures.)
- If **Phase 4 partially succeeded**: generate the script for the entries that were successfully created only.
- Name the file `import_to_<dictname>.m` (e.g. `import_to_engine_cal.m` for `engine_cal.sldd`).

## Step 2: Detect MATLAB Version

If the user has stated the MATLAB version in their message (e.g., "The MATLAB version is R2023b"), use that directly — do not run `ver('simulink')`.

Otherwise, detect at runtime:
```matlab
v = ver('simulink');
release = v.Release;  % e.g., '(R2025a)'
```

Parse the release string. Determine whether the version is **R2024a or newer**:
- **R2024a+**: use the `Simulink.data.DataConnection` batch API for Design Data entries
- **Pre-R2024a**: use the traditional `addEntry` loop for Design Data entries

Architecture Data entries always use the `Simulink.dictionary.archdata` API regardless of version.

## Step 3: Generate the Script

Write a `.m` function file named `import_to_<dictname>.m` (where `<dictname>` is the target dictionary name without the `.sldd` extension) to the current working directory.

The generated script must:
- Have function signature: `function import_to_<dictname>(inputFile, targetSldd)` — the function name must match the file name, or MATLAB cannot call it
- Include a comment header documenting: target MATLAB version, date generated, source file format, and a note that System Composer is required if Architecture Data entries are present
- Read and parse the source file using the same logic confirmed during mapping
- Create the target dictionary with `Simulink.data.dictionary.create` when it does not exist — neither `Simulink.data.connect` nor `Simulink.data.dictionary.open` creates a missing file
- Create the entries using the version-appropriate API — **only the ones the import could create**. Skip every entry that validation blocked: apply the same check in the script, or list the blocked names and skip them, so the script never writes what the import refused
- Follow the same Value rule as the import (SKILL.md, Phase 4 step 2): store a Design Data Value as plain data with **no cast — not even `double()`** — then set `DataType`; an Architecture Data constant takes a typed Value
- **Save changes** after all entries are created: `saveChanges(conn)` or `saveChanges(dictObj)` for Design Data, `archObj.save()` for Architecture Data. This is MANDATORY in every generated script.
- Overwrite existing entries without conflict checks (happy-path executor)
- **End by printing example C code** for sample entries with `printCodePreview(targetSldd, '<modelName>')` — see *C Code Preview* below. Use the target model's name when one was named, else `model`. Append its local functions from `assets/code_preview_functions.m` (see *C Code Preview*).

### Script Structure — R2024a+ (Batch DataConnection API)

```matlab
% TEMPLATE — not executable
function import_to_<dictname>(inputFile, targetSldd)
% IMPORT_TO_<DICTNAME> Import data into a Simulink Data Dictionary.
%   import_to_<dictname>(INPUTFILE, TARGETSLDD) reads INPUTFILE and creates
%   entries in TARGETSLDD.
%
%   Generated: YYYY-MM-DD
%   Target MATLAB version: R20XXx
%   Requires: Simulink (and System Composer for Architecture Data entries)

    %% Parse source file
    % (file reading and field extraction logic matching the confirmed mapping)

    %% Design Data — batch assignment via DataConnection
    if ~isfile(targetSldd)
        Simulink.data.dictionary.create(targetSldd);
    end
    conn = Simulink.data.connect(targetSldd);

    names = {"Entry1", "Entry2", ...};
    values = {obj1, obj2, ...};

    % Construct objects
    % (For each entry: build the Simulink object with all properties set)

    set(conn, names, values);
    saveChanges(conn);

    %% Architecture Data (if present)
    archObj = Simulink.dictionary.archdata.open(targetSldd);

    % (addAliasType, addNumericType, addEnumType, addStructType,
    %  addDataInterface, addServiceInterface, addPhysicalInterface,
    %  addConstant — with property assignments)

    archObj.save();

    %% Example C code for sample entries
    printCodePreview(targetSldd, '<modelName>');

end

% (local functions appended from assets/code_preview_functions.m — see C Code Preview)
```

### Script Structure — Pre-R2024a (Traditional addEntry API)

```matlab
% TEMPLATE — not executable
function import_to_<dictname>(inputFile, targetSldd)
% IMPORT_TO_<DICTNAME> Import data into a Simulink Data Dictionary.
%   import_to_<dictname>(INPUTFILE, TARGETSLDD) reads INPUTFILE and creates
%   entries in TARGETSLDD.
%
%   Generated: YYYY-MM-DD
%   Target MATLAB version: R20XXx
%   Requires: Simulink (and System Composer for Architecture Data entries)

    %% Parse source file
    % (file reading and field extraction logic matching the confirmed mapping)

    %% Design Data — per-entry creation
    if isfile(targetSldd)
        dictObj = Simulink.data.dictionary.open(targetSldd);
    else
        dictObj = Simulink.data.dictionary.create(targetSldd);
    end
    dDataSect = getSection(dictObj, 'Design Data');

    % (For each entry: construct object, then addEntry)
    % p = Simulink.Parameter;
    % p.Value = ...;
    % p.DataType = '...';
    % addEntry(dDataSect, 'EntryName', p);

    saveChanges(dictObj);

    %% Architecture Data (if present)
    archObj = Simulink.dictionary.archdata.open(targetSldd);

    % (same archdata API as R2024a+ — no batch alternative exists)

    archObj.save();

    %% Example C code for sample entries
    printCodePreview(targetSldd, '<modelName>');

end

% (local functions appended from assets/code_preview_functions.m — see C Code Preview)
```

### Script Structure — Configurations Section (Pre-R2026b)

When VariantConfigurations entries target the Configurations section (pre-R2026b), include:

```matlab
% TEMPLATE — not executable
    %% Configurations section (pre-R2026b)
    configSect = getSection(dictObj, 'Configurations');

    % vcd = Simulink.VariantConfigurationData;
    % vcd.addConfiguration('Config1');
    % ... (method-based construction)
    % addEntry(configSect, 'EntryName', vcd);

    saveChanges(dictObj);
```

### C Code Preview

The preview functions ship with the skill in `assets/code_preview_functions.m`. **Do not read, retype, or edit them** — append the file to the script with MATLAB, without its copyright line, right after you write the main function:

```matlab
asset = fullfile('<skill folder>', 'assets', 'code_preview_functions.m');  % the folder holding SKILL.md
fns = extractBefore(fileread(asset), '% Copyright');
fid = fopen('import_to_<dictname>.m', 'a'); fprintf(fid, '\n%s', fns); fclose(fid);
```

`printCodePreview` reads the entries back from the saved dictionary and prints the ERT code for the first `Simulink.Parameter` or `Simulink.Signal` of each storage class, up to 5. Architecture Data types and constants are not previewed — give those previews in the response from `references/archdata_api.md`. The output matches an ERT build of a model that uses the entries (ExportedGlobal, Const, Define, and Model default checked against `slbuild`).

## Step 4: Write, Verify, and Report

1. Write the main function to `import_to_<dictname>.m` in the current working directory with the file-writing tool (not a shell heredoc), then append the preview functions (*C Code Preview*). Everything the script needs is in this file and the mapping you already presented — do not read other references for it.
2. If the file already exists, overwrite it.
3. **Verify the script by running it** against a scratch dictionary — never against the user's dictionary — and count the entries it created. Call it the way the user would, with the source file:
   ```matlab
   verifyDir = tempname; mkdir(verifyDir);
   verifySldd = fullfile(verifyDir, 'verify_<dictname>.sldd');
   import_to_<dictname>(fullfile(pwd, '<source file>'), verifySldd);
   vd = Simulink.data.dictionary.open(verifySldd);
   nCreated = numel(find(getSection(vd, 'Design Data')));  % includes Architecture Data entries
   close(vd);
   Simulink.data.dictionary.closeAll('verify_<dictname>.sldd', '-discard');
   rmdir(verifyDir, 's');
   ```
   If the script errors, or `nCreated` differs from the number of entries imported, fix the script and run the check again. If MATLAB execution is unavailable, skip this step and say the script is unverified.
4. Report to the user, including the script's C code preview output verbatim:
   ```
   Script saved: import_to_<dictname>.m
   Script verified: recreated <nCreated> of <N> entries in a scratch dictionary.

   Usage:
     import_to_<dictname>('path/to/new_data.json', 'target.sldd')

   Example C code (Embedded Coder, ERT target) for sample entries:
   <the preview lines the script printed>

   Re-run it to import more files of this format. To change storage classes,
   tell me which entries and classes — I will update and save the dictionary and
   the script, and show the new C code.
   ```

## Step 5: Storage Class Changes (Phase 6)

When the user follows up with storage class changes for imported entries:

1. Validate each change with the Phase 3 rules (`references/validation_rules.md`) — e.g. no Define, Const, or ConstVolatile on a Signal; Auto drops Identifier and HeaderFile. Reject an invalid change with the reason and apply the valid ones. A change with no direct equivalent (e.g. ExportedGlobal on an Architecture Data constant, rule 15) is not applied either: do not move or re-create the entry to make it fit — leave it as is and end by asking which option the user wants, even when told not to ask questions.
2. Update the entries in the user's dictionary (`getValue`, change `CoderInfo`, `setValue`) and save it with `saveChanges(dictObj)`.
3. Update the matching storage class lines in `import_to_<dictname>.m` so a re-run gives the same classes, and save the file.
4. Re-run the script against a scratch dictionary as in Step 4, and show the new C code preview for the sample entries. Say which files were saved.

## Rules

- The script is **always generated** after an import that created at least one entry — do not ask first
- The script targets the MATLAB version detected at generation time — no runtime version branching in the generated code
- Only include sections (Design Data, Architecture Data, Configurations) that had entries in the actual import
- The script is a **happy-path executor** — no conflict detection, no interactive prompts, no validation. It overwrites existing entries, so never run it against the user's dictionary to verify; use a scratch dictionary
- When no entry was created, the response does not mention a script at all — no offer and no promise to write one once the data is fixed
- If the `.m` file cannot be written (permissions), report the error and suggest an alternate location
- The generated script must be **self-contained** — runnable without the skill or any other dependencies beyond MATLAB/Simulink/System Composer

----

Copyright 2026 The MathWorks, Inc.

----
