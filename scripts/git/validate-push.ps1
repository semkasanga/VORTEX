[CmdletBinding()]
param([string]$RemoteName, [string]$RemoteUrl)

$ErrorActionPreference = 'Stop'
try {
    . (Join-Path $PSScriptRoot 'common.ps1')
    $data = Get-ProjectData
    $updates = @()
    while ($null -ne ($line = [Console]::ReadLine())) {
        $ref = Test-PushReference $line $data
        $source, $name, $new, $old = $ref.source, $ref.name, $ref.new, $ref.old
        if ((Invoke-LocalGit @('rev-parse','--verify',$source)) -cne $new) {
            throw 'La source locale doit correspondre au dernier commit annoncé.'
        }
        if ($old -match '^0+$') {
            $base = 'refs/heads/develop'
            if ($RemoteName -match '^[A-Za-z0-9_-]+$') {
                $tracking = "refs/remotes/$RemoteName/develop"
                & git --no-lazy-fetch show-ref --verify --quiet $tracking
                if ($LASTEXITCODE -eq 0) { $base = $tracking }
                elseif ($LASTEXITCODE -ne 1) { throw 'Impossible de vérifier la base de développement.' }
            }
        } else {
            $base = $old
            try { $null = Invoke-LocalGit @('cat-file','-e',"$old^{commit}") }
            catch { throw 'Historique distant inconnu localement. Actualiser le dépôt avant une nouvelle tentative.' }
            & git --no-lazy-fetch merge-base --is-ancestor $old $new
            if ($LASTEXITCODE -ne 0) { throw 'Mise à jour non fast-forward ou historique incomplet. Réconcilier la branche sans forcer.' }
        }
        if ($old -match '^0+$') {
            $null = Invoke-LocalGit @('merge-base',$base,$new)
        }
        $commits = @(Invoke-LocalGit @('rev-list',"$base..$new"))
        foreach ($commit in $commits) {
            $message = (Invoke-LocalGit @('show','-s','--format=%B',$commit)) -join [char]10
            Test-CommitMessage $message $name $data.policy $data.issues $data.numbers
        }
        $updates += $name
        Write-Host "Référence $name vérifiée. $($commits.Count) nouveaux commits contrôlés."
    }
    if (-not $updates.Count) { throw 'Aucune référence reçue. Vérifier les données fournies par Git.' }
    & (Join-Path $PSScriptRoot 'run-checks.ps1')
    if ($LASTEXITCODE -ne 0) { throw 'Vérifications locales en échec. Corriger avant le push.' }
    exit 0
} catch {
    [Console]::Error.WriteLine("Refus. $($_.Exception.Message)")
    exit 1
}
