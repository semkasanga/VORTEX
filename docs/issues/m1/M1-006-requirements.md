<!-- vortex: {"id":"M1-006","title":"Définir les exigences fonctionnelles et non fonctionnelles","milestone":"M1","type":"docs","priority":"critical","size":"M","branch":"docs/m1-006-exigences","labels":["type:docs","priority:critical","size:M","area:documentation"],"dependencies":["M1-005"]} -->
# M1-006 — Définir les exigences fonctionnelles et non fonctionnelles

## 1. Informations générales

- Identifiant local permanent · M1-006
- Titre · Définir les exigences fonctionnelles et non fonctionnelles
- Milestone · M1 — Fondations du projet
- Type · Documentation
- Priorité · Critique
- Complexité estimée · M
- Labels · `type:docs`, `priority:critical`, `size:M`, `area:documentation`
- Branche officielle · `docs/m1-006-exigences`
- Dépendances · [M1-005](M1-005-project-concept.md)
- Statut initial · À planifier

## 2. Contexte

La vision doit guider les décisions de conception et les futurs tests.

## 3. Problème à résoudre

Des exigences sans identifiant ou méthode de mesure empêchent la traçabilité.

## 4. Objectif

Établir un catalogue vérifiable dans docs/REQUIREMENTS.md.

## 5. Prérequis et dépendances

[M1-005](M1-005-project-concept.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Distinguer capacités attendues et contraintes de qualité.
- Établir un catalogue vérifiable dans docs/REQUIREMENTS.md.

## 7. Périmètre exclu

- Fixer des seuils sans justification ou développer les fonctions.

## 8. Tâches techniques

- [ ] Extraire les besoins de configuration, concurrence, charge, mesure, visualisation, analyse et comparaison.
- [ ] Attribuer un identifiant RF-001 ou RNF-001 et ses successeurs à chaque exigence atomique.
- [ ] Couvrir performance, fiabilité, sécurité, maintenabilité, portabilité et ressources.
- [ ] Associer à chaque exigence une source, une mesure, un scénario et un résultat observable. Justifier les seuils ou préciser leur méthode de calibration.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `docs/REQUIREMENTS.md` | Créer | Tracer les exigences jusqu’aux vérifications | docs/REQUIREMENTS.md disponible pour la revue |

## 10. Tests unitaires

Aucun comportement exécutable. Vérifier sur deux exigences que les identifiants sont uniques et que les résultats permettent une décision reproductible.

## 11. Tests d’intégration

Comparer la couverture des cas du concept au catalogue. Signaler les cas sans exigence et les exigences sans source.

## 12. Autres tests et vérifications

Relire les unités, les hypothèses de charge et les limites de chaque mesure.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Catalogue et matrice de traçabilité.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Chaque ligne possède un identifiant unique, une source et un contrôle. Les six axes non fonctionnels sont couverts.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Les références au concept sont accessibles et la revue confirme les méthodes de mesure.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `docs/m1-006-exigences` · Type principal `docs` · Scope proposé `exigences`

Départ `develop` · Intégration `develop` par pull request.

```text
docs(exigences): définir les exigences fonctionnelles et non fonctionnelles

Établir un catalogue vérifiable dans docs/REQUIREMENTS.md.

Issue: M1-006
```

Chaque commit porte une seule ligne `Issue: M1-006`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `docs/REQUIREMENTS.md`
- Catalogue et matrice de traçabilité.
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
