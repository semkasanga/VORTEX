# Cycle de vie des issues

Ces neuf états sont organisationnels. GitHub Issues utilise principalement les états ouvert et fermé. GitHub Projects pourra matérialiser les étapes intermédiaires. Une issue reste ouverte jusqu’à la validation complète. Les fiches M1 commencent à l’état À planifier.

| État | Signification | Entrée | Sortie | Autorisé | Interdit |
|---|---|---|---|---|---|
| À planifier | Besoin à préciser | Nouvelle demande ou périmètre à revoir | Critères, labels, estimation et dépendances validés | Clarifier et identifier les blocages | Démarrer la réalisation |
| Prête | Travail immédiatement disponible | Prérequis bloquants satisfaits et fiche complète | Responsable désigné et branche préparée | Planifier et attribuer | Commencer si un blocage réapparaît |
| En cours | Réalisation du périmètre | Issue prête et attribuée | Livrables disponibles pour contrôle | Modifier les fichiers prévus et documenter | Étendre le périmètre sans accord |
| En cours de test | Vérification locale | Livrables contrôlables | Tests applicables réussis et preuves disponibles | Tester, diagnostiquer et consigner | Valider un échec ou masquer un contrôle absent |
| En revue | Examen des changements | Contrôles locaux réussis | Diff accepté, corrections vérifiées et preuves locales disponibles | Relire et demander des corrections | Ignorer une remarque bloquante |
| Réalisée localement | Livrables et contrôles locaux disponibles | Tests obligatoires et documentation vérifiés | Revue locale terminée et commits conformes | Préparer les preuves et la pull request | Déclarer l’intégration acquise ou fermer l’issue |
| Prête à être poussée | Livraison locale approuvée | Réalisation locale confirmée, revue terminée et critères locaux satisfaits | Push réussi et pull request ouverte | Vérifier les commits et pousser | Pousser un secret ou une modification non validée |
| En validation distante | Contrôle de la livraison | Branche publiée | Contrôles distants réussis, revue approuvée, fusion dans develop et preuves confirmées | Examiner la CI, résoudre les discussions et fusionner après accord | Fusionner ou fermer sur échec |
| Terminée | Résultat accepté et livré | Tous les critères et la définition de terminé sont satisfaits | Défaut confirmé ou preuve invalidée | Fermer explicitement après vérification de develop et archiver les preuves | Effacer les résultats ou modifier silencieusement le périmètre |

## Blocage et reprise

Avant le démarrage, contrôler chaque prérequis dans le [suivi](m1/README.md). Un blocage fait revenir à À planifier. En cas d’échec local ou distant, conserver le diagnostic, revenir à En cours et reprendre les tests et la revue. Toute défaillance de test ou de CI interdit la fermeture.

Après livraison, rouvrir l’issue si le défaut contredit ses critères. Conserver les preuves initiales, ajouter les conditions de reproduction, identifier les dépendants touchés et réévaluer le statut. Reprendre le cycle avec un contrôle de régression. Pour un besoin distinct, créer une issue liée. Réexaminer la clôture de la milestone si le bilan est invalidé.

## Passage en intégration

Déclarer le type principal, la branche exacte et la référence locale. Partir de develop et viser develop. Vérifier les critères locaux, les tests obligatoires et la documentation avant push. La pull request doit présenter les preuves et les critères distants. La fermeture suit la fusion vérifiée dans develop. La promotion globale relève du propriétaire.

Seule M1-002 peut commencer sur le constat technique documenté de M1-001 avant sa clôture. Suivre la [procédure d’amorçage](../GIT_WORKFLOW.md). Un livrable préparé ou partiel reste ouvert.
