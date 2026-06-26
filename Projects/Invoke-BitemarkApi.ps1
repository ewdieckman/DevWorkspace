function Invoke-BitemarkApiSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the Bitemark API project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.BackEnd `
        -ClaudeAccount $script:ClaudeAccount.Personal `
        -WorkingDirectory $global:Project.BitemarkApi `
        -ClaudeSession 'Bitemark API' `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.BitemarkApi)'"

}

New-Alias -Name Setup-BitemarkSpa -Value Invoke-BitemarkSpaSetup -Force