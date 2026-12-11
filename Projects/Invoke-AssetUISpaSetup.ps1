function Invoke-AssetUISpaSetup {
    <#
    .SYNOPSIS
        Opens a Windows Terminal dev layout for the Asset UI SPA project.
    #>
    [CmdletBinding()]
    param()

    Invoke-AppDevSetup `
        -TabColor      $script:TabColor.FrontEnd `
        -ClaudeAccount $script:ClaudeAccount.Work `
        -WorkingDirectory $global:Project.AssetUiSpa `
        -IncludeDevServerPane `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.AssetUiSpa)'"

}

New-Alias -Name Setup-AssetUISpa -Value Invoke-AssetUISpaSetup -Force
