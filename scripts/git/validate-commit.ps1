[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$MessageFile, [string]$Branch)

$ErrorActionPreference = 'Stop'
try {
    . (Join-Path $PSScriptRoot 'common.ps1')
    $data = Get-ProjectData
    if (-not $PSBoundParameters.ContainsKey('Branch')) { $Branch = Get-ActiveBranch }
    $message = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $MessageFile).Path, [Text.UTF8Encoding]::new($false, $true))
    Test-CommitMessage $message $Branch $data.policy $data.issues $data.numbers
    Write-Host 'Message de commit conforme.'
    exit 0
} catch {
    [Console]::Error.WriteLine("Refus. $($_.Exception.Message)")
    exit 1
}
