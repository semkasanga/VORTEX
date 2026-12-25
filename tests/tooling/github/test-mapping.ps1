$group = 'Correspondance'
$official = @(1,3,5,7,2,4,6,8,11,14,9,15,16,10,12,18,13,17)
Assert-Case 'Correspondance officielle UTF-8 et champs publics uniquement' {
    $map = ConvertFrom-Json -InputObject $utf8.GetString([IO.File]::ReadAllBytes($realMap))
    if ($map.repository -cne 'semkasanga/VORTEX' -or $map.milestone -cne 'M1' -or
        $map.issues.Count -ne 18 -or @($map.PSObject.Properties).Count -ne 3) { throw 'Structure non conforme.' }
    $numbers = Get-IssueMap $realMap $data.issues
    for ($i=0; $i -lt $official.Count; $i++) {
        $id = 'M1-{0:D3}' -f ($i+1)
        if ($numbers[$id] -ne $official[$i]) { throw 'Numéro officiel différent.' }
    }
    foreach ($entry in $map.issues) {
        if (@($entry.PSObject.Properties).Count -ne 3) { throw 'Champ supplémentaire.' }
    }
}
Assert-Case 'Les 18 références sont acceptées par le validateur de commits' {
    $numbers = Get-IssueMap $realMap $data.issues
    foreach ($id in $data.order) {
        $message = "docs(verification): vérifier la référence" + [char]10 + [char]10 + "Issue: $id" + [char]10 + "Refs: #$($numbers[$id])"
        Test-CommitMessage $message $data.issues[$id].meta.branch $data.policy $data.issues $numbers
    }
}
Assert-Case 'Référence contradictoire refusée' {
    $numbers = Get-IssueMap $realMap $data.issues
    $message = "docs(verification): vérifier la référence" + [char]10 + [char]10 + 'Issue: M1-001' + [char]10 + 'Refs: #2'
    Test-CommitMessage $message $data.issues['M1-001'].meta.branch $data.policy $data.issues $numbers
} 'numéro réel'
Assert-Case 'Correspondance simulée complète et unique' {
    $numbers = Get-IssueMap $mapPath $data.issues
    if ($numbers.Count -ne 18) { throw 'Correspondance incomplète.' }
    for ($i=0; $i -lt $data.order.Count; $i++) {
        if ($numbers[$data.order[$i]] -ne $i+1) { throw 'Numéro inattendu.' }
    }
}
$fixture = Join-Path $sandbox 'correspondance.json'
foreach ($case in @('Identifiant inconnu','Identifiant dupliqué','Numéro dupliqué','URL contradictoire','Dépôt incohérent')) {
    $map = Read-JsonFile $mapPath
    switch ($case) {
        'Identifiant inconnu' { $map.issues[0].id = 'M1-099' }
        'Identifiant dupliqué' { $map.issues[0].id = $map.issues[1].id }
        'Numéro dupliqué' { $map.issues[0].number = $map.issues[1].number; $map.issues[0].url = $map.issues[1].url }
        'URL contradictoire' { $map.issues[0].url = $map.issues[1].url }
        'Dépôt incohérent' { $map.repository = 'autre/projet' }
    }
    [IO.File]::WriteAllText($fixture,(ConvertTo-Json -InputObject $map -Depth 5),$utf8)
    Assert-Case $case { Get-IssueMap $fixture $data.issues } 'Référence GitHub incohérente'
}
[IO.File]::WriteAllBytes($fixture,[byte[]]@(255,255))
Assert-Case 'UTF-8 invalide refusé' { Get-IssueMap $fixture $data.issues } 'JSON illisible'
Assert-Case 'Empreinte réelle préservée' {
    if ((Get-FileHash -LiteralPath $realMap).Hash -ne $initialHash) { throw 'Empreinte différente.' }
}
