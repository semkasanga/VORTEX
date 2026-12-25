$group = 'Milestones'
Assert-Case 'M1 absente, création unique avec titre et description intacts' {
    Reset-Calls
    Add-Target
    Add-Reply '[[]]'
    Add-Object @{html_url="https://github.com/$repository/milestone/1"}
    Start-Scenario milestone $applyOptions
    $sent = Get-Sent 3
    if ($sent.title -cne $data.milestone.title -or $sent.description -cne $data.milestone.description -or
        @(Get-Calls)[3] -cne "api --hostname github.com --method POST $base/milestones --input -") {
        throw 'Création incorrecte.'
    }
}
Assert-Case 'M1 ouverte, publication répétée sans doublon' {
    Reset-Calls
    Add-Target
    Add-Milestone
    Start-Scenario milestone $applyOptions
    Assert-NoWrites
    if (@(Get-Calls).Count -ne 3) { throw 'Nombre de lectures incorrect.' }
}
foreach ($title in @('M1 — Autre titre','M1 - Fondations du projet','M1 ÔÇö Fondations du projet','M1 — Fondations du Projet')) {
    Reset-Calls
    Add-Target
    Add-Milestone $title
    Assert-Case "Titre strictement différent $title" { Start-Scenario milestone $applyOptions } 'Milestone M1 ambiguë'
}
Reset-Calls
Add-Target
Add-Milestone -State closed
Assert-Case 'Milestone fermée' { Start-Scenario milestone $applyOptions } 'Milestone M1 ambiguë'
Reset-Calls
Add-Target
Add-Reply '[[{"title":"M1 — Fondations du projet","state":"open"}],[{"title":"M1 — Autre","state":"open"}]]'
Assert-Case 'Deux milestones M1' { Start-Scenario milestone $applyOptions } 'Milestone M1 ambiguë'
Reset-Calls
Add-Target
Add-Reply '{"message":"HTTP 403"}' 1
Assert-Case 'HTTP 403' { Start-Scenario milestone $applyOptions } 'Échec de GitHub CLI'
Reset-Calls
Add-Target
Add-Reply '{'
Assert-Case 'JSON incorrect' { Start-Scenario milestone $applyOptions } 'Réponse GitHub invalide'

$group = 'Sécurité'
foreach ($script in @('milestone','issues')) {
    Assert-Case "Simulation sans appel $script" {
        Reset-Calls
        Start-Scenario $script @{}
        if (@(Get-Calls).Count -or (Test-Path -LiteralPath $mapPath)) { throw 'Effet inattendu.' }
    }
    Reset-Calls
    Assert-Case "Dépôt requis $script" { Start-Scenario $script @{Apply=$true} } 'Préciser -Apply'
    Assert-Case "Dépôt invalide $script" { Start-Scenario $script @{Apply=$true;Repository='invalide'} } 'Préciser -Apply'
    Assert-Case "Aucun appel sur cible invalide $script" {
        if (@(Get-Calls).Count) { throw 'Appel inattendu.' }
    }
}
Reset-Calls
Add-Reply 'Authentification absente' 1
Assert-Case 'Authentification absente' { Start-Scenario issues $applyOptions } 'Authentification GitHub requise'
Reset-Calls
Add-Target $false
Assert-Case 'Permissions insuffisantes' { Start-Scenario issues $applyOptions } 'droits en écriture'
Reset-Calls
Add-Target $true $true
Assert-Case 'Dépôt archivé' { Start-Scenario milestone $applyOptions } 'droits en écriture'
Assert-Case 'Diagnostic confidentiel masqué' {
    Reset-Calls
    Add-Target
    $marker = 'marqueur-confidentiel-de-test'
    Add-Reply $marker 3
    $errorMessage = ''
    try { Start-Scenario issues $applyOptions } catch { $errorMessage = $_.Exception.Message }
    if ($errorMessage -notlike '*Échec de GitHub CLI*' -or $errorMessage.Contains($marker)) { throw 'Diagnostic incorrect.' }
    Assert-NoWrites
}
