<!-- vortex: {"id":"M1-001","title":"Créer et vérifier l’arborescence du projet","milestone":"M1","type":"chore","priority":"critical","size":"S","branch":"chore/m1-001-structure-projet","labels":["type:chore","priority:critical","size:S","area:architecture"],"dependencies":[]} -->
# M1-001 — Créer et vérifier l’arborescence du projet

## 1. Informations générales

- Identifiant local permanent · M1-001
- Titre · Créer et vérifier l’arborescence du projet
- Milestone · M1 — Fondations du projet
- Type · Maintenance
- Priorité · Critique
- Complexité estimée · S
- Labels · `type:chore`, `priority:critical`, `size:S`, `area:architecture`
- Branche officielle · `chore/m1-001-structure-projet`
- Dépendances · Aucune
- Statut initial · À planifier

## 2. Contexte

L’arborescence initiale a été créée et vérifiée localement. Son versionnement reste à faire. Les cinq parents sont `.github/` pour les ressources GitHub, `cmd/` pour les exécutables, `internal/` pour les modules privés, `tests/` pour les vérifications transversales et `docs/` pour la documentation. Les nouveaux dossiers de pilotage se comptent séparément.

## 3. Problème à résoudre

Git omet les répertoires vides. Les nouveaux dossiers de pilotage fausseraient un comptage global.

## 4. Objectif

Conserver les 22 dossiers initiaux et leurs 17 marqueurs dans le futur dépôt.

## 5. Prérequis et dépendances

Aucune. Le prérequis technique de démarrage de M1-002 est satisfait dès que les 22 dossiers existent, que les 17 `.gitkeep` sont présents et que le contrôle est documenté. Cette constatation laisse M1-001 ouverte.

## 6. Périmètre inclus

- Inventorier les chemins initiaux et les marqueurs.
- Conserver les 22 dossiers initiaux et leurs 17 marqueurs dans le futur dépôt.

## 7. Périmètre exclu

- Créer du code ou déplacer les dossiers de gestion.

## 8. Tâches techniques

- [x] Vérifier les 5 parents et les 17 feuilles du tableau.
- [x] Compter séparément les dossiers de pilotage, dont docs/issues, docs/milestones et scripts.
- [x] Contrôler que chaque feuille possède son .gitkeep vide, même si elle contient désormais des modèles.
- [x] Documenter le contrôle et transmettre les 17 chemins à M1-002. Après initialisation, comparer les fichiers suivis à l’inventaire avec git ls-files.

## 9. Fichiers concernés

Les cinq parents sont .github/ pour les ressources GitHub, cmd/ pour les exécutables, internal/ pour les modules privés, tests/ pour les vérifications transversales et docs/ pour la documentation. Les dossiers de gestion ajoutés ensuite sont comptés séparément.

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `.github/workflows/` | Conserver | Automatisations GitHub | Un fichier `.gitkeep` vide |
| `.github/ISSUE_TEMPLATE/` | Conserver | Formulaires de signalement | Un fichier `.gitkeep` vide |
| `cmd/vortex/` | Conserver | Point d’entrée | Un fichier `.gitkeep` vide |
| `internal/config/` | Conserver | Configuration | Un fichier `.gitkeep` vide |
| `internal/client/` | Conserver | Requêtes HTTP | Un fichier `.gitkeep` vide |
| `internal/engine/` | Conserver | Pilotage de la charge | Un fichier `.gitkeep` vide |
| `internal/scenario/` | Conserver | Parcours | Un fichier `.gitkeep` vide |
| `internal/metrics/` | Conserver | Collecte des mesures | Un fichier `.gitkeep` vide |
| `internal/statistics/` | Conserver | Agrégats | Un fichier `.gitkeep` vide |
| `internal/analyzer/` | Conserver | Analyse | Un fichier `.gitkeep` vide |
| `internal/report/` | Conserver | Restitution | Un fichier `.gitkeep` vide |
| `tests/integration/` | Conserver | Intégration | Un fichier `.gitkeep` vide |
| `tests/e2e/` | Conserver | Bout en bout | Un fichier `.gitkeep` vide |
| `tests/performance/` | Conserver | Performance | Un fichier `.gitkeep` vide |
| `tests/fixtures/` | Conserver | Données de test | Un fichier `.gitkeep` vide |
| `docs/decisions/` | Conserver | Décisions architecturales | Un fichier `.gitkeep` vide |
| `docs/journal/` | Conserver | Journal de développement | Un fichier `.gitkeep` vide |

