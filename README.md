# Legacy Vault

Application iOS SwiftUI de coffre d’héritage numérique local, chiffré, sans backend, conçue comme un outil testamentaire local pour conserver des informations utiles à un proche en cas d’urgence sans dépendre d’un service distant.

## Positionnement

Legacy Vault est un coffre personnel **offline-first**. Toutes les données restent sur l’iPhone. Le produit vise un cadre simple : stocker, protéger, consulter localement, puis partager via un PDF ou un pack d’urgence en excluant les données sensibles par défaut, avec un opt-in explicite si l’utilisateur souhaite les inclure.

## Principes non négociables

- **0 backend**
- **offline-first**
- **stockage local chiffré**
- **authentification Face ID / Touch ID**
- **export PDF sans secrets par défaut, avec inclusion sensible explicite si choisie**
- **Emergency Pack limité aux données non sensibles par défaut, avec inclusion sensible explicite si choisie**
- **aucune dépendance externe**
- **iOS 17+**
- **SwiftUI natif**

## MVP visé

Le MVP permet de :

- créer un coffre local ;
- ajouter, modifier et supprimer des entrées ;
- classer les entrées par catégories ;
- marquer une entrée comme sensible ou non sensible ;
- verrouiller l’accès avec biométrie ;
- exporter un PDF d’action limité aux données non sensibles par défaut, avec un choix explicite pour inclure aussi les données sensibles ;
- générer un Emergency Pack local, partageable et importable, limité aux données non sensibles par défaut, avec un choix explicite pour inclure aussi les données sensibles.

## Promesse produit

> Tout reste sur votre iPhone.

Aucune donnée utilisateur n’est envoyée vers un serveur. Aucun compte n’est requis. Aucun stockage distant n’est utilisé dans le MVP.

## Stack technique

- **Langage** : Swift 5+
- **UI** : SwiftUI
- **Navigation** : NavigationStack
- **Chiffrement** : CryptoKit (`AES.GCM`)
- **Authentification** : LocalAuthentication
- **Stockage secret** : Keychain
- **Persistance chiffrée** : fichier local dans `Application Support`
- **Export PDF** : UIGraphicsPDFRenderer
- **Partage / import** : FileImporter + UIActivityViewController

## Architecture

Architecture cible : **MVVM + Services + Repository**.

### Couches

- **Models** : structures `Codable` du domaine
- **Services** : chiffrement, Keychain, persistance chiffrée, PDF, Emergency Pack
- **Repositories** : point d’entrée métier vers le coffre
- **ViewModels** : état UI, navigation locale, orchestration
- **Views** : écrans SwiftUI et composants visuels

## Structure du dépôt

```text
LegacyVault/
├── AGENTS.md
├── README.md
├── TODO.md
├── docs/
│   ├── DESIGN.md
│   ├── architecture/
│   │   ├── domain-model.md
│   │   ├── navigation.md
│   │   └── security.md
│   └── ui/
│       ├── home_dashboard/
│       │   ├── spec.md
│       │   ├── code.html
│       │   └── screen.png
│       ├── entries_list_secure_view/
│       │   ├── spec.md
│       │   ├── code.html
│       │   └── screen.png
│       ├── entry_detail_privacy_toggle/
│       │   ├── spec.md
│       │   ├── code.html
│       │   └── screen.png
│       ├── onboarding_privacy_first/
│       │   ├── spec.md
│       │   ├── code.html
│       │   └── screen.png
│       ├── secure_lock_screen/
│       │   ├── spec.md
│       │   ├── code.html
│       │   └── screen.png
│       ├── secure_pdf_export/
│       │   ├── spec.md
│       │   ├── code.html
│       │   └── screen.png
│       ├── emergency_mode_view/
│       │   ├── spec.md
│       │   ├── code.html
│       │   └── screen.png
│       ├── emergency_pack_manager/
│       │   ├── spec.md
│       │   ├── code.html
│       │   └── screen.png
│       ├── heritage_system/
│       │   ├── spec.md
│       │   ├── code.html
│       │   └── screen.png
│       └── settings_security/
│           ├── spec.md
│           ├── code.html
│           └── screen.png
├── LegacyVault/
│   ├── Assets.xcassets/
│   ├── LegacyVaultApp.swift
│   ├── Models/
│   │   └── Models.swift
│   ├── Repositories/
│   │   └── VaultRepository.swift
│   ├── Resources/
│   ├── Services/
│   │   ├── CryptoService.swift
│   │   ├── EmergencyPackService.swift
│   │   ├── EncryptedVaultStore.swift
│   │   ├── KeychainStore.swift
│   │   └── PDFExportService.swift
│   ├── ViewModels/
│   │   ├── AuthViewModel.swift
│   │   └── VaultViewModel.swift
│   └── Views/
│       ├── Components/
│       ├── Screens/
│       └── Flows/
├── LegacyVault.xcodeproj/
├── LegacyVaultTests/
└── LegacyVaultUITests/
```

