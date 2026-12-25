<!-- vortex: {"id":"M1-002","title":"Initialiser Git et connecter le dépôt distant GitHub","milestone":"M1","type":"chore","priority":"critical","size":"M","branch":"chore/m1-002-initialisation-git","labels":["type:chore","priority:critical","size:M","area:infrastructure"],"dependencies":["M1-001"]} -->
# M1-002 — Initialiser Git et connecter le dépôt distant GitHub

## 1. Informations générales

- Identifiant local permanent · M1-002
- Titre · Initialiser Git et connecter le dépôt distant GitHub
- Milestone · M1 — Fondations du projet
- Type · Maintenance
- Priorité · Critique
- Complexité estimée · M
- Labels · `type:chore`, `priority:critical`, `size:M`, `area:infrastructure`
- Branche officielle · `chore/m1-002-initialisation-git`
- Dépendances · [M1-001](M1-001-project-structure.md)
- Statut initial · À planifier

## 2. Contexte

Le propriétaire dispose déjà d’un dépôt public. Le projet local est encore indépendant.

## 3. Problème à résoudre

Un historique distant préexistant peut entrer en conflit avec une initialisation locale indépendante.

## 4. Objectif

Établir main et develop dans un dépôt relié au dépôt public confirmé par le propriétaire.

## 5. Prérequis et dépendances

[M1-001](M1-001-project-structure.md) · Le démarrage exige le relevé documenté des 22 dossiers vérifiés et des 17 `.gitkeep` présents. La clôture de M1-001 attend le versionnement, la vérification des fichiers suivis et la livraison autorisée. Obtenir l’accord explicite du propriétaire pour l’amorçage.

## 6. Périmètre inclus

- Vérifier Git, l’identité, l’accès et l’historique avant le premier envoi.
- Établir main et develop dans un dépôt relié au dépôt public confirmé par le propriétaire.

## 7. Périmètre exclu

- Forcer un push, supprimer des données ou deviner le propriétaire.

## 8. Tâches techniques

- [ ] Contrôler git --version, user.name et user.email. Rechercher les dossiers et fichiers .git imbriqués.
- [ ] Confirmer l’adresse réelle, l’authentification et les droits. Examiner les références avec git ls-remote avant toute écriture.
- [ ] Si le dépôt est vide, initialiser main avec git init -b main et ajouter origin. Sinon, examiner un clone séparé et intégrer les fichiers locaux sur l’historique existant après résolution concertée des conflits.
- [ ] Faire autoriser le premier envoi si nécessaire. Créer develop depuis main, vérifier les références et la conservation des 17 marqueurs. Préparer la publication des issues et l’activation progressive des contrôles.

## 9. Fichiers concernés

| Chemin | Action attendue | Responsabilité | Résultat attendu |
|---|---|---|---|
| `.git/` | Initialiser ou compléter | Consigner la connexion et la procédure d’amorçage | .git/ disponible pour la revue |
| `docs/journal/day-001.md` | Initialiser ou compléter | Consigner la connexion et la procédure d’amorçage | docs/journal/day-001.md disponible pour la revue |

## 10. Tests unitaires

Git est un outil externe. Contrôler manuellement les identités absentes et les chemins de dépôt incohérents avant toute initialisation.

## 11. Tests d’intégration

Sur un dépôt local temporaire, répéter le cas vide puis le cas avec un commit initial. Vérifier la conservation de ce commit et des fichiers locaux.

## 12. Autres tests et vérifications

Vérifier que les URL consignées sont dépourvues de secrets et que le dépôt principal est unique.

## 13. Documentation obligatoire

Documenter les travaux, les décisions, les contrôles exécutés, leurs résultats, les difficultés et les solutions. Actualiser les documents du tableau et le journal daté dans `docs/journal/`. Joindre au relevé de validation les éléments suivants.

Relevé de l’identité, des références et de l’historique.

## 14. Critères d’acceptation

### Avant commit et push

- [ ] Identité, origin et historique vérifiés. Les deux branches permanentes existent et develop part de main. Aucun dépôt imbriqué.
- [ ] Vérifier la branche exacte, les fichiers indexés, les conflits, les fichiers sensibles et les tests applicables. Consigner les résultats et contrôler le message de chaque commit.
- [ ] Avant push, vérifier toutes les références et les nouveaux commits. Exécuter les contrôles Git disponibles et documenter tout contrôle inapplicable.

### Après push

- [ ] Les deux branches sont disponibles, le commit initial éventuel reste accessible et les marqueurs sont suivis. Le journal précise la portée et la fin de l’exception.
- [ ] Ouvrir la pull request vers develop avec la référence réelle, le périmètre, les critères et les preuves locales.
- [ ] Attendre la CI applicable, la revue et la résolution des discussions. Fusionner dans develop après validation, puis vérifier l’intégration et fermer explicitement l’issue une fois tous les critères satisfaits.

## 15. Convention Git

Branche `chore/m1-002-initialisation-git` · Type principal `chore` · Scope proposé `git`

Départ `develop` après amorçage autorisé · Intégration `develop` par pull request.

```text
chore(git): initialiser Git et connecter le dépôt distant GitHub

Établir main et develop dans un dépôt relié au dépôt public confirmé par le propriétaire.

Issue: M1-002
```

Chaque commit porte une seule ligne `Issue: M1-002`. Ajouter obligatoirement `Refs: #NUMERO_GITHUB` dès que la correspondance réelle existe. Le type du commit peut varier selon le travail, dans le périmètre de cette issue. Seules les opérations initiales expressément autorisées peuvent précéder develop. Conserver tout historique existant, sans force ni remplacement destructif.

## 16. Livrables attendus

- `.git/`, `docs/journal/day-001.md`
- Relevé de l’identité, des références et de l’historique.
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
