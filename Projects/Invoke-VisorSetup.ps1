function Invoke-VisorSetup {
    <#
    .SYNOPSIS
        Opens a docs-rooted Claude tab plus a 2x2 grid tab (SPA left, API right) for the Visor project.
    #>
    [CmdletBinding()]
    param()

    Invoke-MonorepoDevSetup `
        -TabColor      $script:TabColor.Neutral `
        -ClaudeAccount $script:ClaudeAccount.Work `
        -RepoDirectory $global:Project.VisorDocs `
        -ApiDirectory  $global:Project.VisorApi `
        -SpaDirectory  $global:Project.VisorSpa `
        -SpaOnLeft `
        -ApiDevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.VisorApi)' -Project 'src\api\Api.csproj'" `
        -SpaDevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.VisorSpa)'"

}

New-Alias -Name Setup-Visor -Value Invoke-VisorSetup -Force
