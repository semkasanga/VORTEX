# M1 — Fondations du projet

- Identifiant · M1
- Priorité · Critique
- Version cible envisagée · v0.1.0
- Dépendance · Aucune
- Nombre d’issues · 18
- Statut initial · Planifiée
- Échéance · Non définie

Établir les fondations de VORTEX en 18 issues. Livrer un socle Go reproductible, une architecture documentée, un suivi structuré, un GitFlow simplifié avec main et develop, des contrôles Git testés, une CI opérationnelle et des protections vérifiées. Le propriétaire contrôle les promotions et les publications. Les fonctionnalités métier restent hors périmètre.

## Objectifs et périmètre inclus

- Préserver les 22 dossiers initiaux et les 17 marqueurs. Relier le dépôt local au dépôt public en conservant son historique.
- Structurer les exigences, les décisions architecturales, les dépendances et la stratégie de tests.
- Initialiser Go et un point d’entrée minimal compilable. Documenter les commandes de vérification.
- Définir le GitFlow simplifié, installer les hooks, tester les contrôles, valider la CI et vérifier les protections de main et develop.
- Publier les 18 issues après autorisation et conserver la correspondance vérifiée entre identifiants locaux et numéros GitHub.

## Périmètre exclu

Simulation d’utilisateurs, requêtes concurrentes, génération de charge, métriques, visualisation, rapports et comparaison de versions. Aucune nouvelle milestone ni publication de version sans décision du propriétaire.

## Issues

| Identifiant | Titre | Branche | Priorité | Complexité | Dépendances | Statut |
|---|---|---|---|---|---|---|
| [M1-001](../issues/m1/M1-001-project-structure.md) | Créer et vérifier l’arborescence du projet | `chore/m1-001-structure-projet` | Critique | S | Aucune | À planifier |
| [M1-002](../issues/m1/M1-002-git-initialization.md) | Initialiser Git et connecter le dépôt distant GitHub | `chore/m1-002-initialisation-git` | Critique | M | M1-001 | À planifier |
| [M1-003](../issues/m1/M1-003-git-workflow.md) | Définir la politique de branches, commits et push | `docs/m1-003-politique-git` | Haute | S | M1-002 | À planifier |
| [M1-004](../issues/m1/M1-004-issue-management.md) | Standardiser la gestion des issues et leurs critères d’acceptation | `chore/m1-004-gestion-issues` | Haute | L | M1-003 | À planifier |
| [M1-005](../issues/m1/M1-005-project-concept.md) | Documenter le concept et la vision de VORTEX | `docs/m1-005-concept-projet` | Haute | S | Aucune | À planifier |
| [M1-006](../issues/m1/M1-006-requirements.md) | Définir les exigences fonctionnelles et non fonctionnelles | `docs/m1-006-exigences` | Critique | M | M1-005 | À planifier |
| [M1-007](../issues/m1/M1-007-architecture.md) | Définir et documenter l’architecture logicielle | `docs/m1-007-architecture` | Critique | L | M1-001, M1-006 | À planifier |
| [M1-008](../issues/m1/M1-008-dependencies.md) | Sélectionner et documenter les dépendances techniques | `docs/m1-008-dependances` | Haute | M | M1-007 | À planifier |
| [M1-009](../issues/m1/M1-009-go-initialization.md) | Initialiser le module Go et son environnement | `chore/m1-009-initialisation-go` | Critique | M | M1-002, M1-008 | À planifier |
| [M1-010](../issues/m1/M1-010-development-config.md) | Configurer les fichiers de développement et de versionnement | `chore/m1-010-configuration` | Haute | S | M1-003, M1-009 | À planifier |
| [M1-011](../issues/m1/M1-011-testing-strategy.md) | Définir la stratégie de tests et les seuils de qualité | `docs/m1-011-strategie-tests` | Haute | L | M1-006, M1-007 | À planifier |
| [M1-012](../issues/m1/M1-012-go-verification.md) | Mettre en place l’infrastructure de vérification Go | `test/m1-012-verification-go` | Critique | M | M1-009, M1-011 | À planifier |
| [M1-013](../issues/m1/M1-013-ci-pipeline.md) | Configurer le pipeline d’intégration continue GitHub Actions | `ci/m1-013-pipeline-ci` | Critique | L | M1-010, M1-012, M1-017 | À planifier |
| [M1-014](../issues/m1/M1-014-governance.md) | Définir les règles de contribution, de sécurité et de licence | `docs/m1-014-gouvernance` | Haute | M | M1-003, M1-005 | À planifier |
| [M1-015](../issues/m1/M1-015-project-documentation.md) | Initialiser le README, le journal de bord et la feuille de route | `docs/m1-015-documentation` | Moyenne | M | M1-005, M1-006, M1-007, M1-008, M1-011 | À planifier |
| [M1-016](../issues/m1/M1-016-milestone-validation.md) | Valider les fondations et clôturer la milestone M1 | `chore/m1-016-validation-milestone` | Critique | L | M1-001, M1-002, M1-003, M1-004, M1-005, M1-006, M1-007, M1-008, M1-009, M1-010, M1-011, M1-012, M1-013, M1-014, M1-015, M1-017, M1-018 | À planifier |
| [M1-017](../issues/m1/M1-017-git-controls.md) | Mettre en place les contrôles automatisés des branches, commits et push | `chore/m1-017-controles-git` | Critique | L | M1-003, M1-004 | À planifier |
| [M1-018](../issues/m1/M1-018-branch-protection.md) | Configurer et vérifier la protection des branches GitHub | `ci/m1-018-protection-branches` | Critique | L | M1-002, M1-003, M1-013, M1-017 | À planifier |

