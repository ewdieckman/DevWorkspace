function Invoke-SplitTabDevSetup {
    <#
    .SYNOPSIS
        Opens a two-tab Windows Terminal dev layout: a full-tab Claude session plus a split code tab.

    .DESCRIPTION
        Creates two Windows Terminal tabs:
          Tab 1 - a single full-tab Claude Code session rooted at ClaudeDirectory
                  (e.g. a documentation folder, separate from the code).
          Tab 2 - a vertical split:
                    +------------------+------------------+
                    | command shell    | dev server       |
                    +------------------+------------------+
                  Both panes start in WorkingDirectory.
        Claude always starts a fresh session (no resume).

    .PARAMETER TabColor
        The hex color string for the terminal tabs (e.g. '#FF6600').

    .PARAMETER ClaudeAccount
        The account identifier passed to Invoke-Claude (e.g. 'work' or 'personal').

    .PARAMETER ClaudeDirectory
        The full path used as the Claude tab working directory.

    .PARAMETER WorkingDirectory
        The full path to the code project directory (both panes of tab 2).

    .PARAMETER DevServerCommand
        Optional command string to run in the dev server pane (right). If omitted,
        the pane opens at WorkingDirectory with no command.
        Example: "Invoke-NpmDev -WorkingDirectory 'C:\Dev\app\frontend'"

    .PARAMETER SplitPauseMs
        Milliseconds to wait between wt commands. Defaults to 500.

    .EXAMPLE
        Invoke-SplitTabDevSetup -TabColor '#5495f3' -ClaudeAccount 'work' `
            -ClaudeDirectory 'C:\Dev\app\documentation' -WorkingDirectory 'C:\Dev\app\frontend' `
            -DevServerCommand "Invoke-NpmDev -WorkingDirectory 'C:\Dev\app\frontend'"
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
        [string] $ClaudeDirectory,

        [Parameter(Mandatory)]
        [ValidateScript({ Test-Path $_ -PathType Container })]
        [string] $WorkingDirectory,

        [Parameter()]
        [string] $DevServerCommand,

        [Parameter()]
        [int] $SplitPauseMs = 500
    )

    # Normalize paths (removes trailing slashes, etc.)
    $ClaudeDirectory  = (Resolve-Path $ClaudeDirectory).Path
    $WorkingDirectory = (Resolve-Path $WorkingDirectory).Path

    # Tab 1: fresh full-tab Claude Code session
    wt --window 0 new-tab --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "Invoke-Claude -Account '$ClaudeAccount' -WorkingDirectory '$ClaudeDirectory'"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Tab 2, pane 0: command shell (left)
    wt --window 0 new-tab --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "Set-Location '$WorkingDirectory'"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Pane 1: dev server (right) - vertical split of pane 0
    $devCommand = if ($PSBoundParameters.ContainsKey('DevServerCommand')) {
        $DevServerCommand
    }
    else {
        "Set-Location '$WorkingDirectory'"
    }
    wt --window 0 split-pane -V --tabColor $TabColor -p "PowerShell" -- pwsh -NoExit -Command "$devCommand"

    Start-Sleep -Milliseconds $SplitPauseMs

    # Land focus on the command shell (left)
    wt --window 0 focus-pane --target 0
}
