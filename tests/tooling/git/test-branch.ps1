$cases = @(
    'docs/m1-007-architecture'
    'bad/m1-007-architecture'
    'docs/architecture'
    'docs/m1-099-inconnue'
    'docs/m1-007'
    'docs/m1-007-Architecture'
    'docs/m1-007-architécture'
    'docs/m1-007-archi tecture'
    'docs/m1-007-autre'
    'chore/m1-007-architecture'
    'main'
    'develop'
    'HEAD'
    'release/m1-007-architecture'
    'hotfix/m1-007-architecture'
)
foreach ($name in $cases) {
    $expected = $name -cin @('main','develop','docs/m1-007-architecture')
    Assert-Case "Branche $name" $expected { $null = Get-IssueBranch $name $data.policy $data.issues }
}
Assert-Case 'Détection sans dépôt' $false { $null = Get-ActiveBranch }
