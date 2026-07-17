function Invoke-HeimdallSetup {
    <#
    .SYNOPSIS
        Opens a two-tab Windows Terminal monorepo dev layout for the Heimdall project.
    #>
    [CmdletBinding()]
    param()

    Invoke-MonorepoDevSetup `
        -TabColor      $script:TabColor.Neutral `
        -ClaudeAccount $script:ClaudeAccount.Personal `
        -RepoDirectory $global:Project.Heimdall `
        -ApiDirectory  $global:Project.HeimdallApi `
        -SpaDirectory  $global:Project.HeimdallSpa `
        -ApiDevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.HeimdallApi)' -Project 'src\api\Api.csproj'" `
        -SpaDevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.HeimdallSpa)'"

}

New-Alias -Name Setup-Heimdall -Value Invoke-HeimdallSetup -Force
