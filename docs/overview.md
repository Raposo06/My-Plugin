# Fox Core plugin

> **Maintenance:** kept in sync from the repo. Updated when something
> *meaningful* changes (architecture, stack, security model, major features, or
> implemented/remaining status) — not on every commit. Last reviewed: 2026-12-21.

A personal Claude Code plugin, plus the single-plugin marketplace that distributes it. It bundles a set of engineering-workflow skills, so the same working style follows David across every project. It ships no MCP servers (removed 2026-12-21).

## Index

- [Decisions](decisions.md) — **the decision log.** Every reversible choice that
  was actually debated, with what would reverse it. Read before reopening a
  settled question.
- [Operations](operations.md) — building, uploading, and the environment traps
  that have cost time. Read this before debugging a connection or wondering why
  an edit had no effect.

## How it works

`foxcore-plugin/` is the source, and on a machine set up as described in [operations.md](operations.md) it is also what runs. The repo root is added to Claude Code as a local-directory marketplace, so the plugin is read in place at every session start: no build, no upload, no version bump.

```
.claude-plugin/marketplace.json   local-directory marketplace "foxcore"
  → foxcore-plugin/               read in place by Claude Code (CLI and desktop Code tab)
```

`build-plugin.ps1` still produces `foxcore.plugin`, a zip needed only to upload the plugin to a claude.ai account.

## Stack

| Layer | Tech | Notes |
|---|---|---|
| Plugin manifest | `foxcore-plugin/.claude-plugin/plugin.json` | name, version, description |
| Marketplace manifest | `.claude-plugin/marketplace.json` | single entry pointing at `./foxcore-plugin` |
| Skills | Markdown, `SKILL.md` + reference files | see below |
| Build | `build-plugin.ps1` (PowerShell) | optional zip for upload, self-verifies |

## Skills

| Skill | Invocation | Purpose |
|---|---|---|
| `grill-me` | model or `/` | Adversarial design interview; works a decision tree in rounds |
| `test-driven-development` | model or `/` | Red/green loop with a seam-confirmation gate |
| `codebase-design` | model or `/` | Deep-module vocabulary (module, interface, depth, seam, leverage, locality) |
| `domain-modeling` | model or `/` | Builds `CONTEXT.md` and appends to `docs/decisions.md` |
| `docs-framework` | model or `/` | Instantiates this docs framework into another project |
| `improve-codebase-architecture` | **`/` only** | Scans for deepening opportunities, renders an HTML report, hands off to `grill-me` |
| `thermo-nuclear-code-quality-review` | **`/` only** | Aggressive maintainability review of a branch |

The last two carry `disable-model-invocation: true` and refuse programmatic calls by design. Other skills refer users to them in prose rather than invoking them.

Four skills are vendored from [mattpocock/skills](https://github.com/mattpocock/skills): `codebase-design`, `domain-modeling`, and the mattpocock half of `test-driven-development`. They are copies, not a submodule, and have local modifications (notably the ADR-to-`decisions.md` rewrite). Upstream changes do not flow in automatically.

## Security model

The plugin needs no credentials.

**Known exposure:** tokens for the removed servers (Cloudflare, Coolify, Wiki.js, n8n) were committed to this repository, inside `foxcore.plugin` and inline in `.mcp.json`. Deleting the files does not remove them from git history. Treat them as exposed until revoked at each service.

## Current state

**Implemented:** seven skills; PowerShell build with self-verification; docs framework adopted (this directory).

**Remaining:**
- Revoke the old Cloudflare, Coolify, Wiki.js and n8n tokens. Whether this has been done can only be checked at each service.
