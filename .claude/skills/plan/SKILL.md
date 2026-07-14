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
