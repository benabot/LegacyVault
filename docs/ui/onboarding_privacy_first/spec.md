# Onboarding Privacy First — spec

## Objective
Introduce the app, establish a privacy-first posture, and frame the product as a local, secure testamentary vault before the user reaches lock/auth flows.

## Primary user intent
- Understand what LegacyVault does
- Understand that LegacyVault is a testamentary / legacy-transfer tool
- Understand the privacy value proposition
- Decide to continue into the secure setup flow

## Core UX requirements
- Present a calm, serious first impression
- Explain local-first / privacy-first behavior in plain language
- Avoid marketing excess; tone should stay trustworthy and restrained
- The main call to action must be clear and singular

## Main content blocks
1. Product introduction
2. Testamentary use-case framing
3. Privacy / security reassurance
4. Short feature framing
5. Primary CTA to continue
6. Optional secondary action to learn more

## Actions
- Primary: continue to setup / unlock path
- Secondary: open a short explanation of how data is protected
- Secondary option may also explain which data can be shared in exports
- Secondary sheets opened from onboarding should expose a clear close action

## States
- Default onboarding state
- Reduced-motion-friendly presentation
- Small-screen layout that preserves readability

## Navigation
- Entry point into the secure lock or setup flow
- Must not expose sensitive content

## Accessibility
- Large readable headings
- Strong contrast
- CTA accessible with Dynamic Type

## SwiftUI implementation notes
- Implement as a lightweight onboarding view with a single main CTA
- Keep animation optional and subtle
- Do not place business logic in the view
- ViewModel only if multiple onboarding states or analytics-free progression logic are needed

## Source artifacts
- `code.html`
- `screen.png`
