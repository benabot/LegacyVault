# Emergency Mode View — spec

## Objective
Provide a dedicated emergency access or emergency guidance flow with strong clarity, reduced friction, and preserved intent.

## Primary user intent
- Access emergency-relevant capabilities quickly
- Understand what emergency mode does
- Avoid confusion in a high-stress context

## Core UX requirements
- High clarity
- Minimal branching
- Clear warnings where needed
- Action-first layout

## Main content blocks
1. Emergency mode header / warning
2. Quick actions
3. Relevant instructions or status
4. Exit / back path

## Actions
- Trigger emergency-related action
- Open emergency pack
- Return safely to normal app area if allowed

## States
- Default emergency mode state
- Confirm destructive / sensitive action state
- Success / completed action state

## Rules
- Reduce cognitive load
- Avoid decorative complexity
- Critical actions must be explicit

## Navigation
- May be entered from dashboard or emergency pack manager
- Exit path should be obvious

## SwiftUI implementation notes
- Keep the hierarchy shallow
- Prefer large, unambiguous touch targets
- Reuse existing services instead of creating emergency-only logic in the view

## Source artifacts
- `code.html`
- `screen.png`
