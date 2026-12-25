$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..'))

function Read-JsonFile {
    param([string]$Path)
    try {
        $json = [IO.File]::ReadAllText($Path, [Text.UTF8Encoding]::new($false, $true))
        if ([string]::IsNullOrWhiteSpace($json)) { throw 'Document vide.' }
        ConvertFrom-Json -InputObject $json -ErrorAction Stop
    } catch {
        throw "JSON illisible ou invalide dans $Path. Corriger le fichier UTF-8."
    }
}

function Get-Policy {
    $rules = Read-JsonFile (Join-Path $PSScriptRoot 'git-policy.json')
    foreach ($pattern in @($rules.branchPattern, $rules.subjectPattern, $rules.issuePattern,
        $rules.referencePattern, $rules.sensitivePattern)) {
        if (-not $pattern) { throw 'Expression manquante dans git-policy.json.' }
        $null = [regex]::new($pattern)
    }
    if ($rules.permanentBranches.Count -ne 2 -or 'main' -cnotin $rules.permanentBranches -or
        'develop' -cnotin $rules.permanentBranches -or $rules.allowBranchDeletion -isnot [bool] -or
        $rules.mapping -cne 'scripts/github/issue-map.json' -or
        $rules.commitTypes.Count -eq 0 -or @($rules.branchTypes.PSObject.Properties).Count -eq 0) {
        throw 'Politique Git incohérente. Rétablir les règles déclarées.'
    }
    $rules
}

function Get-IssueBranch {
    param([string]$Name, $Policy, [hashtable]$Issues)
    if ($Name -cin $Policy.permanentBranches) { return }
    if ($Name -cnotmatch $Policy.branchPattern) {
        throw 'Nom invalide. Utiliser le nom ASCII en minuscules de la fiche, au format type/mX-YYY-description.'
    }
    $prefix = $Matches[1]
    $id = $Matches[2].ToUpperInvariant()
    if (-not $Issues.ContainsKey($id)) { throw "Issue inconnue $id. Vérifier le catalogue M1." }
    $meta = $Issues[$id].meta
    $expected = $Policy.branchTypes.PSObject.Properties[$meta.type]
    if (-not $expected -or $prefix -cne $expected.Value) {
        throw "Préfixe incompatible avec le type principal de $id. Utiliser la branche officielle."
    }
    if ($Name -cne $meta.branch) { throw "Branche différente de la fiche. Utiliser $($meta.branch)." }
    $id
}

function Get-IssueMap {
    param([string]$Path, [hashtable]$Issues)
    $numbers = @{}
    if (-not (Test-Path -LiteralPath $Path)) { return $numbers }
    $map = Read-JsonFile $Path
    if ($map.milestone -cne 'M1' -or $map.repository -cnotmatch '^[A-Za-z0-9-]+/[A-Za-z0-9_.-]+$' -or
        $map.issues -isnot [array] -or $map.issues.Count -eq 0) {
        throw 'Correspondance GitHub invalide. Vérifier la milestone, le dépôt et les entrées.'
    }
    foreach ($entry in $map.issues) {
        if (-not $Issues.ContainsKey($entry.id) -or $entry.id -cne $Issues[$entry.id].meta.id -or
            $numbers.ContainsKey($entry.id) -or $numbers.Values -contains $entry.number -or
            ($entry.number -isnot [int] -and $entry.number -isnot [long]) -or $entry.number -le 0 -or
            $entry.url -cne "https://github.com/$($map.repository)/issues/$($entry.number)") {
            throw 'Référence GitHub incohérente. Comparer le fichier au rapport de publication.'
        }
        $numbers[$entry.id] = $entry.number
    }
    $numbers
}

function Test-CommitMessage {
    param([string]$Message, [string]$Branch, $Policy, [hashtable]$Issues, [hashtable]$Numbers)
    $id = Get-IssueBranch $Branch $Policy $Issues
    if (-not $id) { throw 'Commit direct interdit sur une branche permanente. Utiliser la branche de travail.' }
    $lines = @($Message -split '\r\n|\n|\r' | Where-Object { $_ -notmatch '^\s*#' })
    if (-not $lines.Count -or $lines[0] -cnotmatch $Policy.subjectPattern -or
        $Matches[1] -cnotin $Policy.commitTypes -or $Matches[3] -notmatch '\p{L}') {
        throw 'En-tête incorrect. Utiliser type(scope): description explicite en français avec un type autorisé.'
    }
    if ($lines.Count -lt 3 -or $lines[1].Trim()) { throw 'Séparer le sujet du corps par une ligne vide.' }
    $useful = @($lines | Where-Object { $_.Trim() })
    $refs = @($useful | Where-Object { $_ -match '^\s*Issue\s*:' })
    if ($refs.Count -ne 1 -or $refs[0] -cnotmatch $Policy.issuePattern -or $Matches[1] -cne $id) {
        throw "Ajouter une seule ligne Issue: $id correspondant à la branche."
    }
    $github = @($useful | Where-Object { $_ -match '^\s*Refs\s*:' })
    if ($Numbers.ContainsKey($id)) {
        if ($github.Count -ne 1 -or $github[0] -cnotmatch $Policy.referencePattern -or
            $Matches[1] -cne [string]$Numbers[$id] -or $useful[-1] -cne $github[0] -or $useful[-2] -cne $refs[0]) {
            throw "Terminer par Issue: $id puis Refs: avec le numéro réel du fichier de correspondance."
        }
    } elseif ($github.Count -or $useful[-1] -cne $refs[0]) {
        throw "Terminer par Issue: $id sans Refs avant attribution du numéro GitHub."
    }
    $body = ($useful | Where-Object { $_ -cne $refs[0] -and $_ -cnotin $github }) -join ' '
    if ($body -match '(?i)\bM[0-9]+-[0-9]{3}\b|#[0-9]+|\b(close[sd]?|fix(e[sd])?|resolve[sd]?)\s+(?:[\w.-]+/[\w.-]+)?#') {
        throw 'Référence supplémentaire ou fermeture prématurée. Conserver uniquement les lignes de référence autorisées.'
    }
}

