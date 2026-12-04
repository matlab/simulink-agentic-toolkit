# Package Generated Code for an Analysis on Another Machine

`polyspacePackNGo` writes an archive with the generated code and the Polyspace options, input ranges and model links of a model-link analysis. The receiver (a CI server, Polyspace Bug Finder Server or Code Prover Server without Simulink, a supplier) runs Polyspace on it. Packaging runs no analysis and needs no Polyspace product on this machine.

The archive that `polyspacePackNGo` writes is the package: hand it over as it is. Do not edit `optionsFile.txt`, `*_drs.xml` or `linksData.xml`, re-zip, or build your own archive. What the archive cannot carry goes on the receiver's command line.

## 1. Enable packaging and rebuild

`polyspacePackNGo` adds its files to the archive the build creates. Read `PackageGeneratedCodeAndArtifacts` with `model_query_params` (target `config:<model>`). If it is `off`, set it to `on` with `model_edit` (`configure` on `config:<model>`); the change stays in memory, do not save the model. Rebuild with `slbuild` every time before packaging: an archive from an earlier build carries the earlier code, with no error. When packaging is done, restore the earlier value with `model_edit`.

## 2. Package

For a top model with referenced models, set `ModelRefVerifDepth = "All"` first, unless the user asks for the top model only. Without it, the referenced code is in the archive but `-sources` lists only the top model, so it is not analyzed.

```matlab
psOpt = pslinkoptions(modelName);
psOpt.VerificationMode = "BugFinder";   % the receiver's product; if the user names none, keep the model's
if ~isempty(find_mdlrefs(modelName, "ReturnTopModelAsLastElement", false))
    psOpt.ModelRefVerifDepth = "All";
end
archivePath = polyspacePackNGo(modelName, psOpt);
```

**Model-reference code** (a referenced model "as built in its parent"): the build does not create its archive. Enable packaging on the referenced model as in step 1 (the warning `Simulink:slbuild:unsavedMdlRefsCause` is expected), build, create a hierarchical archive without nested zips, then add the Polyspace files with `asModelRef = true`:

```matlab
slbuild(childName, "ModelReferenceCoderTarget");
packNGo(fullfile(pwd, "slprj", "ert", childName, "buildInfo.mat"), ...
    "packType", "hierarchical", "nestedZipFiles", false);
archivePath = polyspacePackNGo(childName, pslinkoptions(childName), true);
```

With the default flat `packNGo`, the archive can lose its code in this mode.

## 3. Check the archive and report defects

Unzip it into a temporary folder and read `polyspace/optionsFile.txt`. Every file in `-sources` must be in the archive. If the options do not match the model, report it as a `polyspacePackNGo` defect and leave the archive unchanged; tell the user what the receiver must add or remove on its command line. The decision to edit the archive is the user's. Things to look for:

- `-lang` that disagrees with the model's `TargetLang`;
- a path of this machine (for example an absolute `-classification`), which stops the analysis elsewhere;
- a `*_drs.xml` without `init_range` entries for the inputs: the receiver analyzes without the model's ranges.

## 4. Hand over

Coding standards and checkers are never packaged. If the user asks for a standard, give it on the receiver's Bug Finder command, with the generated-code mode for MISRA C:2012 (`-misra3 all -misra3-agc-mode`). Code Prover ignores coding-standard options with only a remark in its log, so for Code Prover plus a standard, give two commands on the same `optionsFile.txt`: Code Prover, and Bug Finder with the standard.

Give the archive path and the receiver's command. The paths in `optionsFile.txt` are relative to its folder, so keep the folder names when unzipping.

```sh
cd <unzipped folder>/<build folder name>/polyspace
polyspace-bug-finder-server -options-file optionsFile.txt -results-dir <results> <coding standard options>
```

On the receiving machine, the Polyspace Agentic Toolkit skills `run-polyspace-bug-finder-analysis` and `run-polyspace-code-prover-analysis` run an analysis from `optionsFile.txt`.

----

Copyright 2026 The MathWorks, Inc.

----
