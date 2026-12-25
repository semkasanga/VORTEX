<!-- vortex: {"id":"M1-012","title":"Mettre en place l’infrastructure de vérification Go","milestone":"M1","type":"test","priority":"critical","size":"M","branch":"test/m1-012-verification-go","labels":["type:test","priority:critical","size:M","area:testing"],"dependencies":["M1-009","M1-011"]} -->
# M1-012 — Mettre en place l’infrastructure de vérification Go

## 1. Informations générales

- Identifiant local permanent · M1-012
- Titre · Mettre en place l’infrastructure de vérification Go
- Milestone · M1 — Fondations du projet
- Type · Tests
- Priorité · Critique
- Complexité estimée · M
- Labels · `type:test`, `priority:critical`, `size:M`, `area:testing`
- Branche officielle · `test/m1-012-verification-go`
- Dépendances · [M1-009](M1-009-go-initialization.md), [M1-011](M1-011-testing-strategy.md)
- Statut initial · À planifier

## 2. Contexte

La CI a besoin d’un point d’entrée et de commandes reproductibles.

## 3. Problème à résoudre

Un succès sans fichier de test ne prouve aucun comportement métier.

## 4. Objectif

Construire un exécutable minimal et documenter les contrôles disponibles.

## 5. Prérequis et dépendances

[M1-009](M1-009-go-initialization.md), [M1-011](M1-011-testing-strategy.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Compiler un point d’entrée neutre et préparer une procédure locale.
- Construire un exécutable minimal et documenter les contrôles disponibles.

## 7. Périmètre exclu

- Créer une fonction métier ou des tests artificiels de couverture.

## 8. Tâches techniques

- [ ] Créer cmd/vortex/main.go avec un point d’entrée minimal sans logique métier.
- [ ] Vérifier le formatage avec gofmt -l cmd/vortex et compiler avec go build ./... depuis la racine.
- [ ] Exécuter go vet ./... et go test ./... en relevant les packages sans tests.
- [ ] Documenter les conditions de go test -race ./... et go test -cover ./... selon les tests présents, le système et la chaîne de compilation.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `cmd/vortex/main.go` | Créer ou compléter | Fournir un point d’entrée compilable et une procédure de vérification | cmd/vortex/main.go disponible pour la revue |
| `docs/TESTING.md` | Créer ou compléter | Fournir un point d’entrée compilable et une procédure de vérification | docs/TESTING.md disponible pour la revue |

## 10. Tests unitaires

Aucune logique à isoler. Vérifier que go test ./... distingue les packages sans tests et consigner ce constat.

## 11. Tests d’intégration

Dans un clone propre avec Go installé, compiler puis lancer le point d’entrée. Attendre une sortie normale sans accès aux API.

## 12. Autres tests et vérifications

Comparer les codes de sortie et la liste gofmt aux résultats attendus. Identifier les contrôles différés.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Point d’entrée et journal des commandes.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] La liste gofmt est vide, compilation et analyse réussissent. Le résultat des tests et les limites sont consignés.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Un autre poste peut reproduire les commandes depuis develop avec la version retenue.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `test/m1-012-verification-go` · Type principal `test` · Scope proposé `verification`

Départ `develop` · Intégration `develop` par pull request.

```text
test(verification): mettre en place l’infrastructure de vérification Go

Construire un exécutable minimal et documenter les contrôles disponibles.

Issue: M1-012
```

Chaque commit porte une seule ligne `Issue: M1-012`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `cmd/vortex/main.go`, `docs/TESTING.md`
- Point d’entrée et journal des commandes.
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
