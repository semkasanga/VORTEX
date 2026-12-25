$branch = 'docs/m1-007-architecture'
$subject = 'docs(architecture): décrire les frontières'
$valid = "$subject`n`nIssue: M1-007"
$cases = @(
    ,@('Conforme',$valid,$true)
    ,@('Type inconnu',$valid.Replace('docs(','autre('),$false)
    ,@('Scope absent',$valid.Replace('(architecture)',''),$false)
    ,@('Scope invalide',$valid.Replace('architecture','ARCHI'),$false)
    ,@('Description absente',$valid.Replace('décrire les frontières',''),$false)
    ,@('Issue absente',$subject,$false)
    ,@('Issue inconnue',$valid.Replace('007','099'),$false)
    ,@('Issue répétée',"$valid`nIssue: M1-007",$false)
    ,@('Issues contradictoires',"$valid`nIssue: M1-008",$false)
    ,@('Autre issue',$valid.Replace('007','008'),$false)
    ,@('Commentaire seul',$valid.Replace('Issue:','# Issue:'),$false)
    ,@('Commentaire ignoré',"$valid`n# Issue: M1-008",$true)
    ,@('Paragraphes',"$subject`n`nDétail.`n`nAutre paragraphe.`n`nIssue: M1-007",$true)
    ,@('CRLF',$valid.Replace([string][char]10,([string][char]13+[char]10)),$true)
    ,@('CR',$valid.Replace([char]10,[char]13),$true)
    ,@('Accents',$valid.Replace('décrire','évaluer'),$true)
    ,@('Fermeture prématurée',"$subject`n`nCloses #$($data.order.Count)`n`nIssue: M1-007",$false)
    ,@('Type distinct',$valid.Replace('docs(','test('),$true)
    ,@('Revert documenté',$valid.Replace('docs(','revert('),$true)
    ,@('Message automatique de fusion',$valid.Replace($subject,'Merge branch develop'),$false)
)
foreach ($case in $cases) {
    Assert-Case "Commit $($case[0])" $case[2] { Test-CommitMessage $case[1] $branch $data.policy $data.issues @{} }
}
# Valeurs de test en mémoire, dérivées de la taille du jeu de données. Aucun numéro publié.
$number = $data.order.Count
$mapping = @{'M1-007' = $number}
Assert-Case 'Référence connue absente' $false { Test-CommitMessage $valid $branch $data.policy $data.issues $mapping }
Assert-Case 'Référence contradictoire' $false { Test-CommitMessage "$valid`nRefs: #$($number + 1)" $branch $data.policy $data.issues $mapping }
Assert-Case 'Référence inconnue' $false { Test-CommitMessage "$valid`nRefs: #$number" $branch $data.policy $data.issues @{} }
Assert-Case 'Référence connue conforme' $true { Test-CommitMessage "$valid`nRefs: #$number" $branch $data.policy $data.issues $mapping }
Assert-Case 'Commit sur main' $false { Test-CommitMessage $valid 'main' $data.policy $data.issues @{} }
Assert-Case 'Commit sur develop' $false { Test-CommitMessage $valid 'develop' $data.policy $data.issues @{} }
# La branche de fonctionnalité est une fixture privée, sans modifier les fiches M1.
$fixture = @{'M1-007' = @{ meta = @{type='feature';branch='feat/m1-007-architecture'} }}
Assert-Case 'Documentation sur une branche de fonctionnalité' $true {
    Test-CommitMessage $valid 'feat/m1-007-architecture' $data.policy $fixture @{}
}
