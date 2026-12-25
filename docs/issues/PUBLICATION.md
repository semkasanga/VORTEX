# Publication de M1

Les fichiers locaux constituent les spécifications initiales à versionner. Git conserve l’historique de ces décisions et des évolutions. GitHub sert au suivi opérationnel, aux discussions et aux preuves de livraison. GitHub CLI (`gh`) assure l’authentification et les appels à l’API. Les scripts PowerShell orchestrent les contrôles et la publication indépendamment de l’initialisation Git.

## Métadonnées

La première ligne de chaque fiche est un commentaire HTML contenant un objet JSON compact, selon le [modèle](TEMPLATE.md). PowerShell le lit avec ConvertFrom-Json. Le commentaire est retiré avant publication.

| Clé | Contenu |
|---|---|
| `id` | Identifiant local permanent de M1-001 à M1-018 |
| `title` | Titre français identique à celui de l’en-tête après l’identifiant |
| `milestone` | Identifiant M1 |
| `type`, `priority`, `size` | Valeurs techniques sans préfixe |
| `branch` | Nom officiel exact, unique et cohérent avec le type principal |
| `labels` | Tableau des noms complets du [catalogue](LABELS.md) |
| `dependencies` | Tableau d’identifiants locaux bloquants, vide pour une racine |

Le script vérifie les 18 fiches Markdown du dossier [m1](m1/README.md), hors README, les titres, les branches, les catégories, les liens, les doublons et les cycles. Le champ issueCount de milestones.json fixe le nombre attendu. Le tri topologique fait précéder chaque issue de ses prérequis et place M1-016 en dernier. Chaque lien local est converti en identifiant lisible. Les numéros réels sont ajoutés en seconde phase.

## Simulation locale

Les simulations et les tests avec un double local ont réussi sous PowerShell 7.7.1 et Windows PowerShell 5.1. Privilégier PowerShell 7. Depuis la racine, exécuter les deux commandes ci-dessous. Le mode par défaut lit les fichiers, affiche la description de M1 et le plan détaillé des issues. Il ne requiert ni dépôt Git, ni réseau, ni authentification, ni GitHub CLI. Il ne détermine pas l’état du dépôt distant.

```powershell
pwsh -NoProfile -File scripts/github/publish-milestone.ps1
pwsh -NoProfile -File scripts/github/publish-issues.ps1
```

## Publication future sur autorisation explicite du propriétaire

Installer au préalable PowerShell 7 et une version de GitHub CLI prenant en charge `gh api --paginate --slurp`. Confirmer le propriétaire, le nom du dépôt public, les droits d’écriture et l’activation des issues. S’authentifier avec `gh auth login --hostname github.com` puis vérifier `gh auth status --hostname github.com`. Laisser gh gérer les identifiants. Ne jamais enregistrer de jeton dans le projet.

Les commandes avec `-Apply` exigent aussi `-Repository` pour éviter toute sélection implicite. Renseigner la variable avec le nom confirmé au format propriétaire/dépôt. Les exemples suivants sont réservés à une future intervention autorisée.

```powershell
$depot = Read-Host 'Dépôt confirmé au format propriétaire/dépôt'
pwsh -NoProfile -File scripts/github/publish-milestone.ps1 -Apply -Repository $depot
pwsh -NoProfile -File scripts/github/publish-issues.ps1 -Apply -Repository $depot
```

1. Le premier script recherche M1 dans tous les états. Il crée la milestone absente et conserve celle qui correspond. Une collision ou une milestone fermée bloque la suite.
2. Le second vérifie M1 et recherche les issues ouvertes et fermées en excluant les pull requests. Il vérifie les identifiants, les titres, les associations et les labels attendus. Il crée les labels absents et conserve les labels existants.
3. En première phase, créer les issues manquantes avec leurs labels et M1. Relever pour chacune l’identifiant, le numéro et l’URL du rapport. Le script crée le fichier de correspondance décrit ci-dessous après réception des 18 numéros. Conserver le rapport dans les preuves de M1-004.
4. En seconde phase, ajouter la section « Issues bloquantes » avec les références GitHub. Cette solution textuelle est utilisée systématiquement pour assurer la compatibilité. Elle ne crée aucun blocage natif. Vérifier manuellement les prérequis avant d’avancer.

