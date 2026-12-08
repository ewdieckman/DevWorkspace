function Invoke-DeptInfoSetup {
    <#
    .SYNOPSIS
        Opens a docs-first Claude tab plus a split SPA tab (shell | npm run dev) for the dept-info project.
    #>
    [CmdletBinding()]
    param()

    Invoke-SplitTabDevSetup `
        -TabColor         $script:TabColor.FrontEnd `
        -ClaudeAccount    $script:ClaudeAccount.Work `
        -ClaudeDirectory  $global:Project.DeptInfoDocs `
        -WorkingDirectory $global:Project.DeptInfoSpa `
        -DevServerCommand "Invoke-NpmDev -WorkingDirectory '$($global:Project.DeptInfoSpa)'"

}

New-Alias -Name Setup-DeptInfo -Value Invoke-DeptInfoSetup -Force
