function Invoke-MonorepoDevSetup {
    <#
    .SYNOPSIS
        Opens a two-tab Windows Terminal dev layout for a monorepo (API + SPA under one root).

    .DESCRIPTION
        Creates two Windows Terminal tabs:
          Tab 1 - a single full-tab Claude Code session rooted at RepoDirectory.
          Tab 2 - a 2x2 grid of shells:
                    +------------------+------------------+
                    | API cmd shell    | SPA cmd shell    |
                    +------------------+------------------+
                    | API dev server   | SPA dev server   |
                    +------------------+------------------+
                  Pass -SpaOnLeft to swap the columns (SPA left, API right).
        Claude always starts a fresh session (no resume).

    .PARAMETER TabColor
        The hex color string for the terminal tabs (e.g. '#FF6600').

    .PARAMETER ClaudeAccount
        The account identifier passed to Invoke-Claude (e.g. 'work' or 'personal').

    .PARAMETER RepoDirectory
        The Claude tab working directory - usually the monorepo root, but can be any
        folder (e.g. a documentation folder).

    .PARAMETER ApiDirectory
        The full path to the API project directory (API column panes).

    .PARAMETER SpaDirectory
        The full path to the SPA project directory (SPA column panes).

    .PARAMETER ApiDevServerCommand
        Optional command string to run in the API dev server pane. If omitted,
        the pane opens at ApiDirectory with no command.
        Example: "Invoke-DotnetWatch -WorkingDirectory 'C:\Dev\app\api' -Project 'src\api\Api.csproj'"

    .PARAMETER SpaDevServerCommand
        Optional command string to run in the SPA dev server pane. If omitted,
        the pane opens at SpaDirectory with no command.
        Example: "Invoke-NpmDev -WorkingDirectory 'C:\Dev\app\spa'"

    .PARAMETER SpaOnLeft
        Put the SPA column on the left and the API column on the right.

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
        [switch] $SpaOnLeft,

        [Parameter()]
        [int] $SplitPauseMs = 500
    )

    # Normalize paths (removes trailing slashes, etc.)
    $RepoDirectory = (Resolve-Path $RepoDirectory).Path
    $ApiDirectory  = (Resolve-Path $ApiDirectory).Path
    $SpaDirectory  = (Resolve-Path $SpaDirectory).Path

    # Dev server commands default to just opening at the project directory
    $apiCommand = if ($PSBoundParameters.ContainsKey('ApiDevServerCommand')) { $ApiDevServerCommand } else { "Set-Location '$ApiDirectory'" }
    $spaCommand = if ($PSBoundParameters.ContainsKey('SpaDevServerCommand')) { $SpaDevServerCommand } else { "Set-Location '$SpaDirectory'" }

    # Assign columns
    if ($SpaOnLeft) {
        $leftDirectory,  $leftCommand  = $SpaDirectory, $spaCommand
        $rightDirectory, $rightCommand = $ApiDirectory, $apiCommand
    }
    else {
        $leftDirectory,  $leftCommand  = $ApiDirectory, $apiCommand
        $rightDirectory, $rightCommand = $SpaDirectory, $spaCommand
    }

    # Tab 1: fresh full-tab Claude Code session
    wt --window 0 new-tab --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "Invoke-Claude -Account '$ClaudeAccount' -WorkingDirectory '$RepoDirectory'"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Tab 2, pane 0: left command shell (upper-left)
    wt --window 0 new-tab --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "Set-Location '$leftDirectory'"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Pane 1: right command shell (upper-right) - vertical split of pane 0
    wt --window 0 split-pane -V --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "Set-Location '$rightDirectory'"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Pane 2: right dev server (lower-right) - horizontal split of the focused pane 1
    wt --window 0 split-pane -H --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "$rightCommand"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Refocus pane 0 (upper-left) before splitting the left column
    wt --window 0 focus-pane --target 0

    Start-Sleep -Milliseconds $SplitPauseMs

    # Pane 3: left dev server (lower-left) - horizontal split of pane 0
    wt --window 0 split-pane -H --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "$leftCommand"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Land focus on the upper-left command pane
    wt --window 0 focus-pane --target 0
}
