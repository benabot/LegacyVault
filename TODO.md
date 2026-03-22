# TODO - LegacyVault

## Cadre

- Source de verite: `AGENTS.md`, `README.md`, `docs/DESIGN.md`, `docs/ui/*`
- Contraintes non negotiables: offline-first, zero backend, stockage local chiffre, biometrie, aucun secret dans le PDF ni dans le pack d'urgence sans opt-in explicite, aucune dependance externe
- Etat actuel: documentation lue, socle Swift reconstruit, splash ajoutee et allongee, onboarding clarifie avec cadrage testamentaire et choix de partage des donnees sensibles, verrouillage adapte au simulateur sans code iPhone, logo ajoute, depot Git initialise, branche `dev` active, build et tests unitaires passes sur simulateur
- Reste a confirmer: lancement interactif dans Xcode, verification manuelle des ecrans, authentification sur simulateur, finition UX du MVP

## Legende

- `Maintenant` = a faire tout de suite
- `Ensuite` = a faire apres les blocages immediats
- `Hors MVP` = a repousser tant que le MVP n'est pas stable

## Phase 1 - Bootstrap projet (`Termine`, `Maintenant`)

- [x] Lire `AGENTS.md`, `README.md`, `docs/DESIGN.md` et tout `docs/ui/`
- [x] Comparer la documentation au code existant et constater les ecarts
- [x] Nettoyer le code source et les tests placeholders pour repartir sur une base saine
- [x] Conserver le projet Xcode et un point d'entree SwiftUI minimal
- [x] Reconstituer l'arborescence de travail (`Models`, `Repositories`, `Services`, `ViewModels`, `Views`)
- [x] Initialiser Git proprement et basculer le travail sur `dev`
- [x] Ajouter `NSFaceIDUsageDescription` dans la configuration projet
- [x] Verifier la cible iOS 17+ avant toute reconstruction
- [x] Compiler le bootstrap minimal sur simulateur
- [ ] Ouvrir le projet dans Xcode et verifier le lancement interactif du bootstrap minimal

## Phase 2 - Architecture (`Termine`)

- [x] Definir `AppRootView` avec trois etats clairs: onboarding, verrouille, deverrouille
- [x] Definir la navigation principale `NavigationStack` et les presentations en `sheet`
- [x] Fixer les responsabilites des couches `Models`, `Services`, `Repositories`, `ViewModels`, `Views`
- [x] Definir le cycle de verrouillage: premier lancement, retour du background, inactivite, relance
- [x] Definir les composants transverses minimums du MVP (`VaultCardView`, `VaultEntryRow`, `SecureRevealView`, `EmptyStateView`, `SecurityNoticeView`)
- [x] Aligner les noms d'ecrans SwiftUI sur le mapping de `docs/DESIGN.md`

## Phase 3 - Modeles (`Termine`)

- [x] Creer `EntryCategory`
- [x] Creer `VaultEntry`
- [x] Creer `VaultSettings`
- [x] Creer `VaultMetadata`
- [x] Creer `Vault`
- [x] Creer `EmergencyPack`
- [x] Ajouter `schemaVersion` la ou la doc l'impose
- [x] Definir les valeurs par defaut de facon sure et conservative

## Phase 4 - Stockage / securite (`Termine`)

- [x] Implementer `KeychainStore` avec stockage `ThisDeviceOnly`
- [x] Implementer `CryptoService` avec `AES.GCM`
- [x] Implementer `EncryptedVaultStore` dans `Application Support`
- [x] Implementer `VaultRepository` comme point d'entree unique vers le coffre
- [x] Gerer les erreurs: fichier absent, fichier corrompu, dechiffrement impossible, echec d'ecriture
- [x] Garantir qu'aucune donnee sensible n'est persistee en clair
- [x] Prevoir le verrouillage biometrie + fallback `deviceOwnerAuthentication`
- [x] Prevoir l'auto-lock apres inactivite et le verrouillage au retour du background

## Phase 5 - Navigation / ecrans (`Termine`)

