$group = 'Publication'
$records = @{}
$labels = @($data.labels.Keys | Sort-Object)
$entries = @($data.order)
$number = 0
foreach ($id in $entries) {
    $number++
    $entry = $data.issues[$id]
    $body = $entry.body
    foreach ($dep in $entry.meta.dependencies) {
        $body = $body.Replace("[$dep]($($data.issues[$dep].filename))", $dep)
    }
    $records[$id] = @{
        title = "$id — $($entry.meta.title)"
        body = $body
        labels = @($entry.meta.labels | ForEach-Object { @{name=$_} })
        milestone = @{number=1}
        number = $number
        html_url = "https://github.com/$repository/issues/$number"
        state = 'open'
    }
}

function Add-Inventory {
    param([array]$Existing, [array]$Names = $labels)
    Reset-Calls
    Add-Target
    Add-Milestone
    $remoteLabels = @($Names | ForEach-Object { @{name=$_} })
    Add-Object @(,$remoteLabels)
    Add-Object @(,$Existing)
}

function Add-References {
    param([string[]]$Ids)
    foreach ($id in $Ids) {
        if ($data.issues[$id].meta.dependencies.Count) {
            Add-Object $records[$id]
            Add-Object $records[$id]
        }
    }
}

function Test-InventoryRefusal {
    param([string]$CaseName, [array]$Existing, [string]$Failure)
    Add-Inventory $Existing
    Assert-Case $CaseName { Start-Scenario issues $applyOptions } $Failure
    Assert-Case "$CaseName sans écriture" { Assert-NoWrites }
}

$first = $records['M1-001']
Test-InventoryRefusal 'Doublon' @($first,$first) 'Plusieurs issues'
$first.milestone.number = 2
Test-InventoryRefusal 'Autre milestone' @($first) 'Issue existante incohérente'
$first.milestone.number = 1
$oldLabels = $first.labels
$first.labels = @(@{name='type:docs'})
Test-InventoryRefusal 'Labels incohérents' @($first) 'Issue existante incohérente'
$first.labels = $oldLabels
$oldTitle = $first.title
$first.title = $first.title.Replace('—','-')
Test-InventoryRefusal 'Titre incohérent' @($first) 'Issue existante incohérente'
$first.title = $oldTitle

