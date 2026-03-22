# DESIGN.md — Legacy Vault

Document de synthèse du design produit, de l’architecture UX et de l’organisation de la documentation d’interface.

## 1. Objet du document

Ce fichier ne remplace pas les specs d’écran détaillées. Il sert à :

- définir les principes de design transverses ;
- fixer les règles UX liées à la confidentialité ;
- décrire le découpage documentaire ;
- relier les références visuelles aux écrans SwiftUI réels.

Les détails propres à chaque écran vivent dans `docs/ui/<screen>/spec.md`.

## 2. Structure documentaire retenue

```text
docs/
├── DESIGN.md
├── architecture/
│   ├── domain-model.md
│   ├── navigation.md
│   └── security.md
└── ui/
    ├── home_dashboard/
    │   ├── spec.md
    │   ├── code.html
    │   └── screen.png
    ├── entries_list_secure_view/
    │   ├── spec.md
    │   ├── code.html
    │   └── screen.png
    ├── entry_detail_privacy_toggle/
    │   ├── spec.md
    │   ├── code.html
    │   └── screen.png
    ├── onboarding_privacy_first/
    │   ├── spec.md
    │   ├── code.html
    │   └── screen.png
    ├── secure_lock_screen/
    │   ├── spec.md
    │   ├── code.html
    │   └── screen.png
    ├── secure_pdf_export/
    │   ├── spec.md
    │   ├── code.html
    │   └── screen.png
    ├── emergency_mode_view/
    │   ├── spec.md
    │   ├── code.html
    │   └── screen.png
    ├── emergency_pack_manager/
    │   ├── spec.md
    │   ├── code.html
    │   └── screen.png
    ├── heritage_system/
    │   ├── spec.md
    │   ├── code.html
    │   └── screen.png
    └── settings_security/
        ├── spec.md
        ├── code.html
        └── screen.png
```

## 3. Règle d’organisation

### Ce qui va dans `DESIGN.md`

- principes visuels communs ;
- règles d’interaction ;
- règles de sécurité UX ;
- conventions de navigation ;
- mapping entre la doc UI et les vues SwiftUI.

### Ce qui va dans `docs/ui/<screen>/spec.md`

- objectif de l’écran ;
- contenu affiché ;
- états vides ;
- états d’erreur ;
- CTA ;
- règles de masquage ;
- navigation entrante et sortante ;
- notes d’implémentation.

### Ce qui ne doit pas aller dans `Assets.xcassets`

- maquettes de design ;
- captures de référence ;
- exports d’outil de prototypage ;
- images destinées uniquement à la documentation.

`Assets.xcassets` doit rester réservé aux assets réellement embarqués dans l’app.

## 4. Principes de design

### Privacy first

Toute la conception part de la confidentialité :

- les données sensibles sont masquées par défaut ;
- aucun secret n’apparaît dans les listes, exports ou aperçus par défaut ;
- les actions de révélation sont explicites ;
- l’utilisateur comprend toujours ce qui reste local et ce qui peut être partagé.
- les exports partent d’un périmètre non sensible par défaut ;
- l’inclusion de données sensibles dans un export doit toujours être visible et opt-in ;

### Clarté

L’interface doit être lisible immédiatement :

- vocabulaire simple ;
- hiérarchie visuelle nette ;
- peu de densité inutile ;
- état courant toujours identifiable.

### Confiance

Le produit ne doit ni dramatiser, ni infantiliser :

- ton calme ;
- formulations directes ;
- explication explicite des limites ;
- pas d’effets visuels anxiogènes.

### Natif iOS

Le projet suit les conventions Apple :

- composants SwiftUI natifs ;
- NavigationStack ;
- sheets pour les actions secondaires ;
- typographie SF Pro ;
- couleurs système dès que possible.

## 5. Système visuel

### Couleurs

- **Background** : `systemGroupedBackground`
- **Surface** : `secondarySystemGroupedBackground`
- **Accent principal** : `indigo`
- **Danger / alerte** : `red`
- **Texte principal** : `primary`
- **Texte secondaire** : `secondary`
- **Texte discret** : `tertiary`

### Typographie

- police système SF Pro ;
- échelles standard iOS ;
- prise en charge Dynamic Type ;
- pas de police custom dans le MVP.

### Espacement

- grille de base 8 pt ;
- marges principales 16 pt ;
- regroupement visuel sobre ;
- séparation claire entre zones d’action et zones d’information.

## 6. Composants transverses

| Composant | Vue SwiftUI cible | Rôle |
|---|---|---|
| Vault card | `VaultCardView` | Carte de synthèse du coffre |
| Entry row | `VaultEntryRow` | Ligne de liste avec statut de sensibilité |
| Secure reveal block | `SecureRevealView` | Bloc masqué avec action de révélation |
| Primary button | `LegacyPrimaryButton` | Action principale standardisée |
| Emergency header | `EmergencyModeHeader` | Signalétique du mode urgence |
| Category chip | `CategoryChip` | Filtre par catégorie |
| Empty state block | `EmptyStateView` | État vide réutilisable |
| Security notice | `SecurityNoticeView` | Encadré explicatif sur la confidentialité |

