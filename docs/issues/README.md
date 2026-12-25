# Gestion des issues VORTEX

Le [suivi M1](m1/README.md) regroupe les 18 spécifications initiales. Consulter la [milestone](../milestones/M1-project-foundation.md) pour les conditions de livraison.

1. Partir du [modèle](TEMPLATE.md), réserver un identifiant local permanent et décrire un résultat vérifiable. Déclarer le type principal, le nom de branche officiel, le départ et l’intégration dans develop, ainsi que les références. Renseigner les 18 sections, les critères locaux et distants et les preuves à recueillir.
2. Choisir les [labels](LABELS.md) et vérifier les dépendances. Reporter les liens relatifs dans la fiche et les arêtes dans les deux diagrammes. Vérifier l’absence de cycle.
3. Suivre le [cycle de vie](LIFECYCLE.md) et la [politique Git](../GIT_WORKFLOW.md). Les formulaires GitHub servent à décrire une tâche, une fonctionnalité ou un défaut. En revue, compléter les informations manquantes avant le démarrage.
4. Utiliser la [procédure de publication](PUBLICATION.md) après accord du propriétaire. Conserver la correspondance entre identifiants locaux et numéros GitHub.

En cas de changement de périmètre, réviser les critères et les dépendances avec les responsables concernés. Conserver la trace de la décision et les discussions dans GitHub.

Une tâche réalisée localement reste ouverte. Consigner les tests obligatoires, les documents et le journal. Après push, ouvrir une pull request vers develop, vérifier la CI et résoudre les discussions avant fusion. Confirmer les critères distants avant fermeture explicite. La [promotion de version](../github/PULL_REQUEST_WORKFLOW.md) relève du propriétaire.
