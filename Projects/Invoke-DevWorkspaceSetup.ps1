function Invoke-DevWorkspaceSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the Dev Workspace project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.FrontEnd `
        -ClaudeAccount $script:ClaudeAccount.Personal `
        -WorkingDirectory $global:Project.DevWorkspace

}

New-Alias -Name Setup-DevWorkspace -Value Invoke-DevWorkspaceSetup -Force