function Invoke-BitemarkSpaSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the Bitemark SPA project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.FrontEnd `
        -ClaudeAccount $script:ClaudeAccount.Personal `
        -WorkingDirectory $global:Project.BitemarkSpa `
        -ClaudeSession 'Bitemark SPA' `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.BitemarkSpa)'"

}

New-Alias -Name Setup-BitemarkSpa -Value Invoke-BitemarkSpaSetup -Force