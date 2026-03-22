# Settings Security — spec

## Objective
Expose the app's security and privacy controls in a clear, maintainable settings screen.

## Primary user intent
- Review current protection settings
- Change security-related preferences safely
- Understand the impact of each setting

## Core UX requirements
- Settings grouped by meaning
- Labels and helper text must be explicit
- Dangerous changes must not feel casual

## Main content blocks
1. Authentication / lock settings
2. Privacy display settings
3. Export / sharing safeguards if applicable
4. Secondary maintenance actions

## Actions
- Toggle security preferences
- Open deeper setting detail if necessary
- Save/apply changes where applicable
- Define the default export scope for sensitive data

## States
- Current settings loaded
- Pending change
- Unsupported capability state if a feature is unavailable

## Rules
- Security-reducing options must be clearly worded
- Default state should favor safety
- Avoid ambiguous toggle labels
- Export-sharing options must be opt-in and explained as defaults only, not as hidden behavior

## Navigation
- Reached from dashboard / app settings area

## SwiftUI implementation notes
- Use sections with clear headers
- Keep settings state synchronized through ViewModel / service coordination
- Persist sensitive preferences in the appropriate secure/local layer

## Test priorities
- Toggle persistence
- Disabled/unsupported settings state
- Correct grouping and labels for critical settings

## Source artifacts
- `code.html`
- `screen.png`
