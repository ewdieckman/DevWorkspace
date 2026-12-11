function Invoke-AssetUISetup {
    <#
    .SYNOPSIS
        Opens a docs-rooted Claude tab plus a 2x2 grid tab (SPA left, API right) for the Asset UI project.
    #>
    [CmdletBinding()]
    param()

    Invoke-MonorepoDevSetup `
        -TabColor      $script:TabColor.Neutral `
        -ClaudeAccount $script:ClaudeAccount.Work `
        -RepoDirectory $global:Project.AssetUiDocs `
        -ApiDirectory  $global:Project.AssetUiApi `
        -SpaDirectory  $global:Project.AssetUiSpa `
        -SpaOnLeft `
        -ApiDevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.AssetUiApi)' -Project 'src\api\Api.csproj'" `
        -SpaDevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.AssetUiSpa)'"

}

New-Alias -Name Setup-AssetUI -Value Invoke-AssetUISetup -Force
