# Tests des mécanismes Git

Exécuter depuis la racine avec Git for Windows et PowerShell 7.7.1 ou Windows PowerShell 5.1. Les commandes suivantes limitent l’autorisation d’exécution au processus de test. Elles ne modifient aucune politique globale.

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File tests/tooling/git/run-tests.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File tests/tooling/git/run-tests.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File tests/tooling/git/run-tests.ps1 -Suite Unit
powershell.exe -NoProfile -ExecutionPolicy Bypass -File tests/tooling/git/run-tests.ps1 -Suite Integration
```

Le lanceur charge les fonctions de [contrôle Git](../../../scripts/git/README.md) et les trois fichiers de tests unitaires. Chaque assertion indique l’entrée, le résultat attendu, le résultat obtenu et le statut. Un refus attendu est un succès lorsque le contrôle rejette l’entrée. Le lanceur retourne un code non nul en cas d’échec.

- `test-branch.ps1` couvre les formats, les noms exacts, les préfixes, les branches permanentes et l’absence de dépôt.
- `test-commit.ps1` vérifie les messages, les commentaires, les encodages, les fins de ligne et la correspondance des références. Les valeurs de test sont calculées en mémoire. Aucune correspondance GitHub de test n’est enregistrée.
- `test-push.ps1` vérifie les références et les cas de suppression, de création, de destination et de tags.
- `run-tests.ps1` contient aussi les scénarios d’intégration. Il crée un dépôt de travail et un dépôt bare local dans un dossier temporaire unique hors VORTEX, avec des chemins contenant des espaces. Seul le protocole fichier est autorisé. Les réglages globaux et système sont isolés. Une identité fictive locale sert aux commits temporaires.

Les tests d’intégration vérifient l’installation, la restauration de la configuration, les hooks réels, les commits, les push multiples, le HEAD détaché et les historiques divergents. Le nettoyage est effectué dans un bloc finally après vérification du chemin temporaire. Aucun framework externe n’est requis. Les autres systèmes restent à vérifier.


## Isolation et régressions

Le lanceur sauvegarde les seules variables `GIT_*` présentes, y compris les valeurs vides. Il les retire avec `Remove-Item -LiteralPath` avant d’appliquer les réglages de test. Il limite le transport au protocole fichier et empêche la recherche d’un dépôt parent au-delà du dossier temporaire. Dans le bloc finally, il retire les réglages temporaires, restaure les valeurs initiales et supprime le dossier créé. Les hooks reçoivent le contexte du dépôt temporaire fourni par Git.

Sous PowerShell 7.7.1, `[Environment]::SetEnvironmentVariable($key,$null)` laisse une variable vide. La présence de `GIT_WORK_TREE` suffit à faire échouer `git init --bare` sans répertoire Git explicite. Sous Windows PowerShell 5.1, la même opération supprime la variable. Le lanceur utilise donc la suppression explicite dans les deux versions.

La suite `Integration` inclut les régressions. Elle crée un dépôt parent temporaire et simule son environnement, dont les chemins de l’index et des objets, une configuration injectée et GIT_ASKPASS. Elle vérifie la création des deux dépôts isolés, la conservation de la configuration du parent, la restauration des variables et le nettoyage après succès ou exception. Le cas GIT_WORK_TREE vide avec GIT_DIR absent est exécuté quand le moteur peut conserver une chaîne vide. Sur Windows PowerShell 5.1, ce cas est signalé comme non applicable.
