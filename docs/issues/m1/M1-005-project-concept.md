<!-- vortex: {"id":"M1-005","title":"Documenter le concept et la vision de VORTEX","milestone":"M1","type":"docs","priority":"high","size":"S","branch":"docs/m1-005-concept-projet","labels":["type:docs","priority:high","size:S","area:documentation"],"dependencies":[]} -->
# M1-005 — Documenter le concept et la vision de VORTEX

## 1. Informations générales

- Identifiant local permanent · M1-005
- Titre · Documenter le concept et la vision de VORTEX
- Milestone · M1 — Fondations du projet
- Type · Documentation
- Priorité · Haute
- Complexité estimée · S
- Labels · `type:docs`, `priority:high`, `size:S`, `area:documentation`
- Branche officielle · `docs/m1-005-concept-projet`
- Dépendances · Aucune
- Statut initial · À planifier

## 2. Contexte

Les équipes API doivent comprendre quand les performances se dégradent et comparer des versions.

## 3. Problème à résoudre

Une promesse de produit imprécise rendrait les exigences ambiguës.

## 4. Objectif

Décrire la vision et les limites dans docs/CONCEPT.md.

## 5. Prérequis et dépendances

Aucune. Travail indépendant sous réserve de la disponibilité de develop.

## 6. Périmètre inclus

- Expliquer les besoins, les utilisateurs et la valeur attendue.
- Décrire la vision et les limites dans docs/CONCEPT.md.

## 7. Périmètre exclu

- Annoncer des fonctions disponibles ou définir des seuils définitifs.

## 8. Tâches techniques

- [ ] Décrire la problématique, la solution proposée et les publics cibles.
- [ ] Illustrer la montée en charge et la comparaison de versions par deux cas d’utilisation.
- [ ] Relier les fonctions envisagées à leur valeur et expliciter les limites du produit.
- [ ] Préciser les cibles autorisées, les conditions d’arrêt et la vision à long terme.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `docs/CONCEPT.md` | Créer | Présenter la vision et les usages responsables | docs/CONCEPT.md disponible pour la revue |

## 10. Tests unitaires

Le document ne contient pas de logique. Relire chaque scénario et vérifier la présence d’un public, d’un besoin et d’un résultat attendu.

## 11. Tests d’intégration

Aucun composant à intégrer. Faire relire les scénarios par un futur utilisateur et vérifier leur cohérence avec la présentation du produit.

## 12. Autres tests et vérifications

Contrôler la distinction entre fonctions envisagées et capacités disponibles.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Vision et retour de relecture.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Deux cas d’utilisation relient public, problème, solution, bénéfice et limites. Les restrictions d’usage sont explicites.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Le document fusionné est lisible depuis le dépôt et la revue confirme le périmètre.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `docs/m1-005-concept-projet` · Type principal `docs` · Scope proposé `concept`

Départ `develop` · Intégration `develop` par pull request.

```text
docs(concept): documenter le concept et la vision de VORTEX

Décrire la vision et les limites dans docs/CONCEPT.md.

Issue: M1-005
```

Chaque commit porte une seule ligne `Issue: M1-005`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `docs/CONCEPT.md`
- Vision et retour de relecture.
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
