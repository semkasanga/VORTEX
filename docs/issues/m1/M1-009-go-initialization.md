<!-- vortex: {"id":"M1-009","title":"Initialiser le module Go et son environnement","milestone":"M1","type":"chore","priority":"critical","size":"M","branch":"chore/m1-009-initialisation-go","labels":["type:chore","priority:critical","size:M","area:infrastructure"],"dependencies":["M1-002","M1-008"]} -->
# M1-009 — Initialiser le module Go et son environnement

## 1. Informations générales

- Identifiant local permanent · M1-009
- Titre · Initialiser le module Go et son environnement
- Milestone · M1 — Fondations du projet
- Type · Maintenance
- Priorité · Critique
- Complexité estimée · M
- Labels · `type:chore`, `priority:critical`, `size:M`, `area:infrastructure`
- Branche officielle · `chore/m1-009-initialisation-go`
- Dépendances · [M1-002](M1-002-git-initialization.md), [M1-008](M1-008-dependencies.md)
- Statut initial · À planifier

## 2. Contexte

Le socle doit être reproductible sur les postes de développement.

## 3. Problème à résoudre

Un chemin de module supposé ou une version incompatible empêcherait les imports.

## 4. Objectif

Initialiser go.mod avec le chemin réel et une version minimale justifiée.

## 5. Prérequis et dépendances

[M1-002](M1-002-git-initialization.md), [M1-008](M1-008-dependencies.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Configurer la chaîne Go et les dépendances retenues.
- Initialiser go.mod avec le chemin réel et une version minimale justifiée.

## 7. Périmètre exclu

- Ajouter du métier ou installer tous les candidats futurs.

## 8. Tâches techniques

- [ ] Relever go version et go env GOROOT GOPATH. Comparer les plateformes visées.
- [ ] Justifier la version minimale et confirmer le chemin du module à partir du dépôt réel.
- [ ] Exécuter go mod init avec ce chemin et vérifier la directive go.
- [ ] Contrôler go env GOMOD et go list -m. Vérifier les dépendances immédiates et conserver go.sum seulement si généré.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `go.mod` | Créer selon besoin | Déclarer le module et vérifier les sommes des dépendances effectives | go.mod disponible pour la revue |
| `go.sum` | Créer selon besoin | Déclarer le module et vérifier les sommes des dépendances effectives | go.sum disponible pour la revue |

## 10. Tests unitaires

Aucun package métier à tester. Comparer le chemin retourné par go list -m à l’adresse confirmée et rejeter toute divergence.

## 11. Tests d’intégration

Dans un clone propre avec la version minimale, vérifier que Go résout le module racine et que les dépendances sélectionnées sont accessibles.

## 12. Autres tests et vérifications

Comparer les directives de version et les dépendances à la décision de M1-008.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Module et relevé de version.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Le module résolu correspond au dépôt, la version minimale est motivée et chaque dépendance déclarée est justifiée.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Un clone de develop permet de retrouver le même module et la même directive go.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `chore/m1-009-initialisation-go` · Type principal `chore` · Scope proposé `go`

Départ `develop` · Intégration `develop` par pull request.

```text
chore(go): initialiser le module Go et son environnement

Initialiser go.mod avec le chemin réel et une version minimale justifiée.

Issue: M1-009
```

Chaque commit porte une seule ligne `Issue: M1-009`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `go.mod`, `go.sum`
- Module et relevé de version.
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
