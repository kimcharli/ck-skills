# ck-skills Lessons Learned

Running log of non-obvious findings, gotchas, and decisions made while
building and maintaining this marketplace.

______________________________________________________________________

## Plugin System

### plugin.json must live inside .claude-plugin/ — not at plugin root

**Date:** 2026-03-18 (updated)
**Context:** `claude plugin install sdd-project-init@ck-skills` failed with
`skills: Invalid input`.

When `plugin.json` sits at the plugin root alongside a `commands/` directory,
`claude plugin install` auto-injects `"skills": ["commands/"]` into
`plugin.json`. That format is invalid and fails validation.

The fix: place the manifest at `.claude-plugin/plugin.json` (the same
structure used by working plugins like `claude-mem`). Claude Code then
auto-discovers `commands/*.md` without injecting a `skills` field.

**Rule:** Always use `.claude-plugin/plugin.json` — never a root-level
`plugin.json`. Keep the manifest to metadata-only fields:
`name`, `description`, `version`, `author`, `license`, `keywords`.
The `commands/` directory is auto-discovered; no `skills` field is needed.

### Command .md files need YAML frontmatter

**Date:** 2026-03-18
**Context:** `claude plugin validate` warned about missing frontmatter.

Command files in `commands/` should start with YAML frontmatter:

```markdown
---
name: init
description: Short description of what the command does
---
```

Without it, validation passes with a warning. With it, clean pass.

______________________________________________________________________

### Marketplace cache is not auto-refreshed on install

**Date:** 2026-03-18\
**Context:** `claude plugin install sdd-project-init@ck-skills` failed with
"Plugin not found" even though `marketplace.json` on GitHub was correct.

Claude Code caches the marketplace registry at install time. Adding a new
plugin to `marketplace.json` and pushing to GitHub does not automatically
invalidate the cache.

**Fix:** After pushing a new plugin to the marketplace:

```bash
claude plugin marketplace update ck-skills
claude plugin install "<new-plugin>@ck-skills"
```

______________________________________________________________________

## Copilot CLI Plugin System

### Copilot CLI has a full plugin system — not just copilot-instructions.md

**Date:** 2026-03-18\
**Context:** Initial assumption was that Copilot only reads `.github/copilot-instructions.md`.

As of GA (February 2026), Copilot CLI supports:

- `copilot plugin marketplace add <org/repo>`
- `copilot plugin install <name>@<marketplace>`
- Reads `marketplace.json` from `.github/plugin/` **or** `.claude-plugin/` — so
  ck-skills' existing `.claude-plugin/marketplace.json` works for both tools.

**Rule:** ck-skills marketplace is shared between Claude Code and Copilot CLI.
Always test install on both tools when adding a new plugin.

______________________________________________________________________

### Gemini CLI has a native skill system (v0.25.0+)

**Date:** 2026-03-18 (updated)
**Context:** Correcting earlier misinformation about Gemini CLI's extensibility.

Gemini CLI has a robust skill system that allows installing capabilities from
GitHub repositories or local directories. Unlike Claude Code's `plugin.json`,
Gemini CLI requires a **`SKILL.md`** file at the root of the skill directory.

**Rule:** Every skill must include a `SKILL.md` file with YAML frontmatter
(`name` and `description`). The description is what Gemini uses to decide
when to activate the skill.

**Installation (from a sub-directory in a Git repo):**

```bash
gemini skills install https://github.com/kimcharli/ck-skills.git --path plugins/<skill-name>
```

**Installation (from a local directory):**

```bash
gemini skills install ./plugins/<skill-name>
```

______________________________________________________________________

### SDD Structure

### Anthropic "Agent Skills" Reference Analysis