## Convention documentaire

Le dépôt distingue clairement :

- **le code produit** dans `LegacyVault/`
- **la documentation d’architecture** dans `docs/architecture/`
- **la documentation de design d’interface** dans `docs/ui/`
- **la synthèse transverse** dans `docs/DESIGN.md`

Chaque écran ou flux d’interface possède son propre sous-dossier dans `docs/ui/` avec trois rôles distincts :

- `spec.md` : décision produit et comportement attendu
- `code.html` : prototype, capture ou source issue de l’outil de design
- `screen.png` : référence visuelle figée

Cette structure évite de mélanger :

- la doc d’architecture ;
- la doc UI ;
- les assets de l’application ;
- les prototypes externes.

## Mapping design → code

| Documentation UI | Écran SwiftUI cible |
|---|---|
| `docs/ui/onboarding_privacy_first/` | `OnboardingView` |
| `docs/ui/secure_lock_screen/` | `LockScreenView` |
| `docs/ui/home_dashboard/` | `HomeView` |
| `docs/ui/entries_list_secure_view/` | `EntryListView` |
| `docs/ui/entry_detail_privacy_toggle/` | `EntryDetailView` |
| `docs/ui/secure_pdf_export/` | `PDFExportView` ou sheet dédiée |
| `docs/ui/emergency_mode_view/` | `EmergencyView` |
| `docs/ui/emergency_pack_manager/` | `EmergencyPackView` ou section dédiée |
| `docs/ui/settings_security/` | `SettingsSecurityView` |

## Modèle de données

### `Vault`

Conteneur principal du coffre.

- `metadata`
- `settings`
- `entries`

### `VaultEntry`

Une entrée utilisateur.

- `id`
- `category`
- `title`
- `content`
- `isSensitive`
- `createdAt`
- `updatedAt`

### `EmergencyPack`

Version exportable limitée à l’urgence.

- `schemaVersion`
- `exportedAt`
- `sourceVaultName`
- `code`
- `entries` non sensibles par défaut, avec inclusion sensible explicite si choisie

## Règles de sécurité

### Produit

- le coffre se verrouille à chaque passage en arrière-plan ;
- le coffre se verrouille automatiquement après inactivité ;
- les secrets sont masqués par défaut ;
- le PDF n’inclut jamais d’entrée sensible sans opt-in explicite ;
- la vue urgence est en lecture seule ;
- le pack d’urgence n’inclut jamais de données sensibles sans opt-in explicite.

### Technique

- clé maître symétrique stockée dans le Keychain ;
- fichier du coffre chiffré sur disque ;
- échec de déchiffrement traité comme fichier invalide ou corrompu ;
- aucune dépendance externe.

## Lancer le projet

### Pré-requis

- Xcode compatible iOS 17+
- iPhone réel recommandé pour Face ID / Touch ID

### Configuration minimale

Dans `Info.plist`, prévoir au minimum :

- `NSFaceIDUsageDescription`
  - `Legacy Vault utilise Face ID pour déverrouiller votre coffre local.`

## Documentation à lire en priorité

1. `README.md`
2. `docs/DESIGN.md`
3. `docs/architecture/security.md`
4. `docs/ui/<screen>/spec.md` pour l’écran concerné
5. `TODO.md`

## Qualité attendue avant release

- tests manuels de corruption de fichier ;
- tests de verrouillage au background ;
- validation de non-présence des données sensibles dans le PDF ;
- validation de l’import/export `.lvp` ;
- test de persistance après relance complète de l’app.

## Roadmap après MVP

### v1.1

- synchronisation iCloud optionnelle sans casser l’offline-first ;
- résolution de conflits minimale ;
- export / restauration complète du coffre.

### v1.2

- modèles de saisie plus typés par catégorie ;
- meilleure recherche locale ;
- amélioration du plan d’action PDF.

## Philosophie produit

Legacy Vault doit rester :

- local ;
- chiffré ;
- compréhensible ;
- utile immédiatement ;
- sobre dans ses promesses.
