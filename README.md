# Charles Claude Code Marketplace

This repository is a small Claude Code marketplace containing one plugin:

- `charles-precision-plugin`

It follows Claude Code's marketplace structure, where the repository root contains a marketplace catalog and each plugin lives under `plugins/<plugin-name>/` with its own `.claude-plugin/plugin.json`. Claude Code's docs show this pattern for local and distributable marketplaces, and official plugin examples use the same `.claude-plugin/plugin.json` structure.

## Repository structure

```text
charles-claude-code-marketplace/
├── .claude-plugin/
│   └── marketplace.json
└── plugins/
    └── charles-precision-plugin/
        ├── .claude-plugin/
        │   └── plugin.json
        ├── CLAUDE.md
        ├── README.md
        └── skills/
            └── charles-guidelines/
                └── SKILL.md
```

## Install

Add this repo as a marketplace:

```bash
/plugin marketplace add YOUR_GITHUB_USERNAME/charles-claude-code-marketplace
```

Then install the plugin:

```bash
/plugin install charles-precision-plugin@charles-plugins
```

## Why this format

Claude Code distinguishes between standalone project config and plugins. Plugins are intended for reusable, shareable behavior across projects, while local `.claude/` or repo-specific instructions are better for one project.

That makes this repo a good base layer, while your project repos can still add stricter local rules.
