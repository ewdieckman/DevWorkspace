function Invoke-ArmSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the Assignment and Role Management SPA project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.FrontEnd `
        -ClaudeAccount $script:ClaudeAccount.Work `
        -WorkingDirectory $global:Project.Arm `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.Arm)'"

}

New-Alias -Name Setup-Arm -Value Invoke-ArmSetup -Force