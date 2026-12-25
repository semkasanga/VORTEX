[CmdletBinding()]
param(
    [switch]$Apply,
    [string]$Repository
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

. (Join-Path $PSScriptRoot 'common.ps1')
$project = Get-ProjectData
$milestone = $project.milestone

Write-Host $milestone.title
Write-Host $milestone.description
Write-Host "Composition vérifiée $($milestone.issueCount) issues. Validation finale $($milestone.finalIssue)."
if (-not $Apply) {
    Write-Host 'Simulation locale. En publication, rechercher M1 dans tous les états et créer uniquement si absente.'
    return
}

Verify-Target
$existing = Find-Milestone
if ($existing) {
    Write-Host "Milestone conservée $($existing.html_url)"
    return
}
$created = Invoke-GitHub "repos/$Repository/milestones" -Method POST -Data @{
    title = $milestone.title
    description = $milestone.description
}
Write-Host "Milestone créée $($created.html_url)"
