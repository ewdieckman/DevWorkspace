function Invoke-SimsSpaSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the SIMS SPA project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.FrontEnd `
        -ClaudeAccount $script:ClaudeAccount.Work `
        -WorkingDirectory $global:Project.SimsSpa `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.SimsSpa)'"

}

New-Alias -Name Setup-SimsSpa -Value Invoke-SimsSpaSetup -Force