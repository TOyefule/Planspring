# PlanSpring

A free [CodeSpring.app](https://codespring.app) replacement for [Claude Code](https://claude.com/claude-code). One shell script installs four planning skills that take you from idea to executable backlog:

| Skill | What it does |
|-------|--------------|
| `/plan` | Turns an app idea into a hierarchical plan (`planning/plan.md`) plus an interactive [markmap](https://markmap.js.org) mindmap (`planning/mindmap.html`) |
| `/prd` | Generates a requirements doc (`planning/prd.md`) with numbered, testable functional requirements and Given/When/Then acceptance criteria |
| `/tasks` | Decomposes the PRD into a dependency-aware task list (`planning/tasks.md`), using the Task Master AI MCP server when available |
| `/board` | Renders the task list as a self-contained dark-theme kanban board (`planning/board.html`) |

## Install

```bash
chmod +x install-planspring.sh
./install-planspring.sh                    # personal (~/.claude/skills)
./install-planspring.sh --project          # this repo only (./.claude/skills)
./install-planspring.sh --with-taskmaster  # + Task Master MCP server
```

Then start Claude Code and type `/` to confirm the commands appear.

## Workflow

```
/plan my app idea   →   /prd   →   /tasks   →   /board
```

1. **`/plan`** interviews you briefly (max 3 questions), then writes the plan outline and mindmap.
2. **`/prd`** expands the plan into a full PRD with testable requirements.
3. **`/tasks`** breaks the PRD into session-sized tasks with stable IDs and explicit dependencies.
4. **`/board`** shows Todo / Blocked / Done columns derived from the task list.

All artifacts live under `planning/` in your project, so they're plain Markdown and HTML you can commit, diff, and edit by hand. `planning/tasks.md` is always the source of truth — the board is a view, not a database.

## Task Master AI (optional)

`--with-taskmaster` installs [task-master-ai](https://github.com/eyaltoledano/claude-task-master) globally and registers it as an MCP server named `taskmaster-ai` via `claude mcp add`. When present, `/tasks` prefers its `parse-prd` tool over the built-in Markdown decomposition.

## Uninstall

Delete the skill directories:

```bash
rm -rf ~/.claude/skills/{plan,prd,tasks,board}    # personal scope
rm -rf .claude/skills/{plan,prd,tasks,board}      # project scope
claude mcp remove taskmaster-ai                    # if installed
```
