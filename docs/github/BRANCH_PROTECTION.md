# Protections cibles de main et develop

M1-018 vérifiera les capacités réellement disponibles après connexion et accord du propriétaire. Les règles décrites ici sont des objectifs de configuration.

| Contrôle | develop | main | Mécanisme prévu |
|---|---|---|---|
| Intégration | Pull request d’une branche de travail | Pull request de develop exclusivement | Protection de branche ou Ruleset et contrôle CI de la source |
| Écriture directe | Interdite | Interdite | Pull request obligatoire et restriction des écritures |
| Force et suppression | Interdites | Interdites | Blocage des push forcés et des suppressions |
| Statuts | CI obligatoire | CI et validation globale obligatoires | Contrôles requis associés aux noms réels des travaux |
| Discussions | Résolution avant fusion | Résolution avant fusion | Règle de conversation et revue |
| Autorisation | Revue et critères satisfaits | Propriétaire seul, fusion manuelle | Droits, restrictions de fusion et décision humaine |

## Mécanismes et limites

- Les protections classiques ciblent les branches permanentes. Vérifier l’application aux administrateurs, les exceptions et la possibilité de restreindre les acteurs habilités à intégrer.
- Les Rulesets peuvent regrouper des restrictions. Examiner les règles héritées, leur mode actif ou d’évaluation, les acteurs exemptés et la combinaison avec les règles classiques.
- GitHub Actions doit vérifier la source, les commits de la pull request, le lien avec l’issue et les validations disponibles. Pour une promotion, contrôler develop et la version globale. Protéger les validateurs et workflows contre les modifications non relues. Utiliser des permissions minimales.
- Les contrôles organisationnels complètent les mécanismes techniques. Les hooks peuvent être désactivés et les identifiants privilégiés peuvent contourner des restrictions. Vérifier les [permissions](OWNER_PERMISSIONS.md) et désactiver les fusions automatiques.

## Revue de disponibilité et preuves

Confirmer le type de compte personnel ou d’organisation, l’offre, la visibilité du dépôt, les permissions administratives et les droits des applications. Vérifier en particulier la disponibilité des Rulesets, des restrictions par acteur, des contrôles requis, des règles d’approbation et du traitement des administrateurs. Consigner chaque limite et son impact.

En solo, demander une revue documentée par le propriétaire, les contrôles CI et la résolution des discussions. Éviter une approbation externe impossible. En équipe, définir les relecteurs et le nombre d’approbations réalisable. Reporter toute fusion si un contrôle obligatoire reste indisponible.

Après accord, relever les règles effectives et les identifiants des contrôles. Vérifier le refus d’une source non conforme et d’une demande en échec sur un scénario autorisé. Examiner les restrictions de force et de suppression sans opération destructive. Conserver les preuves dans M1-018 avant validation.
