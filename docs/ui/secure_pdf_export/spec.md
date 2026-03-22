# Secure PDF Export — spec

## Objective
Allow the user to export selected information into a controlled PDF output with explicit security awareness.

## Primary user intent
- Export a document intentionally
- Understand what is exported
- Avoid accidental over-export of private data
- Choose whether sensitive data is included for this export

## Core UX requirements
- Explicit export scope
- Clear review before generation
- Controlled confirmation after export

## Main content blocks
1. Export explanation
2. Scope / content selection
3. Sensitive-data inclusion toggle
4. Security reminder
5. Generate/export action

## Actions
- Select content for export
- Choose the sensitive-data scope for this PDF
- Generate PDF
- Review export status

## States
- Pre-export setup
- Export in progress
- Export success
- Export failure

## Rules
- Do not imply cloud sync unless it exists explicitly
- Export messaging should remind the user of sensitivity
- Errors should remain understandable

## Navigation
- Usually entered from dashboard or entry detail
- On success may open a share / preview path if implemented
- When presented as a sheet, expose an explicit close action

## SwiftUI implementation notes
- Export orchestration belongs in ViewModel + `PDFExportService`
- Keep view focused on selection, confirmation, and result display

## Test priorities
- Successful export state
- Failed export state
- Export action disabled until selection is valid
- Default scope excludes sensitive data unless the user explicitly opts in

## Source artifacts
- `code.html`
- `screen.png`
