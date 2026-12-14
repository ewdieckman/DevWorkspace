# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Module Does

**DevWorkspace** is a PowerShell module (requires PS 7.0+) that creates pre-configured multi-pane Windows Terminal layouts for developer projects. A single command like `Setup-VisorSpa` opens a tab with:
- Left pane: Claude Code session (always a fresh session — no resume)
- Right pane: Interactive shell at the project directory
- Bottom-right pane (optional): Dev server (npm/dotnet)

For **monorepos** (API + SPA under one root), `Invoke-MonorepoDevSetup` opens a separate Claude tab plus a second tab split into a 2×2 grid (API shell / SPA shell on top, API / SPA dev servers below). `-SpaOnLeft` swaps the columns, and `-RepoDirectory` can point at any folder (e.g. docs). See `Setup-Bitemark`, `Setup-MusicMatrix`, `Setup-Sims`, `Setup-Visor`, and `Setup-AssetUI` (Claude in `documentation\`, SPA left / API right).

For projects where Claude should work from a separate folder (e.g. docs), `Invoke-SplitTabDevSetup` opens a full-tab Claude session in `-ClaudeDirectory` plus a second tab split vertically (command shell | dev server) at `-WorkingDirectory`. See `Setup-DeptInfo` and `Setup-Arm`.

## Loading the Module

No build step — import directly or place the module folder under a path in `$PSModulePath` for auto-loading.

## Common Commands

```powershell
# List all exported aliases
Get-DevWorkspaceAliases   # alias: List-DevAliases

# Launch a specific project workspace
Setup-VisorSpa
Setup-VisorApi
Setup-NnfDb               # launches both SPA and API setups
Setup-NnfDbSpa
Setup-NnfDbApi
Setup-DataHub
Setup-Saps
Setup-Wra
Setup-CalsAdTools
Setup-Bitemark            # monorepo two-tab 4-pane layout
Setup-MusicMatrix         # monorepo two-tab 4-pane layout
Setup-DeptInfo            # split-tab: Claude in docs tab + SPA shell | npm dev tab
Setup-Arm                 # split-tab: Claude in docs tab + SPA shell | npm dev tab
```

## Architecture

The module uses a **barrel loader pattern**: `DevWorkspace.psm1` dot-sources everything in `Config/`, `Functions/`, and `Projects/` — drop a `.ps1` file in the right folder and it's automatically included.

### Core Flow

1. `Config/Workspace.Config.ps1` — defines `$TabColors`, `$ClaudeAccounts`, and `$ProjectPaths` (all paths built from `$global:CodeHome` for machine-portability)
2. `Functions/Invoke-AppDevSetup.ps1` — the central orchestrator for single-project layouts; calls `wt` CLI to create the multi-pane terminal layout
3. `Functions/Invoke-MonorepoDevSetup.ps1` — orchestrator for monorepos; opens a Claude tab plus a 2×2 grid tab (API/SPA shells + dev servers)
4. `Functions/Invoke-SplitTabDevSetup.ps1` — orchestrator for a full-tab Claude session in its own directory plus a vertically split code tab (shell | dev server)
5. `Functions/Invoke-Claude.ps1` — wraps the `claude-work`/`claude-personal` CLI aliases
6. `Functions/Invoke-DevServer.ps1` — `Invoke-NpmDev` and `Invoke-DotnetWatch` helpers
7. `Projects/*.ps1` — one file per project; each calls `Invoke-AppDevSetup` (or `Invoke-MonorepoDevSetup` / `Invoke-SplitTabDevSetup`) with hardcoded tab color, account, path, and dev server command

### Adding a New Project

1. Add the project path to `Config/Workspace.Config.ps1` under `$ProjectPaths`
2. Create `Projects/Invoke-<ProjectName>Setup.ps1` following the existing pattern
3. The function is auto-loaded on next module import

## Runtime Dependencies

- `$global:CodeHome` must be defined in the PowerShell profile (all project paths are relative to it)
- `claude-work` and `claude-personal` CLI aliases must be defined in the profile
- Windows Terminal (`wt.exe`) must be in PATH
- Node.js (`npm`) for frontend projects; .NET SDK (`dotnet`) for backend projects
