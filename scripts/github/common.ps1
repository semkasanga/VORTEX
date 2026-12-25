# Les échanges avec gh utilisent des flux UTF-8 indépendants du terminal.
. (Join-Path $PSScriptRoot '../git/common.ps1')

function Invoke-GitHubCli {
    param([string[]]$Arguments, [string]$Payload)
    $utf8 = [Text.UTF8Encoding]::new($false, $true)
    $start = [Diagnostics.ProcessStartInfo]::new()
    $start.FileName = (Get-Command gh -CommandType Application -ErrorAction Stop).Source
    # Les arguments sont des options fixes et des chemins API sans espaces.
    foreach ($argument in $Arguments) {
        if ($argument -cnotmatch '\A[A-Za-z0-9_./?&=-]+\z') { throw 'Argument GitHub CLI invalide.' }
    }
    $start.Arguments = $Arguments -join ' '
    $start.UseShellExecute = $false
    $start.RedirectStandardInput = $true
    $start.RedirectStandardOutput = $true
    $start.RedirectStandardError = $true
    $start.StandardOutputEncoding = $utf8
    $start.StandardErrorEncoding = $utf8
    if ($start.PSObject.Properties['StandardInputEncoding']) { $start.StandardInputEncoding = $utf8 }
    $start.EnvironmentVariables['GH_PROMPT_DISABLED'] = '1'
    $process = [Diagnostics.Process]::new()
    $process.StartInfo = $start
    try {
        $null = $process.Start()
        # Lire les deux flux en parallèle pour éviter un blocage sur une réponse volumineuse.
        $stdout = $process.StandardOutput.ReadToEndAsync()
        $stderr = $process.StandardError.ReadToEndAsync()
        if ($Payload) {
            $bytes = $utf8.GetBytes($Payload)
            $process.StandardInput.BaseStream.Write($bytes, 0, $bytes.Length)
        }
        $process.StandardInput.Close()
        $process.WaitForExit()
        $null = $stderr.GetAwaiter().GetResult()
        if ($process.ExitCode -ne 0) { throw 'Échec de GitHub CLI.' }
        $stdout.GetAwaiter().GetResult()
    } catch {
        # Les diagnostics externes peuvent contenir des informations confidentielles.
        throw 'Échec de GitHub CLI. Vérifier les droits et le dépôt avant reprise.'
    } finally {
        $process.Dispose()
    }
}

function ConvertFrom-GitHubResponse {
    param([string]$Json, [switch]$Pages)
    try {
        # Une propriété conserve les tableaux vides et les tableaux à un élément sur les deux moteurs.
        $wrapper = ConvertFrom-Json -InputObject ('{"response":' + $Json + '}') -ErrorAction Stop
        $value = $wrapper.response
        if ($Pages) {
            if ($value -isnot [array]) { throw 'Tableau de pages attendu.' }
            foreach ($page in $value) {
                if ($page -isnot [array]) { throw 'Page invalide.' }
                foreach ($item in $page) {
                    if ($item -isnot [pscustomobject] -or $item.PSObject.Properties['message']) {
                        throw 'Élément de page invalide.'
                    }
                }
            }
            foreach ($page in $value) { foreach ($item in $page) { $item } }
        } else {
            if ($value -isnot [pscustomobject] -or $value.PSObject.Properties['message']) {
                throw 'Objet GitHub attendu.'
            }
            $value
        }
    } catch {
        throw 'Réponse GitHub invalide ou en erreur. Vérifier la réponse avant reprise.'
    }
}

function Invoke-GitHub {
    param([string]$Path, [string]$Method = 'GET', [hashtable]$Data, [switch]$Pages)
    $arguments = @('api', '--hostname', 'github.com', '--method', $Method, $Path)
    if ($Pages) { $arguments += @('--paginate', '--slurp') }
    $payload = ''
    if ($Data) {
        $arguments += @('--input', '-')
        $payload = ConvertTo-Json -InputObject $Data -Depth 8 -Compress
    }
    $response = Invoke-GitHubCli -Arguments $arguments -Payload $payload
    ConvertFrom-GitHubResponse -Json $response -Pages:$Pages
}

function Verify-Target {
    if (-not $Apply -or $Repository -cnotmatch '^[A-Za-z0-9][A-Za-z0-9-]*/[A-Za-z0-9_][A-Za-z0-9_.-]*$') {
        throw 'Préciser -Apply et -Repository propriétaire/dépôt.'
    }
    $mapPath = Join-Path $projectRoot $project.policy.mapping
    if ((Test-Path -LiteralPath $mapPath) -and (Read-JsonFile $mapPath).repository -ine $Repository) {
        throw 'Le fichier de correspondance vise un autre dépôt. Vérifier la cible.'
    }
    if (-not (Get-Command gh -CommandType Application -ErrorAction SilentlyContinue)) {
        throw 'GitHub CLI est requis pour publier.'
    }
    try { $null = Invoke-GitHubCli -Arguments @('auth','status','--hostname','github.com') }
    catch { throw 'Authentification GitHub requise.' }
    $repo = Invoke-GitHub "repos/$Repository"
    if ($repo.full_name -ine $Repository -or $repo.private -or $repo.archived -or
        -not $repo.has_issues -or -not $repo.permissions.push) {
        throw 'Vérifier le dépôt public, les issues actives et les droits en écriture.'
    }
    Write-Host "Dépôt vérifié $($repo.full_name)"
}

function Find-Milestone {
    $all = @(Invoke-GitHub "repos/$Repository/milestones?state=all&per_page=100" -Pages)
    $matchesM1 = @($all | Where-Object { $_.title -match '^M1(?![A-Za-z0-9])' })
    if ($matchesM1.Count -gt 1 -or ($matchesM1.Count -eq 1 -and
        ($matchesM1[0].title -cne $milestone.title -or $matchesM1[0].state -ne 'open'))) {
        throw 'Milestone M1 ambiguë, différente ou fermée. Vérifier manuellement.'
    }
    $matchesM1
}
