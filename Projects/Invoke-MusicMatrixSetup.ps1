function Invoke-MusicMatrixSetup {
    <#
    .SYNOPSIS
        Opens a two-tab Windows Terminal monorepo dev layout for the MusicMatrix project.
    #>
    [CmdletBinding()]
    param()

    Invoke-MonorepoDevSetup `
        -TabColor      $script:TabColor.Neutral `
        -ClaudeAccount $script:ClaudeAccount.Personal `
        -RepoDirectory $global:Project.MusicMatrix `
        -ApiDirectory  $global:Project.MusicMatrixApi `
        -SpaDirectory  $global:Project.MusicMatrixSpa `
        -ApiDevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.MusicMatrixApi)' -Project 'src\api\Api.csproj'" `
        -SpaDevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.MusicMatrixSpa)'"

}

New-Alias -Name Setup-MusicMatrix -Value Invoke-MusicMatrixSetup -Force
