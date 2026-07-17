function Invoke-LaunchpadSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the Launchpad project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.FrontEnd `
        -ClaudeAccount $script:ClaudeAccount.Personal `
        -WorkingDirectory $global:Project.Launchpad `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.Launchpad)'"

}

New-Alias -Name Setup-Launchpad -Value Invoke-LaunchpadSetup -Force