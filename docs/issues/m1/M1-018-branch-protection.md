<!-- vortex: {"id":"M1-018","title":"Configurer et vérifier la protection des branches GitHub","milestone":"M1","type":"ci","priority":"critical","size":"L","branch":"ci/m1-018-protection-branches","labels":["type:ci","priority:critical","size:L","area:infrastructure"],"dependencies":["M1-002","M1-003","M1-013","M1-017"]} -->
# M1-018 — Configurer et vérifier la protection des branches GitHub

## 1. Informations générales

- Identifiant local permanent · M1-018
- Titre · Configurer et vérifier la protection des branches GitHub
- Milestone · M1 — Fondations du projet
- Type · Intégration continue
- Priorité · Critique
- Complexité estimée · L
- Labels · `type:ci`, `priority:critical`, `size:L`, `area:infrastructure`
- Branche officielle · `ci/m1-018-protection-branches`
- Dépendances · [M1-002](M1-002-git-initialization.md), [M1-003](M1-003-git-workflow.md), [M1-013](M1-013-ci-pipeline.md), [M1-017](M1-017-git-controls.md)
- Statut initial · À planifier

## 2. Contexte

Les hooks locaux sont désactivables. La CI et les règles du dépôt doivent protéger les intégrations.

## 3. Problème à résoudre

Les permissions et les fonctionnalités disponibles varient selon le compte et le dépôt.

## 4. Objectif

Configurer puis vérifier les protections de main et develop après accord du propriétaire.

## 5. Prérequis et dépendances

[M1-002](M1-002-git-initialization.md), [M1-003](M1-003-git-workflow.md), [M1-013](M1-013-ci-pipeline.md), [M1-017](M1-017-git-controls.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Rendre obligatoires les pull requests, les contrôles CI et la résolution des discussions.
- Configurer puis vérifier les protections de main et develop après accord du propriétaire.

## 7. Périmètre exclu

- Accorder une fusion automatique à Codex ou supposer une protection disponible.

## 8. Tâches techniques

- [ ] Vérifier les permissions, le type de compte, les règles classiques, les Rulesets, les exceptions et la disponibilité des contrôles obligatoires.
- [ ] Faire approuver les règles par le propriétaire. Interdire les push directs, les push forcés et les suppressions sur les deux branches permanentes.
- [ ] Exiger le contrôle des sources, commits et issues. Limiter les promotions vers main à develop et réserver la fusion au propriétaire.
- [ ] Vérifier les règles sur des scénarios autorisés. En solo, conserver la revue documentée sans approbation externe impossible. Relever les limites et les contournements.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `docs/github/BRANCH_PROTECTION.md` | Valider | Tracer les règles et les responsabilités | docs/github/BRANCH_PROTECTION.md disponible pour la revue |
| `docs/github/PULL_REQUEST_WORKFLOW.md` | Valider | Tracer les règles et les responsabilités | docs/github/PULL_REQUEST_WORKFLOW.md disponible pour la revue |
| `docs/github/OWNER_PERMISSIONS.md` | Valider | Tracer les règles et les responsabilités | docs/github/OWNER_PERMISSIONS.md disponible pour la revue |

## 10. Tests unitaires

Les protections GitHub sont externes. Tester les validateurs locaux sur une branche source incohérente, un message invalide et une promotion depuis une autre source que develop.

## 11. Tests d’intégration

Après connexion et accord explicite, vérifier dans GitHub les règles des deux branches, la CI obligatoire et le blocage des demandes non conformes. Examiner les interdictions de suppression et de force sans opération destructive.

## 12. Autres tests et vérifications

Comparer les permissions effectives aux règles attendues, y compris pour les administrateurs, applications et comptes de service.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Matrice des protections, décisions du propriétaire et preuves distantes.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] La matrice des règles identifie pour chaque contrôle le mécanisme, les droits requis, les limites et une méthode de vérification.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Les règles effectives et les vérifications autorisées sont documentées pour les deux branches. Toute protection obligatoire indisponible reste un blocage à résoudre.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `ci/m1-018-protection-branches` · Type principal `ci` · Scope proposé `protection`

Départ `develop` · Intégration `develop` par pull request.

```text
ci(protection): configurer et vérifier la protection des branches GitHub

Configurer puis vérifier les protections de main et develop après accord du propriétaire.

Issue: M1-018
```

Chaque commit porte une seule ligne `Issue: M1-018`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `docs/github/BRANCH_PROTECTION.md`, `docs/github/PULL_REQUEST_WORKFLOW.md`, `docs/github/OWNER_PERMISSIONS.md`
- Matrice des protections, décisions du propriétaire et preuves distantes.
- Journal daté, résultats, références de commits et preuve de fusion.

## 17. Definition of Done

- [ ] Achever le périmètre, vérifier les livrables et les critères locaux.
- [ ] Exécuter les tests applicables et archiver les résultats.
- [ ] Actualiser la documentation et le journal de bord.
- [ ] Terminer la revue locale et vérifier la conformité des commits.
- [ ] Confirmer le push et la pull request vers develop.
- [ ] Vérifier la CI applicable et la résolution des discussions.
- [ ] Confirmer la fusion dans develop et la présence des changements.
- [ ] Vérifier tous les critères et consigner la fermeture explicite.

## 18. Preuves de validation

- Commandes exécutées
- Résultats des tests
- Références des commits
- Lien de la pull request
- Résultat de la CI
- Limitations restantes
