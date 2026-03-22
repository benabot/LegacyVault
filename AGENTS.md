# AGENTS.md

## Mission

This repository contains the iOS app **LegacyVault**.
Your role is to modify the codebase conservatively, preserve privacy-first behavior, and keep the implementation aligned with the documented product and UI design.

Do not improvise architecture or UI behavior when documentation already exists.

---

## Read order before making changes

Before any non-trivial change, read documents in this order:

1. `README.md`
2. `docs/DESIGN.md`
3. the relevant screen spec in `docs/ui/<screen>/spec.md`
4. the impacted Swift files in `LegacyVault/`

If a task affects architecture, data flow, security, repositories, services, or navigation, you must read `docs/DESIGN.md` first.

If a task affects a screen or user flow, you must read the matching `docs/ui/<screen>/spec.md` first.

---

## Source of truth

Use the following priority order:

1. Explicit user instruction
2. `AGENTS.md`
3. `docs/DESIGN.md`
4. `docs/ui/<screen>/spec.md`
5. Existing code structure and naming
6. README notes

Do not invent behavior that conflicts with these sources.

If documentation and implementation disagree:
- preserve security and privacy expectations,
- prefer documented product intent,
- make the smallest safe correction,
- clearly state the mismatch in your final summary.

---

## Project structure

Main app code:

- `LegacyVault/Models`
- `LegacyVault/Repositories`
- `LegacyVault/Services`
- `LegacyVault/ViewModels`
- `LegacyVault/Views`

Tests:

- `LegacyVaultTests`
- `LegacyVaultUITests`

Documentation:

- `docs/DESIGN.md`
- `docs/ui/<screen>/spec.md`

---

## Architectural rules

### General
- Keep the architecture simple.
- Preserve the current layered structure unless the task explicitly requires a refactor.
- Prefer small, reversible changes over wide rewrites.
- Do not rename files, types, or folders without a strong reason.

### Views
- SwiftUI views must stay thin.
- Views should focus on rendering and user interaction.
- Do not move business logic into Views.
- Avoid large monolithic view files when a small extraction improves clarity.

### ViewModels
- ViewModels coordinate view state and user actions.
- ViewModels may call services or repositories.
- Keep state transitions explicit and predictable.

### Services
- Services implement focused technical or domain capabilities.
- Keep crypto, export, secure storage, and keychain concerns separated.
- Do not merge unrelated responsibilities into a single service.

### Repositories
- Repositories mediate data access and persistence.
- Do not bypass repositories from the UI layer unless the existing design already does so for a narrow reason.

### Models
- Models should stay simple and readable.
- Avoid embedding infrastructure logic in models.

---

## Security and privacy rules

LegacyVault is privacy-first. Treat privacy and local security as core requirements.

- Do not weaken locking, encryption, keychain usage, or privacy-related flows.
- Do not introduce insecure persistence for sensitive data.
- Do not log secrets, private content, keys, or vault data.
- Do not expose sensitive values in previews, debug prints, or sample data unless clearly fake and harmless.
- Prefer local-only handling for sensitive data unless the task explicitly defines otherwise.
- If a requested change appears to reduce privacy or security, call it out explicitly.

When modifying these files, be especially conservative:

- `LegacyVault/Services/CryptoService.swift`
- `LegacyVault/Services/EncryptedVaultStore.swift`
- `LegacyVault/Services/KeychainStore.swift`
- `LegacyVault/Services/PDFExportService.swift`
- `LegacyVault/Repositories/VaultRepository.swift`
- auth / lock-related view models and views

---

## UI implementation rules

Before changing a screen, read its spec in `docs/ui/<screen>/spec.md`.

Each screen folder may contain:
- `spec.md` → product / UX / implementation intent
- `code.html` → design reference artifact
- `screen.png` → visual reference artifact

Use `spec.md` as the primary source for behavior.
Use `screen.png` and `code.html` as visual references, not as exact implementation requirements.

Do not reproduce HTML literally in SwiftUI.
Translate intent into native SwiftUI components.

If the design artifact and spec diverge:
- follow `spec.md` for behavior,
- follow the visual reference where compatible,
- do not invent hidden states.

---

## Naming and coding style

- Follow existing Swift naming and file organization.
- Prefer explicit, idiomatic Swift over clever abstractions.
- Keep functions and types focused.
- Avoid premature protocols and indirection.
- Avoid adding dependencies unless necessary.
- Prefer native Apple frameworks already appropriate for the project.

When adding code:
- match the surrounding style,
- avoid unrelated cleanup,
- avoid broad formatting churn.

---

## Change scope discipline

Do exactly what is requested, no more.

### Allowed
- targeted bug fixes
- focused refactors
- screen implementation aligned with docs
- test additions related to the changed behavior
- small supporting model/service adjustments if required

### Not allowed unless explicitly justified
- large architecture rewrites
- cross-project renames
- moving many files
- changing persistence strategy
- changing security model
- changing navigation model globally
- introducing new frameworks

If a larger change is truly necessary, explain why before or in the final summary and keep the implementation minimal.

---

## Documentation-driven workflow

For any screen-level work:

1. identify the target screen
2. read `docs/ui/<screen>/spec.md`
3. inspect relevant View / ViewModel / Service / Repository files
4. implement the smallest change that satisfies the documented behavior
5. update tests if appropriate

For architecture-level work:

1. read `docs/DESIGN.md`
2. inspect the relevant layers
3. preserve current folder boundaries
4. implement minimal structural change
5. summarize consequences clearly

---

## Testing expectations

When changing behavior, add or update tests when practical.

Priorities:
- unit tests for service / repository / view model logic
- UI tests for critical user flows when already covered by the UI test target

Do not add superficial tests.
Prefer meaningful tests for:
- lock/auth flows
- vault storage behavior
- encryption-related behavior
- export behavior
- emergency-related flows
- settings/security toggles

If no test is added, explain why briefly.

---

## Patch hygiene

- Keep diffs small.
- Do not edit unrelated files.
- Do not touch generated or project metadata files unless required.
- Do not modify Xcode project structure unless the task requires adding/removing files.
- Preserve backward compatibility inside the project unless a breaking change is requested.

---

## Output expectations

In your final response after code changes, include:

1. what changed
2. why it changed
3. which docs/specs were used
4. any assumptions made
5. any tests added or not added
6. any mismatch noticed between docs and code

Be concise and factual.

---

## When information is missing

If a relevant spec is missing:
- infer from `docs/DESIGN.md`,
- then from existing code patterns,
- then apply the smallest reasonable solution.

If a folder such as `heritage_system` is conceptually broader than a single screen, treat it as a feature flow and avoid oversimplifying it into one isolated view.

---

## LegacyVault screen map

Use the corresponding screen spec when relevant:

- `docs/ui/onboarding_privacy_first/spec.md`
- `docs/ui/secure_lock_screen/spec.md`
- `docs/ui/home_dashboard/spec.md`
- `docs/ui/entries_list_secure_view/spec.md`
- `docs/ui/entry_detail_privacy_toggle/spec.md`
- `docs/ui/emergency_pack_manager/spec.md`
- `docs/ui/secure_pdf_export/spec.md`
- `docs/ui/emergency_mode_view/spec.md`
- `docs/ui/settings_security/spec.md`
- `docs/ui/heritage_system/spec.md`

If a task spans multiple screens, read each affected spec before changing code.