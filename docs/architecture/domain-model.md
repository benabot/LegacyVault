# Domain Model - LegacyVault

Ce document decrit les objets metier qui structurent le coffre local. Il reste volontairement simple pour garder le MVP lisible et testable.

## Principes

- les modeles sont `Codable` et sans logique d'infrastructure ;
- les donnees sensibles restent dans le coffre local chiffre ;
- les exports publics ne contiennent jamais de contenu sensible par defaut ;
- le schema est versionne explicitement.

## Entites

### `EntryCategory`

Enumere les categories d'entrees du coffre. Elle sert au filtrage, au classement visuel et aux raccourcis de saisie.

### `VaultEntry`

Represente une entree utilisateur.

Champs attendus :

- `id`
- `category`
- `title`
- `content`
- `isSensitive`
- `createdAt`
- `updatedAt`

Regles :

- `isSensitive` est vrai par defaut ;
- le titre peut etre vide mais l'interface doit afficher un libelle de remplacement ;
- le contenu sensible ne doit jamais etre rendu en clair par defaut dans la liste ou le detail.

### `VaultSettings`

Regroupe les preferences de securite et de confort du coffre.

Champs attendus :

- `biometricsEnabled`
- `autoLockSeconds`
- `shareSensitiveEntries`

Regles :

- la biometrie est activee par defaut ;
- le delai d'auto-lock doit rester borne a des valeurs simples et explicites.
- `shareSensitiveEntries` reste desactive par defaut et definit le comportement par defaut des exports PDF et du pack d'urgence.

### `VaultMetadata`

Contient les informations globales du coffre.

Champs attendus :

- `schemaVersion`
- `vaultName`
- `createdAt`
- `updatedAt`

Regles :

- `schemaVersion` permet de faire evoluer le format sans casser la lecture ;
- `vaultName` a une valeur par defaut neutre.

### `Vault`

Conteneur principal du coffre.

Champs attendus :

- `metadata`
- `settings`
- `entries`

Raisons de conception :

- un seul objet racine simplifie la persistance chiffrée ;
- un seul point d'entree facilite les tests et la migration future ;
- le repository manipule le coffre comme une unite atomique.

### `EmergencyPack`

Version exportable limitee a l'urgence.

Champs attendus :

- `schemaVersion`
- `exportedAt`
- `sourceVaultName`
- `code`
- `entries`

Regles :

- seules les entrees non sensibles peuvent y figurer par defaut ;
- les entrees sensibles ne peuvent etre incluses que si l'utilisateur l'a explicitement autorise pour l'export concerne ;
- le pack reste local et partageable par fichier ;
- le code sert d'identifiant d'usage et ne doit pas contenir de secret.

## Evolution

- toute migration doit partir du `schemaVersion` ;
- les nouvelles donnees doivent rester compatibles avec un coffre vide ;
- les champs sensibles ne doivent jamais devenir obligatoires pour lire les anciens coffres.
