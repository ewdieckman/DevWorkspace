function Invoke-MonorepoDevSetup {
    <#
    .SYNOPSIS
        Opens a two-tab Windows Terminal dev layout for a monorepo (API + SPA under one root).

    .DESCRIPTION
        Creates two Windows Terminal tabs:
          Tab 1 - a single full-tab Claude Code session rooted at the repository.
          Tab 2 - a 2x2 grid of shells:
                    +------------------+------------------+
                    | API cmd shell    | SPA cmd shell    |
                    +------------------+------------------+
                    | API dev server   | SPA dev server   |
                    +------------------+------------------+
        Claude always starts a fresh session (no resume).

    .PARAMETER TabColor
        The hex color string for the terminal tabs (e.g. '#FF6600').

    .PARAMETER ClaudeAccount
        The account identifier passed to Invoke-Claude (e.g. 'work' or 'personal').

    .PARAMETER RepoDirectory
        The full path to the monorepo root; used as the Claude tab working directory.

    .PARAMETER ApiDirectory
        The full path to the API project directory (upper-left / lower-left panes).

    .PARAMETER SpaDirectory
        The full path to the SPA project directory (upper-right / lower-right panes).

    .PARAMETER ApiDevServerCommand
        Optional command string to run in the API dev server pane (lower-left). If omitted,
        the pane opens at ApiDirectory with no command.
        Example: "Invoke-DotnetWatch -WorkingDirectory 'C:\Dev\app\api' -Project 'src\api\Api.csproj'"

    .PARAMETER SpaDevServerCommand
        Optional command string to run in the SPA dev server pane (lower-right). If omitted,
        the pane opens at SpaDirectory with no command.
        Example: "Invoke-NpmDev -WorkingDirectory 'C:\Dev\app\spa'"

    .PARAMETER SplitPauseMs
        Milliseconds to wait between wt commands. Defaults to 500.

    .EXAMPLE
        Invoke-MonorepoDevSetup -TabColor '#5D5D5D' -ClaudeAccount 'personal' `
            -RepoDirectory 'C:\Dev\app' -ApiDirectory 'C:\Dev\app\api' -SpaDirectory 'C:\Dev\app\spa' `
            -ApiDevServerCommand "Invoke-DotnetWatch -WorkingDirectory 'C:\Dev\app\api' -Project 'src\api\Api.csproj'" `
            -SpaDevServerCommand "Invoke-NpmDev -WorkingDirectory 'C:\Dev\app\spa'"
    #>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [ValidatePattern('^#[0-9A-Fa-f]{6}$')]
        [string] $TabColor,

        [Parameter(Mandatory)]
        [string] $ClaudeAccount,

        [Parameter(Mandatory)]
        [ValidateScript({ Test-Path $_ -PathType Container })]
        [string] $RepoDirectory,

        [Parameter(Mandatory)]
        [ValidateScript({ Test-Path $_ -PathType Container })]
        [string] $ApiDirectory,

        [Parameter(Mandatory)]
        [ValidateScript({ Test-Path $_ -PathType Container })]
        [string] $SpaDirectory,

        [Parameter()]
        [string] $ApiDevServerCommand,

        [Parameter()]
        [string] $SpaDevServerCommand,

        [Parameter()]
        [int] $SplitPauseMs = 500
    )

    # Normalize paths (removes trailing slashes, etc.)
    $RepoDirectory = (Resolve-Path $RepoDirectory).Path
    $ApiDirectory  = (Resolve-Path $ApiDirectory).Path
    $SpaDirectory  = (Resolve-Path $SpaDirectory).Path

    # Tab 1: fresh Claude Code session rooted at the repo
    wt --window 0 new-tab --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "Invoke-Claude -Account '$ClaudeAccount' -WorkingDirectory '$RepoDirectory'"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Tab 2, pane 0: API command shell (upper-left)
    wt --window 0 new-tab --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "Set-Location '$ApiDirectory'"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Pane 1: SPA command shell (upper-right) � vertical split of pane 0
    wt --window 0 split-pane -V --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "Set-Location '$SpaDirectory'"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Pane 2: SPA dev server (lower-right) � horizontal split of the focused pane 1
    $spaCommand = if ($PSBoundParameters.ContainsKey('SpaDevServerCommand')) {
        $SpaDevServerCommand
    }
    else {
        "Set-Location '$SpaDirectory'"
    }
    wt --window 0 split-pane -H --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "$spaCommand"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Refocus pane 0 (API command, upper-left) before splitting the left column
    wt --window 0 focus-pane --target 0

    Start-Sleep -Milliseconds $SplitPauseMs

    # Pane 3: API dev server (lower-left) � horizontal split of pane 0
    $apiCommand = if ($PSBoundParameters.ContainsKey('ApiDevServerCommand')) {
        $ApiDevServerCommand
    }
    else {
        "Set-Location '$ApiDirectory'"
    }
    wt --window 0 split-pane -H --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "$apiCommand"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Land focus on the grid's API command pane (upper-left)
    wt --window 0 focus-pane --target 0
}
