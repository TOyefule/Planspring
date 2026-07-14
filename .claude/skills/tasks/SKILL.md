---
name: tasks
description: Decompose planning/prd.md (or plan.md) into a dependency-aware task list. Use when the user wants tasks, tickets, a backlog, or a work breakdown.
argument-hint: [optional milestone, e.g. M1]
---

# Task Decomposer

1. Source of truth: `planning/prd.md` if present, else
   `planning/plan.md`. If neither exists, run /plan first.
2. If the task-master-ai MCP server is available, prefer it:
   initialize the project if needed and call its parse-prd tool on
   planning/prd.md, then show the resulting task list.
3. Otherwise write `planning/tasks.md`:
   - One section per milestone.
   - Each task: `- [ ] T-###: title (deps: T-###,... | FR-#)`
   - Tasks sized to one work session (under ~4 hours); split
     anything larger.
   - Order tasks so dependencies always appear before dependents.
   - Include setup, testing, and deployment tasks, not just features.
4. If $ARGUMENTS names a milestone, generate or regenerate only
   that milestone's tasks.
5. Keep IDs stable across regenerations; never renumber existing
   completed tasks.
6. End by suggesting /board to visualize, or working the first
   unblocked task.
