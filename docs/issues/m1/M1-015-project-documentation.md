<!-- vortex: {"id":"M1-015","title":"Initialiser le README, le journal de bord et la feuille de route","milestone":"M1","type":"docs","priority":"medium","size":"M","branch":"docs/m1-015-documentation","labels":["type:docs","priority:medium","size:M","area:documentation"],"dependencies":["M1-005","M1-006","M1-007","M1-008","M1-011"]} -->
# M1-015 — Initialiser le README, le journal de bord et la feuille de route

## 1. Informations générales

- Identifiant local permanent · M1-015
- Titre · Initialiser le README, le journal de bord et la feuille de route
- Milestone · M1 — Fondations du projet
- Type · Documentation
- Priorité · Moyenne
- Complexité estimée · M
- Labels · `type:docs`, `priority:medium`, `size:M`, `area:documentation`
- Branche officielle · `docs/m1-015-documentation`
- Dépendances · [M1-005](M1-005-project-concept.md), [M1-006](M1-006-requirements.md), [M1-007](M1-007-architecture.md), [M1-008](M1-008-dependencies.md), [M1-011](M1-011-testing-strategy.md)
- Statut initial · À planifier

## 2. Contexte

Un nouvel arrivant doit retrouver l’état réel du projet et les décisions de construction.

## 3. Problème à résoudre

Mélanger vision, travaux prévus et réalisations induirait les lecteurs en erreur.

## 4. Objectif

Mettre en place une présentation et un historique fiables.

## 5. Prérequis et dépendances

[M1-005](M1-005-project-concept.md), [M1-006](M1-006-requirements.md), [M1-007](M1-007-architecture.md), [M1-008](M1-008-dependencies.md), [M1-011](M1-011-testing-strategy.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Créer les cinq documents de présentation et de suivi.
- Mettre en place une présentation et un historique fiables.

## 7. Périmètre exclu

- Annoncer des fonctions non livrées ou inventer des preuves.

## 8. Tâches techniques

- [ ] Présenter le contexte, l’état réel et les liens vers les documents techniques dans README.md.
- [ ] Décrire les étapes futures dans la feuille de route et réserver le changelog aux changements vérifiés.
- [ ] Créer un modèle de journal distinguant prévisions, travaux réalisés, décisions, tests et difficultés.
- [ ] Renseigner le premier jour à partir des traces disponibles et signaler explicitement les informations manquantes.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `README.md` | Créer ou consolider | Présenter le projet et conserver les faits datés | README.md disponible pour la revue |
| `CHANGELOG.md` | Créer ou consolider | Présenter le projet et conserver les faits datés | CHANGELOG.md disponible pour la revue |
| `docs/ROADMAP.md` | Créer ou consolider | Présenter le projet et conserver les faits datés | docs/ROADMAP.md disponible pour la revue |
| `docs/journal/TEMPLATE.md` | Créer ou consolider | Présenter le projet et conserver les faits datés | docs/journal/TEMPLATE.md disponible pour la revue |
| `docs/journal/day-001.md` | Créer ou consolider | Présenter le projet et conserver les faits datés | docs/journal/day-001.md disponible pour la revue |

## 10. Tests unitaires

Les documents sont statiques. Comparer chaque capacité annoncée aux preuves disponibles et classer les intentions dans la feuille de route.

## 11. Tests d’intégration

Faire parcourir les liens et les instructions disponibles depuis un clone. Vérifier que le lecteur retrouve la vision, les exigences, l’architecture et les tests.

## 12. Autres tests et vérifications

Contrôler la chronologie et les références aux décisions. Actualiser les commandes à mesure que le socle devient disponible.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Présentation, feuille de route et premier journal.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Les cinq documents existent. Chaque réalisation est étayée et chaque fonction envisagée est identifiable.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Les liens du README fusionné fonctionnent et le journal distingue explicitement les prévisions des faits.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `docs/m1-015-documentation` · Type principal `docs` · Scope proposé `documentation`

Départ `develop` · Intégration `develop` par pull request.

```text
docs(documentation): initialiser le README, le journal de bord et la feuille de route

Mettre en place une présentation et un historique fiables.

Issue: M1-015
```

Chaque commit porte une seule ligne `Issue: M1-015`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `README.md`, `CHANGELOG.md`, `docs/ROADMAP.md`, `docs/journal/TEMPLATE.md`, `docs/journal/day-001.md`
- Présentation, feuille de route et premier journal.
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
