function Invoke-BitemarkSetup {
    <#
    .SYNOPSIS
        Opens a two-tab Windows Terminal monorepo dev layout for the Bitemark project.
    #>
    [CmdletBinding()]
    param()

    Invoke-MonorepoDevSetup `
        -TabColor      $script:TabColor.Neutral `
        -ClaudeAccount $script:ClaudeAccount.Personal `
        -RepoDirectory $global:Project.Bitemark `
        -ApiDirectory  $global:Project.BitemarkApi `
        -SpaDirectory  $global:Project.BitemarkSpa `
        -ApiDevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.BitemarkApi)' -Project 'src\api\Api.csproj'" `
        -SpaDevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.BitemarkSpa)'"

}

New-Alias -Name Setup-Bitemark -Value Invoke-BitemarkSetup -Force
