[CmdletBinding()]
param([ValidateSet('All','Unit','Integration')][string]$Suite = 'All')

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '../../../scripts/git/common.ps1')
$data = Get-ProjectData
$results = [Collections.Generic.List[object]]::new()

function Assert-Case {
    param([string]$InputCase, [bool]$Expected, [scriptblock]$Action)
    $actual = $true
    $detail = ''
    try { $null = & $Action } catch { $actual = $false; $detail = $_.Exception.Message }
    $passed = $actual -eq $Expected
    $status = if ($passed) { 'Réussi' } else { 'Échoué' }
    $expectedText = if ($Expected) { 'accepté' } else { 'refusé' }
    $actualText = if ($actual) { 'accepté' } else { 'refusé' }
    Write-Host "$status | $InputCase | attendu $expectedText | obtenu $actualText"
    if (-not $passed) { Write-Host $detail }
    $results.Add([pscustomobject]@{ group=$group; passed=$passed })
}

function Invoke-TestGit {
    param([string[]]$Arguments)
    $ErrorActionPreference = 'Continue'
    $output = & git @Arguments 2>&1
    if ($LASTEXITCODE -ne 0) { throw ($output -join [char]10) }
    $output
}

function Invoke-Tool {
    param([string]$Name, [string[]]$Arguments)
    $file = Join-Path $work "scripts/git/$Name.ps1"
    $params = @{}
    foreach ($argument in $Arguments) { $params[$argument.TrimStart('-')] = $true }
    $output = & $file @params 2>&1
    if ($LASTEXITCODE -ne 0) { throw ($output -join [char]10) }
}