## 10. Tests unitaires

Aucun algorithme à isoler. Comparer chaque chemin à l’inventaire et signaler toute feuille ou marqueur manquant.

## 11. Tests d’intégration

Après amorçage Git, cloner la branche fusionnée dans un espace temporaire et comparer les 22 chemins et 17 marqueurs au relevé local.

## 12. Autres tests et vérifications

Relever les écarts de casse et vérifier que les parents ne portent pas de marqueur supplémentaire.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Inventaire des chemins et comparaison du clone.

## 14. Critères d’acceptation

### Avant commit et push

- [x] Le relevé compte exactement 22 chemins initiaux et 17 marqueurs vides aux emplacements attendus.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Après initialisation et livraison autorisée, les 17 marqueurs sont suivis et le clone restitue les 22 dossiers. Conserver la preuve avant de fermer M1-001.
- [ ] Après amorçage, ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `chore/m1-001-structure-projet` · Type principal `chore` · Scope proposé `structure`

Départ `develop` après amorçage autorisé · Intégration `develop` par pull request.

```text
chore(structure): créer et vérifier l’arborescence du projet

Conserver les 22 dossiers initiaux et leurs 17 marqueurs dans le futur dépôt.

Issue: M1-001
```

Chaque commit porte une seule ligne `Issue: M1-001`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue. Le relevé technique précède Git. Le versionnement suit la procédure d’amorçage autorisée.

## 16. Livrables attendus

- `.github/workflows/`, `.github/ISSUE_TEMPLATE/`, `cmd/vortex/`, `internal/config/`, `internal/client/`, `internal/engine/`, `internal/scenario/`, `internal/metrics/`, `internal/statistics/`, `internal/analyzer/`, `internal/report/`, `tests/integration/`, `tests/e2e/`, `tests/performance/`, `tests/fixtures/`, `docs/decisions/`, `docs/journal/`
- Inventaire des chemins et comparaison du clone.
- Journal daté, résultats, références de commits et preuve de fusion.

## 17. Definition of Done

- [ ] Achever le périmètre, vérifier les livrables et les critères locaux.
- [x] Exécuter les tests applicables et archiver les résultats.
- [x] Actualiser la documentation et le journal de bord.
- [ ] Terminer la revue locale et vérifier la conformité des commits.
- [ ] Confirmer le push et la pull request vers develop.
- [ ] Vérifier la CI applicable et la résolution des discussions.
- [ ] Confirmer la fusion dans develop et la présence des changements.
- [ ] Vérifier tous les critères et consigner la fermeture explicite.

## 18. Preuves de validation

- Commandes et inventaire à reprendre pour M1-002 dans le [relevé de validation](../../decisions/M1-001-structure-validation.md).
- Résultats du 25 décembre 2026 dans le [journal](../../journal/day-001.md). Les 99 tests Git ont réussi. Le clone local restitue les 22 dossiers initiaux, les 12 dossiers de pilotage et les 17 marqueurs vides.
- Commit d’amorçage contrôlé et cloné `1e704da620caf3f945632343a52fba65dbff1d56`. Commit de livraison à effectuer.
- Pull request vers `develop` à créer après push.
- Contrôles distants applicables en attente.
- Revue du propriétaire, vérification de l’index de livraison, fusion, clonage de `develop` après fusion et fermeture à effectuer.
