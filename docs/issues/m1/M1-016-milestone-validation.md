<!-- vortex: {"id":"M1-016","title":"Valider les fondations et clôturer la milestone M1","milestone":"M1","type":"chore","priority":"critical","size":"L","branch":"chore/m1-016-validation-milestone","labels":["type:chore","priority:critical","size:L","area:governance"],"dependencies":["M1-001","M1-002","M1-003","M1-004","M1-005","M1-006","M1-007","M1-008","M1-009","M1-010","M1-011","M1-012","M1-013","M1-014","M1-015","M1-017","M1-018"]} -->
# M1-016 — Valider les fondations et clôturer la milestone M1

## 1. Informations générales

- Identifiant local permanent · M1-016
- Titre · Valider les fondations et clôturer la milestone M1
- Milestone · M1 — Fondations du projet
- Type · Maintenance
- Priorité · Critique
- Complexité estimée · L
- Labels · `type:chore`, `priority:critical`, `size:L`, `area:governance`
- Branche officielle · `chore/m1-016-validation-milestone`
- Dépendances · [M1-001](M1-001-project-structure.md), [M1-002](M1-002-git-initialization.md), [M1-003](M1-003-git-workflow.md), [M1-004](M1-004-issue-management.md), [M1-005](M1-005-project-concept.md), [M1-006](M1-006-requirements.md), [M1-007](M1-007-architecture.md), [M1-008](M1-008-dependencies.md), [M1-009](M1-009-go-initialization.md), [M1-010](M1-010-development-config.md), [M1-011](M1-011-testing-strategy.md), [M1-012](M1-012-go-verification.md), [M1-013](M1-013-ci-pipeline.md), [M1-014](M1-014-governance.md), [M1-015](M1-015-project-documentation.md), [M1-017](M1-017-git-controls.md), [M1-018](M1-018-branch-protection.md)
- Statut initial · À planifier

## 2. Contexte

La livraison du socle dépend de dix-sept validations distinctes.

## 3. Problème à résoudre

Une clôture administrative anticipée masquerait les contrôles ou les intégrations sans preuve.

## 4. Objectif

Établir le bilan de M1 et préparer une promotion soumise au propriétaire.

## 5. Prérequis et dépendances

[M1-001](M1-001-project-structure.md), [M1-002](M1-002-git-initialization.md), [M1-003](M1-003-git-workflow.md), [M1-004](M1-004-issue-management.md), [M1-005](M1-005-project-concept.md), [M1-006](M1-006-requirements.md), [M1-007](M1-007-architecture.md), [M1-008](M1-008-dependencies.md), [M1-009](M1-009-go-initialization.md), [M1-010](M1-010-development-config.md), [M1-011](M1-011-testing-strategy.md), [M1-012](M1-012-go-verification.md), [M1-013](M1-013-ci-pipeline.md), [M1-014](M1-014-governance.md), [M1-015](M1-015-project-documentation.md), [M1-017](M1-017-git-controls.md), [M1-018](M1-018-branch-protection.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Auditer le socle, les preuves et les conditions de livraison.
- Établir le bilan de M1 et préparer une promotion soumise au propriétaire.

## 7. Périmètre exclu

- Développer du métier ou fermer M1 avant la dernière validation.

## 8. Tâches techniques

- [ ] Vérifier les 17 issues précédentes, leurs preuves et leur intégration dans develop, y compris les contrôles Git et les protections des deux branches.
- [ ] Comparer les chemins, les documents, les ADR, les exigences, la gouvernance et les dépendances au dépôt cloné.
- [ ] Vérifier Git, le module, le formatage, la compilation, l’analyse, les tests et les résultats de CI. Rechercher toute fonctionnalité métier prématurée.
- [ ] Corriger les écarts, faire relire le bilan et intégrer la fiche de validation dans develop. Après autorisation, préparer la promotion de develop vers main et vérifier la version globale. Seul le propriétaire peut autoriser et effectuer la fusion.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `docs/milestones/M1-project-foundation.md` | Actualiser | Tracer les résultats et la décision de clôture | docs/milestones/M1-project-foundation.md disponible pour la revue |
| `docs/journal/day-001.md` | Actualiser | Tracer les résultats et la décision de clôture | docs/journal/day-001.md disponible pour la revue |
| `CHANGELOG.md` | Actualiser | Tracer les résultats et la décision de clôture | CHANGELOG.md disponible pour la revue |

## 10. Tests unitaires

L’audit ne crée aucune logique. Rejouer les tests unitaires disponibles et distinguer les packages sans tests des contrôles réussis.

## 11. Tests d’intégration

Depuis un clone propre de develop, suivre le README, comparer les résultats à la CI et vérifier les 18 références. Contrôler les règles effectives des branches et les preuves de refus des opérations interdites.

## 12. Autres tests et vérifications

Vérifier la cohérence des liens, la procédure de contribution et l’absence de code métier. Faire relire le bilan par le propriétaire.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Bilan de validation et décision administrative.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Les 17 dossiers de preuve sont complets, les contrôles applicables passent et chaque écart est résolu.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Les 17 autres issues sont fermées et la CI est verte. Le bilan de M1-016 est intégré dans develop. Vérifier la décision du propriétaire et la promotion de la version avant de clore M1-016 puis M1.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation. Vérifier l’intégration, puis attendre la promotion globale par le propriétaire avant de fermer explicitement cette issue.

## 15. Convention Git

Branche `chore/m1-016-validation-milestone` · Type principal `chore` · Scope proposé `milestone`

Départ `develop` · Intégration `develop` par pull request.

```text
chore(milestone): valider les fondations et clôturer la milestone M1

Établir le bilan de M1 et préparer une promotion soumise au propriétaire.

Issue: M1-016
```

Chaque commit porte une seule ligne `Issue: M1-016`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue. La promotion globale est distincte de la pull request de validation. Attendre la décision du propriétaire.

## 16. Livrables attendus

- `docs/milestones/M1-project-foundation.md`, `docs/journal/day-001.md`, `CHANGELOG.md`
- Bilan de validation et décision administrative.
- Journal daté, résultats, références de commits et preuve de fusion.

## 17. Definition of Done

- [ ] Achever le périmètre, vérifier les livrables et les critères locaux.
- [ ] Exécuter les tests applicables et archiver les résultats.
- [ ] Actualiser la documentation et le journal de bord.
- [ ] Terminer la revue locale et vérifier la conformité des commits.
- [ ] Confirmer le push et la pull request vers develop.
- [ ] Vérifier la CI applicable et la résolution des discussions.
- [ ] Confirmer la fusion dans develop et la présence des changements.
- [ ] Consigner la promotion globale effectuée par le propriétaire et la validation de la version.
- [ ] Vérifier tous les critères et consigner la fermeture explicite.

## 18. Preuves de validation

- Commandes exécutées
- Résultats des tests
- Références des commits
- Lien de la pull request
- Résultat de la CI
- Limitations restantes