Add-Inventory @() @()
foreach ($name in $labels) { Add-Object @{name=$name} }
foreach ($id in $entries) { Add-Object $records[$id] }
Add-References $entries
$group = 'Intégration simulée'
Assert-Case 'Publication initiale des 18 issues et des 31 labels' {
    Start-Scenario issues $applyOptions
    $calls = @(Get-Calls)
    if (@($calls -match ' --method POST .+/labels ').Count -ne 31 -or
        @($calls -match ' --method POST .+/issues ').Count -ne 18 -or
        @($calls -match ' --method PATCH ').Count -ne 16) { throw 'Nombre de requêtes incorrect.' }
}
Assert-Case 'Descriptions et couleurs des 31 labels' {
    for ($i=0; $i -lt $labels.Count; $i++) {
        $label = $data.labels[$labels[$i]]
        $sent = Get-Sent ($i+5)
        if ($sent.name -cne $label.name -or $sent.description -cne $label.description -or
            $sent.color -cne $label.color) { throw 'Label altéré.' }
    }
}
Assert-Case 'Titres, corps Markdown, labels et rattachement des 18 issues' {
    for ($i=0; $i -lt $entries.Count; $i++) {
        $id = $entries[$i]
        $sent = Get-Sent ($i+36)
        if ($sent.title -cne $records[$id].title -or $sent.body -cne $records[$id].body -or
            $sent.milestone -ne 1 -or ($sent.labels -join ',') -cne ($data.issues[$id].meta.labels -join ',')) {
            throw 'Contenu ou association incorrecte.'
        }
    }
}
Assert-Case 'Les 48 références apparaissent une seule fois' {
    $index = 55
    $count = 0
    foreach ($id in $entries) {
        $deps = $data.issues[$id].meta.dependencies
        if (-not $deps.Count) { continue }
        $sent = Get-Sent $index
        $lines = @($deps | ForEach-Object { "- $_ (#$($records[$_].number))" })
        $section = "## Issues bloquantes" + [char]10 + ($lines -join [char]10)
        if ($sent.body -cne ($records[$id].body + [char]10 + [char]10 + $section)) { throw 'Section incorrecte.' }
        $records[$id].body = $sent.body
        $count += $deps.Count
        $index += 2
    }
    if ($count -ne 48) { throw 'Nombre de dépendances incorrect.' }
}
$all = @($entries | ForEach-Object { $records[$_] })
$first.state = 'closed'
$first.body += ' Discussion conservée.'
$hash = (Get-FileHash -LiteralPath $mapPath).Hash
Add-Inventory $all
Assert-Case 'Nouvelle publication avec issues ouvertes et fermées, sans écriture' {
    Start-Scenario issues $applyOptions
    Assert-NoWrites
    if ((Get-FileHash -LiteralPath $mapPath).Hash -ne $hash) { throw 'Correspondance remplacée.' }
}
$group = 'Sécurité'
foreach ($script in @('milestone','issues')) {
    Reset-Calls
    Assert-Case "Dépôt différent de la correspondance $script" {
        Start-Scenario $script @{Apply=$true;Repository='autre/projet'}
    } 'autre dépôt'
    Assert-Case "Aucun appel sur autre dépôt $script" { if (@(Get-Calls).Count) { throw 'Appel inattendu.' } }
}
$group = 'Publication'
$first.number = 99
Test-InventoryRefusal 'Numéro distant contradictoire' $all 'Correspondance distante incompatible'
$first.number = 1
$first.state = 'open'
$second = $records['M1-002']
$completeBody = $second.body
$second.body = $completeBody.Split([string[]]@('## Issues bloquantes'),[StringSplitOptions]::None)[0].TrimEnd()
Add-Inventory $all
Assert-Case 'Modification sans autorisation refusée' { Start-Scenario issues $applyOptions } 'Références à vérifier'
Assert-Case 'Aucune modification sans autorisation' { Assert-NoWrites }
$update = @{Apply=$true;Repository=$repository;UpdateExisting=$true}
$second.state = 'closed'
Add-Inventory $all
Assert-Case 'Issue fermée préservée même avec autorisation' { Start-Scenario issues $update } 'Références à vérifier'
Assert-Case 'Aucune modification de la fiche fermée' { Assert-NoWrites }
$second.state = 'open'
Add-Inventory $all
Add-Object $second
Add-Object $second
Assert-Case 'Ajout autorisé et limité aux références manquantes' {
    Start-Scenario issues $update
    if ((Get-Sent 6).body -cne $completeBody -or @((Get-Calls) -match ' --method PATCH ').Count -ne 1) {
        throw 'Mise à jour incorrecte.'
    }
}
$second.body = $completeBody + [char]10 + '## Issues bloquantes'
Add-Inventory $all
Assert-Case 'Section dupliquée refusée' { Start-Scenario issues $update } 'Références divergentes'
$second.body = $completeBody
$group = 'Intégration simulée'
[IO.File]::Delete($mapPath)
$partial = @($all[0..4])
Add-Inventory $partial
$invalid = $records[$entries[5]].Clone()
$invalid.html_url = "https://github.com/autre/projet/issues/6"
Add-Object $invalid
Assert-Case 'Réponse de création rattachée à un autre dépôt' { Start-Scenario issues $applyOptions } 'Réponse incohérente'
Add-Inventory $partial
Add-Reply 'Erreur de publication' 1
Assert-Case 'Interruption en première phase' { Start-Scenario issues $applyOptions } 'Échec de GitHub CLI'
Assert-Case 'Aucune correspondance partielle écrite' {
    if (Test-Path -LiteralPath $mapPath) { throw 'Correspondance prématurée.' }
}
Add-Inventory $partial
foreach ($id in $entries[5..17]) { Add-Object $records[$id] }
Assert-Case 'Reprise sans recréer les cinq issues existantes' {
    Start-Scenario issues $applyOptions
    $calls = @(Get-Calls)
    if (@($calls -match ' --method POST .+/issues ').Count -ne 13 -or
        (Get-IssueMap $mapPath $data.issues).Count -ne 18) {
        throw 'Reprise incorrecte.'
    }
}
