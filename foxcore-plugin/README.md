# Fox Core Plugin

A Claude Code plugin bundling David Raposo's engineering-workflow skills:

- **`grill-me` skill** — adversarial design interview that stress-tests a plan before implementation.
- **`test-driven-development` skill** — red/green loop with seam confirmation and rationalization guardrails.
- **`codebase-design` skill** — deep-module vocabulary (module, interface, depth, seam, leverage, locality).
- **`domain-modeling` skill** — builds CONTEXT.md glossaries and appends to decisions.md.
- **`docs-framework` skill** — instantiates the three-tier docs framework into another project.
- **`improve-codebase-architecture` skill** — scans for deepening opportunities and renders an HTML report.
- **`thermo-nuclear-code-quality-review` skill** — aggressive maintainability audit.

## Building & packaging

See [`../docs/operations.md`](../docs/operations.md) for build commands, the rebuild loop, and the traps that cost time.

TL;DR: install once from the local marketplace, and edits apply in the next session with no build:

```powershell
claude plugin marketplace add "<path to this repo>"
```

```powershell
claude plugin install foxcore@foxcore --scope user
```

## Components

| Component | Path |
|-----------|------|
| Manifest | `.claude-plugin/plugin.json` |
| grill-me skill | `skills/grill-me/SKILL.md` |
| test-driven-development skill | `skills/test-driven-development/SKILL.md` |
| codebase-design skill | `skills/codebase-design/SKILL.md` |
| domain-modeling skill | `skills/domain-modeling/SKILL.md` |
| docs-framework skill | `skills/docs-framework/SKILL.md` |
| improve-codebase-architecture skill | `skills/improve-codebase-architecture/SKILL.md` |
| thermo-nuclear-code-quality-review skill | `skills/thermo-nuclear-code-quality-review/SKILL.md` |
