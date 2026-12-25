[CmdletBinding()]
param(
    [switch]$Apply,
    [switch]$UpdateExisting,
    [string]$Repository
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

. (Join-Path $PSScriptRoot 'common.ps1')
$project = Get-ProjectData
$milestone = $project.milestone

function Get-IssueBody {
    param([hashtable]$Issue)
    $body = $Issue.body
    foreach ($dep in $Issue.meta.dependencies) {
        $link = "[$dep]($($issues[$dep].filename))"
        if (-not $body.Contains($link)) { throw "Lien local invalide vers $dep." }
        $body = $body.Replace($link, $dep)
    }
    if ($body -match '\]\([^)]+\.md\)') { throw 'Lien local non résolu.' }
    $body
}

$labels = $project.labels
$issues = $project.issues
$order = $project.order
foreach ($id in $order) {
    $meta = $issues[$id].meta
    $issues[$id].body = Get-IssueBody $issues[$id]
    Write-Host "$id — $($meta.title) | $($meta.branch) | $($meta.labels -join ', ') | Prérequis $($meta.dependencies -join ', ')"
}
Write-Host "$($order.Count) issues validées pour $($milestone.title)."
if (-not $Apply) {
    Write-Host 'Simulation locale. Vérifier M1, créer les labels et issues absents, relever les numéros puis relier les dépendances.'
    return
}

Verify-Target
if ($project.numbers.Count -and $project.numbers.Count -ne $order.Count) {
    throw 'Correspondance partielle. Compléter le fichier après vérification du rapport.'
}
$mapPath = Join-Path $projectRoot $project.policy.mapping
$target = Find-Milestone
if (-not $target) { throw 'Publier la milestone M1 en premier.' }
$base = "repos/$Repository"
$remoteLabels = @(Invoke-GitHub "$base/labels?per_page=100" -Pages | ForEach-Object name)
$remoteIssues = @(Invoke-GitHub "$base/issues?state=all&per_page=100" -Pages |
    Where-Object { -not $_.PSObject.Properties['pull_request'] })
$existing = @{}
foreach ($id in $order) {
    $meta = $issues[$id].meta
    $found = @($remoteIssues | Where-Object {
        $_.title -match "(?<![A-Za-z0-9-])$id(?![A-Za-z0-9-])" -or
        $_.title -eq $meta.title -or $_.body -match "(?m)^- Identifiant local permanent · $id\s*$"
    })
    if ($found.Count -gt 1) { throw "Plusieurs issues correspondent à $id. Résoudre le doublon." }
    if ($found.Count) {
        $issue = $found[0]
        if (-not $issue.milestone -or $issue.milestone.number -ne $target.number -or
            $issue.title -cne "$id — $($meta.title)" -or
            @($meta.labels | Where-Object { $_ -notin $issue.labels.name }).Count) {
            throw "Issue existante incohérente pour $id. Vérifier manuellement avant reprise."
        }
        $existing[$id] = $issue
    }
}
foreach ($id in $project.numbers.Keys) {
    if (-not $existing.ContainsKey($id) -or $existing[$id].number -ne $project.numbers[$id]) {
        throw "Correspondance distante incompatible pour $id. Examiner le rapport précédent."
    }
}
foreach ($name in ($labels.Keys | Sort-Object)) {
    if ($name -notin $remoteLabels) {
        $item = $labels[$name]
        $null = Invoke-GitHub "$base/labels" -Method POST -Data @{
            name = $name; color = $item.color; description = $item.description
        }
        Write-Host "Label créé $name"
    }
}

# Première phase. Relever les numéros avant toute association.
$published = @{}
foreach ($id in $order) {
    $entry = $issues[$id]
    if ($existing.ContainsKey($id)) {
        $remote = $existing[$id]
        $status = 'Conservée'
    } else {
        $remote = Invoke-GitHub "$base/issues" -Method POST -Data @{
            title = "$id — $($entry.meta.title)"
            body = $entry.body
            labels = $entry.meta.labels
            milestone = $target.number
        }
        $status = 'Créée'
    }
    if (($remote.number -isnot [int] -and $remote.number -isnot [long]) -or $remote.number -le 0 -or
        $remote.html_url -ine "https://github.com/$Repository/issues/$($remote.number)" -or
        $remote.title -cne "$id — $($entry.meta.title)" -or
        @($published.Values | Where-Object { $_.number -eq $remote.number }).Count) {
        throw "Réponse incohérente pour $id. Vérifier le numéro, le titre et le dépôt avant reprise."
    }
    $published[$id] = $remote
    Write-Host "$status | $id | #$($remote.number) | $($remote.html_url)"
}

# Produire la correspondance uniquement avec les données réelles du dépôt vérifié.
$mapping = @{
    milestone = $milestone.id
    repository = $Repository
    issues = @(foreach ($id in $order) {
        @{ id = $id; number = $published[$id].number; url = $published[$id].html_url }
    })
}
$encoded = ConvertTo-Json -InputObject $mapping -Depth 5
if (-not (Test-Path -LiteralPath $mapPath)) {
    $temporary = $mapPath + '.' + [guid]::NewGuid().ToString('N') + '.tmp'
    try {
        [IO.File]::WriteAllText($temporary, $encoded + [char]10, [Text.UTF8Encoding]::new($false, $true))
        $verified = Get-IssueMap $temporary $issues
        if ($verified.Count -ne $order.Count) { throw 'Correspondance générée incomplète.' }
        [IO.File]::Move($temporary, $mapPath)
    } finally {
        if ([IO.File]::Exists($temporary)) { [IO.File]::Delete($temporary) }
    }
}
Write-Host "Correspondance disponible dans $mapPath."

# Seconde phase. Les références textuelles restent lisibles sans dépendances natives.
$incomplete = @()
foreach ($id in $order) {
    $entry = $issues[$id]
    if (-not $entry.meta.dependencies.Count) { continue }
    $remote = $published[$id]
    $references = @($entry.meta.dependencies | ForEach-Object { "- $_ (#$($published[$_].number))" })
    $section = "## Issues bloquantes" + [char]10 + ($references -join [char]10)
    if ($remote.body) {
        $body = $remote.body.Replace([string][char]13, '')
        $headings = [regex]::Matches($body, '(?m)^## Issues bloquantes[ \t]*$')
        if ($headings.Count -gt 0) {
            if ($headings.Count -ne 1 -or -not $body.TrimEnd().EndsWith($section, [StringComparison]::Ordinal)) {
                throw "Références divergentes ou dupliquées pour $id. Vérifier manuellement."
            }
            continue
        }
    }
    if ($existing.ContainsKey($id) -and (-not $UpdateExisting -or $remote.state -eq 'closed')) {
        $incomplete += $id
        continue
    }
    $current = Invoke-GitHub "$base/issues/$($remote.number)"
    if (-not $current.body -or $current.body -cne $remote.body -or $current.state -ne 'open' -or
        $current.body -match '(?m)^## Issues bloquantes') {
        throw "Conflit pour $id. Vérifier les références avant toute modification."
    }
    $updated = $current.body.TrimEnd() + [char]10 + [char]10 + $section
    $null = Invoke-GitHub "$base/issues/$($remote.number)" -Method PATCH -Data @{ body = $updated }
    Write-Host "Références ajoutées pour $id."
}
if ($incomplete.Count) {
    throw "Références à vérifier manuellement pour $($incomplete -join ', '). Pour les issues ouvertes, autoriser explicitement -UpdateExisting si nécessaire."
}
Write-Host 'Publication de M1 vérifiée. Conserver le tableau des identifiants, numéros et URL.'
