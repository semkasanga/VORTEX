<!-- vortex: {"id":"M1-008","title":"Sélectionner et documenter les dépendances techniques","milestone":"M1","type":"docs","priority":"high","size":"M","branch":"docs/m1-008-dependances","labels":["type:docs","priority:high","size:M","area:architecture"],"dependencies":["M1-007"]} -->
# M1-008 — Sélectionner et documenter les dépendances techniques

## 1. Informations générales

- Identifiant local permanent · M1-008
- Titre · Sélectionner et documenter les dépendances techniques
- Milestone · M1 — Fondations du projet
- Type · Documentation
- Priorité · Haute
- Complexité estimée · M
- Labels · `type:docs`, `priority:high`, `size:M`, `area:architecture`
- Branche officielle · `docs/m1-008-dependances`
- Dépendances · [M1-007](M1-007-architecture.md)
- Statut initial · À planifier

## 2. Contexte

Les choix de bibliothèques doivent découler des responsabilités architecturales.

## 3. Problème à résoudre

Introduire trop tôt des modules externes augmente les coûts de maintenance.

## 4. Objectif

Justifier les dépendances immédiates et futures dans docs/DEPENDENCIES.md.

## 5. Prérequis et dépendances

[M1-007](M1-007-architecture.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Comparer la bibliothèque standard aux alternatives nécessaires.
- Justifier les dépendances immédiates et futures dans docs/DEPENDENCIES.md.

## 7. Périmètre exclu

- Installer les bibliothèques envisagées ou imposer des choix futurs.

## 8. Tâches techniques

- [ ] Associer les besoins aux packages standard possibles, dont net/http, context, sync et testing.
- [ ] Comparer les solutions externes uniquement pour les besoins insuffisamment couverts.
- [ ] Documenter nom, rôle, version applicable, justification, licence, alternatives, risques et impact.
- [ ] Séparer les besoins immédiats des candidats différés et transmettre les décisions à M1-009.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `docs/DEPENDENCIES.md` | Créer | Justifier chaque choix et sa date d’introduction | docs/DEPENDENCIES.md disponible pour la revue |

## 10. Tests unitaires

Aucune bibliothèque intégrée. Vérifier qu’une fiche sans licence ou justification reste en attente de décision.

## 11. Tests d’intégration

Rapprocher chaque choix d’un module architectural et vérifier que le socle minimal peut être construit avec les seules dépendances immédiates.

## 12. Autres tests et vérifications

Vérifier les sources des versions et licences et documenter les incertitudes.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Inventaire comparatif et décisions d’adoption.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Chaque entrée couvre les huit champs et indique son échéance. Les choix externes sont justifiés.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Le catalogue fusionné correspond aux décisions retenues pour le socle et distingue les candidats futurs.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `docs/m1-008-dependances` · Type principal `docs` · Scope proposé `dependances`

Départ `develop` · Intégration `develop` par pull request.

```text
docs(dependances): sélectionner et documenter les dépendances techniques

Justifier les dépendances immédiates et futures dans docs/DEPENDENCIES.md.

Issue: M1-008
```

Chaque commit porte une seule ligne `Issue: M1-008`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `docs/DEPENDENCIES.md`
- Inventaire comparatif et décisions d’adoption.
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