function Invoke-LocalGit {
    param([string[]]$Arguments)
    $previous = [Console]::OutputEncoding
    try {
        [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
        $output = & git --no-lazy-fetch @Arguments 2>$null
    } finally { [Console]::OutputEncoding = $previous }
    if ($LASTEXITCODE -ne 0) { throw 'Commande Git locale impossible. Vérifier le dépôt, les références et les objets disponibles.' }
    $output
}

function Get-ActiveBranch {
    try { Invoke-LocalGit @('symbolic-ref','--quiet','--short','HEAD') }
    catch { throw 'HEAD détaché ou dépôt absent. Sélectionner une branche de travail ou fournir son nom explicitement.' }
}

function Read-Labels {
    $catalogue = @{}
    foreach ($item in (Read-JsonFile (Join-Path $projectRoot 'scripts/github/labels.json'))) {
        if ($item.name -cnotmatch '^(type|priority|area|size):[A-Za-z]+$' -or
            $catalogue.ContainsKey($item.name) -or $item.color -cnotmatch '^[0-9a-fA-F]{6}$' -or
            [string]::IsNullOrWhiteSpace($item.description) -or $item.description.Length -gt 100) {
            throw 'Label invalide ou dupliqué dans le catalogue.'
        }
        $catalogue[$item.name] = $item
    }
    if ($catalogue.Count -ne 31) { throw 'Le catalogue doit contenir 31 labels.' }
    $catalogue
}

function Read-Issues {
    param([string]$Directory, [hashtable]$Catalogue, $Milestone, $Policy)
    $branches = @{}
    $issues = @{}
    $titles = @{}
    $files = @(Get-ChildItem -LiteralPath $Directory -File -Filter '*.md' |
        Where-Object Name -ne 'README.md')
    if ($files.Count -ne $Milestone.issueCount) { throw "Nombre de fiches incorrect. Attendu $($Milestone.issueCount)." }
    foreach ($file in $files) {
        $content = [IO.File]::ReadAllText($file.FullName, [Text.UTF8Encoding]::new($false, $true))
        if ($content -cnotmatch '\A<!-- vortex: (\{[^\r\n]+\}) -->\r?\n') {
            throw "Métadonnées absentes dans $($file.Name)."
        }
        $header = $Matches[0]
        try { $meta = ConvertFrom-Json -InputObject $Matches[1] }
        catch { throw "Métadonnées JSON invalides dans $($file.Name)." }
        $id = $meta.id
        if ($id -cnotmatch '^M1-[0-9]{3}$' -or $issues.ContainsKey($id)) {
            throw "Identifiant invalide ou dupliqué $id."
        }
        $body = $content.Substring($header.Length).TrimEnd()
        $title = $meta.title
        if ($file.Name -cnotmatch "^$id-[a-z0-9-]+\.md$" -or $meta.milestone -cne 'M1' -or
            $title -isnot [string] -or $title.Trim().Length -lt 8 -or $title -match '[\r\n]' -or
            $titles.ContainsKey($title) -or ($body -split '\r?\n', 2)[0] -cne "# $id — $title") {
            throw "Titre, fichier ou milestone incohérent pour $id."
        }
        if ($meta.labels -isnot [array] -or $meta.dependencies -isnot [array]) {
            throw "Tableaux de labels et dépendances requis pour $id."
        }
        $seen = @{}
        foreach ($label in $meta.labels) {
            if ($label -isnot [string] -or -not $Catalogue.ContainsKey($label) -or
                $Catalogue[$label].name -cne $label -or $seen.ContainsKey($label)) {
                throw "Label inconnu ou dupliqué pour $id."
            }
            $seen[$label] = $true
        }
        foreach ($category in @('type', 'priority', 'size')) {
            $prefix = $category + ':'
            if ($meta.labels -cnotcontains ($prefix + $meta.$category) -or
                @($meta.labels -clike "$prefix*").Count -ne 1) {
                throw "Catégorie $category incohérente pour $id."
            }
        }
        if (-not ($meta.labels -clike 'area:*')) { throw "Composant manquant pour $id." }
        if ($meta.branch -isnot [string] -or $branches.ContainsKey($meta.branch) -or
            -not $body.Contains('Branche officielle · `' + $meta.branch + '`') -or
            -not $body.Contains('Branche `' + $meta.branch + '`')) {
            throw "Branche absente, dupliquée ou incohérente pour $id."
        }
        $branches[$meta.branch] = $true
        $titles[$title] = $true
        $issues[$id] = @{ meta = $meta; body = $body; filename = $file.Name }
    }
    for ($i = 1; $i -le $Milestone.issueCount; $i++) {
        $id = 'M1-{0:D3}' -f $i
        if (-not $issues.ContainsKey($id)) { throw "Fiche manquante $id." }
        if ((Get-IssueBranch $issues[$id].meta.branch $Policy $issues) -cne $id) {
            throw "Branche incompatible avec $id."
        }
    }
    $issues
}

function Get-PublicationOrder {
    param([hashtable]$Issues, $Milestone)
    $pending = @{}
    foreach ($id in $Issues.Keys) {
        $deps = $Issues[$id].meta.dependencies
        $seen = @{}
        foreach ($dep in $deps) {
            if ($dep -isnot [string] -or -not $Issues.ContainsKey($dep) -or
                $dep -cne $Issues[$dep].meta.id -or $dep -eq $id -or $seen.ContainsKey($dep)) {
                throw "Dépendance inexistante, réflexive ou dupliquée pour $id."
            }
            $seen[$dep] = $true
        }
        $pending[$id] = $deps
    }
    if ($pending[$Milestone.finalIssue].Count -ne ($Issues.Count - 1)) {
        throw 'La validation finale doit dépendre de toutes les autres issues.'
    }
    while ($pending.Count) {
        $ready = @(foreach ($id in ($pending.Keys | Sort-Object)) {
            $blocked = @($pending[$id] | Where-Object { $pending.ContainsKey($_) })
            if ($blocked.Count -eq 0) { $id }
        })
        if (-not $ready.Count) { throw 'Dépendances circulaires détectées.' }
        foreach ($id in $ready) {
            $pending.Remove($id)
            $id
        }
    }
}


function Get-ProjectData {
    $policy = Get-Policy
    $entries = @(Read-JsonFile (Join-Path $projectRoot 'scripts/github/milestones.json'))
    if ($entries.Count -ne 1 -or $entries[0].id -cne 'M1' -or ($entries[0].issueCount -isnot [int] -and $entries[0].issueCount -isnot [long]) -or $entries[0].issueCount -lt 1 -or
        $entries[0].finalIssue -cne 'M1-016' -or $entries[0].title -cne 'M1 — Fondations du projet' -or
        [string]::IsNullOrWhiteSpace($entries[0].description)) {
        throw 'Définition de M1 invalide. Vérifier le titre, la description, la composition et la validation finale.'
    }
    $milestone = $entries[0]
    $labels = Read-Labels
    $issues = Read-Issues (Join-Path $projectRoot 'docs/issues/m1') $labels $milestone $policy
    if (-not $issues.ContainsKey('M1-017') -or -not $issues.ContainsKey('M1-018')) {
        throw 'Les contrôles Git et la protection des branches sont requis dans M1.'
    }
    $order = @(Get-PublicationOrder $issues $milestone)
    foreach ($id in $order) {
        $issue = $issues[$id]
        foreach ($dep in $issue.meta.dependencies) {
            if (-not $issue.body.Contains("[$dep]($($issues[$dep].filename))")) {
                throw "Lien de dépendance incorrect pour $id vers $dep."
            }
        }
    }
    if ($order[-1] -cne $milestone.finalIssue) { throw 'La validation de M1 doit rester en dernière position.' }
    $numbers = Get-IssueMap (Join-Path $projectRoot $policy.mapping) $issues
    @{ policy = $policy; milestone = $milestone; labels = $labels; issues = $issues; order = $order; numbers = $numbers }
}
function Test-PushReference {
    param([string]$Line, $Data)
    if ($Line -cnotmatch '^(\S+) ([0-9a-f]{40}|[0-9a-f]{64}) (\S+) ([0-9a-f]{40}|[0-9a-f]{64})$') {
        throw 'Référence de push illisible. Vérifier les quatre champs transmis par Git.'
    }
    $source, $new, $target, $old = $Matches[1..4]
    if ($new.Length -ne $old.Length -or $target -cnotmatch '^refs/heads/') {
        throw 'Seules les branches de travail sont autorisées. Les tags relèvent de la publication du propriétaire.'
    }
    $name = $target.Substring(11)
    $id = Get-IssueBranch $name $data.policy $data.issues
    if (-not $id) { throw 'Push direct ou suppression interdite sur main et develop.' }
    if ($new -match '^0+$') {
        throw 'Suppression distante interdite pendant M1. Conserver la branche ou demander une procédure distincte.'
    }

    if ($source -cne $target) { throw 'La source et la destination doivent être identiques.' }
    @{ source = $source; target = $target; name = $name; new = $new; old = $old }
}
