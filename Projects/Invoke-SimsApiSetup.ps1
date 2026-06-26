function Invoke-SimsApiSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the SIMS API project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.BackEnd `
        -ClaudeAccount $script:ClaudeAccount.Work `
        -WorkingDirectory $global:Project.SimsApi `
        -ClaudeSession 'SIMS API' `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.SimsApi)' -Project 'src\api\Api.csproj'"
}

New-Alias -Name Setup-SimsApi -Value Invoke-SimsApiSetup -Force