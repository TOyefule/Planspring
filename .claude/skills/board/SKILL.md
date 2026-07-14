---
name: board
description: Render planning/tasks.md as a kanban board HTML file. Use when the user wants a board, kanban, or visual task status.
---

# Kanban Board

1. Read `planning/tasks.md`. If missing, run /tasks first.
2. Derive three columns:
   - Todo: unchecked tasks whose dependencies are all complete
   - Blocked: unchecked tasks with incomplete dependencies
   - Done: checked tasks
3. Write `planning/board.html`: a single self-contained file, no
   external dependencies. Dark theme, three flex columns, one card
   per task showing ID, title, milestone, and dependency badges.
   Clicking a card toggles a "done" style locally (visual only;
   planning/tasks.md remains the source of truth).
4. Remind the user: mark tasks complete in tasks.md, then rerun
   /board to refresh.
