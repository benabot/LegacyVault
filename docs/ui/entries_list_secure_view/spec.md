# Entries List Secure View — spec

## Objective
Display the list of secured vault entries with controlled visibility and efficient navigation to details.

## Primary user intent
- Browse entries
- Identify the right entry quickly
- Open one entry safely

## Core UX requirements
- Clean list readability
- Respect privacy in summaries
- Support safe scanning without oversharing

## Main content blocks
1. Screen title and context
2. Search / filter area if implemented
3. Entries list
4. Empty state
5. Add entry / create action if applicable

## Actions
- Open entry detail
- Add entry
- Search / filter

## States
- Populated list
- Empty list
- Filtered result empty
- Loading / refresh state

## Rules
- List cells should not reveal more than needed
- Sensitive fields should remain abbreviated or partially masked where appropriate

## Navigation
- Tap row -> entry detail screen
- Add CTA -> entry creation flow if present

## SwiftUI implementation notes
- Use a list or scroll-based layout with predictable row structure
- Filtering and sorting state should stay in ViewModel
- Repository remains the source of entry data

## Test priorities
- Empty state
- Tap row navigation
- Filter behavior if present

## Source artifacts
- `code.html`
- `screen.png`
