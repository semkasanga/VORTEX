# Catalogue des labels

Chaque issue reçoit exactement un type principal, une priorité, une taille et au moins un composant. Réévaluer la taille si le périmètre change. La priorité exprime l’urgence et la taille exprime la complexité.

## Nature du travail

| Nom | Couleur | Signification | Utilisation |
|---|---|---|---|
| `type:feature` | #1D76DB | Nouvelle fonctionnalité | Ajouter un comportement |
| `type:bug` | #D73A4A | Correction de défaut | Corriger une anomalie reproductible |
| `type:chore` | #666666 | Maintenance | Entretenir les outils ou la structure |
| `type:docs` | #0075CA | Documentation | Rédiger ou réviser un document |
| `type:test` | #5319E7 | Tests | Concevoir ou automatiser des vérifications |
| `type:ci` | #006B75 | Intégration continue | Modifier un contrôle automatisé |
| `type:refactor` | #C5DEF5 | Restructuration | Réorganiser sans changer le comportement |
| `type:security` | #B60205 | Sécurité | Réduire un risque de sécurité |
| `type:performance` | #E4E669 | Performance | Optimiser une mesure de performance |

## Urgence

| Nom | Couleur | Signification | Utilisation |
|---|---|---|---|
| `priority:critical` | #B60205 | Critique | Débloquer une livraison ou un prérequis majeur |
| `priority:high` | #D93F0B | Haute | Lever un obstacle important |
| `priority:medium` | #FBCA04 | Moyenne | Planifier un travail courant |
| `priority:low` | #0E8A16 | Basse | Traiter une amélioration facultative |

## Composant concerné

| Nom | Couleur | Signification | Utilisation |
|---|---|---|---|
| `area:architecture` | #5319E7 | Architecture | Définir les frontières des modules |
| `area:engine` | #1D76DB | Moteur | Piloter la charge |
| `area:client` | #0052CC | Client HTTP | Gérer les échanges HTTP |
| `area:config` | #006B75 | Configuration | Configurer les paramètres |
| `area:scenario` | #0E8A16 | Scénarios | Décrire les parcours |
| `area:metrics` | #2C7A7B | Métriques | Collecter des mesures |
| `area:statistics` | #8250DF | Statistiques | Calculer les agrégats |
| `area:analyzer` | #9333EA | Analyse | Interpréter les résultats |
| `area:report` | #0969DA | Rapports | Restituer les mesures |
| `area:documentation` | #0075CA | Documentation | Mettre à jour les guides |
| `area:infrastructure` | #6B7280 | Infrastructure | Préparer les outils ou la CI |
| `area:testing` | #0366D6 | Tests | Organiser les vérifications |
| `area:governance` | #6741A5 | Gouvernance | Définir les règles du projet |

## Complexité estimée

| Nom | Couleur | Signification | Utilisation |
|---|---|---|---|
| `size:XS` | #C2E0C6 | Très faible | Modifier un élément isolé |
| `size:S` | #BFDADC | Faible | Traiter un sujet limité |
| `size:M` | #BFD4F2 | Moyenne | Coordonner plusieurs étapes |
| `size:L` | #D4C5F9 | Élevée | Vérifier plusieurs composants |
| `size:XL` | #F9D0C4 | Très élevée | Découper un travail transversal avant exécution |
