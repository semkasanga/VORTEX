# Contrôles Git locaux

Les suites ont été exécutées avec Git for Windows 2.55.0.windows.3 sous PowerShell 7.7.1 et Windows PowerShell 5.1. Les hooks privilégient `pwsh` quand il est accessible et utilisent `powershell.exe` sinon. Sur un autre système, prévoir Git avec `--no-lazy-fetch`, un shell POSIX, `pwsh` accessible, des hooks exécutables et des fins de ligne LF. Les scripts PowerShell sont encodés en UTF-8 avec marqueur BOM pour Windows PowerShell.

## Fichiers et exécution

- `git-policy.json` centralise les types, préfixes, expressions régulières, branches permanentes et règles de fichiers sensibles.
- `common.ps1` est le fichier supplémentaire partagé par les scripts Git, les tests et les simulations de publication. Il charge les fiches, le catalogue, le graphe et la correspondance réelle.
- `validate-branch.ps1` vérifie un nom explicite ou la branche active. Une branche permanente est reconnue mais reste interdite pour les commits et push directs. Un HEAD détaché ou un dépôt absent exige un nom explicite pour la validation de nom.
- `validate-commit.ps1` lit le fichier UTF-8 et ignore les lignes de commentaire commençant par #. La référence Issue doit être unique et exacte. Refs dépend du [fichier de correspondance](../../docs/issues/PUBLICATION.md). Aucun message n’est réécrit.
- `validate-push.ps1` lit les références de Git sur son entrée standard. `run-checks.ps1` centralise les vérifications locales.
- `install-hooks.ps1` et `uninstall-hooks.ps1` gèrent la configuration locale.

Exemples depuis la racine avec une politique d’exécution autorisée. Les validateurs retournent 0 en cas de succès et un code non nul en cas de refus.

```powershell
powershell.exe -NoProfile -File scripts/git/run-checks.ps1
powershell.exe -NoProfile -File scripts/git/validate-branch.ps1 -Branch docs/m1-007-architecture
powershell.exe -NoProfile -File scripts/git/validate-commit.ps1 -Branch docs/m1-007-architecture -MessageFile $message
```

## Installation future

Après initialisation du dépôt et autorisation, examiner la configuration et les hooks existants. Le mode par défaut simule les opérations. `-Apply` active uniquement la configuration locale. L’installation est idempotente. Une configuration existante exige une revue et l’option supplémentaire `-ReplaceExisting` pour autoriser son remplacement. Examiner aussi les hooks présents dans le répertoire Git par défaut avant de changer de chemin.

```powershell
powershell.exe -NoProfile -File scripts/git/install-hooks.ps1
powershell.exe -NoProfile -File scripts/git/install-hooks.ps1 -Apply
powershell.exe -NoProfile -File scripts/git/uninstall-hooks.ps1
powershell.exe -NoProfile -File scripts/git/uninstall-hooks.ps1 -Apply
```

La configuration locale utilise `core.hooksPath=.githooks`, `vortex.hooksInstalled` et, si nécessaire, `vortex.previousHooksPath`. La désinstallation restaure le chemin précédent ou retire la valeur ajoutée pour rétablir l’héritage. Les fichiers versionnés restent présents. Une modification concurrente du chemin exige une revue manuelle. Sur les systèmes POSIX, vérifier le bit exécutable des hooks avant installation.

## Contrôles et limites

- `pre-commit` contrôle la branche, les chemins indexés, les conflits non résolus et les marqueurs signalés par Git. Il refuse les fichiers de type .env, credentials, secrets, clés privées usuelles et extensions pem, key, pfx, p12 et kdbx. Il ne montre pas les valeurs. Ce filtrage par nom ne garantit pas l’absence de secrets. La revue humaine reste obligatoire pour les données et le périmètre métier.
- `commit-msg` transmet le chemin du message reçu de Git. Les commits générés automatiquement, les amendements et les reverts restent soumis à la [politique Git](../../docs/GIT_WORKFLOW.md).
- `pre-push` lit chaque quadruplet source, objet local, destination, objet distant. Il refuse les tags, les suppressions distantes, les branches protégées, les sources différentes de la cible et les mises à jour divergentes détectables. Pour une création signalée par des zéros, il compare à develop suivi localement ou à develop local. Pour une mise à jour, il contrôle la plage depuis l’objet distant et refuse un historique manquant. Depuis HEAD détaché, une branche nommée explicite peut être contrôlée. La source HEAD seule est refusée.
- Les contrôles utilisent les objets locaux sans récupération automatique. Le hook ne voit pas toutes les options de push et ne peut pas garantir la protection contre la force. Les hooks locaux sont désactivables ou contournables. La [CI et les protections distantes](../../docs/github/BRANCH_PROTECTION.md) restent nécessaires. Les contrôles du projet portent sur les fichiers du poste courant. La CI devra vérifier le contenu exact des références proposées.

## Vérifications progressives

Les statuts sont Réussie, Échouée, Non applicable et Non exécutée. Un contrôle obligatoire non exécuté bloque la livraison. Le script vérifie les catalogues, les fiches, les liens, la syntaxe PowerShell, le format des hooks et la structure minimale des formulaires. La validation YAML complète est un contrôle séparé.

Sans module Go, les contrôles Go sont inapplicables. À l’apparition de go.mod, le script signale les vérifications non exécutées et bloque jusqu’à leur mise en place. M1-012 devra intégrer le formatage sans écriture avec `gofmt -l`, la compilation, `go vet ./...`, les tests unitaires, d’intégration et de régression, puis `go test -race ./...` et la couverture selon la plateforme et les tests disponibles. Réserver benchmarks et tests de charge aux issues qui les exigent.

Les validateurs conservent le contexte Git transmis par le hook pour contrôler le bon dépôt et le bon index. Seul le lanceur de tests isole les variables `GIT_*` avant de créer les dépôts temporaires. Il restaure ensuite leur état initial, y compris les valeurs vides quand le moteur les prend en charge.

Consulter les [tests réutilisables](../../tests/tooling/git/README.md) avant toute installation.
