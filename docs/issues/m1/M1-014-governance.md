<!-- vortex: {"id":"M1-014","title":"Définir les règles de contribution, de sécurité et de licence","milestone":"M1","type":"docs","priority":"high","size":"M","branch":"docs/m1-014-gouvernance","labels":["type:docs","priority:high","size:M","area:governance"],"dependencies":["M1-003","M1-005"]} -->
# M1-014 — Définir les règles de contribution, de sécurité et de licence

## 1. Informations générales

- Identifiant local permanent · M1-014
- Titre · Définir les règles de contribution, de sécurité et de licence
- Milestone · M1 — Fondations du projet
- Type · Documentation
- Priorité · Haute
- Complexité estimée · M
- Labels · `type:docs`, `priority:high`, `size:M`, `area:governance`
- Branche officielle · `docs/m1-014-gouvernance`
- Dépendances · [M1-003](M1-003-git-workflow.md), [M1-005](M1-005-project-concept.md)
- Statut initial · À planifier

## 2. Contexte

Le dépôt public doit expliquer les droits et les responsabilités des contributeurs.

## 3. Problème à résoudre

Une licence implicite ou une divulgation publique de vulnérabilité exposerait le projet à des conflits.

## 4. Objectif

Faire approuver les règles de contribution, le signalement confidentiel et la licence.

## 5. Prérequis et dépendances

[M1-003](M1-003-git-workflow.md), [M1-005](M1-005-project-concept.md) · Valider les prérequis avant de commencer.

## 6. Périmètre inclus

- Documenter les contributions, les usages autorisés et la décision du propriétaire.
- Faire approuver les règles de contribution, le signalement confidentiel et la licence.

## 7. Périmètre exclu

- Choisir seul une licence ou inventer un canal de contact.

## 8. Tâches techniques

- [ ] Expliquer la préparation d’une contribution, les tests, les branches et les revues. Préciser les autorisations du propriétaire pour les exceptions, les protections, la publication et la promotion vers main.
- [ ] Définir un canal confidentiel validé et les informations utiles au signalement sans secrets.
- [ ] Limiter les tests de charge aux systèmes locaux, environnements d’essai ou systèmes explicitement autorisés.
- [ ] Présenter les options de licence au propriétaire et reproduire le texte retenu après son accord explicite.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `CONTRIBUTING.md` | Créer après validation | Préciser les obligations, la confidentialité et les droits accordés | CONTRIBUTING.md disponible pour la revue |
| `SECURITY.md` | Créer après validation | Préciser les obligations, la confidentialité et les droits accordés | SECURITY.md disponible pour la revue |
| `LICENSE` | Créer après validation | Préciser les obligations, la confidentialité et les droits accordés | LICENSE disponible pour la revue |

## 10. Tests unitaires

Aucune logique exécutable. Vérifier qu’un scénario sans autorisation est refusé par les règles écrites.

## 11. Tests d’intégration

Faire suivre le parcours de contribution à un relecteur et vérifier que le canal privé approuvé est utilisable sans divulguer de défaut.

## 12. Autres tests et vérifications

Comparer le texte de licence à la version approuvée et vérifier les références Git.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Règles et accord du propriétaire.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Les trois documents sont cohérents, le canal est confirmé et la décision de licence est consignée. Les responsabilités du propriétaire et les restrictions applicables à Codex sont explicites.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Les fichiers sont lisibles depuis develop et la licence affichée correspond au choix validé.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `docs/m1-014-gouvernance` · Type principal `docs` · Scope proposé `gouvernance`

Départ `develop` · Intégration `develop` par pull request.

```text
docs(gouvernance): définir les règles de contribution, de sécurité et de licence

Faire approuver les règles de contribution, le signalement confidentiel et la licence.

Issue: M1-014
```

Chaque commit porte une seule ligne `Issue: M1-014`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue.

## 16. Livrables attendus

- `CONTRIBUTING.md`, `SECURITY.md`, `LICENSE`
- Règles et accord du propriétaire.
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
