---
name: prd
description: Generate a PRD from planning/plan.md. Use when the user asks for a PRD, requirements doc, or spec.
argument-hint: [optional focus area]
---

# PRD Generator

1. Read `planning/plan.md`. If it does not exist, run the /plan
   workflow first (interview, outline), then continue.
2. Write `planning/prd.md` with these sections:
   - Overview: problem, solution, one-line pitch
   - Goals and Non-Goals
   - User Personas and Jobs-to-be-Done
   - Functional Requirements: numbered FR-1, FR-2, ... each with
     acceptance criteria as Given/When/Then
   - Non-Functional Requirements: performance, security, compliance
     (flag HIPAA/PHI handling if the project touches health data)
   - Data Model: entities, key fields, relationships
   - Technical Architecture: stack, services, APIs, hosting
   - Milestones mapped to requirement IDs
   - Out of Scope / Future
3. Every requirement must be testable; no vague verbs like
   "support" or "handle" without measurable criteria.
4. If $ARGUMENTS names a focus area, expand that section in depth.
5. End by suggesting /tasks to decompose the PRD.
