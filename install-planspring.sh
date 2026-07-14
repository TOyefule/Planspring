#!/usr/bin/env bash
#
# install-planspring.sh
# Free CodeSpring.app replacement for Claude Code.
# Installs four skills: /plan (mindmap), /tasks (task graph),
# /prd (requirements doc), /board (kanban HTML).
# Optionally installs Task Master AI as an MCP server.
#
# Usage:
#   ./install-planspring.sh              # personal scope (~/.claude/skills)
#   ./install-planspring.sh --project    # project scope (./.claude/skills)
#   ./install-planspring.sh --with-taskmaster   # also install task-master-ai
#
set -euo pipefail

SCOPE="personal"
WITH_TM="no"
for arg in "$@"; do
  case "$arg" in
    --project)         SCOPE="project" ;;
    --with-taskmaster) WITH_TM="yes" ;;
    -h|--help)
      grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

if [ "$SCOPE" = "project" ]; then
  SKILLS_DIR=".claude/skills"
else
  SKILLS_DIR="$HOME/.claude/skills"
fi

echo "Installing PlanSpring skills to: $SKILLS_DIR"
mkdir -p "$SKILLS_DIR"/{plan,tasks,prd,board}

# ---------------------------------------------------------------- /plan
cat > "$SKILLS_DIR/plan/SKILL.md" << 'EOF'
---
name: plan
description: Turn an app idea into a hierarchical plan and an interactive markmap mindmap. Use when the user wants to plan, map, or architect a project or feature.
argument-hint: [app or feature idea]
---

# Plan (Mindmap)

The user wants to plan: $ARGUMENTS
If $ARGUMENTS is empty, ask for the idea in one question, then proceed.

1. Interview briefly (max 3 questions in one message): target user,
   core problem, must-have vs nice-to-have. Skip questions already
   answered in context.
2. Write `planning/plan.md`: a hierarchical Markdown outline with
   these top-level branches:
   - Vision (one sentence)
   - Users & Personas
   - Core Features (each with 2-4 sub-bullets)
   - Data Model (key entities)
   - Architecture (stack, services, integrations)
   - Risks & Open Questions
   - Milestones (M1, M2, M3)
   Use nested bullets; depth carries meaning. Keep each node under
   10 words so the mindmap stays readable.
3. Write `planning/mindmap.html` using this exact wrapper, embedding
   the full outline from plan.md inside the template tag:

   <!DOCTYPE html>
   <html>
   <head>
     <meta charset="utf-8">
     <title>Project Mindmap</title>
     <style>body{margin:0;background:#111}svg{width:100vw;height:100vh}</style>
   </head>
   <body>
     <div class="markmap">
       <script type="text/template">
         ---
         markmap:
           colorFreezeLevel: 2
           initialExpandLevel: 3
         ---
         (plan.md content here)
       </script>
     </div>
     <script src="https://cdn.jsdelivr.net/npm/markmap-autoloader@0.18"></script>
   </body>
   </html>

4. Tell the user to open planning/mindmap.html in a browser, and
   that /prd and /tasks build on planning/plan.md.

Never start writing application code in this skill. Planning only.
EOF

# ----------------------------------------------------------------- /prd
cat > "$SKILLS_DIR/prd/SKILL.md" << 'EOF'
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
EOF

# --------------------------------------------------------------- /tasks
cat > "$SKILLS_DIR/tasks/SKILL.md" << 'EOF'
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
EOF

# --------------------------------------------------------------- /board
cat > "$SKILLS_DIR/board/SKILL.md" << 'EOF'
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
EOF

echo "Installed skills: /plan  /prd  /tasks  /board"

# ------------------------------------------------ optional Task Master
if [ "$WITH_TM" = "yes" ]; then
  if ! command -v npm > /dev/null 2>&1; then
    echo "npm not found; skipping Task Master install." >&2
  else
    echo "Installing task-master-ai..."
    npm install -g task-master-ai
    if command -v claude > /dev/null 2>&1; then
      claude mcp add taskmaster-ai -s user -- npx -y task-master-ai || \
        echo "MCP registration failed; add manually: claude mcp add taskmaster-ai -- npx -y task-master-ai" >&2
      echo "Task Master registered as MCP server 'taskmaster-ai'."
    else
      echo "claude CLI not found; register later with:"
      echo "  claude mcp add taskmaster-ai -s user -- npx -y task-master-ai"
    fi
  fi
fi

echo
echo "Done. Start Claude Code and type / to confirm the commands appear."
echo "Pipeline: /plan idea  ->  /prd  ->  /tasks  ->  /board"
