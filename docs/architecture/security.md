# Security - LegacyVault

Ce document fixe les regles de securite et de protection des donnees du MVP.

## Principes

- tout reste local ;
- aucun backend ;
- aucune donnee sensible ne doit etre stockee en clair ;
- aucun secret ne doit apparaitre dans les logs, apercus ou exports non concernes ;
- les choix de securite doivent etre explicites et conservateurs.
- les exports partent d'un perimetre non sensible par defaut ;
- l'inclusion de donnees sensibles dans un export doit etre un opt-in explicite et visible ;

## Stockage

Le coffre doit etre compose de trois couches distinctes :

1. une cle maitre dans le Keychain ;
2. un fichier de coffre chiffre dans `Application Support` ;
3. des modeles de domaine simples, serialises en `Codable`.

Regles :

- la cle maitre doit utiliser un acces `ThisDeviceOnly` ;
- le coffre doit etre chiffre avec `AES.GCM` ;
- aucune donnee sensible ne doit etre persistée en clair sur disque ;
- une erreur de lecture ou de dechiffrement doit rester recuperable par l'UI.

## Authentification

Le deverrouillage s'appuie sur `LocalAuthentication`.

Regles :

- Face ID / Touch ID sont proposes si disponibles ;
- le fallback `deviceOwnerAuthentication` reste necessaire ;
- un echec d'authentification ne doit jamais exposer le contenu du coffre ;
- l'etat de verrouillage doit etre resynchronise apres inactivite et retour en arriere-plan.

## Masquage des donnees

- les contenus sensibles sont masques par defaut ;
- la liste ne doit pas afficher de secrets en clair ;
- le detail ne doit reveler un contenu sensible qu'apres action explicite ;
- le PDF ne contient que des entrees non sensibles sauf si l'utilisateur a explicitement choisi d'inclure les donnees sensibles ;
- le pack d'urgence ne contient que des entrees non sensibles sauf si l'utilisateur a explicitement choisi d'inclure les donnees sensibles ;
- la vue urgence doit etre en lecture seule.

## Prevention des fuites

- pas de debug print contenant des donnees utilisateur ;
- pas de donnees sensibles dans les previews ;
- pas de metadata de partage contenant de secrets ;
- pas de capture volontaire d'etats non masques.

## Gestion des erreurs

Les cas suivants doivent rester geres sans fuite de donnees :

- coffre absent ;
- coffre corrompu ;
- cle manquante ;
- dechiffrement impossible ;
- import de pack incompatible ;
- export impossible.

## Priorites de securite MVP

1. chiffrement local ;
2. verrouillage biometrie et fallback ;
3. masquage par defaut ;
4. exports limites ;
5. auto-lock et verrouillage au background ;
6. gestion d'erreur explicite mais neutre.
