<!-- vortex: {"id":"M1-011","title":"Définir la stratégie de tests et les seuils de qualité","milestone":"M1","type":"docs","priority":"high","size":"L","branch":"docs/m1-011-strategie-tests","labels":["type:docs","priority:high","size:L","area:testing"],"dependencies":["M1-006","M1-007"]} -->
# M1-011 — Définir la stratégie de tests et les seuils de qualité

## 1. Informations générales

- Identifiant local permanent · M1-011
- Titre · Définir la stratégie de tests et les seuils de qualité
- Milestone · M1 — Fondations du projet
- Type · Documentation
- Priorité · Haute
- Complexité estimée · L
- Labels · `type:docs`, `priority:high`, `size:L`, `area:testing`
- Branche officielle · `docs/m1-011-strategie-tests`
- Dépendances · [M1-006](M1-006-requirements.md), [M1-007](M1-007-architecture.md)
- Statut initial · À planifier

## 2. Contexte

Les exigences et les frontières des modules permettent de choisir les niveaux de test.

## 3. Problème à résoudre

Une couverture brute peut masquer les erreurs de concurrence ou les régressions de débit.

## 4. Objectif

Définir dans docs/TESTING.md les contrôles applicables et leurs conditions.

## 5. Prérequis et dépendances

[M1-006](M1-006-requirements.md), [M1-007](M1-007-architecture.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Planifier les tests et justifier les seuils de qualité.
- Définir dans docs/TESTING.md les contrôles applicables et leurs conditions.

## 7. Périmètre exclu

- Créer des tests métier ou imposer un taux de couverture arbitraire.

## 8. Tâches techniques

- [ ] Placer les tests unitaires *_test.go près des packages et réserver tests/ aux contrôles transversaux, intégrations, parcours et ressources.
- [ ] Décrire tests fonctionnels, de régression, d’intégration, de bout en bout et de sécurité avec leur environnement.
- [ ] Prévoir la concurrence, la détection des courses avec -race, le fuzz testing et les cas d’erreur.
- [ ] Définir les benchmarks, les tests de performance et de charge du moteur sur cible autorisée. Préciser la référence, les ressources, la répétabilité et la méthode de calibration de la couverture.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `docs/TESTING.md` | Créer | Définir les niveaux de test, leurs preuves et conditions d’exécution | docs/TESTING.md disponible pour la revue |

## 10. Tests unitaires

La stratégie est documentaire. Décrire un futur cas de latence vide, un cas nominal et une donnée invalide avec les résultats attendus à confirmer.

## 11. Tests d’intégration

Relier une exigence de concurrence au futur scénario client et moteur sur serveur local. Décrire les préconditions, l’arrêt et les observations attendues.

## 12. Autres tests et vérifications

Vérifier les variantes de plateforme et les conditions de déclenchement des contrôles coûteux.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Stratégie et matrice exigences-tests.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Chaque famille de tests a un objectif, un emplacement, une méthode et une preuve. Les seuils sont motivés ou à calibrer.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] La stratégie fusionnée couvre les exigences et correspond aux contrôles décrits pour la CI.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `docs/m1-011-strategie-tests` · Type principal `docs` · Scope proposé `tests`

Départ `develop` · Intégration `develop` par pull request.

```text
docs(tests): définir la stratégie de tests et les seuils de qualité

Définir dans docs/TESTING.md les contrôles applicables et leurs conditions.

Issue: M1-011
```

Chaque commit porte une seule ligne `Issue: M1-011`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `docs/TESTING.md`
- Stratégie et matrice exigences-tests.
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