**Date:** 2026-03-20
**Source:** [anthropics/skills](https://github.com/anthropics/skills)

Our analysis of the official Anthropic skills repository confirmed several key architectural assumptions:

- **Self-Containment**: Skills are organized into individual, isolated folders.
- **SKILL.md is King**: The mandatory entry point must have YAML frontmatter (`name`, `description`).
- **Autonomous Triggering**: Agents use the `description` to decide when to activate a skill based on user intent, moving away from explicit slash commands.
- **Universal Paths**: The 2026 industry standard for direct discovery is settling on `~/.agents/skills/` (Gemini/Copilot) and `~/.claude/skills/` (Claude).

**Impact:** This research validates our pivot to the "Full Modern" architecture and reinforces the need to prioritize natural language "Activation Intents" in our documentation.

### Full Modern (Skills-Only) Architecture

**Date:** 2026-03-20
**Context:** Pivoting from "Command Shims" to a pure "Skill" architecture for better AI-native performance.

While a "Command Shim" provided legacy slash-command support, it introduced redundant file management and clung to a deprecated directory structure. We decided to go **Full Modern**:

- **Pure Skills**: Rely exclusively on `SKILL.md` expertise and natural language activation.
- **Root Only**: All files live under `BASE_DIR/plugins/ck/<skill-name>`.
- **No Shims**: The global `commands/` folder is no longer used.

**Benefits:**

- **Future-Proof**: Aligns with the core roadmap of Claude Code and Gemini CLI.
- **Zero Pollution**: No global slash-command bloat.
- **Atomic**: Deleting a single folder removes all trace of the plugin and its expertise.

**Rule:** Always optimize the `SKILL.md` description; it is now the only way for the AI to "discover" and use your plugin.

### .markdownlint.json Normalization via Symlinks

**Date:** 2026-03-19\
**Context:** Avoiding file duplication across `python-lint-fix` and `sdd-project-init`.

To maintain a single source of truth for markdown linting standards while ensuring each plugin remains self-contained upon installation, we use symbolic links within the repository.

**The Setup:**

- The master configuration is at the project root: `.markdownlint.json`.
- Plugins (like `python-lint-fix` and `sdd-project-init`) symlink to this master file within their own directory structure (e.g., `plugins/ck/skills/python-lint-fix/tools/.markdownlint.json` → `../../../.markdownlint.json`).

**Why this works:**

- **Repository Normalization**: Only one version of the config exists in the repo.
- **Standalone Functional Integrity**: The `cp` command used in `install.sh` and `create-project.sh` follows the symlink and copies the _actual content_. This ensures that once a skill is installed or a project is initialized, it has its own independent copy of the config and does not rely on the `ck-skills` repository structure.

**Rule:** For shared configuration files across plugins, use symlinks to a root-level master file to avoid normalization issues.

### specs/ vs docs/ separation

**Date:** 2026-03-18\
**Context:** `sdd-project-init` template design.

`specs/` = AI process artifacts (requirements, design, tasks) — Claude reads/writes frequently.\
`docs/` = stable human reference — rarely updated, narrative content.\
Mixing them in `docs/` blurs the boundary and makes AI context noisier.

### Steering docs (product.md, tech.md, structure.md) are redundant with AGENTS.md

**Date:** 2026-03-18\
**Context:** ck-apstra-tool had all three from an earlier scaffold.

For solo projects, these duplicate `AGENTS.md` sections with no benefit.
Delete them and keep everything in `AGENTS.md`. Splitting only makes sense
in team settings where different people own different docs.

______________________________________________________________________

## Markdown Tables: Use Aligned Style (MD060)

**Date:** 2026-04-09\
**Context:** After enabling pre-commit with mdformat and markdownlint, table formatting
repeatedly drifted between formatter and linter expectations.

**Investigation findings:**

- `mdformat` with `mdformat-tables` pads table columns for alignment
- MD060 `compact` rejects those padded rows and raises repeated lint failures
- `markdownlint --fix` does not consistently normalize this mismatch automatically
- Keeping formatter and linter in the same table style avoids recurring commit friction

**Decision:** Changed `.markdownlint.json` MD060 style from `compact` to `aligned`:

```json
"MD060": {
  "style": "aligned"
}
```

**Rule going forward:**

- All Markdown tables in this repo use aligned style to match mdformat-tables output
- Do NOT force compact table style while mdformat-tables is enabled in pre-commit
- Keep formatter and linter policies consistent to avoid repeated MD060 failures
- This applies to all files: `docs/`, `plugins/`, `specs/`, root-level files

______________________________________________________________________

## Skill corrections

One line per correction the user made to a skill's output that applies to
any repo. A fact true for one repo goes in that repo's `## Skill bindings`
rows instead. Add the line in a commit (a PR if you do not own this repo).
An install that is not a git checkout opens an issue labelled
`skill-correction` on this repo instead. Before you commit the line or open
the issue, show the user the exact text and where it goes, and wait for an
OK. Do not put a hostname, an address, a person, a customer, a config line or
a secret in it. `skill-review` reads the lines dated
after its last run and the open issues, and changes a skill when the same
correction shows up 2 or more times. Reviewed lines stay.

Form: `- YYYY-MM-DD | <skill> | <repo> | <what was corrected> | <commit or file>`