## 7. Règles UX pour les données sensibles

- aucune donnée sensible en clair dans `EntryListView` ;
- aucune donnée sensible dans le PDF sans opt-in explicite ;
- aucune donnée sensible dans l’Emergency Pack sans opt-in explicite ;
- par défaut, `EntryDetailView` masque le contenu sensible ;
- une action explicite est requise pour révéler une donnée sensible ;
- l’app doit protéger le snapshot affiché dans l’App Switcher ;
- le retour au premier plan peut nécessiter un nouveau déverrouillage selon l’état.

## 8. Navigation produit

### Flux principal MVP

1. onboarding
2. création du coffre
3. activation biométrie
4. écran verrou
5. home
6. liste des entrées
7. détail / édition d’entrée
8. export PDF avec choix du périmètre
9. gestion du pack d’urgence avec choix du périmètre

### Conventions

- `NavigationStack` pour le flux principal ;
- `sheet` pour ajout, export et actions ponctuelles ;
- mode urgence clairement distinct en lecture seule ;
- retour simple et visible depuis les modes secondaires.
- les écrans ouverts en feuille doivent exposer une action explicite de fermeture ;
- les écrans d’export doivent rendre explicite le périmètre sélectionné avant génération.

## 9. États attendus

### États vides

- aucun coffre créé ;
- coffre vide ;
- aucune entrée dans la catégorie sélectionnée ;
- aucune donnée exportable pour le PDF ;
- aucun pack importé.

### États d’erreur

- échec biométrique ;
- coffre corrompu ;
- pack incompatible ;
- export PDF impossible ;
- import annulé ou incomplet.

### États de sécurité

- verrouillé ;
- déverrouillé ;
- donnée sensible masquée ;
- donnée sensible révélée ;
- mode urgence lecture seule.

## 10. Microcopy

Le ton attendu est :

- calme ;
- concret ;
- honnête ;
- non sensationnaliste.

### Exemples

- « Tout reste sur votre iPhone »
- « Révéler les détails »
- « Ce fichier ne contient aucun secret »
- « Fichier incompatible ou corrompu »
- « Ajouter une entrée »
- « Créer mon pack d’urgence »

## 11. Mapping documentation UI → écrans SwiftUI

| Dossier de design | Vue SwiftUI cible | Notes |
|---|---|---|
| `docs/ui/onboarding_privacy_first/` | `OnboardingView` | Premier contact produit, promesse locale |
| `docs/ui/secure_lock_screen/` | `LockScreenView` | Déverrouillage biométrique |
| `docs/ui/home_dashboard/` | `HomeView` | Synthèse du coffre, CTA principaux |
| `docs/ui/entries_list_secure_view/` | `EntryListView` | Liste filtrable, secrets masqués |
| `docs/ui/entry_detail_privacy_toggle/` | `EntryDetailView` | Lecture et édition avec masquage |
| `docs/ui/secure_pdf_export/` | `PDFExportView` ou sheet | Export restreint aux données non sensibles par défaut, avec opt-in explicite |
| `docs/ui/emergency_mode_view/` | `EmergencyView` | Lecture seule, mode urgence |
| `docs/ui/emergency_pack_manager/` | `EmergencyPackView` | Import, export, partage, choix du périmètre |
| `docs/ui/settings_security/` | `SettingsSecurityView` | Réglages sécurité et verrouillage |
| `docs/ui/heritage_system/` | vue à préciser | Dossier conceptuel transverse, à recadrer si nécessaire |

## 12. Décision de structure

Le design est désormais structuré **par écran ou flux**, pas comme un bloc monolithique.

C’est le bon choix pour ce projet parce que cela permet :

- de retrouver vite la référence d’un écran ;
- de rattacher chaque vue SwiftUI à une doc précise ;
- de garder les captures et prototypes hors du code produit ;
- d’éviter un `DESIGN.md` trop long et inutilisable.

## 13. Règles de maintenance

À chaque ajout ou modification d’écran :

1. créer ou mettre à jour `docs/ui/<screen>/spec.md` ;
2. conserver une `screen.png` de référence stable ;
3. garder `code.html` seulement s’il sert réellement de source de design ;
4. mettre à jour ce fichier si le mapping ou les principes transverses changent ;
5. ne pas dupliquer les règles communes dans chaque spec.

## 14. Décisions immédiates à appliquer

- déplacer les références visuelles dans `docs/ui/` ;
- créer un `spec.md` pour chaque dossier d’écran ;
- laisser `DESIGN.md` comme document directeur ;
- ne pas mettre la documentation dans le target iOS ;
- garder `README.md` orienté produit et structure globale.
