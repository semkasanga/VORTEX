[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$root = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
$realMap = Join-Path $root 'scripts/github/issue-map.json'
$initialHash = (Get-FileHash -LiteralPath $realMap).Hash
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$results = [Collections.Generic.List[object]]::new()
$queue = [Collections.Generic.List[string]]::new()
$repository = 'essai/vortex'
$base = "repos/$repository"
$launchPath = $env:PATH
$sourceEncoding = $OutputEncoding
$consoleEncoding = [Console]::OutputEncoding

function Assert-Case {
    param([string]$Name, [scriptblock]$Action, [string]$Refusal)
    $failure = ''
    try { $null = & $Action } catch { $failure = $_.Exception.Message }
    $passed = if ($Refusal) { $failure -like "*$Refusal*" } else { -not $failure }
    $status = if ($passed) { 'Réussi' } else { 'Échoué' }
    Write-Host "$status | $group | $Name"
    if (-not $passed) { Write-Host 'Résultat inattendu. Vérifier le scénario et les appels du double.' }
    $results.Add([pscustomobject]@{group=$group;passed=$passed})
}

function Add-Reply {
    param([string]$Text, [int]$Code = 0)
    $queue.Add("$Code|$Text")
}

function Add-Object {
    param($Value)
    Add-Reply (ConvertTo-Json -InputObject $Value -Depth 12 -Compress)
}

function Reset-Calls {
    $queue.Clear()
    [IO.File]::WriteAllText($log, '', $utf8)
}

function Get-Calls {
    [IO.File]::ReadAllLines($log, $utf8)
}

function Get-Sent {
    param([int]$Index)
    $bytes = [IO.File]::ReadAllBytes((Join-Path $sandbox "$Index.json"))
    ConvertFrom-Json -InputObject $utf8.GetString($bytes)
}

function Start-Scenario {
    param([string]$Script, [hashtable]$Options)
    [IO.File]::WriteAllLines($replies, $queue.ToArray(), $utf8)
    if ((Get-Command gh -CommandType Application).Source -ne $fake -or $env:PATH -ne $sandbox) {
        throw 'Isolation du double impossible.'
    }
    & (Join-Path $projectRoot "scripts/github/publish-$Script.ps1") @Options 6>$null
}

function Add-Target {
    param([bool]$Push = $true, [bool]$Archived = $false)
    Add-Reply 'Compte autorisé'
    Add-Object @{full_name=$repository; private=$false; archived=$Archived; has_issues=$true; permissions=@{push=$Push}}
}

function Add-Milestone {
    param([string]$Title = $data.milestone.title, [string]$State = 'open')
    Add-Object @(,@(@{title=$Title;state=$State;number=1;html_url="https://github.com/$repository/milestone/1"}))
}

function Assert-NoWrites {
    if (@(Get-Calls | Where-Object { $_ -match ' --method (POST|PATCH|PUT|DELETE) ' }).Count) {
        throw 'Écriture inattendue.'
    }
}

$temp = [IO.Path]::GetFullPath([IO.Path]::GetTempPath())
$sandbox = Join-Path $temp ('VORTEX github ' + [guid]::NewGuid().ToString('N'))
$null = [IO.Directory]::CreateDirectory($sandbox)
try {
    $fake = Join-Path $sandbox 'gh.exe'
    $log = Join-Path $sandbox 'appels'
    $replies = Join-Path $sandbox 'reponses'
    $compiler = Join-Path $env:WINDIR 'Microsoft.NET/Framework64/v4.0.30319/csc.exe'
    if (-not (Test-Path -LiteralPath $compiler)) { throw 'Compilateur C# de Windows indisponible.' }
    & $compiler /nologo /target:exe "/out:$fake" (Join-Path $PSScriptRoot 'fixtures/gh.cs')
    if ($LASTEXITCODE -ne 0) { throw 'Compilation du double local impossible.' }
    $projectRoot = Join-Path $sandbox 'projet'
    foreach ($folder in @('scripts/github','scripts/git','docs/issues/m1')) {
        $dest = Join-Path $projectRoot $folder
        $null = [IO.Directory]::CreateDirectory($dest)
        foreach ($file in Get-ChildItem -LiteralPath (Join-Path $root $folder) -File) {
            if ($file.Name -ne 'issue-map.json') { Copy-Item -LiteralPath $file.FullName -Destination $dest }
        }
    }
    $env:PATH = $sandbox
    . (Join-Path $projectRoot 'scripts/github/common.ps1')
    $data = Get-ProjectData
    $mapPath = Join-Path $projectRoot 'scripts/github/issue-map.json'
    $applyOptions = @{Apply=$true;Repository=$repository}
    foreach ($name in @('encoding','pagination','milestone','publication','mapping')) {
        & (Join-Path $PSScriptRoot "test-$name.ps1")
    }
} finally {
    $env:PATH = $launchPath
    $OutputEncoding = $sourceEncoding
    [Console]::OutputEncoding = $consoleEncoding
    $resolved = (Resolve-Path -LiteralPath $sandbox).Path
    if ($resolved -cne $sandbox -or (Split-Path $resolved -Parent).TrimEnd('\','/') -ne $temp.TrimEnd('\','/') -or
        (Split-Path $resolved -Leaf) -cnotmatch '^VORTEX github [a-f0-9]{32}$') {
        throw 'Chemin temporaire inattendu. Nettoyage interrompu.'
    }
    Remove-Item -LiteralPath $resolved -Recurse -Force
    if ((Get-FileHash -LiteralPath $realMap).Hash -ne $initialHash) { throw 'Correspondance réelle modifiée.' }
}
foreach ($set in ($results | Group-Object group)) {
    $failures = @($set.Group | Where-Object { -not $_.passed }).Count
    Write-Host "$($set.Name) | $($set.Count) tests | $failures échecs"
}
if (@($results | Where-Object { -not $_.passed }).Count) { exit 1 }
exit 0
