<!-- vortex: {"id":"M1-003","title":"Définir la politique de branches, commits et push","milestone":"M1","type":"docs","priority":"high","size":"S","branch":"docs/m1-003-politique-git","labels":["type:docs","priority:high","size:S","area:governance"],"dependencies":["M1-002"]} -->
# M1-003 — Définir la politique de branches, commits et push

## 1. Informations générales

- Identifiant local permanent · M1-003
- Titre · Définir la politique de branches, commits et push
- Milestone · M1 — Fondations du projet
- Type · Documentation
- Priorité · Haute
- Complexité estimée · S
- Labels · `type:docs`, `priority:high`, `size:S`, `area:governance`
- Branche officielle · `docs/m1-003-politique-git`
- Dépendances · [M1-002](M1-002-git-initialization.md)
- Statut initial · À planifier

## 2. Contexte

Les contributeurs ont besoin de règles communes avant le premier cycle de revue.

## 3. Problème à résoudre

Une fusion sans contrôle distant pourrait fermer une tâche incomplète.

## 4. Objectif

Valider la proposition de politique Git dans docs/GIT_WORKFLOW.md.

## 5. Prérequis et dépendances

[M1-002](M1-002-git-initialization.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Définir GitFlow simplifié, les branches permanentes, les conventions de commit et les règles de push.
- Valider la proposition de politique Git dans docs/GIT_WORKFLOW.md.

## 7. Périmètre exclu

- Imposer des protections distantes ou pousser un travail non validé.

## 8. Tâches techniques

- [ ] Relire les neuf préfixes, les 18 noms exacts et les correspondances avec les types principaux.
- [ ] Valider le format des messages avant et après attribution du numéro GitHub.
- [ ] Vérifier les contrôles locaux, la pull request vers develop et la promotion de develop vers main réservée au propriétaire.
- [ ] Documenter le push quotidien conditionnel, les exceptions d’amorçage et la fermeture après validation.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `docs/GIT_WORKFLOW.md` | Réviser | Établir les règles de livraison et de fusion | docs/GIT_WORKFLOW.md disponible pour la revue |

## 10. Tests unitaires

La politique est textuelle. Relire un message conforme, un message sans identifiant et un message avec référence fictive. Rejeter les deux derniers hors exception documentée.

## 11. Tests d’intégration

Sur une branche de travail, comparer le message et la pull request à la politique. Vérifier que la revue et les contrôles requis précèdent la fusion.

## 12. Autres tests et vérifications

Simuler une journée sans changement validé et un échec de CI. Reporter la livraison dans les deux cas.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Politique relue et exemple de revue.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Les neuf préfixes, les onze types de commit, les deux cas de référence, les règles de push et les exceptions sont explicites.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] La pull request de validation respecte le format et les contrôles applicables sont consignés.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `docs/m1-003-politique-git` · Type principal `docs` · Scope proposé `workflow`

Départ `develop` · Intégration `develop` par pull request.

```text
docs(workflow): définir la politique de branches, commits et push

Valider la proposition de politique Git dans docs/GIT_WORKFLOW.md.

Issue: M1-003
```

Chaque commit porte une seule ligne `Issue: M1-003`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `docs/GIT_WORKFLOW.md`
- Politique relue et exemple de revue.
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
