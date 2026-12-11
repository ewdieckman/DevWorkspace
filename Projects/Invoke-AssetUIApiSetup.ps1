function Invoke-AssetUIApiSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the Asset UI API project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.BackEnd `
        -ClaudeAccount $script:ClaudeAccount.Work `
        -WorkingDirectory $global:Project.AssetUiApi `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.AssetUiApi)' -Project 'src\api\Api.csproj'"
}

New-Alias -Name Setup-AssetUIApi -Value Invoke-AssetUIApiSetup -Force
