[CmdletBinding()]
param([string]$Branch)

$ErrorActionPreference = 'Stop'
try {
    . (Join-Path $PSScriptRoot 'common.ps1')
    $data = Get-ProjectData
    if (-not $PSBoundParameters.ContainsKey('Branch')) { $Branch = Get-ActiveBranch }
    $id = Get-IssueBranch $Branch $data.policy $data.issues
    if ($id) { Write-Host "Branche conforme pour $id." }
    else { Write-Host 'Branche permanente reconnue. Commit et push directs interdits.' }
    exit 0
} catch {
    [Console]::Error.WriteLine("Refus. $($_.Exception.Message)")
    exit 1
}