function Test-Integration {
    $bare = Join-Path $sandbox 'distant local.git'
    $work = Join-Path $sandbox 'projet de test'
    $null = New-Item -ItemType Directory -Path $work
    foreach ($path in @('.githooks','.github','docs/issues','scripts','tests/tooling')) {
        $destination = Join-Path $work $path
        $null = [IO.Directory]::CreateDirectory((Split-Path $destination))
        Copy-Item -LiteralPath (Join-Path $projectRoot $path) -Destination $destination -Recurse
    }
    Push-Location -LiteralPath $work
    try {
        $null = Invoke-TestGit @('init','--bare','--initial-branch=main',$bare)
        $null = Invoke-TestGit @('init','--initial-branch=main','.')
        $null = Invoke-TestGit @('config','--local','user.name','Test VORTEX')
        $null = Invoke-TestGit @('config','--local','user.email','test@example.invalid')
        $null = Invoke-TestGit @('config','--local','core.autocrlf','false')
        $null = Invoke-TestGit @('config','--local','commit.gpgSign','false')
        $null = Invoke-TestGit @('remote','add','origin',$bare)
        $null = Invoke-TestGit @('add','--all')
        $null = Invoke-TestGit @('commit','-m','Initialisation du dépôt temporaire')
        $null = Invoke-TestGit @('branch','develop')
        $null = Invoke-TestGit @('config','--local','core.hooksPath','ancien chemin')
        Assert-Case 'Installation sans remplacement explicite' $false { Invoke-Tool 'install-hooks' @('-Apply') }
        Assert-Case 'Conservation du chemin précédent' $true {
            if ((Invoke-TestGit @('config','--local','core.hooksPath')) -ne 'ancien chemin') { throw 'Chemin modifié.' }
        }
        Assert-Case 'Simulation avec remplacement' $true {
            Invoke-Tool 'install-hooks' @('-ReplaceExisting')
            if ((Invoke-TestGit @('config','--local','core.hooksPath')) -ne 'ancien chemin') { throw 'Simulation avec écriture.' }
        }
        Assert-Case 'Installation locale autorisée' $true { Invoke-Tool 'install-hooks' @('-Apply','-ReplaceExisting') }
        if ((Invoke-TestGit @('config','--local','core.hooksPath')) -ne '.githooks') { throw 'Installation obligatoire en échec.' }
        Assert-Case 'Valeur locale de core.hooksPath' $true {
            if ((Invoke-TestGit @('config','--local','core.hooksPath')) -ne '.githooks') { throw 'Chemin incorrect.' }
        }
        Assert-Case 'Installation répétée' $true { Invoke-Tool 'install-hooks' @('-Apply') }
        Assert-Case 'Commit direct main' $false { Invoke-TestGit @('commit','--allow-empty','-m','Interdit') }
        $null = Invoke-TestGit @('switch','develop')
        Assert-Case 'Commit direct develop' $false { Invoke-TestGit @('commit','--allow-empty','-m','Interdit') }
        $branch = 'docs/m1-007-architecture'
        $second = 'docs/m1-006-exigences'
        $null = Invoke-TestGit @('switch','-c',$branch)
        Assert-Case 'Détection de la branche de travail active' $true { Invoke-Tool 'validate-branch' @() }
        $message = 'docs(architecture): décrire les modules'
        $issue = 'Issue: M1-007'
        $secondIssue = 'Issue: M1-006'
        # Les tests utilisent les références publiées si la copie temporaire contient la correspondance.
        if ($data.numbers.ContainsKey('M1-007')) { $issue += [char]10 + "Refs: #$($data.numbers['M1-007'])" }
        if ($data.numbers.ContainsKey('M1-006')) { $secondIssue += [char]10 + "Refs: #$($data.numbers['M1-006'])" }
        $inputFile = Join-Path $sandbox 'message avec espaces.txt'
        $inputText = $message + [char]13 + [char]10 + [char]13 + [char]10 + $issue
        [IO.File]::WriteAllText($inputFile,$inputText,[Text.UTF8Encoding]::new($false))
        Assert-Case 'Fichier UTF-8 avec espaces et CRLF, message conservé' $true {
            & (Join-Path $work 'scripts/git/validate-commit.ps1') -MessageFile $inputFile -Branch $branch
            if ($LASTEXITCODE -ne 0 -or [IO.File]::ReadAllText($inputFile) -cne $inputText) { throw 'Message refusé ou modifié.' }
        }
        Assert-Case 'Commit conforme avec accents' $true { Invoke-TestGit @('commit','--allow-empty','-m',$message,'-m',$issue) }
        Assert-Case 'Commit sans référence' $false { Invoke-TestGit @('commit','--allow-empty','-m',$message) }
        Assert-Case 'Commit autre issue' $false { Invoke-TestGit @('commit','--allow-empty','-m',$message,'-m',$secondIssue) }
        [IO.File]::WriteAllText((Join-Path $work '.env'),'donnée de test')
        $null = Invoke-TestGit @('add','.env')
        Assert-Case 'Fichier sensible indexé' $false { Invoke-TestGit @('commit','-m',$message,'-m',$issue) }
        $null = Invoke-TestGit @('reset','--','.env')
        Assert-Case 'Premier push vers le bare local' $true { Invoke-TestGit @('push','origin',$branch) }
        Assert-Case 'Vérification du commit dans le bare' $true {
            if ((Invoke-TestGit @('-C',$bare,'rev-parse',$branch)) -ne (Invoke-TestGit @('rev-parse',$branch))) { throw 'Référence absente.' }
        }
        Assert-Case 'Push direct main' $false { Invoke-TestGit @('push','origin','main') }
        Assert-Case 'Push direct develop' $false { Invoke-TestGit @('push','origin','develop') }
        Assert-Case 'Autre destination' $false { Invoke-TestGit @('push','origin',($branch + ':' + $second)) }
        Assert-Case 'Push direct vers un tag' $false {
            $null = Invoke-TestGit @('tag','version-test')
            Invoke-TestGit @('push','origin','refs/tags/version-test')
        }
        Assert-Case 'Suppression de branche de travail' $false { Invoke-TestGit @('push','origin',":$branch") }
        $null = Invoke-TestGit @('switch','-c',$second,'develop')
        $null = Invoke-TestGit @('commit','--allow-empty','-m','docs(exigences): préciser le besoin','-m',$secondIssue)
        $null = Invoke-TestGit @('switch',$branch)
        $null = Invoke-TestGit @('commit','--allow-empty','-m',$message,'-m',$issue)
        Assert-Case 'Push de deux branches conformes' $true {
            $null = Invoke-TestGit @('push','origin',$branch,$second)
            foreach ($name in @($branch,$second)) {
                if ((Invoke-TestGit @('-C',$bare,'rev-parse',$name)) -ne (Invoke-TestGit @('rev-parse',$name))) {
                    throw 'Référence distante incorrecte.'
                }
            }
        }
        Assert-Case 'Push multiple avec cible protégée' $false { Invoke-TestGit @('push','origin',$branch,'main') }
        $null = Invoke-TestGit @('commit','--allow-empty','-m',$message,'-m',$issue)
        $null = Invoke-TestGit @('switch','--detach')
        Assert-Case 'Détection du HEAD détaché' $false { Invoke-Tool 'validate-branch' @() }
        Assert-Case 'Push explicite depuis HEAD détaché' $true {
            $null = Invoke-TestGit @('push','origin',$branch)
        }
        Assert-Case 'Push de HEAD sans branche source' $false { Invoke-TestGit @('push','origin',"HEAD:$second") }
        $null = Invoke-TestGit @('switch',$branch)
        $new = Invoke-TestGit @('rev-parse',$branch)
        $ref = "refs/heads/$branch"
        Assert-Case 'Historique distant absent' $false {
            "$ref $new $ref $('b' * 40)" | & (Get-Process -Id $PID).Path -NoProfile -NonInteractive -File (Join-Path $work 'scripts/git/validate-push.ps1') -RemoteName origin
            if ($LASTEXITCODE -ne 0) { throw 'Objet inconnu refusé.' }
        }
        Assert-Case 'Mise à jour non fast-forward' $false {
            $old = Invoke-TestGit @('rev-parse',$second)
            "$ref $new $ref $old" | & (Get-Process -Id $PID).Path -NoProfile -NonInteractive -File (Join-Path $work 'scripts/git/validate-push.ps1') -RemoteName origin
            if ($LASTEXITCODE -ne 0) { throw 'Historique divergent refusé.' }
        }
        $null = Invoke-TestGit @('commit','--allow-empty','-m',$message,'-m',$issue)
        $json = Join-Path $work 'scripts/github/labels.json'
        $saved = [IO.File]::ReadAllText($json)
        [IO.File]::WriteAllText($json,'{')
        Assert-Case 'Push avec JSON invalide' $false { Invoke-TestGit @('push','origin',$branch) }
        [IO.File]::WriteAllText($json,$saved)
        $form = Join-Path $work '.github/ISSUE_TEMPLATE/config.yml'
        $savedForm = [IO.File]::ReadAllText($form)
        [IO.File]::WriteAllText($form,'blank_issues_enabled: true')
        Assert-Case 'Push bloqué par une vérification obligatoire en échec' $false { Invoke-TestGit @('push','origin',$branch) }
        [IO.File]::WriteAllText($form,$savedForm)
        Assert-Case 'Désinstallation simulée' $true {
            Invoke-Tool 'uninstall-hooks' @()
            if ((Invoke-TestGit @('config','--local','core.hooksPath')) -ne '.githooks') { throw 'Simulation avec écriture.' }
        }
        Assert-Case 'Désinstallation réelle dans le dépôt temporaire' $true { Invoke-Tool 'uninstall-hooks' @('-Apply') }
        Assert-Case 'Restauration du chemin local' $true {
            if ((Invoke-TestGit @('config','--local','core.hooksPath')) -ne 'ancien chemin') { throw 'Chemin non restauré.' }
        }
        $null = Invoke-TestGit @('config','--local','--unset','core.hooksPath')
        $null = Invoke-TestGit @('commit','--allow-empty','-m','Message invalide du dépôt temporaire')
        Invoke-Tool 'install-hooks' @('-Apply')
        $null = Invoke-TestGit @('commit','--allow-empty','-m',$message,'-m',$issue)
        Assert-Case 'Push avec commit invalide dans la plage' $false { Invoke-TestGit @('push','origin',$branch) }
        Invoke-Tool 'uninstall-hooks' @('-Apply')
        Assert-Case 'Retour à une configuration sans chemin local' $true {
            & git config --local --get core.hooksPath
            if ($LASTEXITCODE -ne 1) { throw 'Chemin résiduel.' }
        }
    } finally { Pop-Location }
}

