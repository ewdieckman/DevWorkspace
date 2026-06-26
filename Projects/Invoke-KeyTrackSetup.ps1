function Invoke-KeyTrackSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the KeyTrack Web and MPA projects.
    #>
    [CmdletBinding()]
    param()

    Setup-KeyTrackMpa
    Setup-KeyTrackWeb

}

New-Alias -Name Setup-KeyTrack -Value Invoke-KeyTrackSetup -Force