- [x] Ajouter une splash page d'ouverture avant le flux principal
- [x] Ajouter une description explicite de l'utilite de l'app sur la premiere page
- [x] Preciser sur l'onboarding que l'app sert de coffre testamentaire local
- [x] Permettre le choix explicite d'inclure ou non les donnees sensibles dans les partages
- [x] Ajouter un logo reutilisable pour la splash, l'onboarding et l'ecran de verrouillage
- [x] Rendre le chemin de deverrouillage explicite sur l'ecran de lock
- [x] Rendre la splash suffisamment longue pour laisser lire le positionnement de l'app
- [x] Garder l'onboarding visible jusqu'a validation explicite avant l'ecran de lock
- [x] Renommer l'action principale de lock pour indiquer clairement le deverrouillage
- [x] Prevoir un chemin de test sur simulateur sans code iPhone
- [x] Ajouter des actions explicites pour fermer les ecrans ouverts en feuille
- [x] Ajouter et brancher une icone d'app coherente avec le logo LegacyVault
- [x] Implementer `OnboardingView` selon `docs/ui/onboarding_privacy_first/spec.md`
- [x] Implementer `LockScreenView` selon `docs/ui/secure_lock_screen/spec.md`
- [x] Implementer `HomeView` selon `docs/ui/home_dashboard/spec.md`
- [x] Implementer `EntryListView` selon `docs/ui/entries_list_secure_view/spec.md`
- [x] Implementer `EntryDetailView` selon `docs/ui/entry_detail_privacy_toggle/spec.md`
- [x] Implementer `PDFExportView` ou une sheet dediee selon `docs/ui/secure_pdf_export/spec.md`
- [x] Implementer `EmergencyPackView` selon `docs/ui/emergency_pack_manager/spec.md`
- [x] Implementer `EmergencyView` selon `docs/ui/emergency_mode_view/spec.md`
- [x] Implementer `SettingsSecurityView` selon `docs/ui/settings_security/spec.md`

## Phase 6 - Fonctionnalites metier (`Termine pour le MVP`)

- [x] Creer le coffre local et le charger au demarrage
- [x] Ajouter, modifier et supprimer des entrees
- [x] Ajouter la recherche locale et le filtre par categorie
- [x] Masquer les contenus sensibles par defaut dans la liste et le detail
- [x] Ajouter l'action explicite de revelation des donnees sensibles
- [x] Exporter un PDF limite aux entrees non sensibles par defaut, avec opt-in explicite pour inclure des donnees sensibles
- [x] Generer, partager et importer un pack d'urgence `.lvp` limite aux entrees non sensibles par defaut, avec opt-in explicite pour inclure des donnees sensibles
- [x] Afficher le mode urgence en lecture seule uniquement
- [x] Ajouter les reglages de securite critiques: biometrie, delai d'auto-lock, sauvegardes de preferences locales

## Phase 7 - Tests manuels (`Maintenant`)

- [ ] Verifier le premier lancement sans coffre
- [ ] Verifier la creation initiale du coffre
- [ ] Verifier le deverrouillage reussi et refuse
- [ ] Verifier le comportement biometrie indisponible
- [ ] Verifier le deblocage sur simulateur iPhone 16e 26.1 avec Face ID enrole ou bouton de test simulateur
- [ ] Verifier la fermeture explicite des feuilles modales et le retour dans les piles de navigation
- [ ] Verifier que la splash reste assez longtemps pour lire le nom et le propos de l'app
- [ ] Verifier que l'onboarding explique clairement quoi faire apres creation du coffre
- [ ] Verifier que l'onboarding reste visible apres creation du coffre jusqu'au clic de continuation
- [ ] Verifier que le choix d'inclure les donnees sensibles est bien applique aux exports et au pack d'urgence
- [ ] Verifier que l'ecran de verrouillage explique clairement comment deverrouiller
- [ ] Verifier que le bouton principal du lock dit clairement qu'il deverrouille le coffre
- [ ] Verifier le verrouillage au passage en background
- [ ] Verifier l'auto-lock apres inactivite
- [ ] Verifier la persistance apres fermeture complete et relance
- [ ] Verifier qu'aucune donnee sensible n'apparait dans la liste
- [ ] Verifier qu'aucune donnee sensible n'apparait dans le PDF lorsque l'opt-in est desactive
- [ ] Verifier qu'aucune donnee sensible n'apparait dans le pack d'urgence ou la vue urgence lorsque l'opt-in est desactive
- [ ] Verifier les cas de fichier corrompu et de pack incompatible

## Phase 8 - Finition MVP (`Ensuite`)

- [ ] Finaliser les textes de securite et la microcopy calme et explicite
- [ ] Finaliser les etats vides, les etats d'erreur et les etats de chargement
- [ ] Verifier Dynamic Type, contrastes et lisibilite sur petit ecran
- [ ] Uniformiser les composants transverses et la hierarchie visuelle iOS native
- [ ] Refaire une revue complete de conformite face a la documentation
- [ ] Stabiliser une premiere release MVP interne

## Hors MVP

- [ ] Transformer `heritage_system` en vrai flow produit uniquement si des specs d'ecrans dediees sont ajoutees
- [ ] Ajouter des concepts beneficiaires / transmission conditionnelle au-dela du pack d'urgence
- [ ] Ajouter une strategie de migration de schema avancee
- [ ] Ajouter une rotation de cle
- [ ] Ajouter des variantes d'export ou de partage plus complexes
- [ ] Etudier une extension iCloud ou synchronisation future sans remettre en cause le local-first
