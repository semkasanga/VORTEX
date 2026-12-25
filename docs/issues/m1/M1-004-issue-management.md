<!-- vortex: {"id":"M1-004","title":"Standardiser la gestion des issues et leurs critères d’acceptation","milestone":"M1","type":"chore","priority":"high","size":"L","branch":"chore/m1-004-gestion-issues","labels":["type:chore","priority:high","size:L","area:governance"],"dependencies":["M1-003"]} -->
# M1-004 — Standardiser la gestion des issues et leurs critères d’acceptation

## 1. Informations générales

- Identifiant local permanent · M1-004
- Titre · Standardiser la gestion des issues et leurs critères d’acceptation
- Milestone · M1 — Fondations du projet
- Type · Maintenance
- Priorité · Haute
- Complexité estimée · L
- Labels · `type:chore`, `priority:high`, `size:L`, `area:governance`
- Branche officielle · `chore/m1-004-gestion-issues`
- Dépendances · [M1-003](M1-003-git-workflow.md)
- Statut initial · À planifier

## 2. Contexte

Les documents, formulaires et scripts de préparation constituent une proposition à valider.

## 3. Problème à résoudre

Les identifiants locaux doivent survivre à la publication et aux reprises sans doublons.

## 4. Objectif

Valider le système de suivi, les critères et la publication de M1.

## 5. Prérequis et dépendances

[M1-003](M1-003-git-workflow.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Examiner les modèles, le catalogue, les dépendances, le cycle et les scripts.
- Valider le système de suivi, les critères et la publication de M1.

## 7. Périmètre exclu

- Publier les milestones suivantes ou écraser les échanges distants.

## 8. Tâches techniques

- [ ] Relire les 18 sections, les trois formulaires et la configuration GitHub.
- [ ] Comparer les 31 labels, les 18 identifiants et les 18 branches uniques aux métadonnées. Vérifier les 46 dépendances.
- [ ] Tester les simulations hors ligne, les doublons, les références absentes et les cycles sur des copies.
- [ ] Après autorisation, publier M1 puis les issues, rapprocher les numéros et contrôler les dépendances. Répéter pour vérifier la reprise. Vérifier le fichier de correspondance avant de le versionner.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `docs/issues/` | Valider | Rendre les spécifications et la publication cohérentes | docs/issues/ disponible pour la revue |
| `docs/milestones/` | Valider | Rendre les spécifications et la publication cohérentes | docs/milestones/ disponible pour la revue |
| `.github/ISSUE_TEMPLATE/` | Valider | Rendre les spécifications et la publication cohérentes | .github/ISSUE_TEMPLATE/ disponible pour la revue |
| `scripts/github/` | Valider | Rendre les spécifications et la publication cohérentes | scripts/github/ disponible pour la revue |

## 10. Tests unitaires

Injecter un identifiant doublé, une dépendance inconnue et un label invalide dans des copies. Chaque entrée doit échouer avant l’appel à gh.

## 11. Tests d’intégration

Sur un dépôt autorisé, tester la découverte des issues ouvertes et fermées, puis vérifier qu’une seconde publication conserve leurs numéros et discussions.

## 12. Autres tests et vérifications

Contrôler les transitions et la réouverture après constat d’un défaut.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Rapport de simulation et correspondance GitHub.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Les 18 fiches ont 18 sections, des branches conformes, des labels valides et un ordre sans cycle qui se termine par M1-016. Les simulations fonctionnent hors ligne.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Une seule issue par identifiant figure dans M1. Vérifier les 18 URL réelles, les références et la correspondance utilisable par les validateurs.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `chore/m1-004-gestion-issues` · Type principal `chore` · Scope proposé `issues`

Départ `develop` · Intégration `develop` par pull request.

```text
chore(issues): standardiser la gestion des issues et leurs critères d’acceptation

Valider le système de suivi, les critères et la publication de M1.

Issue: M1-004
```

Chaque commit porte une seule ligne `Issue: M1-004`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `docs/issues/`, `docs/milestones/`, `.github/ISSUE_TEMPLATE/`, `scripts/github/`
- Rapport de simulation et correspondance GitHub.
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
