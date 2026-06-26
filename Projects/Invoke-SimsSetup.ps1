function Invoke-SimsSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the SIMS API and SPA projects.
    #>
    [CmdletBinding()]
    param()

    Setup-SimsSpa
    Setup-SimsApi

}

New-Alias -Name Setup-Sims -Value Invoke-SimsSetup -Force