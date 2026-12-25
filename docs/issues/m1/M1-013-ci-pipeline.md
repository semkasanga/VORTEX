<!-- vortex: {"id":"M1-013","title":"Configurer le pipeline d’intégration continue GitHub Actions","milestone":"M1","type":"ci","priority":"critical","size":"L","branch":"ci/m1-013-pipeline-ci","labels":["type:ci","priority:critical","size:L","area:infrastructure"],"dependencies":["M1-010","M1-012","M1-017"]} -->
# M1-013 — Configurer le pipeline d’intégration continue GitHub Actions

## 1. Informations générales

- Identifiant local permanent · M1-013
- Titre · Configurer le pipeline d’intégration continue GitHub Actions
- Milestone · M1 — Fondations du projet
- Type · Intégration continue
- Priorité · Critique
- Complexité estimée · L
- Labels · `type:ci`, `priority:critical`, `size:L`, `area:infrastructure`
- Branche officielle · `ci/m1-013-pipeline-ci`
- Dépendances · [M1-010](M1-010-development-config.md), [M1-012](M1-012-go-verification.md), [M1-017](M1-017-git-controls.md)
- Statut initial · À planifier

## 2. Contexte

Les contrôles locaux doivent être reproductibles en revue de code.

## 3. Problème à résoudre

Un pipeline sans exécution réelle peut dissimuler des erreurs de configuration.

## 4. Objectif

Valider une exécution GitHub Actions sur le dépôt public.

## 5. Prérequis et dépendances

[M1-010](M1-010-development-config.md), [M1-012](M1-012-go-verification.md), [M1-017](M1-017-git-controls.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Déclencher les contrôles sur les pull requests vers develop et les promotions vers main, puis vérifier les intégrations.
- Valider une exécution GitHub Actions sur le dépôt public.

## 7. Périmètre exclu

- Déployer le produit ou lancer une charge sur une cible publique.

## 8. Tâches techniques

- [ ] Préparer un workflow en lecture seule avec la version Go retenue. Déclencher les contrôles sur les pull requests vers develop et main et sur les intégrations aux deux branches.
- [ ] Réutiliser les validateurs de M1-017 sur la source et tous les commits de la demande. Vérifier la correspondance avec l’issue et refuser toute promotion vers main depuis une autre source que develop.
- [ ] Ajouter les intégrations quand elles existent, la détection des courses sur plateforme compatible et la couverture pertinente. Faire échouer la CI si le formatage, la compilation, l’analyse statique ou les tests échouent.
- [ ] Vérifier la syntaxe et les commandes localement. Pousser pour validation, examiner les journaux Actions et corriger tout échec avant fusion.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `.github/workflows/ci.yml` | Créer ou compléter | Automatiser les contrôles et expliquer leur déclenchement | .github/workflows/ci.yml disponible pour la revue |
| `docs/TESTING.md` | Créer ou compléter | Automatiser les contrôles et expliquer leur déclenchement | docs/TESTING.md disponible pour la revue |

## 10. Tests unitaires

Le workflow orchestre les tests Go existants. Vérifier les commandes localement et consigner les packages dépourvus de tests.

## 11. Tests d’intégration

Sur une pull request autorisée, vérifier le déclenchement, l’installation de Go et le résultat de chaque étape. Tester un défaut de formatage sur une branche isolée puis le corriger. Tester une source non conforme, un commit mal référencé et une promotion depuis develop dans un environnement autorisé.

## 12. Autres tests et vérifications

Contrôler les permissions et l’absence de secrets dans les journaux.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Workflow et liens des exécutions.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Les contrôles locaux passent, le YAML est valide et les conditions des étapes optionnelles sont explicites.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Une exécution réelle réussit sur GitHub Actions et son URL est fournie. Un échec de formatage bloque la validation. La CI contrôle les deux destinations et les références des commits. Conserver les preuves de refus des sources invalides.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `ci/m1-013-pipeline-ci` · Type principal `ci` · Scope proposé `ci`

Départ `develop` · Intégration `develop` par pull request.

```text
ci(ci): configurer le pipeline d’intégration continue GitHub Actions

Valider une exécution GitHub Actions sur le dépôt public.

Issue: M1-013
```

Chaque commit porte une seule ligne `Issue: M1-013`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue. Le premier push du workflow est une étape de validation. Attendre la réussite effective de GitHub Actions.

## 16. Livrables attendus

- `.github/workflows/ci.yml`, `docs/TESTING.md`
- Workflow et liens des exécutions.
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
