# PlanSpring

## Vision

- Free idea-to-backlog planning pipeline inside Claude Code

## Users & Personas

- Solo developers prototyping apps with Claude Code
- Indie hackers replacing paid CodeSpring.app
- Small teams wanting plain-text planning artifacts in git

## Core Features

- /plan mindmap generator
  - Brief three-question interview
  - Hierarchical outline in planning/plan.md
  - Interactive markmap HTML export
- /prd requirements doc
  - Numbered, testable FR-x requirements
  - Given/When/Then acceptance criteria
  - Flags HIPAA/PHI compliance concerns
- /tasks decomposer
  - Session-sized tasks with stable IDs
  - Explicit dependency ordering
  - Optional Task Master AI backend
- /board kanban view
  - Todo / Blocked / Done columns
  - Self-contained dark-theme HTML
  - tasks.md stays source of truth

## Data Model

- Plan outline: nested markdown nodes
- Requirement: ID, acceptance criteria, milestone
- Task: ID, deps, milestone, checkbox status
- Board: derived view, never stored

## Architecture

- Single bash installer, no runtime dependencies
- Skills are plain SKILL.md prompts
- Personal or project scope install
- markmap rendered via CDN autoloader
- Optional MCP server: task-master-ai

## Risks & Open Questions

- CDN dependency breaks offline mindmaps
- Skill drift as Claude Code evolves
- Installer has no automated tests
- Board-to-tasks sync is manual

## Milestones

- M1: four skills plus installer (shipped)
- M2: offline mindmap, installer test suite
- M3: board write-back, CI, uninstall script
