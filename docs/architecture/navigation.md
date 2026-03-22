# Navigation - LegacyVault

Ce document resume le flux de navigation attendu pour le MVP.

## Etats de l'application

L'application doit exposer trois etats principaux :

1. onboarding si aucun coffre n'existe encore ;
2. verrouille si le coffre existe mais n'est pas accessible ;
3. deverrouille si l'utilisateur a authentifie sa session.

## Flux principal

Le parcours MVP suit cet ordre :

1. onboarding ;
2. creation du coffre ;
3. verrouillage initial ;
4. ecran d'accueil ;
5. liste des entrees ;
6. detail / edition d'une entree ;
7. export PDF avec choix du perimetre ;
8. gestion du pack d'urgence avec choix du perimetre ;
9. reglages de securite.

## Structure d'ecran

- `NavigationStack` doit porter le flux principal ;
- les actions secondaires doivent utiliser des `sheet` quand elles ne representent pas un changement de contexte durable ;
- les sous-ecrans sensibles doivent rester clairement isoles du reste du flux ;
- le mode urgence doit etre lisible comme un espace distinct et non comme une simple variante de la liste.
- les ecrans d'export doivent exposer clairement si le perimetre inclut les donnees sensibles.

## Regles de verrouillage

- le coffre se verrouille au passage en arriere-plan ;
- le coffre se verrouille apres inactivite selon le delai configure ;
- le retour au premier plan doit reevaluer l'etat de verrouillage ;
- si le coffre n'existe pas encore, la navigation doit revenir a l'onboarding sans etat intermediaire inutile.

## Points d'entree UI

- `OnboardingView` pour la creation initiale ;
- `LockScreenView` pour l'authentification ;
- `MainTabView` pour le coffre deverrouille ;
- `HomeView` pour la synthese ;
- `EntryListView` et `EntryDetailView` pour la gestion des contenus ;
- `PDFExportView` pour l'export, avec selection du perimetre ;
- `EmergencyPackView` et `EmergencyView` pour le flux urgence, avec selection du perimetre ;
- `SettingsSecurityView` pour les choix de securite.

## Sheets attendues

- creation ou edition d'entree ;
- confirmation de suppression ;
- export PDF ;
- generation ou import de pack ;
- informations de securite ou d'erreur.
- selection du perimetre de donnees a exporter.

## Priorite UX

La navigation doit rester calme et previsible :

- un retour simple vers l'etat precedent ;
- pas de bifurcation cachee ;
- pas de changement de contexte implicite ;
- pas de navigation profonde inutile pour les actions courantes.
