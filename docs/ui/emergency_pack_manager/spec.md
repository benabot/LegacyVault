# Emergency Pack Manager — spec

## Objective
Let the user prepare, review, and manage a controlled emergency package of information or documents.

## Primary user intent
- Understand what belongs in the emergency pack
- Add or remove items
- Verify readiness
- Choose whether sensitive data is included for this pack

## Core UX requirements
- Serious tone
- Clear separation between normal vault data and emergency-access material
- Strong clarity around what is included and why

## Main content blocks
1. Feature explanation
2. Included items list
3. Sensitive-data inclusion toggle
4. Add/remove management controls
5. Status / readiness summary

## Actions
- Add item to emergency pack
- Remove item
- Review pack content
- Choose the sensitive-data scope for this pack
- Continue to emergency mode or related flow if applicable

## States
- Empty pack
- Populated pack
- Warning / incomplete state

## Rules
- Make inclusion criteria explicit
- Prevent ambiguous destructive actions
- Default scope excludes sensitive data unless the user explicitly opts in

## Navigation
- Linked from dashboard
- May connect to emergency mode flow
- When presented as a sheet, expose an explicit close action

## SwiftUI implementation notes
- Keep item selection logic out of the view
- Service/repository coordination may be needed if pack generation is derived from vault entries

## Test priorities
- Add/remove item behavior
- Empty vs populated state
- Pack status calculation

## Source artifacts
- `code.html`
- `screen.png`
