$work = 'refs/heads/docs/m1-007-architecture'
$new = 'a' * 40
$old = 'b' * 40
$zero = '0' * 40
$cases = @(
    ,@('Mise à jour',"$work $new $work $old",$true)
    ,@('Premier push',"$work $new $work $zero",$true)
    ,@('Cible main',"$work $new refs/heads/main $old",$false)
    ,@('Cible develop',"$work $new refs/heads/develop $old",$false)
    ,@('Branche inconnue',"$work $new refs/heads/docs/m1-099-inconnue $zero",$false)
    ,@('Destination différente',"$work $new refs/heads/docs/m1-006-exigences $zero",$false)
    ,@('Suppression protégée',"(delete) $zero refs/heads/main $old",$false)
    ,@('Suppression de travail',"(delete) $zero $work $old",$false)
    ,@('Tag',"refs/tags/version $new refs/tags/version $zero",$false)
    ,@('Objet malformé',"$work abc $work $old",$false)
    ,@('Longueurs différentes',"$work $new $work $('0' * 64)",$false)
    ,@('Références multiples',"$work $new $work $old`n$work $new refs/heads/main $old",$false)
    ,@('Source HEAD',"HEAD $new $work $zero",$false)
)
foreach ($case in $cases) {
    Assert-Case "Push $($case[0])" $case[2] {
        foreach ($line in ($case[1] -split [char]10)) { $null = Test-PushReference $line $data }
    }
}
