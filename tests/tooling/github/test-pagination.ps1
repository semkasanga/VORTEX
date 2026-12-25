$group = 'Pagination'
$cases = @(
    ,@('Aucune page','[]',0)
    ,@('Page vide','[[]]',0)
    ,@('Pages vides','[[],[]]',0)
    ,@('Un élément','[[{"number":1}]]',1)
    ,@('Plusieurs éléments','[[{"number":1},{"number":2}]]',2)
    ,@('Pages de tailles différentes','[[{"number":1}],[],[{"number":2},{"number":3}]]',3)
)
foreach ($case in $cases) {
    Assert-Case $case[0] {
        $items = @(ConvertFrom-GitHubResponse -Json $case[1] -Pages)
        if ($items.Count -ne $case[2]) { throw 'Nombre incorrect.' }
        for ($i=0; $i -lt $items.Count; $i++) {
            if ($items[$i].number -ne ($i+1)) { throw 'Ordre incorrect.' }
        }
    }
}
foreach ($invalid in @('{','{"message":"interdit"}','[{"number":1}]','[[null]]','[[{"message":"interdit"}]]')) {
    Assert-Case "Réponse invalide $invalid" { ConvertFrom-GitHubResponse -Json $invalid -Pages } 'Réponse GitHub invalide'
}
Assert-Case 'Arguments de pagination et classement des réponses' {
    Reset-Calls
    Add-Reply '[[{"number":1}],[],[{"number":2}]]'
    [IO.File]::WriteAllLines($replies, $queue.ToArray(), $utf8)
    $rows = @(Invoke-GitHub "$base/issues" -Pages)
    if ($rows.Count -ne 2 -or (Get-Calls) -cne "api --hostname github.com --method GET $base/issues --paginate --slurp") {
        throw 'Pagination incorrecte.'
    }
}
