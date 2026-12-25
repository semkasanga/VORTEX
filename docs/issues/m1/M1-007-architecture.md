<!-- vortex: {"id":"M1-007","title":"Définir et documenter l’architecture logicielle","milestone":"M1","type":"docs","priority":"critical","size":"L","branch":"docs/m1-007-architecture","labels":["type:docs","priority:critical","size:L","area:architecture"],"dependencies":["M1-001","M1-006"]} -->
# M1-007 — Définir et documenter l’architecture logicielle

## 1. Informations générales

- Identifiant local permanent · M1-007
- Titre · Définir et documenter l’architecture logicielle
- Milestone · M1 — Fondations du projet
- Type · Documentation
- Priorité · Critique
- Complexité estimée · L
- Labels · `type:docs`, `priority:critical`, `size:L`, `area:architecture`
- Branche officielle · `docs/m1-007-architecture`
- Dépendances · [M1-001](M1-001-project-structure.md), [M1-006](M1-006-requirements.md)
- Statut initial · À planifier

## 2. Contexte

Le monolithe modulaire doit séparer l’exécution, la mesure et la restitution.

## 3. Problème à résoudre

Des dépendances circulaires ou des responsabilités partagées compliqueraient les tests et la concurrence.

## 4. Objectif

Décrire les frontières et les flux dans docs/ARCHITECTURE.md et les ADR.

## 5. Prérequis et dépendances

[M1-001](M1-001-project-structure.md), [M1-006](M1-006-requirements.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Concevoir les interfaces, les dépendances et les choix techniques.
- Décrire les frontières et les flux dans docs/ARCHITECTURE.md et les ADR.

## 7. Périmètre exclu

- Implémenter les packages ou démarrer des requêtes.

## 8. Tâches techniques

- [ ] Attribuer à chaque package une responsabilité et relier ses interfaces aux exigences.
- [ ] Tracer en Mermaid les imports autorisés et le trajet des données de la configuration au rapport.
- [ ] Décrire la concurrence, l’annulation, la collecte des métriques et la propagation des erreurs.
- [ ] Évaluer les limites et les extensions possibles. Consigner les alternatives et conséquences dans des ADR.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `docs/ARCHITECTURE.md` | Rédiger | Expliquer les frontières et justifier les arbitrages | docs/ARCHITECTURE.md disponible pour la revue |
| `docs/decisions/` | Rédiger | Expliquer les frontières et justifier les arbitrages | docs/decisions/ disponible pour la revue |

## 10. Tests unitaires

Les interfaces sont conceptuelles. Vérifier sur chaque module les entrées, sorties et erreurs prévues.

## 11. Tests d’intégration

Parcourir les diagrammes pour une requête normale, une annulation et une erreur de collecte. Vérifier la cohérence des échanges entre modules.

## 12. Autres tests et vérifications

Rechercher les cycles d’import et les responsabilités dupliquées par revue documentaire.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Diagrammes et décisions argumentées.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Les huit modules internes et le point d’entrée sont décrits. Les diagrammes de flux et d’import concordent avec les ADR.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Les diagrammes sont rendus et les ADR sont accessibles depuis la description fusionnée.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `docs/m1-007-architecture` · Type principal `docs` · Scope proposé `architecture`

Départ `develop` · Intégration `develop` par pull request.

```text
docs(architecture): définir et documenter l’architecture logicielle

Décrire les frontières et les flux dans docs/ARCHITECTURE.md et les ADR.

Issue: M1-007
```

Chaque commit porte une seule ligne `Issue: M1-007`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `docs/ARCHITECTURE.md`, `docs/decisions/`
- Diagrammes et décisions argumentées.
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
