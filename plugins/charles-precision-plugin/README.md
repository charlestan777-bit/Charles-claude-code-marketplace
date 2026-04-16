# Charles Precision Plugin

A strict-by-default Claude Code plugin for precision work.

It is designed to:
- reduce bad assumptions
- keep changes minimal
- protect working systems
- preserve a clean escape hatch for creative exploration when explicitly requested

## What it includes
- `CLAUDE.md` with your global operating rules
- one reusable skill: `charles-guidelines`

## Best fit
Use this for:
- production code
- automations
- reporting logic
- data workflows
- debugging where correctness matters more than novelty

## Philosophy
Default behavior is conservative.

Creativity is available, but only when the user explicitly asks for it.

## Install from your marketplace repo
1. Add the marketplace:

```bash
/plugin marketplace add YOUR_GITHUB_USERNAME/charles-claude-code-marketplace
```

2. Install the plugin:

```bash
/plugin install charles-precision-plugin@charles-plugins
```

## Suggested project override pattern
Inside a specific repo, add a local `CLAUDE.md` for business rules such as:
- reporting periods
- naming conventions
- connector rules
- validation steps
- deployment safety constraints
