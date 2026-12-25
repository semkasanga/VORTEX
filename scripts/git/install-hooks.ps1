[CmdletBinding()]
param([switch]$Apply, [switch]$ReplaceExisting)

$ErrorActionPreference = 'Stop'
try {
    . (Join-Path $PSScriptRoot 'common.ps1')
    if (-not (Get-Command git -CommandType Application -ErrorAction SilentlyContinue)) {
        throw 'Git absent. Rendre Git accessible avant de continuer.'
    }
    $root = Invoke-LocalGit @('-C',$projectRoot,'rev-parse','--show-toplevel')
    if ([IO.Path]::GetFullPath($root) -ne $projectRoot) { throw 'La racine Git doit correspondre au projet.' }
    function Read-Option {
        param([string]$Key, [switch]$Local)
        $arguments = @('-C',$projectRoot,'config')
        if ($Local) { $arguments += '--local' }
        $values = @(& git @arguments --get-all $Key 2>$null)
        if ($LASTEXITCODE -eq 1) { return }
        if ($LASTEXITCODE -ne 0 -or $values.Count -ne 1 -or -not $values[0]) {
            throw "Configuration ambiguë pour $Key. Vérifier les valeurs avant de continuer."
        }
        $values[0]
    }
    function Set-Option {
        param([string]$Key, [string]$Value)
        $arguments = @('-C',$projectRoot,'config','--local')
        if ($Value) { $arguments += @($Key,$Value) } else { $arguments += @('--unset',$Key) }
        $null = Invoke-LocalGit $arguments
    }
    $current = Read-Option 'core.hooksPath'
    $local = Read-Option 'core.hooksPath' -Local
    $previous = Read-Option 'vortex.previousHooksPath' -Local
    $installed = Read-Option 'vortex.hooksInstalled' -Local
    if ($installed -and ($installed -ne 'true' -or $local -cne '.githooks' -or $current -cne '.githooks')) {
        throw 'Configuration modifiée depuis la mise en place. Examiner les valeurs locales avant toute opération.'
    }
    if ($previous -and -not $installed) { throw 'Sauvegarde orpheline. Vérifier la configuration avant reprise.' }
    foreach ($name in @('common','validate-branch','validate-commit','validate-push','run-checks','install-hooks','uninstall-hooks')) {
        $file = Join-Path $PSScriptRoot "$name.ps1"
        if (-not (Test-Path -LiteralPath $file -PathType Leaf)) { throw "Script manquant $name.ps1." }
        $errors = $null
        $null = [Management.Automation.Language.Parser]::ParseFile($file,[ref]$null,[ref]$errors)
        if ($errors.Count) { throw "Syntaxe invalide dans $name.ps1. Corriger avant installation." }
    }
    foreach ($name in @('pre-commit','commit-msg','pre-push')) {
        $hook = Join-Path $projectRoot ".githooks/$name"
        if (-not (Test-Path -LiteralPath $hook -PathType Leaf)) { throw "Hook manquant $name." }
        $content = [IO.File]::ReadAllText($hook)
        if (-not $content.StartsWith('#!/bin/sh') -or $content.Contains([char]13)) { throw "Vérifier le format LF du hook $name." }
    }
    $null = Get-ProjectData
    if ($installed -or $local -ceq '.githooks') { Write-Host 'Hooks déjà configurés. Aucune modification.'; exit 0 }
    if ($current -and -not $ReplaceExisting) {
        throw 'Configuration préexistante. Examiner les hooks puis autoriser explicitement -ReplaceExisting pour les remplacer.'
    }
    Write-Host 'Prévoir core.hooksPath .githooks dans la configuration locale et conserver la valeur locale antérieure.'
    if (-not $Apply) { Write-Host 'Simulation uniquement. Utiliser -Apply après accord.'; exit 0 }
    if ($local) { Set-Option 'vortex.previousHooksPath' $local }
    try {
        Set-Option 'vortex.hooksInstalled' 'true'
        Set-Option 'core.hooksPath' '.githooks'
    } catch {
        if (Read-Option 'vortex.hooksInstalled' -Local) { Set-Option 'vortex.hooksInstalled' '' }
        if ($local) { Set-Option 'vortex.previousHooksPath' '' }
        throw
    }
    Write-Host 'Hooks configurés localement.'
    exit 0
} catch {
    [Console]::Error.WriteLine("Refus. $($_.Exception.Message)")
    exit 1
}
