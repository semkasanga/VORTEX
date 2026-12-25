# Pull requests et intégrations

## Travail sur une issue

Après les contrôles locaux et le push, ouvrir une pull request depuis la branche officielle vers develop. Renseigner le [modèle](../../.github/pull_request_template.md) avec l’identifiant permanent, le numéro GitHub réel, la milestone, les dépendances, le périmètre, les fichiers, les résultats et les preuves.

Comparer les commits à l’issue et contrôler les différences, les tests, la documentation et le journal. Attendre les contrôles obligatoires, traiter les remarques et résoudre les discussions. En solo, documenter la revue du propriétaire. En équipe, obtenir les approbations applicables. Une CI en échec ou une preuve manquante bloque la fusion.

Après fusion, vérifier la présence des changements dans develop, le résultat des contrôles et les critères distants. Consigner la référence de fusion et fermer explicitement l’issue après validation complète. Un mot-clé de fermeture peut rester sans effet sur une branche autre que la branche par défaut. Conserver la configuration de la branche par défaut et effectuer la fermeture manuelle. M1-016 attend en outre la validation de la promotion globale.

## Promotion de version

Sur décision du propriétaire, ouvrir une demande distincte de develop vers main. Vérifier le bilan, les issues intégrées, les protections, la CI, les risques et les limites de la version. Refaire la revue si la source change. La fusion est manuelle et réservée au propriétaire. La publication de version exige une décision distincte. Consulter les [règles de protection](BRANCH_PROTECTION.md) et les [permissions](OWNER_PERMISSIONS.md).
