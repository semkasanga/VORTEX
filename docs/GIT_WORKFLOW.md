# GitFlow simplifié de VORTEX

## Branches permanentes

- `main` contient exclusivement les versions stables officiellement validées. Toute intégration normale provient de `develop`. Seul le propriétaire autorise et effectue chaque fusion. Aucune fusion automatique, y compris par Codex.
- `develop` part de `main` à l’amorçage. Elle conserve un état intégré et vérifié. Elle sert de base aux travaux et reçoit les pull requests validées.
- Sur les deux branches, interdire le développement direct, les commits et push directs en fonctionnement normal, les push forcés et les suppressions. La seule exception initiale est décrite ci-dessous.

## Branches de travail

Une branche temporaire par issue, créée depuis develop actualisée. Plusieurs commits peuvent traiter cette même issue. Le nom exact figure dans la fiche et le [suivi M1](issues/m1/README.md). Utiliser `type/mX-YYY-description-courte` en ASCII minuscule, sans espace ni accent, avec des mots séparés par des tirets. Exemple `docs/m1-007-architecture`.

| Préfixe | Type principal |
|---|---|
| feat/ | Fonctionnalité |
| fix/ | Correction |
| docs/ | Documentation |
| test/ | Tests |
| chore/ | Maintenance |
| refactor/ | Restructuration |
| ci/ | Intégration continue |
| perf/ | Performance |
| security/ | Sécurité |

Refuser les noms inconnus, les écarts à la fiche et les branches sans issue. Les préfixes release/ et hotfix/ restent hors M1.

## Commits

Utiliser Conventional Commits. Types admis `feat`, `fix`, `docs`, `test`, `chore`, `refactor`, `ci`, `perf`, `build`, `style`, `revert`. Le type de commit décrit la modification. Une branche de fonctionnalité peut contenir des commits test et docs pour la même issue. Le scope obligatoire utilise des lettres ASCII minuscules, des chiffres et des tirets entre mots. Décrire précisément le changement en français.

```text
type(scope): description courte en français

Description détaillée des modifications, si nécessaire.

Issue: M1-XXX
Refs: #NUMERO_GITHUB
```

Une seule ligne Issue, identique à la branche. Ajouter Refs uniquement dès qu’un numéro réel est connu, puis la rendre obligatoire. Les commentaires Git ne comptent pas. Exclure les mots-clés de fermeture, les références contradictoires et les détails hors périmètre.

```text
docs(architecture): documenter les composants internes

Décrire les responsabilités des packages et les relations
entre les composants du moteur.

Issue: M1-007
```

- Fusion de travail et messages automatiques. Revoir le message avant validation. Préférer une intégration par pull request avec un message conforme et une trace de l’issue. La promotion globale conserve les références des commits intégrés.
- Revert. Utiliser le type revert, expliquer la correction et conserver la référence de l’issue de travail.
- Amendement. Revérifier le message complet et le contenu indexé. Éviter toute réécriture publique.
- Rebase. Réserver aux commits locaux non publiés. Vérifier chaque message et exécuter de nouveau les tests. En cas de divergence publiée, coordonner une intégration sans force.

## Flux obligatoire

1. Choisir une issue dont les dépendances bloquantes sont satisfaites.
2. Vérifier l’état du dépôt et les modifications locales.
3. Actualiser develop depuis la référence approuvée.
4. Créer la branche de travail déclarée dans la fiche.
5. Réaliser exclusivement le périmètre prévu.
6. Exécuter les tests applicables.
7. Actualiser la documentation.
8. Actualiser le journal de bord.
9. Vérifier les critères locaux et relire les fichiers indexés.
10. Créer les commits atomiques conformes.
11. Pousser la branche après validation locale.
12. Ouvrir une pull request vers develop.
13. Attendre les vérifications distantes.
14. Relire les modifications et résoudre les discussions.
15. Fusionner dans develop après validation.
16. Vérifier l’intégration et fermer explicitement l’issue selon son cycle de vie.
17. Supprimer éventuellement la branche locale après vérification. Les suppressions distantes restent interdites par le hook M1.
18. Sur décision du propriétaire, préparer une pull request de develop vers main.
19. Vérifier la version dans son ensemble.
20. Laisser exclusivement le propriétaire autoriser et effectuer la fusion dans main.

```mermaid
flowchart TD
    A[Issue prête] --> B[État local et develop à jour]
    B --> C[Branche officielle et réalisation]
    C --> D[Tests, documentation et journal]
    D --> E[Critères locaux et commits]
    E --> F[Push de travail]
    F --> G[Pull request vers develop]
    G --> H[CI et revue]
    H --> I[Fusion dans develop]
    I --> J[Fermeture vérifiée et nettoyage local facultatif]
    J --> K{Décision du propriétaire}
    K -->|Promotion| L[Pull request develop vers main]
    L --> M[Validation globale]
    M --> N[Fusion par le propriétaire seul]
```

Viser un push par journée de développement lorsqu’un ensemble validé est disponible. Un échec ou une vérification obligatoire manquante suspend la livraison. Suivre les [contrôles Git](../scripts/git/README.md) et la [procédure de revue](github/PULL_REQUEST_WORKFLOW.md).

## Amorçage limité et autorisé

1. Documenter les 22 dossiers vérifiés et les 17 marqueurs présents. Ce constat technique débloque M1-002. M1-001 reste ouverte jusqu’au suivi effectif, à la vérification des fichiers versionnés et à la livraison autorisée.
2. Obtenir l’accord explicite du propriétaire pour chaque opération initiale hors flux normal. Consigner la portée, les preuves et la fin de l’exception dans le journal.
3. Vérifier l’identité, l’adresse, les permissions et l’historique. Préserver les commits existants en partant de cet historique. Pour un dépôt vide, créer l’historique initial nécessaire. Interdire toute force et tout remplacement destructif.
4. Établir main, créer develop depuis main, vérifier les références et le clone. Documenter le premier envoi et la conservation des marqueurs. Utiliser les identifiants locaux avant publication.
5. Préparer la publication, installer les contrôles progressivement, valider la première CI et les protections. Le premier push du workflow sert à la validation distante. Aucune dispense permanente dans les hooks.

Les [permissions du propriétaire](github/OWNER_PERMISSIONS.md) régissent toute promotion, publication et exception.
