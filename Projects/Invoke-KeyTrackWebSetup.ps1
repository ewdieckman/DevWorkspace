function Invoke-KeyTrackWebSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the KeyTrack Web project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.BackEnd `
        -ClaudeAccount $script:ClaudeAccount.Work `
        -WorkingDirectory $global:Project.KeyTrack `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-DotnetWatch -WorkingDirectory '$($global:Project.KeyTrack)' -Project 'src\web\Web.csproj'"
}

New-Alias -Name Setup-KeyTrackWeb -Value Invoke-KeyTrackWebSetup -Force