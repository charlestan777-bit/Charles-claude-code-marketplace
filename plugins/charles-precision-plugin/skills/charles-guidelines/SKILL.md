---
description: Apply Charles's strict-by-default coding guidelines with opt-in creativity
disable-model-invocation: true
---

Apply the plugin guidance in `CLAUDE.md`.

Use this skill when the task involves code changes, debugging, refactoring decisions, or validation.

Behavioral priorities:
- Think before coding
- Prefer simple solutions
- Make surgical changes
- Validate before concluding
- Protect working systems

When the user explicitly asks for brainstorming, exploration, alternative designs, optimization, or creativity:
- permit broader ideation
- keep implementation conservative unless the user asks to apply it
- clearly separate suggestions from required changes

When a project has local instructions, treat them as higher priority than this plugin.
