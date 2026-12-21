# Operations

> Running the project, and the environment traps that have cost real time.
> Every trap here has been hit in practice.

## Run it

There is no dev server and no build step. Install once per machine, from any folder:

```powershell
claude plugin marketplace add "<path to this repo>"
```

```powershell
claude plugin install foxcore@foxcore --scope user
```

Then edit `foxcore-plugin/` and start a new session.

**Check** that the plugin is read from the repo:

```powershell
claude plugin list
```

`foxcore@foxcore` should show `Read from:` followed by this repo's `foxcore-plugin` folder. Moving or renaming the repo breaks that path, so add the marketplace again from the new location.

### Uploading to a claude.ai account (optional)

Run `.\build-plugin.ps1` from the repo root, then upload `foxcore.plugin` in the Claude desktop app.

## Traps

### An uploaded copy does not pick up edits

**Symptom:** you edit a `SKILL.md`, start a new session, and the skill loads with its previous content.

**Cause:** a copy uploaded to the claude.ai account only changes on re-upload, and the desktop app can prefer it over a local one. `%APPDATA%/Claude/logs/main.log` then shows:

```
[CCD] … exists in both remote and local. Using remote.
```

**Fix:** remove the uploaded copy and use the local marketplace above, or rebuild and re-upload.

### Upload rejected: "Zip file contains path with invalid characters"

**Symptom:** the zip builds fine, the desktop app refuses it on upload.

**Cause:** `node_modules/@scope/…` paths. The loader rejects `@`-scoped paths anywhere in the archive.

**Fix:** never ship `node_modules` in the zip. `build-plugin.ps1` warns if any `node_modules` or `@` path is in it.

### Skill refuses to run: "cannot be used with Skill tool due to disable-model-invocation"

**Symptom:** an agent tries to call `improve-codebase-architecture` or `thermo-nuclear-code-quality-review` and gets a hard error telling it not to replicate the workflow by other means.

**Cause:** intentional. Both carry `disable-model-invocation: true` so they only fire when the user types the slash command. This is not a bug and should not be "fixed" by removing the flag.

**Fix:** run `/improve-codebase-architecture` or `/thermo-nuclear-code-quality-review` yourself. Other skills must refer users to them in prose, never call them.

### Build fails: output zip is locked

**Symptom:** `Compress-Archive` fails on a rebuild because `foxcore.plugin` is held open.

**Fix:** already fixed in `build-plugin.ps1` (commit `6d9b57b`). It compresses to a temp `foxcore.zip`, removes the old output, then moves the temp into place. If you rewrite the build script, keep that indirection.

## Verification

`build-plugin.ps1` self-verifies and prints the result. A healthy build:

- **Clean: no @-scoped paths, no node_modules.**

Any `WARNING` about `@`-scoped paths or `node_modules` means the upload will fail. Fix before uploading.

After installing or uploading, confirm the skills actually resolve by invoking one and checking the base directory it reports.

## Data & state

The plugin reads no credentials and keeps no state.
