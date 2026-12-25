<!-- vortex: {"id":"M1-010","title":"Configurer les fichiers de développement et de versionnement","milestone":"M1","type":"chore","priority":"high","size":"S","branch":"chore/m1-010-configuration","labels":["type:chore","priority:high","size:S","area:config"],"dependencies":["M1-003","M1-009"]} -->
# M1-010 — Configurer les fichiers de développement et de versionnement

## 1. Informations générales

- Identifiant local permanent · M1-010
- Titre · Configurer les fichiers de développement et de versionnement
- Milestone · M1 — Fondations du projet
- Type · Maintenance
- Priorité · Haute
- Complexité estimée · S
- Labels · `type:chore`, `priority:high`, `size:S`, `area:config`
- Branche officielle · `chore/m1-010-configuration`
- Dépendances · [M1-003](M1-003-git-workflow.md), [M1-009](M1-009-go-initialization.md)
- Statut initial · À planifier

## 2. Contexte

Les éditeurs et compilateurs produisent des artefacts propres à chaque poste.

## 3. Problème à résoudre

Un fichier de couverture ou un secret local pourrait être ajouté par inadvertance.

## 4. Objectif

Définir les exclusions Git et les conventions de texte.

## 5. Prérequis et dépendances

[M1-003](M1-003-git-workflow.md), [M1-009](M1-009-go-initialization.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Régler les exclusions, l’encodage, l’indentation et les fins de ligne.
- Définir les exclusions Git et les conventions de texte.

## 7. Périmètre exclu

- Masquer les sources ou supprimer les fichiers locaux.

## 8. Tâches techniques

- [ ] Définir les motifs pour les exécutables, fichiers de couverture, secrets et fichiers temporaires.
- [ ] Configurer UTF-8, les fins de ligne, la dernière ligne et les règles d’indentation adaptées à Go.
- [ ] Utiliser git check-ignore -v --no-index avec bin/vortex.exe, coverage.out, .env et un fichier temporaire fictif.
- [ ] Vérifier que go.mod, les sources Go, les .gitkeep et les modèles restent visibles. Inspecter les fichiers déjà suivis.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `.gitignore` | Créer | Séparer les artefacts locaux des fichiers suivis et harmoniser le texte | .gitignore disponible pour la revue |
| `.editorconfig` | Créer | Séparer les artefacts locaux des fichiers suivis et harmoniser le texte | .editorconfig disponible pour la revue |

## 10. Tests unitaires

Les règles sont déclaratives. Tester les motifs un par un avec des noms fictifs et vérifier les exclusions positives et négatives.

## 11. Tests d’intégration

Dans un clone, utiliser un éditeur compatible puis vérifier le diff et git status après génération d’un exécutable de test.

## 12. Autres tests et vérifications

Vérifier que les exclusions ne dissimulent aucun fichier de configuration partagé.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Matrice des chemins ignorés et visibles.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Les quatre familles d’artefacts sont ignorées et les quatre familles de fichiers utiles restent visibles.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Les règles fusionnées produisent les mêmes résultats dans un clone propre.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `chore/m1-010-configuration` · Type principal `chore` · Scope proposé `config`

Départ `develop` · Intégration `develop` par pull request.

```text
chore(config): configurer les fichiers de développement et de versionnement

Définir les exclusions Git et les conventions de texte.

Issue: M1-010
```

Chaque commit porte une seule ligne `Issue: M1-010`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `.gitignore`, `.editorconfig`
- Matrice des chemins ignorés et visibles.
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
