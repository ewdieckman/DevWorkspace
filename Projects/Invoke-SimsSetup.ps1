function Invoke-SimsSetup {
    <#
    .SYNOPSIS
        Opens a docs-rooted Claude tab plus a 2x2 grid tab (SPA left, API right) for the SIMS project.
    #>
    [CmdletBinding()]
    param()

    Invoke-MonorepoDevSetup `
        -TabColor      $script:TabColor.Neutral `
        -ClaudeAccount $script:ClaudeAccount.Work `
        -RepoDirectory $global:Project.SimsDocs `
        -ApiDirectory  $global:Project.SimsApi `
        -SpaDirectory  $global:Project.SimsSpa `
        -SpaOnLeft `
        -ApiDevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.SimsApi)' -Project 'src\api\Api.csproj'" `
        -SpaDevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.SimsSpa)'"

}

New-Alias -Name Setup-Sims -Value Invoke-SimsSetup -Force