# DevWorkspace

A PowerShell module for launching pre-configured multi-pane Windows Terminal workspaces for developer projects. A single command opens a new terminal tab with a Claude Code session, an interactive shell, and an optional dev server pane — all pointed at the right project directory.

## Requirements

- PowerShell 7.0+
- [Windows Terminal](https://aka.ms/terminal) (`wt.exe` in PATH)
- Claude Code CLI (see below)

---

## Workstation Setup

### 1. Clone the repository

Clone this repo into a folder on your PowerShell module path. To see your module paths:

```powershell
$env:PSModulePath -split ';'
```

Place it so the folder is named `DevWorkspace` under one of those paths, e.g.:

```
Documents\PowerShell\Modules\DevWorkspace\
```

### 2. Configure your PowerShell profile

Open your profile file:

```powershell
notepad $PROFILE
```

Add the following, adjusting the path to match your machine:

```powershell
# Root directory where all your source repos are cloned
$global:CodeHome = 'D:\Code'

# Claude Code account aliases
# These must point to the claude CLI using the correct account
$ClaudePersonalConfig = "$HOME\.claude-personal"
$ClaudeWorkConfig = "$HOME\.claude-work"

function claude-personal {
    $env:CLAUDE_CONFIG_DIR = $ClaudePersonalConfig
    claude @args
    Remove-Item Env:\CLAUDE_CONFIG_DIR -ErrorAction SilentlyContinue
}

function claude-work {
    $env:CLAUDE_CONFIG_DIR = $ClaudeWorkConfig
    claude @args
    Remove-Item Env:\CLAUDE_CONFIG_DIR -ErrorAction SilentlyContinue
}
```

> `$global:CodeHome` is required. All project paths in the module are built relative to it, so the config works across machines without changes.

### 3. Import the module

Add this to your profile to auto-load the module in every session:

```powershell
Import-Module DevWorkspace
```

Or import manually when needed:

```powershell
Import-Module DevWorkspace
```

---

## Using `$global:Project`

When the module loads, it populates `$global:Project` with paths to all configured projects. You can use this anywhere in your shell:

```powershell
# Navigate to a project
cd $global:Project.VisorApi
cd $global:Project.NnfDbSpa

# Open in VS Code
code $global:Project.DataHub

# Pass to a command
git -C $global:Project.VisorSpa log --oneline -10
```

---

## Launching Workspaces

Each project has a `Setup-*` alias that opens a new Windows Terminal tab with the full dev layout:

```powershell
Setup-VisorSpa        # Vue SPA — includes npm dev server pane
Setup-VisorApi        # .NET API — includes dotnet watch pane
Setup-NnfDb           # Launches both NnfDbSpa and NnfDbApi setups
Setup-NnfDbSpa
Setup-NnfDbApi
Setup-DataHub
Setup-Saps
Setup-Wra
Setup-CalsAdTools     # No dev server pane (editor + shell only)
Setup-Bitemark        # Monorepo — two-tab 4-pane layout (see below)
Setup-MusicMatrix     # Monorepo — two-tab 4-pane layout (see below)
Setup-DeptInfo        # Split-tab — docs-rooted Claude tab + SPA shell/dev tab (see below)
Setup-Arm             # Split-tab — docs-rooted Claude tab + SPA shell/dev tab (see below)
```

Each single-project command opens a tab with:

| Pane         | Content                                                      |
| ------------ | ------------------------------------------------------------ |
| Left         | Claude Code (fresh session)                                  |
| Top-right    | Interactive shell at the project directory                   |
| Bottom-right | Dev server (`npm run dev` or `dotnet watch`) — if configured |

### Monorepo Layout

Repos where the API and SPA live under a single root (e.g. `bitemark`, `musicmatrix`) use
`Invoke-MonorepoDevSetup`, which opens **two tabs**:

- **Tab 1** — a single full-tab Claude Code session rooted at the repo.
- **Tab 2** — a 2×2 grid of shells:

  | Pane         | Content                            |
  | ------------ | ---------------------------------- |
  | Upper-left   | API command shell                  |
  | Lower-left   | API dev server (`dotnet watch`)    |
  | Upper-right  | SPA command shell                  |
  | Lower-right  | SPA dev server (`npm run dev`)     |

### Split-Tab Layout

Projects where Claude should work from a different folder than the code (e.g. `dept-info`, where
Claude lives in `documentation\` and the Vue SPA in `frontend\`) use `Invoke-SplitTabDevSetup`,
which opens **two tabs**:

- **Tab 1** — a single full-tab Claude Code session rooted at `-ClaudeDirectory`.
- **Tab 2** — a vertical split at `-WorkingDirectory`:

  | Pane  | Content                        |
  | ----- | ------------------------------ |
  | Left  | Command shell                  |
  | Right | Dev server (`npm run dev`)     |

---

## Adding a New Project

### Step 1 — Add the path to `Config\Workspace.Config.ps1`

```powershell
$global:Project = @{
    # ... existing entries ...
    MyApp = Join-Path $global:CodeHome 'github.com\myorg\my-app'
}
```

### Step 2 — Create `Projects\Invoke-MyAppSetup.ps1`

```powershell
function Invoke-MyAppSetup {
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor         $script:TabColor.FrontEnd `
        -ClaudeAccount    $script:ClaudeAccount.Work `
        -WorkingDirectory $global:Project.MyApp `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.MyApp)'"
}

New-Alias -Name Setup-MyApp -Value Invoke-MyAppSetup -Force
```

Omit `-IncludeDevServerPane` and `-DevServerCommand` for projects with no dev server.

For a **monorepo** (API + SPA under one root), add the root, API, and SPA paths to the config and
call `Invoke-MonorepoDevSetup` instead:

```powershell
function Invoke-MyMonorepoSetup {
    [CmdletBinding()]
    param()

    Invoke-MonorepoDevSetup `
        -TabColor      $script:TabColor.Neutral `
        -ClaudeAccount $script:ClaudeAccount.Personal `
        -RepoDirectory $global:Project.MyApp `
        -ApiDirectory  $global:Project.MyAppApi `
        -SpaDirectory  $global:Project.MyAppSpa `
        -ApiDevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.MyAppApi)' -Project 'src\api\Api.csproj'" `
        -SpaDevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.MyAppSpa)'"
}

New-Alias -Name Setup-MyApp -Value Invoke-MyMonorepoSetup -Force
```

No further registration is needed — the barrel loader picks up any `.ps1` file in `Projects\` automatically.

---

## Configuration Reference

### Tab Colors (`$script:TabColor`)

| Key        | Color             | Intended Use                  |
| ---------- | ----------------- | ----------------------------- |
| `FrontEnd` | Blue `#5495f3`    | JavaScript/TypeScript SPAs    |
| `BackEnd`  | Green `#04774a`   | APIs and server-side projects |
| `DevOps`   | Orange `#ff8c00`  | Infrastructure, pipelines     |
| `Data`     | Magenta `#c71585` | Data pipelines, databases     |
| `Neutral`  | Gray `#5D5D5D`    | Tooling, scripts, misc        |

### Claude Accounts (`$script:ClaudeAccount`)

| Key        | Value        |
| ---------- | ------------ |
| `Work`     | `'work'`     |
| `Personal` | `'personal'` |

### `Invoke-AppDevSetup` Parameters

| Parameter               | Required | Description                                       |
| ----------------------- | -------- | ------------------------------------------------- |
| `-TabColor`             | Yes      | Hex color for the terminal tab (e.g. `'#FF6600'`) |
| `-ClaudeAccount`        | Yes      | `'work'` or `'personal'`                          |
| `-WorkingDirectory`     | Yes      | Full path to the project root                     |
| `-IncludeDevServerPane` | No       | Switch — adds a third pane for the dev server     |
| `-DevServerCommand`     | No       | Command string to run in the dev server pane      |
| `-SplitPauseMs`         | No       | Delay (ms) between pane creation — default `500`  |

> Claude Code always starts a fresh session — no session is resumed.

### `Invoke-MonorepoDevSetup` Parameters

| Parameter               | Required | Description                                          |
| ----------------------- | -------- | ---------------------------------------------------- |
| `-TabColor`             | Yes      | Hex color for the terminal tabs (e.g. `'#FF6600'`)   |
| `-ClaudeAccount`        | Yes      | `'work'` or `'personal'`                             |
| `-RepoDirectory`        | Yes      | Claude tab working directory (repo root or docs)     |
| `-ApiDirectory`         | Yes      | API project directory (left column by default)       |
| `-SpaDirectory`         | Yes      | SPA project directory (right column by default)      |
| `-ApiDevServerCommand`  | No       | Command for the API dev server pane                  |
| `-SpaDevServerCommand`  | No       | Command for the SPA dev server pane                  |
| `-SpaOnLeft`            | No       | Switch — swap columns (SPA left, API right)          |
| `-SplitPauseMs`         | No       | Delay (ms) between pane creation — default `500`     |

### `Invoke-SplitTabDevSetup` Parameters

| Parameter           | Required | Description                                        |
| ------------------- | -------- | -------------------------------------------------- |
| `-TabColor`         | Yes      | Hex color for the terminal tabs (e.g. `'#FF6600'`) |
| `-ClaudeAccount`    | Yes      | `'work'` or `'personal'`                           |
| `-ClaudeDirectory`  | Yes      | Claude tab working directory                       |
| `-WorkingDirectory` | Yes      | Code directory for both panes of tab 2             |
| `-DevServerCommand` | No       | Command for the dev server pane (right)            |
| `-SplitPauseMs`     | No       | Delay (ms) between pane creation — default `500`   |

### Dev Server Helpers

**`Invoke-NpmDev`** — navigates to a directory and runs `npm run dev`

```powershell
Invoke-NpmDev -WorkingDirectory $global:Project.VisorSpa
```

**`Invoke-DotnetWatch`** — runs `dotnet watch`, with optional project file

```powershell
Invoke-DotnetWatch -WorkingDirectory $global:Project.VisorApi -Project 'src\api\Api.csproj'
Invoke-DotnetWatch -WorkingDirectory $global:Project.MyApi    # auto-discovers .csproj
```
