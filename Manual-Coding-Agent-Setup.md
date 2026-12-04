# Manual Coding Agent Setup

The [Agentic Toolkit Installer](https://github.com/matlab/agentic-toolkit-installer) configures supported coding agents automatically. For the list of supported agents, see the installer [Requirements](https://github.com/matlab/agentic-toolkit-installer#requirements). This page shows you how to set up the Simulink® Agentic Toolkit with a coding agent manually. Use the manual workflow if you use an agent that the installer does not configure. For an overview of the Simulink Agentic Toolkit, see the [README](README.md).

You use the installer to download the toolkit and the MATLAB MCP Server and to install the required MATLAB toolboxes. Then you configure your agent yourself by following the documentation for your agent. This page lists the values that are specific to the Simulink Agentic Toolkit, such as the MATLAB MCP Server binary, its arguments, and the skill folders.

## Requirements

- **MATLAB R2023a or later** with **Simulink**
- A coding agent that supports:
  - Model Context Protocol (MCP) servers that the agent starts as a command (stdio transport)
  - Skills in the [Agent Skills](https://agentskills.io/home) format, where each skill is a folder that contains a `SKILL.md` file
- The [Agentic Toolkit Installer](https://github.com/matlab/agentic-toolkit-installer#download-the-installer) for your platform

## Install the Toolkit

To set up the toolkit with your agent, complete these steps in order.

### Step 1: Run the Installer

In a terminal, from the folder where you downloaded the installer, run `install` with the `--skip-configure` option. Specify your MATLAB installation by using `--matlab-root`. Do not include `/bin` in the path.

```
# Linux
./agentic-toolkit-installer install --skip-configure --matlab-root /usr/local/MATLAB/R2026a

# macOS
./agentic-toolkit-installer install --skip-configure --matlab-root /Applications/MATLAB_R2026a.app

# Windows
.\agentic-toolkit-installer.exe install --skip-configure --matlab-root "C:\Program Files\MATLAB\R2026a"
```

The installer downloads the toolkits and the MATLAB MCP Server, and installs the **Simulink Agentic Toolkit** and **MATLAB MCP Server Toolbox** add-ons into the MATLAB installation you specify. The `--skip-configure` option skips agent configuration. To install into more than one MATLAB installation, specify `--matlab-root` once for each installation.

After the installer finishes, restart MATLAB. The toolkit is on the MATLAB path automatically, so you do not need to set it up in each MATLAB session. Do not add `satk_initialize` to your `startup.m` file.

> **Existing users:** If you previously set up this agent by using `setupAgenticToolkit` or the earlier agent-driven workflow, the installer removes the previous installation files but does not edit the configuration of agents it does not support. Remove the previous `matlab` or `simulink` MCP server entry and any skills that reference `~/.matlab/agentic-toolkits/` or a toolkit clone from your agent's configuration. For more information, see [Migrate from a Previous Installation](Migrate-from-Previous-Installation.md).

### Step 2: Find the Storage Folder

The installer stores the MATLAB MCP Server, the toolkits, and the skills in one storage folder. To find it, run `status` and read the `Storage:` line:

```
./agentic-toolkit-installer status        # Linux and macOS
.\agentic-toolkit-installer.exe status    # Windows
```

By default, the storage folder is:

| Platform | Default Storage Folder |
|----------|------------------|
| Linux | `~/.MathWorks/AgenticToolkits/v1` |
| macOS | `~/Library/Application Support/MathWorks/Agentic Toolkits/v1` |
| Windows | `%APPDATA%\MathWorks\Agentic Toolkits\v1` |

This page refers to the storage folder as `<storage-folder>`. It contains:

| Path in `<storage-folder>` | Contents |
|------|----------|
| `bin/matlab-mcp-server` (`bin\matlab-mcp-server.exe` on Windows) | MATLAB MCP Server binary |
| `toolkits/simulink-agentic-toolkit/tools/tools.json` | Extension file that adds the Simulink tools to the MATLAB MCP Server |
| `toolkits/simulink-agentic-toolkit/skills-catalog/<group>/<skill>/` | Skills, organized by skill group. Each skill folder contains a `SKILL.md` file. |
| `toolkits/simulink-agentic-toolkit/manifest.yaml` | Skill groups and the products that each group requires |

Do not edit, move, or add files in the storage folder. The installer manages its contents.

### Step 3: Register the MATLAB MCP Server

Add the MATLAB MCP Server to your agent. For how to add an MCP server, see the documentation for your agent. Use these values.

| Setting | Value |
|---------|-------|
| Server name | `matlab` |
| Transport | stdio (the agent starts the server as a command) |
| Command | `<storage-folder>/bin/matlab-mcp-server` (`matlab-mcp-server.exe` on Windows) |
| Arguments | `--extension-file=<storage-folder>/toolkits/simulink-agentic-toolkit/tools/tools.json` and `--matlab-root=<matlabroot>` |

- For `<matlabroot>`, use the MATLAB installation that you specified in [Step 1](#step-1-run-the-installer).
- Use absolute paths. Some agents do not expand `~` or environment variables such as `%APPDATA%` in MCP server configuration. The default paths contain spaces on Windows and macOS. If your agent's configuration is a JSON file, escape each backslash in Windows paths (`C:\\Users\\...`) or use forward slashes.
- The server connects to a shared MATLAB session if one is available, and otherwise starts a new MATLAB session by using the MATLAB installation that `--matlab-root` specifies. To use a MATLAB session that you already have open, run `shareMATLABSession` in that session.
- For more information, see [MATLAB MCP Server arguments](https://github.com/matlab/matlab-mcp-server#arguments).

Many MATLAB operations, such as simulations and test suites, take longer than the default tool timeout of some agents. If your agent has a tool timeout setting for MCP servers, increase it, for example to 600 seconds.

### Step 4: Add the Skills

Each subfolder of `<storage-folder>/toolkits/simulink-agentic-toolkit/skills-catalog/` is a skill group. The **Model-Based Design Core** group (`model-based-design-core`) is required. For a description of each group, see [Agent Skills](README.md#agent-skills). For best results, add only the skill groups that are relevant to your work. Agents can select skills less reliably when many skill groups are available.

Find your agent's skills folder in the documentation for your agent. Where you copy the skills sets their scope: copy them to your agent's user-level skills folder to use them in all your projects, or to a project's skills folder to use them only in that project. For details, see [Choose User or Project Scope](#choose-user-or-project-scope). When possible, use your agent's own skills folder rather than a shared folder such as `~/.agents/skills/`. If you use the toolkit with more than one agent, this prevents agents from listing the skills twice.

For each skill group that you want, copy each skill folder `<storage-folder>/toolkits/simulink-agentic-toolkit/skills-catalog/<group>/<skill>/` to `<skills-folder>/<skill>/`. Do not keep the group folder.

- Copy the folders. Do not use symbolic links or shortcuts.
- If your skills folder already contains a folder with the same name as a skill, you can replace it only if you copied it from the storage folder earlier. If it is your own skill or comes from another source, move or rename it first.
- Do not edit the copied skills, because updates replace them.

### Step 5: Verify the Installation

1. Restart your agent and MATLAB.
2. In MATLAB, run:

   ```matlab
   satk_doctor
   ```

   `satk_doctor` checks the MATLAB tools in the toolkit, the MATLAB path, and MATLAB session sharing. If no checks fail, the result is `PASS`.

3. Confirm that your agent lists the MATLAB MCP Server (`matlab`) with the Simulink tools, such as `model_read`, and lists the Simulink Agentic Toolkit skills.
4. Open a Simulink model. You can use your own model or open an example model.

   ```matlab
   openExample('simulink_general/sldemo_househeatExample')
   ```

   Ask your agent:

   ```
   Describe the structure of the currently open model.
   ```

   The agent describes the model by using the MCP tools.

The installer `status` command does not list agents that you configure yourself.

---

## Manage Your Setup

After you install the toolkit, use these workflows to change the scope, add or remove skill groups, update, or uninstall the toolkit.

### Choose User or Project Scope

You can configure the MATLAB MCP Server and the skills for all your projects (user scope) or for a single project folder (project scope). How you set the scope depends on your agent. See the documentation for your agent.

- **MATLAB MCP Server** — Register the `matlab` server once, at user scope. Do not register a `matlab` server at both user and project scope, or the agent can list the server twice or connect to the wrong configuration.
- **Skills** — To make skills available in all projects, copy them to your agent's user-level skills folder. To make skills available in one project only, copy them to that project's skills folder. Include the required **Model-Based Design Core** group at each scope where you add skills. If the project uses source control, exclude the copied skills, for example by adding them to `.gitignore`, because updates replace them.

### Add or Remove Skill Groups

- **Add a skill group** — Copy the skill folders of the group, as in [Step 4](#step-4-add-the-skills). Some skill groups require additional products. Check the `requires-products` field of the group in `<storage-folder>/toolkits/simulink-agentic-toolkit/manifest.yaml`.
- **Remove a skill group** — From your agent's skills folder, delete the folders that have the same names as the folders in `<storage-folder>/toolkits/simulink-agentic-toolkit/skills-catalog/<group>/`. Keep the required **Model-Based Design Core** group.

Restart your agent after you change skill groups.

### Update the Toolkit

The installation paths do not change when you update, so you do not need to change your MCP server configuration.

1. **Remove the current skills.** Before you run the installer, at each scope where you added skills, delete the folders in your agent's skills folder that have the same names as the folders in `<storage-folder>/toolkits/simulink-agentic-toolkit/skills-catalog/<group>/`, for each skill group that you use. A new release can rename or remove skills, so remove the copies while the storage folder still contains the current release.
2. **Run `install` again with the same options.**

   ```
   # Linux and macOS
   ./agentic-toolkit-installer install --skip-configure --matlab-root <matlabroot>

   # Windows
   .\agentic-toolkit-installer.exe install --skip-configure --matlab-root "<matlabroot>"
   ```

3. **Copy the skills again.** Copy the skill groups that you use, as in [Step 4](#step-4-add-the-skills).
4. **Restart MATLAB and your agent.**

To keep a toolkit at a specific version, see [Pin Toolkit Versions](https://github.com/matlab/agentic-toolkit-installer#pin-toolkit-versions). To update the installer itself, download it again.

### Uninstall the Toolkit

The installer does not track agents that you configure yourself, so remove the agent configuration before you uninstall.

1. **Remove the skills.** At each scope where you added skills, delete the folders in your agent's skills folder that have the same names as the folders in `<storage-folder>/toolkits/simulink-agentic-toolkit/skills-catalog/<group>/`, for each skill group that you use.
2. **Remove the MATLAB MCP Server.** Remove the `matlab` MCP server entry from your agent's configuration. For how to remove an MCP server, see the documentation for your agent.
3. **Run the installer `uninstall` command.**

   ```
   ./agentic-toolkit-installer uninstall        # Linux and macOS
   .\agentic-toolkit-installer.exe uninstall    # Windows
   ```

   This command removes the downloaded toolkits, the MATLAB MCP Server binary, and the storage folder. It does not remove the skill copies that you added to your agent.
4. **Check the MATLAB toolboxes.** The `uninstall` command removes the MATLAB toolboxes only from MATLAB installations that it detects. If the output shows that MATLAB toolboxes were left in place, uninstall the **Simulink Agentic Toolkit** and **MATLAB MCP Server Toolbox** add-ons by using the Add-On Manager in MATLAB.

---

## Troubleshooting

| Problem | Likely Cause | Fix |
|---------|-------------|-----|
| Installer output shows `Unable to find MATLAB` | The installer did not find MATLAB at the `--matlab-root` path or on the system path, so it did not install the MATLAB toolboxes | Run `install --skip-configure` again with the correct `--matlab-root` path, and check that the output includes `Installing toolkits for R20xx` |
| MCP tools or `satk_doctor` fail with "Undefined function" | The installer did not install the MATLAB toolboxes, often because it did not find MATLAB, or MATLAB was running during installation | Restart MATLAB. If the problem continues, run `install --skip-configure` again with `--matlab-root`, and check the output for `Installing toolkits for R20xx` |
| Agent cannot start the MATLAB MCP Server, or the server disconnects | Incorrect command or argument path, or a path that uses `~` or an environment variable | Use absolute paths to the binary and to `tools.json` in the storage folder. Check the MATLAB MCP Server log and your agent's MCP log for the error |
| Tool calls fail with `no valid MATLAB environments found` | No MATLAB session is shared, and the MATLAB MCP Server arguments do not include `--matlab-root` | Add `--matlab-root=<matlabroot>` to the MATLAB MCP Server arguments, as in [Step 3](#step-3-register-the-matlab-mcp-server), then restart your agent |
| Agent lists MATLAB tools but not the Simulink tools | The `--extension-file` path is incorrect | Check the path to `tools.json` in the storage folder, then restart your agent |
| macOS blocks the MATLAB MCP Server binary | Gatekeeper quarantine | Run `xattr -d com.apple.quarantine "<storage-folder>/bin/matlab-mcp-server"` |
| Agent does not list the Simulink skills | Skills are not in a folder that the agent reads, or the agent session started before you added them | Check the documentation for your agent to find its skills folder, then restart your agent |
| Agent lists the Simulink skills twice | The skills are in more than one folder that the agent reads, for example because the agent also reads another agent's skills folder | Remove the duplicate copies, or turn off reading other agents' skills folders in your agent's settings |
| Skills are out of date after an update | The copied skills are from the previous release | Replace the skills as described in [Update the Toolkit](#update-the-toolkit) |
| Agent lists the `matlab` server twice | The server is registered at more than one scope, or an entry from a previous installation remains | Keep one `matlab` entry at user scope |
| Tool calls time out | Agent's default tool timeout is too short for MATLAB | Increase the MCP tool timeout in your agent's settings |

For other issues, see [Configuration and Troubleshooting](Configuration_and_Troubleshooting.md).

---

Copyright 2026 The MathWorks, Inc.
