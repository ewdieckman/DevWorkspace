function Invoke-KeyTrackMpaSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the KeyTrack MPA project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.FrontEnd `
        -ClaudeAccount $script:ClaudeAccount.Personal `
        -WorkingDirectory $global:Project.KeyTrackMpa `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.KeyTrackMpa)'"

}

New-Alias -Name Setup-KeyTrackMpa -Value Invoke-KeyTrackMpaSetup -Force