# Tests hors ligne de la publication

Depuis la racine de VORTEX, privilégier PowerShell 7. Les suites ont été exécutées sur Windows avec PowerShell 7.7.1 et Windows PowerShell 5.1.

```powershell
pwsh -NoProfile -File tests/tooling/github/run-tests.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File tests/tooling/github/run-tests.ps1
```

La seconde commande limite l’autorisation au processus de test. Le compilateur C# fourni avec .NET Framework 4 de Windows (`Framework64/v4.0.30319/csc.exe`) est nécessaire. Aucun framework de test externe ni accès réseau n’est requis.

## Isolation

Le lanceur compile `fixtures/gh.cs` dans un dossier temporaire unique. La copie des scripts, des catalogues et des fiches exclut la correspondance réelle. Le lanceur limite le PATH au répertoire du double et vérifie le chemin de l’exécutable avant chaque scénario. Le double consomme une file de réponses et de codes de sortie, enregistre les arguments et les octets reçus et ne contient aucun appel réseau. Les identifiants simulés restent dans le dossier temporaire.

Le bloc finally restaure le PATH et les encodages, vérifie le chemin avant nettoyage et compare l’empreinte SHA-256 du fichier réel. Seul le test de correspondance lit ce fichier. Les tests de création et de modification utilisent la copie isolée. Chaque échec produit un code de sortie non nul.

## Scénarios

- `test-encoding.ps1` reproduit les corruptions ASCII et IBM850, puis vérifie les caractères français, les échanges UTF-8 et la conservation des encodages en cas de succès et d’échec.
- `test-pagination.ps1` vérifie les tableaux vides, les pages uniques et multiples, l’ordre, les erreurs et les arguments de pagination.
- `test-milestone.ps1` contrôle la création simulée, les refus de titres, les doublons, les permissions et l’absence d’appels en simulation.
- `test-publication.ps1` vérifie les requêtes des 31 labels et des 18 issues, les 48 références, les reprises et les modifications limitées.
- `test-mapping.ps1` compare les 18 numéros officiels, contrôle les URL et vérifie les messages de commit. Les données invalides sont injectées dans des fichiers temporaires.

Les réponses sont préparées à l’avance. Cette suite vérifie les échanges et les décisions des scripts, sans confirmer les droits réels ni les fonctionnalités du service. Consulter le [guide de publication](../../../scripts/github/README.md) pour les procédures de reprise.