function Get-GitEnvironment {
    # La présence dans la table distingue une valeur vide d'une variable absente.
    $values = @{}
    foreach ($item in Get-ChildItem Env: | Where-Object Name -like 'GIT_*') {
        $values[$item.Name] = $item.Value
    }
    $values
}

function Clear-GitEnvironment {
    # Passer $null à SetEnvironmentVariable peut créer une valeur vide sous PowerShell 7.
    foreach ($key in (Get-GitEnvironment).Keys) {
        Remove-Item -LiteralPath "Env:$key"
    }
    if ((Get-GitEnvironment).Count) { throw 'Des variables Git sont encore présentes.' }
}

function Invoke-IsolatedGit {
    param([scriptblock]$Action)
    $previousEnv = Get-GitEnvironment
    $oldEncoding = [Console]::OutputEncoding
    $oldOutput = $OutputEncoding
    $temp = [IO.Path]::GetFullPath([IO.Path]::GetTempPath())
    $sandbox = Join-Path $temp ('VORTEX tests ' + [guid]::NewGuid().ToString('N'))
    if ($sandbox.StartsWith($projectRoot + [IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)) {
        throw 'Le dossier temporaire doit être situé hors du projet.'
    }
    $null = New-Item -ItemType Directory -Path $sandbox
    try {
        Clear-GitEnvironment
        $env:GIT_CONFIG_NOSYSTEM = '1'
        $env:GIT_CONFIG_GLOBAL = Join-Path $sandbox 'configuration-vide'
        $env:GIT_ALLOW_PROTOCOL = 'file'
        $env:GIT_TERMINAL_PROMPT = '0'
        $env:GIT_CEILING_DIRECTORIES = $temp.TrimEnd('\','/')
        [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
        $OutputEncoding = [Console]::OutputEncoding
        Push-Location -LiteralPath $sandbox
        try { & $Action } finally { Pop-Location }
    } finally {
        try {
            Clear-GitEnvironment
            foreach ($key in $previousEnv.Keys) {
                [Environment]::SetEnvironmentVariable($key, $previousEnv[$key])
            }
            [Console]::OutputEncoding = $oldEncoding
            $OutputEncoding = $oldOutput
        } finally {
            $resolved = (Resolve-Path -LiteralPath $sandbox).Path
            if ($resolved -cne $sandbox -or (Split-Path $resolved -Parent).TrimEnd('\','/') -ne $temp.TrimEnd('\','/') -or
                (Split-Path $resolved -Leaf) -cnotmatch '^VORTEX tests [a-f0-9]{32}$') {
                throw 'Chemin temporaire inattendu. Nettoyage interrompu.'
            }
            Remove-Item -LiteralPath $resolved -Recurse -Force
        }
    }
}

function Test-GitIsolation {
    $group = 'Régression'
    $parent = Join-Path $sandbox 'projet parent'
    $null = Invoke-TestGit @('init','--initial-branch=main',$parent)
    $config = Join-Path $parent '.git/config'
    $hash = (Get-FileHash -LiteralPath $config).Hash
    $env:GIT_DIR = Join-Path $parent '.git'
    $env:GIT_WORK_TREE = $parent
    $env:GIT_INDEX_FILE = Join-Path $parent '.git/index'
    $env:GIT_OBJECT_DIRECTORY = Join-Path $parent '.git/objects'
    $env:GIT_PREFIX = 'sous-dossier/'
    $env:GIT_CONFIG_COUNT = '1'
    $env:GIT_CONFIG_KEY_0 = 'core.hooksPath'
    $env:GIT_CONFIG_VALUE_0 = 'hooks du parent'
    $env:GIT_ASKPASS = 'outil du parent'
    $initial = Get-GitEnvironment
    $paths = [Collections.Generic.List[string]]::new()
    Push-Location -LiteralPath $parent
    try {
        Invoke-IsolatedGit {
            $paths.Add($sandbox)
            Assert-Case 'Variables absentes et contexte Git du parent supprimés' $true {
                $vars = Get-GitEnvironment
                foreach ($key in @('GIT_DIR','GIT_WORK_TREE','GIT_INDEX_FILE','GIT_OBJECT_DIRECTORY','GIT_CONFIG_COUNT',
                    'GIT_CONFIG_KEY_0','GIT_CONFIG_VALUE_0','GIT_ASKPASS','GIT_PREFIX','GIT_CONFIG_PARAMETERS')) {
                    if ($vars.ContainsKey($key)) { throw "Variable résiduelle $key." }
                }
            }
            Assert-Case 'Initialisation du bare depuis un projet Git' $true {
                $bare = Join-Path $sandbox 'bare.git'
                $null = Invoke-TestGit @('init','--bare','--initial-branch=main',$bare)
                if ((Invoke-TestGit @('-C',$bare,'rev-parse','--is-bare-repository')) -ne 'true') { throw 'Dépôt bare absent.' }
            }
            Assert-Case 'Initialisation du dépôt de travail isolé' $true {
                $work = Join-Path $sandbox 'travail'
                $null = Invoke-TestGit @('init','--initial-branch=main',$work)
                $root = Invoke-TestGit @('-C',$work,'rev-parse','--show-toplevel')
                if ([IO.Path]::GetFullPath($root) -ne $work) { throw 'Racine Git incorrecte.' }
            }
        }
        Assert-Case 'Nettoyage après réussite' $true {
            if (Test-Path -LiteralPath $paths[0]) { throw 'Dossier temporaire résiduel.' }
        }
        Assert-Case 'Restauration des variables renseignées et absentes' $true {
            $restored = Get-GitEnvironment
            if ($restored.Count -ne $initial.Count) { throw 'Nombre de variables différent.' }
            foreach ($key in $initial.Keys) {
                if (-not $restored.ContainsKey($key) -or $restored[$key] -cne $initial[$key]) {
                    throw "Restauration incorrecte de $key."
                }
            }
        }
        Assert-Case 'Nettoyage et restauration après exception' $true {
            try {
                Invoke-IsolatedGit {
                    $paths.Add($sandbox)
                    $null = Invoke-TestGit @('init','--initial-branch=main','travail')
                    throw 'Erreur volontaire de test'
                }
            } catch {
                if ($_.Exception.Message -cne 'Erreur volontaire de test') { throw }
            }
            if ($paths.Count -ne 2 -or (Test-Path -LiteralPath $paths[1]) -or $env:GIT_DIR -cne $initial.GIT_DIR -or
                $env:GIT_WORK_TREE -cne $parent -or (Get-Location).Path -ne $parent) {
                throw 'Échec du nettoyage ou de la restauration.'
            }
        }
        Assert-Case 'Configuration du dépôt parent préservée' $true {
            if ((Get-FileHash -LiteralPath $config).Hash -ne $hash -or (Test-Path -LiteralPath $env:GIT_INDEX_FILE)) {
                throw 'Le dépôt parent a été modifié.'
            }
        }
        # Reproduire le contexte exact du refus de git init --bare sous PowerShell 7.
        Remove-Item -LiteralPath Env:GIT_DIR
        $env:GIT_WORK_TREE = ''
        if ((Get-GitEnvironment).ContainsKey('GIT_WORK_TREE')) {
            Assert-Case 'GIT_WORK_TREE vide et GIT_DIR absent avant git init --bare' $true {
                Invoke-IsolatedGit {
                    $vars = Get-GitEnvironment
                    if ($vars.ContainsKey('GIT_WORK_TREE') -or $vars.ContainsKey('GIT_DIR')) {
                        throw 'Une variable de dépôt est encore présente.'
                    }
                    $null = Invoke-TestGit @('init','--bare','--initial-branch=main','bare.git')
                }
                $vars = Get-GitEnvironment
                if ($vars.ContainsKey('GIT_DIR') -or -not $vars.ContainsKey('GIT_WORK_TREE') -or
                    $vars['GIT_WORK_TREE'] -cne '') { throw 'État initial vide ou absent mal restauré.' }
            }
        } else { Write-Host 'Non applicable | Chaîne vide non représentable dans cet environnement.' }
    } finally { Pop-Location }
}

if ($Suite -ne 'Integration') {
    Invoke-IsolatedGit {
        $group = 'Unitaire'
        foreach ($name in @('branch','commit','push')) { & (Join-Path $PSScriptRoot "test-$name.ps1") }
    }
}
if ($Suite -ne 'Unit') {
    Invoke-IsolatedGit { Test-GitIsolation }
    Invoke-IsolatedGit {
        $group = 'Intégration'
        Test-Integration
    }
}
foreach ($set in ($results | Group-Object group)) {
    $failures = @($set.Group | Where-Object { -not $_.passed }).Count
    Write-Host "$($set.Name) | $($set.Count) tests | $failures échecs"
}
if (@($results | Where-Object { -not $_.passed }).Count) { exit 1 }
exit 0
