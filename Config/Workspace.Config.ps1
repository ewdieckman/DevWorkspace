# Workspace.Config.ps1
# Shared project paths, tab colors, and Claude account identifiers.
# Edit this file to add new projects. Variables are module-scoped and
# available to all functions loaded by DevWorkspace.psm1.

#region Tab Colors
$script:TabColor = @{
    FrontEnd = '#5495f3'
    BackEnd  = '#04774a'
    DevOps   = '#ff8c00'
    Data     = '#c71585'
    Neutral  = '#5D5D5D'
}
#endregion

#region Claude Accounts
$script:ClaudeAccount = @{
    Work     = 'work'
    Personal = 'personal'
}
#endregion

#region OneDrive Accounts
# Resolves a OneDrive sync-root folder from the per-user registry by matching the
# account's UserEmail. Returns $null if OneDrive isn't configured for that email
# on this machine (e.g. only one account is signed in). Exported for ad-hoc use.
function Get-OneDriveUserFolder {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory)]
        [string] $UserEmail
    )

    Get-ChildItem 'HKCU:\Software\Microsoft\OneDrive\Accounts' -ErrorAction SilentlyContinue |
    ForEach-Object { Get-ItemProperty $_.PSPath } |
    Where-Object { $_.UserEmail -eq $UserEmail } |
    Select-Object -First 1 -ExpandProperty UserFolder
}

# Resolved OneDrive sync roots, used as path bases like $global:CodeHome.
$global:OneDrive = @{
    Personal = Get-OneDriveUserFolder -UserEmail 'eric@oggwest.com'
    Work     = Get-OneDriveUserFolder -UserEmail 'ewdieckman@wisc.edu'
}
#endregion

#region Project Paths
# $global:CodeHome is defined per-machine in $PROFILE, e.g.:
#   $global:CodeHome = 'D:\Code'
# All project paths are built relative to it so this config is machine-agnostic.
$global:Project = @{
    ArmDocs           = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\arm\documentation'
    ArmSpa            = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\arm\frontend'
    AssetUiDocs       = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\asset-ui\documentation'
    AssetUiSpa        = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\asset-ui\spa'
    AssetUiApi        = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\asset-ui\api'
    CalsAdTools       = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\infrastructure\active-directory\cals-adtools'
    Bitemark          = Join-Path $global:CodeHome 'github.com\ewdieckman\bitemark'
    BitemarkSpa       = Join-Path $global:CodeHome 'github.com\ewdieckman\bitemark\spa'
    BitemarkApi       = Join-Path $global:CodeHome 'github.com\ewdieckman\bitemark\api'
    DataHub           = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\datahub\frontend'
    DeptInfoDocs      = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\dept-info\documentation'
    DeptInfoSpa       = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\dept-info\frontend'
    DevWorkspace      = Join-Path $global:OneDrive.Personal 'Documents\PowerShell\Modules\DevWorkspace'
    FirewallConfig    = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\infrastructure\firewall\palo-alto-objects'
    KeyTrack          = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\aae\apps\keytrack'
    Heimdall          = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\heimdall'
    HeimdallApi       = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\heimdall\backend'
    HeimdallSpa       = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\heimdall\frontend'
    KeyTrackMpa       = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\aae\apps\keytrack\src\web\ClientApp'
    Launchpad         = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\users\ewdieckman\launchpad'
    LinuxScripts      = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\infrastructure\linux\linux-scripts'
    LinuxSystemConfig = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\infrastructure\linux\linux-system-config'
    LocalAdmin        = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\infrastructure\local-admin'
    MusicMatrix       = Join-Path $global:CodeHome 'github.com\ewdieckman\musicmatrix'
    MusicMatrixApi    = Join-Path $global:CodeHome 'github.com\ewdieckman\musicmatrix\api'
    MusicMatrixSpa    = Join-Path $global:CodeHome 'github.com\ewdieckman\musicmatrix\spa'
    NnfDbApi          = Join-Path $global:CodeHome 'github.com\ewdieckman\nevernotdb-api'
    NnfDbSpa          = Join-Path $global:CodeHome 'github.com\ewdieckman\nevernotdb-spa'
    Saps              = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\saps\frontend'
    SimsDocs          = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\sims\documentation'
    SimsSpa           = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\sims\spa'
    SimsApi           = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\sims\api'
    SshKeys           = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\infrastructure\ssh-keys'
    VisorDocs         = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\visor\documentation'
    VisorSpa          = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\visor\spa'
    VisorApi          = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\visor\api'
    Wra               = Join-Path $global:CodeHome 'git.doit.wisc.edu\cals\appdev\projects\wra\frontend'
}
#endregion