## Reprise et synchronisation

Un seul opérateur publie à la fois. Pour M1 déjà publiée, privilégier les simulations et la lecture du rapport local. Le dépôt cible doit correspondre à la carte existante. Une correspondance partielle ou un numéro contradictoire bloque les écritures. En cas d’erreur, conserver le rapport, vérifier les objets créés et résoudre les conflits avant de relancer la simulation puis la commande autorisée. Les scripts recherchent à nouveau les objets. Les publications répétées préservent les statuts, discussions et modifications distantes. Aucune fermeture automatique.

Si la seconde phase a été interrompue, les issues existantes restent intactes par défaut. Après revue et accord explicite, ajouter `-UpdateExisting` à la commande des issues pour compléter uniquement les sections de dépendances absentes sur des issues ouvertes. Une section divergente, une issue fermée ou une modification concurrente exige une revue manuelle. Éviter les éditions simultanées pendant la publication.

Pour une modification significative des spécifications, documenter la décision dans le journal, faire relire les fichiers locaux, puis synchroniser volontairement les changements dans GitHub. La publication ne remplace pas les descriptions existantes. Consulter le [guide des scripts](../../scripts/github/README.md) pour les contrôles pratiques.

## Correspondance des références

Le fichier `scripts/github/issue-map.json` est un objet JSON UTF-8. La correspondance de semkasanga/VORTEX existe déjà. Toute reprise doit préserver les 18 numéros. En première publication, le script vérifie un fichier temporaire puis le déplace à son emplacement définitif sans écraser de fichier existant. La simulation ne crée aucun fichier.

| Champ | Format |
|---|---|
| `milestone` | Chaîne M1 |
| `repository` | Chaîne propriétaire/dépôt confirmée |
| `issues` | Tableau des 18 objets de correspondance |
| `issues[].id` | Identifiant local exact, unique |
| `issues[].number` | Entier strictement positif, unique, renvoyé par GitHub |
| `issues[].url` | Adresse réelle au format `https://github.com/{repository}/issues/{number}` |

Vérifier les valeurs contre le rapport puis versionner le fichier après revue. En cas de reprise, comparer les références existantes et traiter les écarts manuellement. Le script refuse une correspondance incompatible et préserve le fichier existant. Le validateur de commits lit ce fichier hors ligne. Pour chaque identifiant connu, la ligne Refs devient obligatoire. Avant attribution, seule la ligne Issue est admise. L’absence du fichier ne permet pas de constater une publication distante. La revue et la CI doivent vérifier sa présence après publication.


## Encodage des échanges

L’encodage US-ASCII de `$OutputEncoding` sous Windows PowerShell 5.1 a remplacé des accents par des points d’interrogation. Le décodage IBM850 de `[Console]::OutputEncoding` sous PowerShell 7.7.1 a transformé le tiret cadratin du titre de M1 en ÔÇö. Les flux dédiés de `scripts/github/common.ps1` échangent désormais du JSON UTF-8 sans dépendre du terminal. Les comparaisons strictes restent actives. Consulter les [tests de régression](../../tests/tooling/github/README.md) et le [guide de publication](../../scripts/github/README.md).

En cas d’interruption, vérifier les résultats de la première phase avant de reprendre. Si la correspondance complète existe, conserver son empreinte et contrôler les sections de dépendances. Une section dupliquée ou divergente exige un examen manuel. Les tests utilisent une copie isolée et un faux exécutable. Ils ne vérifient pas les permissions réelles du compte ni les réponses du service.
