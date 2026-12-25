$group = 'Encodage'
$sample = "é è ê à ç ô ù œ É — ’"
$original = $OutputEncoding
$console = [Console]::OutputEncoding
try {
    foreach ($page in @(20127,850,65001)) {
        $encoding = [Text.Encoding]::GetEncoding($page)
        Assert-Case "Échange UTF-8 avec page $page" {
            $OutputEncoding = $encoding
            [Console]::OutputEncoding = $encoding
            try {
                Reset-Calls
                Add-Object @{title=$data.milestone.title;description=$sample}
                [IO.File]::WriteAllLines($replies, $queue.ToArray(), $utf8)
                $response = Invoke-GitHub "$base/milestones" -Method POST -Data @{title=$data.milestone.title;description=$sample}
                $sent = Get-Sent 0
                if ($sent.title -cne 'M1 — Fondations du projet' -or $sent.description -cne $sample -or
                    $response.title -cne $sent.title -or $response.description -cne $sample) {
                    throw 'Altération des caractères.'
                }
                if ($OutputEncoding.CodePage -ne $page -or [Console]::OutputEncoding.CodePage -ne $page) {
                    throw 'Encodage modifié.'
                }
            } finally {
                $OutputEncoding = $original
                [Console]::OutputEncoding = $console
            }
        }
        Assert-Case "Encodage préservé après erreur avec page $page" {
            $OutputEncoding = $encoding
            [Console]::OutputEncoding = $encoding
            try {
                Reset-Calls
                Add-Reply 'Échec de test' 2
                [IO.File]::WriteAllLines($replies, $queue.ToArray(), $utf8)
                $failed = $false
                try { $null = Invoke-GitHub "$base/milestones" } catch { $failed = $true }
                if (-not $failed -or $OutputEncoding.CodePage -ne $page -or [Console]::OutputEncoding.CodePage -ne $page) {
                    throw 'Échec ou restauration incorrecte.'
                }
            } finally {
                $OutputEncoding = $original
                [Console]::OutputEncoding = $console
            }
        }
    }
} finally {
    $OutputEncoding = $original
    [Console]::OutputEncoding = $console
}
Assert-Case 'Reproduction des deux corruptions historiques' {
    $ascii = [Text.Encoding]::ASCII
    $bad = $ascii.GetString($ascii.GetBytes('Établir'))
    $wrong = [Text.Encoding]::GetEncoding(850).GetString($utf8.GetBytes($data.milestone.title))
    if ($bad -cne '?tablir' -or $wrong -cne 'M1 ÔÇö Fondations du projet') { throw 'Reproduction incorrecte.' }
}