## Dépendances et ordre recommandé

Chaque flèche va du prérequis vers l’issue bloquée. M1-002 peut commencer dès que le relevé de M1-001 atteste les 22 dossiers et les 17 marqueurs. La clôture de M1-001 attend la preuve de versionnement et la livraison autorisée. Les autres dépendances exigent la validation complète.

```mermaid
flowchart TD
    M1-001 --> M1-002
    M1-002 --> M1-003
    M1-003 --> M1-004
    M1-005 --> M1-006
    M1-001 --> M1-007
    M1-006 --> M1-007
    M1-007 --> M1-008
    M1-002 --> M1-009
    M1-008 --> M1-009
    M1-003 --> M1-010
    M1-009 --> M1-010
    M1-006 --> M1-011
    M1-007 --> M1-011
    M1-009 --> M1-012
    M1-011 --> M1-012
    M1-010 --> M1-013
    M1-012 --> M1-013
    M1-017 --> M1-013
    M1-003 --> M1-014
    M1-005 --> M1-014
    M1-005 --> M1-015
    M1-006 --> M1-015
    M1-007 --> M1-015
    M1-008 --> M1-015
    M1-011 --> M1-015
    M1-001 --> M1-016
    M1-002 --> M1-016
    M1-003 --> M1-016
    M1-004 --> M1-016
    M1-005 --> M1-016
    M1-006 --> M1-016
    M1-007 --> M1-016
    M1-008 --> M1-016
    M1-009 --> M1-016
    M1-010 --> M1-016
    M1-011 --> M1-016
    M1-012 --> M1-016
    M1-013 --> M1-016
    M1-014 --> M1-016
    M1-015 --> M1-016
    M1-017 --> M1-016
    M1-018 --> M1-016
    M1-003 --> M1-017
    M1-004 --> M1-017
    M1-002 --> M1-018
    M1-003 --> M1-018
    M1-013 --> M1-018
    M1-017 --> M1-018
```

Ordre topologique en neuf vagues. Les tâches d’une même vague peuvent avancer en parallèle après validation de leurs prérequis et coordination des fichiers communs.

1. M1-001, M1-005
2. M1-002, M1-006
3. M1-003, M1-007
4. M1-004, M1-008, M1-011, M1-014
5. M1-009, M1-015, M1-017
6. M1-010, M1-012
7. M1-013
8. M1-018
9. M1-016

M1-007 conditionne l’architecture et les choix techniques. M1-017 bloque la CI avec M1-010 et M1-012. M1-018 attend la CI, les contrôles locaux, la politique et le dépôt connecté. Les 17 autres issues bloquent directement M1-016.

## Risques et réponses

- Historique distant existant. Examiner les références avant l’amorçage et conserver tous les commits.
- Dépendance initiale. Distinguer le constat technique de M1-001 et sa fermeture après livraison.
- Contournement des hooks ou privilèges excessifs. Vérifier les règles effectives, les permissions, les exceptions et les contrôles CI.
- Versions PowerShell et plateformes différentes. Rejouer les tests sur les environnements retenus et consigner les limites.
- Publication interrompue. Comparer les objets existants et les références avant reprise.
- Contrôles absents ou tests inapplicables. Consigner leur statut et bloquer toute livraison si un contrôle obligatoire manque.
- Licence et canal de sécurité. Obtenir la décision du propriétaire.

## Livrables et critères de réussite

Un dépôt public avec un socle Go initialisé, une architecture documentée, une gestion structurée des issues et un [GitFlow simplifié](../GIT_WORKFLOW.md). Les branches main et develop existent. Les conventions sont contrôlées par des [hooks installables](../../scripts/git/README.md) et des [tests reproductibles](../../tests/tooling/git/README.md). La CI opérationnelle et les [protections vérifiées](../github/BRANCH_PROTECTION.md) encadrent les intégrations. La [publication](../issues/PUBLICATION.md) reste sous contrôle du propriétaire.

Un nouveau développeur peut cloner le dépôt, comprendre la vision, configurer Go, reproduire les vérifications et choisir une issue prête.

## Critères de clôture

- [ ] Vérifier les 18 issues publiées, associées à M1, leurs dépendances et leurs références réelles.
- [ ] Valider l’arborescence, le dépôt connecté et les branches main et develop.
- [ ] Vérifier le module Go, les exigences, les décisions architecturales et les dépendances justifiées.
- [ ] Valider la stratégie de tests, la politique Git, les règles de contribution et la gestion des issues.
- [ ] Vérifier l’installation réelle des trois hooks, leurs tests et les contrôles des commits, branches et push.
- [ ] Confirmer une CI réussie et les protections effectives sur les deux branches.
- [ ] Vérifier le README, le journal et les preuves de livraison dans develop.
- [ ] Constater l’absence de fonctionnalité métier.
- [ ] Vérifier le bilan de M1-016, la décision du propriétaire et la promotion globale vers main.
- [ ] Clôturer les 18 issues après validation de tous leurs critères.

## Définition de terminé

Les 17 autres issues sont fermées avant M1-016. Le bilan de validation est intégré dans develop. Le propriétaire décide de la promotion, vérifie la version et réalise personnellement la fusion dans main. Après confirmation de la livraison et clôture de M1-016, vérifier les 18 fermetures avant la clôture administrative de M1. La version cible reste indicative.
