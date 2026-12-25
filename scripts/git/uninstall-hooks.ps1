[CmdletBinding()]
param([switch]$Apply)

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
    if (-not $installed) { Write-Host 'Aucune installation gérée par VORTEX.'; exit 0 }
    Write-Host 'Prévoir la restauration du chemin local précédent ou la suppression du réglage local ajouté.'
    if (-not $Apply) { Write-Host 'Simulation uniquement. Utiliser -Apply après accord.'; exit 0 }
    Set-Option 'core.hooksPath' $previous
    if ($previous) { Set-Option 'vortex.previousHooksPath' '' }
    Set-Option 'vortex.hooksInstalled' ''
    Write-Host 'Configuration locale restaurée. Fichiers versionnés conservés.'
    exit 0
} catch {
    [Console]::Error.WriteLine("Refus. $($_.Exception.Message)")
    exit 1
}
