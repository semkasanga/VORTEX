[CmdletBinding()]
param([switch]$PreCommit)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'common.ps1')
$failed = $false
function Invoke-Check {
    param([string]$Name, [scriptblock]$Action)
    try {
        & $Action
        Write-Host "Réussie | $Name"
    } catch {
        $script:failed = $true
        Write-Host "Échouée | $Name | $($_.Exception.Message)"
    }
}

Invoke-Check 'JSON, métadonnées, labels, branches et dépendances' {
    $data = Get-ProjectData
    foreach ($id in $data.order) {
        $body = $data.issues[$id].body
        if ([regex]::Matches($body, '(?m)^## [0-9]+\. ').Count -ne 18) {
            throw "Sections incomplètes pour $id."
        }

    }
}
Invoke-Check 'Syntaxe PowerShell' {
    $scripts = @(Get-ChildItem -LiteralPath (Join-Path $projectRoot 'scripts'), (Join-Path $projectRoot 'tests/tooling') -File -Filter '*.ps1' -Recurse)
    foreach ($file in $scripts) {
        $errors = $null
        $null = [Management.Automation.Language.Parser]::ParseFile($file.FullName, [ref]$null, [ref]$errors)
        if ($errors.Count) { throw "Corriger $($file.Name) à la ligne $($errors[0].Extent.StartLineNumber)." }
    }
}
Invoke-Check 'Configuration des formulaires et des hooks' {
    $templates = Join-Path $projectRoot '.github/ISSUE_TEMPLATE'
    foreach ($name in @('task','feature','bug')) {
        $form = [IO.File]::ReadAllText((Join-Path $templates "$name.yml"))
        if ($form -notmatch '(?m)^name: .+' -or $form -notmatch '(?m)^body:\s*$' -or
            $form -notmatch '(?m)^    id: ' -or $form -match "\t") {
            throw "Structure de formulaire incorrecte dans $name.yml."
        }
    }
    if ([IO.File]::ReadAllText((Join-Path $templates 'config.yml')) -cnotmatch '(?m)^blank_issues_enabled: false\s*$') {
        throw 'Vérifier la configuration des modèles.'
    }
    foreach ($name in @('pre-commit','commit-msg','pre-push')) {
        $hook = [IO.File]::ReadAllText((Join-Path $projectRoot ".githooks/$name"))
        if (-not $hook.StartsWith('#!/bin/sh') -or $hook.Contains([char]13)) {
            throw "Le hook $name doit utiliser le shell et des fins de ligne LF."
        }
    }
}
if ($PreCommit) {
    Invoke-Check 'Branche active et index Git' {
        $data = Get-ProjectData
        $id = Get-IssueBranch (Get-ActiveBranch) $data.policy $data.issues
        if (-not $id) { throw 'Commit direct interdit sur main et develop. Utiliser la branche de travail.' }
        if (Invoke-LocalGit @('ls-files','--unmerged')) { throw 'Résoudre les conflits avant le commit.' }
        $paths = @(Invoke-LocalGit @('-c','core.quotePath=false','diff','--cached','--name-only','--diff-filter=ACMRT'))
        foreach ($path in $paths) {
            if ($path -match $data.policy.sensitivePattern) {
                throw 'Fichier sensible indexé. Retirer le fichier de la sélection et vérifier les secrets.'
            }
        }
        try { $null = Invoke-LocalGit @('diff','--cached','--check') }
        catch { throw 'Vérifier les marqueurs de conflit et les espaces dans les fichiers indexés.' }
    }
} else { Write-Host 'Non applicable | Contrôle des fichiers indexés hors pre-commit' }

if (Test-Path -LiteralPath (Join-Path $projectRoot 'go.mod')) {
    Write-Host 'Non exécutée | Vérifications Go à définir dans M1-012. Compléter le script avant livraison.'
    $failed = $true
} else { Write-Host 'Non applicable | Vérifications Go sans module' }
if ($failed) { exit 1 }
exit 0
