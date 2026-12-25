<!-- vortex: {"id":"M1-017","title":"Mettre en place les contrôles automatisés des branches, commits et push","milestone":"M1","type":"chore","priority":"critical","size":"L","branch":"chore/m1-017-controles-git","labels":["type:chore","priority:critical","size:L","area:infrastructure"],"dependencies":["M1-003","M1-004"]} -->
# M1-017 — Mettre en place les contrôles automatisés des branches, commits et push

## 1. Informations générales

- Identifiant local permanent · M1-017
- Titre · Mettre en place les contrôles automatisés des branches, commits et push
- Milestone · M1 — Fondations du projet
- Type · Maintenance
- Priorité · Critique
- Complexité estimée · L
- Labels · `type:chore`, `priority:critical`, `size:L`, `area:infrastructure`
- Branche officielle · `chore/m1-017-controles-git`
- Dépendances · [M1-003](M1-003-git-workflow.md), [M1-004](M1-004-issue-management.md)
- Statut initial · À planifier

## 2. Contexte

Les hooks et les tests préparés au Jour 1 attendent leur installation dans le dépôt réel.

## 3. Problème à résoudre

Une branche mal nommée, un commit orphelin ou un push indirect peut contourner une vérification limitée à HEAD.

## 4. Objectif

Installer et valider les contrôles Git de VORTEX sur le dépôt réel.

## 5. Prérequis et dépendances

[M1-003](M1-003-git-workflow.md), [M1-004](M1-004-issue-management.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Contrôler les noms, messages, fichiers indexés, références poussées et vérifications locales.
- Installer et valider les contrôles Git de VORTEX sur le dépôt réel.

## 7. Périmètre exclu

- Appliquer des protections distantes ou automatiser un commit ou un push.

## 8. Tâches techniques

- [ ] Relire la politique JSON, les 18 branches, les types et la correspondance des numéros GitHub réels.
- [ ] Rejouer les tests isolés, vérifier le comportement des trois hooks, les codes de sortie et le retour à la configuration antérieure.
- [ ] Après accord, examiner core.hooksPath, simuler puis installer les hooks dans le dépôt réel et contrôler la valeur locale.
- [ ] Valider les refus sur main et develop sans publier de changement interdit. Documenter les limites et transmettre les validateurs à M1-013.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `.githooks/pre-commit` | Vérifier et installer | Contrôler la conformité des opérations locales | .githooks/pre-commit disponible pour la revue |
| `.githooks/commit-msg` | Vérifier et installer | Contrôler la conformité des opérations locales | .githooks/commit-msg disponible pour la revue |
| `.githooks/pre-push` | Vérifier et installer | Contrôler la conformité des opérations locales | .githooks/pre-push disponible pour la revue |
| `scripts/git/` | Vérifier et installer | Contrôler la conformité des opérations locales | scripts/git/ disponible pour la revue |
| `tests/tooling/git/` | Vérifier et installer | Contrôler la conformité des opérations locales | tests/tooling/git/ disponible pour la revue |

Les livrables préparatoires comprennent les sept scripts PowerShell de `scripts/git/`, dont `common.ps1`, le fichier `git-policy.json`, les trois hooks et les quatre scripts de test. Les guides expliquent l’installation, le retrait et les limites. Vérifier leur fonctionnement dans le dépôt réel avant clôture.

## 10. Tests unitaires

Essayer une branche exacte, un identifiant inconnu, une référence GitHub absente ou erronée et un message avec commentaires. Attendre le succès du seul cas conforme.

## 11. Tests d’intégration

Dans un dépôt isolé, installer deux fois les hooks, soumettre des commits conformes et invalides, puis pousser plusieurs références vers un bare local. Vérifier la restauration de la configuration.

## 12. Autres tests et vérifications

Contrôler les fichiers sensibles sans révéler leur contenu. Relever les versions PowerShell réellement testées et les possibilités de contournement. Vérifier que les scripts ne réécrivent aucun message et ne modifient aucune branche.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Hooks préparés, scripts, politique JSON, tests et preuve d’installation réelle avec core.hooksPath et résultats des tests.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Les tests passent et les trois hooks sont installés et vérifiés dans VORTEX. Les branches permanentes, les conflits et les messages contradictoires sont refusés.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] La branche de travail conforme est acceptée et la revue confirme la correspondance entre les commits et l’issue. Les preuves incluent la configuration réelle du dépôt.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `chore/m1-017-controles-git` · Type principal `chore` · Scope proposé `git`

Départ `develop` · Intégration `develop` par pull request.

```text
chore(git): mettre en place les contrôles automatisés des branches, commits et push

Installer et valider les contrôles Git de VORTEX sur le dépôt réel.

Issue: M1-017
```

Chaque commit porte une seule ligne `Issue: M1-017`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `.githooks/pre-commit`, `.githooks/commit-msg`, `.githooks/pre-push`, `scripts/git/`, `tests/tooling/git/`
- Hooks préparés, scripts, politique JSON, tests et preuve d’installation réelle avec core.hooksPath et résultats des tests.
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
