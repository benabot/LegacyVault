# Home Dashboard — spec

## Objective
Provide the main overview of the vault and route the user quickly to their primary actions.

## Primary user intent
- See vault status at a glance
- Access core features quickly
- Understand the app's main sections

## Core UX requirements
- Clear information hierarchy
- Fast access to main modules
- Privacy-respecting summary only; no unnecessary overexposure of sensitive content

## Main content blocks
1. Welcome / vault summary
2. Primary actions / shortcuts
3. Key feature cards or sections
4. Status / reminders if relevant

## Actions
- Open entries list
- Open emergency pack manager
- Open PDF export
- Open settings / security

## States
- Normal dashboard
- Empty vault / first-use dashboard
- Loading state if data is aggregated

## Navigation
- Central hub for the authenticated experience
- Should route into all major feature areas

## Rules
- Sensitive summaries should be concise
- Do not expose hidden/private detail without intentional user action

## SwiftUI implementation notes
- Prefer composable dashboard cards / sections
- Keep data loading orchestration in ViewModel
- Dashboard should remain readable on smaller phones

## Source artifacts
- `code.html`
- `screen.png`
