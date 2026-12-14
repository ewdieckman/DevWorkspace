function Invoke-ArmSetup {
    <#
    .SYNOPSIS
        Opens a docs-first Claude tab plus a split SPA tab (shell | npm run dev) for the Assignment and Role Management project.
    #>
    [CmdletBinding()]
    param()

    Invoke-SplitTabDevSetup `
        -TabColor         $script:TabColor.FrontEnd `
        -ClaudeAccount    $script:ClaudeAccount.Work `
        -ClaudeDirectory  $global:Project.ArmDocs `
        -WorkingDirectory $global:Project.ArmSpa `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.ArmSpa)'"

}

New-Alias -Name Setup-Arm -Value Invoke-ArmSetup -Force
