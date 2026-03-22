# Entry Detail Privacy Toggle — spec

## Objective
Show one vault entry in detail while giving the user explicit control over the visibility of sensitive information.

## Primary user intent
- Read an entry safely
- Reveal or hide sensitive values intentionally
- Edit or manage the entry if allowed

## Core UX requirements
- Clear distinction between visible and hidden states
- Sensitive values must default to a privacy-preserving mode when appropriate
- Toggle behavior must be explicit and reversible

## Main content blocks
1. Entry header
2. Core fields
3. Privacy toggle / reveal controls
4. Optional actions: edit, copy, export, delete

## Actions
- Reveal hidden field(s)
- Hide revealed field(s)
- Edit entry
- Return to list

## States
- Default masked state
- Revealed state
- Field-level mixed visibility if implemented

## Rules
- Do not reveal by default without a documented reason
- Avoid accidental exposure during navigation transitions
- Copy actions should be intentional and clearly scoped

## Navigation
- Back to secure entries list
- Optional route to edit flow
- When opened modally for creation, expose an explicit close action

## SwiftUI implementation notes
- Visibility state may live in ViewModel or local screen state depending on persistence needs
- Avoid duplicating reveal logic in multiple views

## Test priorities
- Toggle masked/revealed state
- Correct rendering of hidden values
- Edit action availability

## Source artifacts
- `code.html`
- `screen.png`
