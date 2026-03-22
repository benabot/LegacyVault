# Secure Lock Screen — spec

## Objective
Protect access to the vault and establish the app's security boundary before any sensitive data is shown.

## Primary user intent
- Unlock the vault
- Understand why authentication is required
- Recover from auth failure without confusion

## Core UX requirements
- Security-first presentation
- Minimal distractions
- Clear unlock action
- Error messaging must be precise and non-alarming

## Main content blocks
1. Locked state header
2. Authentication prompt
3. Primary unlock action
4. Optional fallback / retry path
5. Optional biometric explanation if relevant

## Actions
- Primary: unlock now
- Secondary: retry / alternate auth path

## States
- Locked default
- Unlock in progress
- Unlock failed
- Biometrics unavailable / denied
- Temporarily blocked / retry state if implemented

## Rules
- No sensitive preview behind the lock screen
- No debugging or secret leakage in UI text
- Failure states must not reveal implementation details

## Navigation
- Success -> home dashboard
- Failure -> remain on lock screen with actionable guidance

## SwiftUI implementation notes
- Keep the view thin and state-driven
- Auth state belongs in `AuthViewModel` or equivalent
- Biometric / secure auth integration should remain in service or dedicated auth coordination logic

## Test priorities
- Successful unlock
- Failed unlock
- Biometric unavailable
- Loading / disabled button state

## Source artifacts
- `code.html`
- `screen.png`
