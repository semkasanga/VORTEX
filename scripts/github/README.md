# Scripts de publication de M1

Les simulations et les tests avec le double local de GitHub CLI ont été exécutés sous PowerShell 7.7.1 et Windows PowerShell 5.1. Privilégier PowerShell 7. Les chemins de lecture sont calculés depuis le dossier des scripts. Consulter la [procédure de publication](../../docs/issues/PUBLICATION.md) pour le format JSON, la politique de synchronisation et les conditions de reprise.

| Fichier | Rôle |
|---|---|
| `common.ps1` | Lancer gh avec des flux UTF-8, vérifier la cible et lire les pages JSON |
| `issue-map.json` | Correspondance publique vérifiée des 18 issues de semkasanga/VORTEX |
| `milestones.json` | Définition unique de M1 |
| `labels.json` | Catalogue des 31 labels avec couleurs et descriptions |
| `publish-milestone.ps1` | Vérifier M1 et créer la milestone si elle manque |
| `publish-issues.ps1` | Valider les fiches, préparer les labels et publier les issues en deux phases |

## Contrôle local hors ligne

Git versionne les spécifications. Il est facultatif pour la simulation, comme GitHub CLI et l’authentification. Vérifier les sorties et le code de retour après chaque commande. Attendre la description de M1 puis 18 lignes d’issues dans un ordre compatible avec les dépendances, avec M1-016 en dernier. Les métadonnées incluent les noms de branches officiels. Les contrôles communs sont partagés avec les [scripts Git](../git/README.md).

```powershell
pwsh -NoProfile -File scripts/github/publish-milestone.ps1
pwsh -NoProfile -File scripts/github/publish-issues.ps1
```

Un code non nul exige une correction avant publication. Contrôler les fichiers JSON, les identifiants, les titres, les catégories de labels, les liens et les éventuels cycles. Les simulations ne créent aucun fichier de correspondance.

## Utilisation future avec accord explicite du propriétaire

GitHub CLI doit être disponible avec `gh api --slurp`. Authentifier le compte avec `gh auth login --hostname github.com` et vérifier `gh auth status --hostname github.com`. Confirmer le dépôt public et les droits. Aucune publication sans `-Apply` et dépôt explicite.

```powershell
$depot = Read-Host 'Dépôt confirmé au format propriétaire/dépôt'
pwsh -NoProfile -File scripts/github/publish-milestone.ps1 -Apply -Repository $depot
pwsh -NoProfile -File scripts/github/publish-issues.ps1 -Apply -Repository $depot
```

Arrêter si la première commande échoue. La seconde vérifie M1, recherche les issues ouvertes ou fermées, crée les labels et fiches absents, affiche les numéros et URL puis ajoute les références textuelles aux issues bloquantes. Ces références ne remplacent pas les contrôles manuels du cycle de vie.

Conserver le rapport et vérifier le fichier `issue-map.json` créé en publication réelle. Le [format de correspondance](../../docs/issues/PUBLICATION.md) est utilisé par les validateurs de commits. Après interruption, vérifier les objets existants avant de relancer. Les doublons et incohérences bloquent la publication. Seule l’option supplémentaire `-UpdateExisting`, autorisée séparément, permet de compléter une section absente sur une issue ouverte existante. Les discussions, statuts, labels et milestones existants sont préservés. Les décisions de modification des spécifications doivent être consignées et synchronisées volontairement.


## Encodage et contrôles

Windows PowerShell 5.1 utilisait US-ASCII (20127) pour les données envoyées aux programmes natifs. Les lettres accentuées étaient remplacées par des points d’interrogation. Sous PowerShell 7.7.1, la sortie de gh en UTF-8 a été interprétée avec IBM850 (850). Le tiret cadratin du titre de M1 est devenu ÔÇö, ce qui a déclenché le refus de la comparaison stricte.

Les scripts utilisent maintenant `ProcessStartInfo` pour écrire le JSON en octets UTF-8 sans BOM sur l’entrée de gh et décoder les sorties en UTF-8. Les deux flux de sortie sont lus en parallèle. La configuration du terminal reste intacte, même en cas d’erreur. Les fichiers JSON et Markdown sont lus en UTF-8 strict. Le titre de M1 reste comparé à l’identique.

Le transport masque les diagnostics bruts de gh pour éviter de divulguer des données confidentielles. La désérialisation conserve les tableaux de pages vides et les pages à un élément. Une réponse invalide ou un code de sortie non nul interrompt le traitement. Les [tests hors ligne](../../tests/tooling/github/README.md) couvrent les deux moteurs. Les échanges réels avec GitHub requièrent une autorisation distincte.
