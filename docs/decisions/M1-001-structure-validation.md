# M1-001 — Validation de l’arborescence initiale

Le 25 décembre 2026, la branche `chore/m1-001-structure-projet` de VORTEX a été contrôlée pour la milestone M1 et l’[issue GitHub nº 1](https://github.com/semkasanga/VORTEX/issues/1). Le commit d’amorçage avait déjà versionné les marqueurs. Le contrôle vise à établir leur présence dans Git et la reproductibilité de l’arborescence.

## Références vérifiées localement

- Commit contrôlé et cloné `1e704da620caf3f945632343a52fba65dbff1d56`.
- Branche active, référence de suivi `origin/chore/m1-001-structure-projet`, `main` et `develop` au même commit lors du contrôle.
- Dépôt configuré `https://github.com/semkasanga/VORTEX.git`. Correspondance locale `M1-001` et `#1`.
- Chemin des hooks configuré dans Git `.githooks`.

## Inventaire et contrôle structurel

Les cinq parents `.github/`, `cmd/`, `internal/`, `tests/` et `docs/` existent avec la casse attendue. Aucun ne possède de marqueur direct. Les 17 feuilles figurent dans le tableau ci-dessous. Le relevé des noms réels a été effectué par énumération des répertoires et comparaison exacte des chaînes, y compris pour `ISSUE_TEMPLATE`.

| Élément | Attendu | Constaté localement | Clone local |
|---|---:|---:|---:|
| Parents initiaux | 5 | 5 | 5 |
| Feuilles initiales | 17 | 17 | 17 |
| Dossiers initiaux | 22 | 22 | 22 |
| Marqueurs vides suivis | 17 | 17 | 17 |
| Dossiers de pilotage | 12 | 12 | 12 |
| Autres dossiers hors .git | 0 | 0 | 0 |
| Total hors .git et racine | 34 | 34 | 34 |

### Dossiers de pilotage recensés

- `.githooks/`
- `docs/github/`
- `docs/issues/`
- `docs/issues/m1/`
- `docs/milestones/`
- `scripts/`
- `scripts/git/`
- `scripts/github/`
- `tests/tooling/`
- `tests/tooling/git/`
- `tests/tooling/github/`
- `tests/tooling/github/fixtures/`

## Les 17 chemins de référence pour M1-002

Chaque ligne confirme la présence du répertoire et du fichier ordinaire, la casse de leur chemin et la taille sur disque. L’index contient une entrée de stade 0 et HEAD un blob de taille nulle pour chaque chemin. Les 17 entrées pointent vers le même objet vide `e69de29bb2d1d6434b8b29ae775ad8c2e48c5391`, de mode `100644`.

| Chemin attendu | Dossier local | Casse | Marqueur | Taille | Suivi Git | Résultat |
|---|---|---|---|---|---|---|
| `.github/workflows/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `.github/ISSUE_TEMPLATE/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `cmd/vortex/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `internal/config/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `internal/client/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `internal/engine/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `internal/scenario/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `internal/metrics/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `internal/statistics/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `internal/analyzer/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `internal/report/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `tests/integration/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `tests/e2e/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `tests/performance/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `tests/fixtures/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `docs/decisions/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |
| `docs/journal/.gitkeep` | Oui | Conforme | Oui | 0 octet | Index et HEAD | Conforme |

Le tableau constitue l’inventaire à reprendre pour M1-002. Les marqueurs restent en place dans les feuilles qui contiennent désormais des fichiers, notamment les formulaires, le relevé et le journal. Aucun changement structurel ni correction de marqueur n’a été nécessaire.

## Commandes et résultats

```powershell
git branch --show-current
git rev-parse HEAD '@{upstream}' main develop
git remote get-url origin
git config --get core.hooksPath
git ls-files
git ls-files --stage -- ':(glob)**/.gitkeep'
git ls-tree -r -l HEAD
git cat-file -s e69de29bb2d1d6434b8b29ae775ad8c2e48c5391
git ls-files --unmerged
git --no-optional-locks diff --cached --name-only HEAD
git --no-optional-locks diff --check
pwsh -NoProfile -File scripts/git/validate-branch.ps1
pwsh -NoProfile -File scripts/git/run-checks.ps1
pwsh -NoProfile -File tests/tooling/git/run-tests.ps1
```

Le filtre `:(glob)**/.gitkeep` a fonctionné avec `git ls-files`. La commande `git ls-tree` a refusé ce filtre. Le contrôle a donc lu l’arbre complet et sélectionné les chemins se terminant par `/.gitkeep`. La comparaison avec les fichiers locaux et l’index a confirmé les 17 chemins et leur contenu vide.

La branche a été validée par le script du projet. Le message proposé a été vérifié en mémoire avec `Test-CommitMessage` et la correspondance réelle. L’index ne contenait aucun changement préparé ni conflit. Le contrôle `git diff --check` a réussi. Les deux nouveaux documents ont été relus séparément car ils sont encore hors index.

Sous PowerShell 7.7.1, les trois contrôles globaux ont réussi. La suite Git a réussi ses 56 tests unitaires, 35 tests d’intégration et 8 tests de régression, soit 99 réussites et aucun échec. Les opérations de cette suite utilisent des dépôts temporaires. Les tests Go sont inapplicables en l’absence de module et de code. Le contrôle de l’index par le hook reste réservé à la livraison.

## Test d’intégration par clonage local

Le contrôle a créé un répertoire temporaire hors de VORTEX avec `TemporaryDirectory` de Python. Le protocole Git était limité à `file`. La commande exécutée avec les chemins locaux du dépôt et du clone était de la forme suivante.

```text
git clone --local --no-hardlinks --single-branch --branch chore/m1-001-structure-projet -- <racine locale> <clone temporaire>
```

Dans le clone, `git branch --show-current`, `git rev-parse HEAD` et `git status --porcelain` ont confirmé la branche, le commit et un état propre. Le contrôle a retrouvé les mêmes 34 dossiers et les 17 marqueurs, avec les mêmes noms, tailles et objets Git. Le dossier temporaire a été supprimé et son absence vérifiée.

Ce résultat porte sur le commit d’amorçage. Les documents produits pendant cette intervention restent à livrer.

## Contrôles restant à effectuer

Le propriétaire doit relire et indexer les trois documents, vérifier les fichiers indexés et le message définitif, puis effectuer le commit et le push de la branche de travail. La pull request doit viser `develop`. Après les contrôles distants applicables, la revue et la fusion, cloner la branche intégrée dans un nouveau dossier temporaire. Relever le commit obtenu, comparer les 22 chemins et les 17 marqueurs à ce tableau, vérifier le suivi et conserver la preuve avant fermeture explicite de l’issue.

[Journal du jour](../journal/day-001.md) · [Fiche M1-001](../issues/m1/M1-001-project-structure.md)
