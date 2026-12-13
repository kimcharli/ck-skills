# ck-skills

**A marketplace of production-ready skills for Claude Code and GitHub Copilot CLI.**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude-Code-blue)](https://claude.ai/code)
[![GitHub: kimcharli/ck-skills](https://img.shields.io/badge/GitHub-ck--skills-black)](https://github.com/kimcharli/ck-skills)

______________________________________________________________________

## Available Skills

| Plugin | Skill | Description | Activation Intent |
| -- | -- | -- | -- |
| **ck** | sdd-project-init | Bootstrap a new non-Python project with Spec-Driven Development structure | "initialize a new project" |
| **ck** | doc-review-commands | Keep documentation in sync with code changes | "review my documentation" |
| **ck** | sdd-git-commit | Professional SDD Git commit workflow | "commit my changes" |
| **ck** | python-lint-fix | Auto-fix and format Python and Markdown code | "fix/lint my code" |
| **ck** | plan-doc | Plan-first workflow for multi-item change batches (committed plan doc before execution) | "plan first" / "create a plan doc" |
| **ck** | decision-capture | Commit a mid-session design decision to specs before any implementation code | "capture this decision" |
| **ck** | session-close | End-of-session handoff: refresh the NEXT pointer, append the dated log entry | "close session" / "wrap up" |
| **ck** | ste-procedure | Write MOPs, runbooks, and change procedures in Simplified Technical English style | "write a MOP" / "write a runbook" |
| **ck** | agents-md | Audit, split, and wire up global (`~/.agents/AGENTS.md`) and repo `AGENTS.md` files | "audit AGENTS.md" / "check global agents setup" |
| **ck** | lab-iteration | Roll a rendered change out to a lab, run a numbered test iteration, record the result | "run an iteration" / "push to the lab" |
| **ck** | config-layers | Run device config as layers (base, intent, overlay, temporary); each push replaces the whole config | "capture the base" / "why did the push remove X" |
| **ck** | rule-change | Owner ruling to decision record, rule-catalogue entry and implementation in three commits | "make it a rule" |
| **ck** | lab-test-plan | Write, run and close a lab experiment plan before any test that changes device state | "plan a test" / "is it viable" |
| **ck** | junos-image-upgrade | Upgrade or downgrade Junos on lab devices and record the release steps | "upgrade the leaves to <release>" |
| **ck** | meeting-recap | File a pasted meeting recap verbatim and carry its action items into the to-do list | "add the recap" |
| **ck** | jtac-case-draft | Draft or update a vendor (JTAC) case from lab evidence | "draft a JTAC case" |
| **ck** | skill-review | Evidence-based periodic review and revision of agent skills | "review my skills" |
| **ck** | mop-live-evidence | Write and run read-only ad-hoc live evidence capture scripts for routers | "capture live evidence" / "probe routing" |
| **ck** | mop-note | Write or update evidence-backed network operational notes and post-mortems | "write a MOP note" / "document outage" |
| **ck** | mop-state-audit-rule | Add a state collector item and corresponding declarative audit rule | "add a state item" / "add an audit rule" |
| **ck** | mop-window-closeout | Post-maintenance-window reconciliation, pinning, and findings closeout | "close out the window" / "verify cutover" |
| **ck** | network-topology-svg | Draw a hand-placed SVG network topology with interface tags and cable list | "draw a topology SVG" |
| **ck** | securecrt-session | List, create, or update SecureCRT `.ini` sessions | "add a SecureCRT session" |
| **python-repo-init** | python-repo-init | Scaffold a new Python repo with spec-first, agent-agnostic workflow governance | "init a python repo" |

______________________________________________________________________

## Installation

Claude Code, GitHub Copilot CLI, and Gemini CLI are supported.

### Add the marketplace (one-time)

**Claude Code:**

```bash
claude plugin marketplace add https://github.com/kimcharli/ck-skills
```

**Copilot CLI:**

```bash
copilot plugin marketplace add kimcharli/ck-skills
```

**Gemini CLI:**
Gemini CLI uses a skill-based system. You can install individual skills directly from this repository.

### Install individual skills

**Claude Code:**

```bash
claude plugin install ck@ck-skills
claude plugin install python-repo-init@ck-skills
```

**Copilot CLI:**

```bash
copilot plugin install ck@ck-skills
copilot plugin install python-repo-init@ck-skills
```

**Gemini CLI:**

```bash
gemini skills install https://github.com/kimcharli/ck-skills.git --path plugins/ck/skills/sdd-project-init
gemini skills install https://github.com/kimcharli/ck-skills.git --path plugins/ck/skills/doc-review-commands
gemini skills install https://github.com/kimcharli/ck-skills.git --path plugins/ck/skills/sdd-git-commit
gemini skills install https://github.com/kimcharli/ck-skills.git --path plugins/ck/skills/python-lint-fix
gemini skills install https://github.com/kimcharli/ck-skills.git --path plugins/python-repo-init/skills/python-repo-init
```

### Install directly from repo (no marketplace registration)

```bash
claude plugin install kimcharli/ck-skills
# or
copilot plugin install kimcharli/ck-skills
# or for Gemini (all skills in plugins folder)
gemini skills install https://github.com/kimcharli/ck-skills.git --path plugins
```

### Manual install (local clone)

```bash
git clone https://github.com/kimcharli/ck-skills.git
cd ck-skills
# ck skills (sdd-project-init, doc-review-commands, sdd-git-commit, python-lint-fix,
#            plan-doc, decision-capture, session-close, ste-procedure, agents-md,
#            lab-iteration, rule-change, lab-test-plan, junos-image-upgrade,
#            meeting-recap, jtac-case-draft, skill-review, mop-live-evidence,
#            mop-note, mop-state-audit-rule, mop-window-closeout,
#            network-topology-svg, securecrt-session, config-layers):
cp -r plugins/ck/skills/<name> ~/.claude/skills/<name>
# python-repo-init:
cp -r plugins/python-repo-init/skills/python-repo-init ~/.claude/skills/python-repo-init
```

> **Troubleshooting:** If install fails with "Plugin not found" after adding a
> new plugin, the marketplace cache may be stale. See [docs/troubleshooting.md](docs/troubleshooting.md).

______________________________________________________________________

## Quick Start by Skill

All skills are **AI-Native**. You don't need to remember slash commands; just tell the tool what you want to do.

### sdd-project-init — Bootstrap a new SDD project

> "initialize a new project with SDD"

Runs a 7-question interview, then generates a fully populated project with
`AGENTS.md` (the AI constitution), `specs/`, and `docs/`.

### doc-review-commands — Keep docs in sync

> "review my documentation and update the changelog"

Or more focused:

> "update SDD specs for the new feature"
> "run a documentation QA check"

______________________________________________________________________

## Repository Structure

```
ck-skills/
├── .claude-plugin/
│   └── marketplace.json              # Registry — read by Claude Code + Copilot CLI
├── plugins/
│   ├── ck/                           # Umbrella plugin bundling 5 skills
│   │   ├── .claude-plugin/
│   │   │   └── plugin.json           # Plugin manifest (metadata only)
│   │   ├── README.md
│   │   └── skills/
│   │       ├── sdd-project-init/     # SDD project bootstrapper
│   │       │   ├── commands/         # Skill command files
│   │       │   ├── template/         # Model file tree for generated projects
│   │       │   ├── tools/            # create-project.sh
│   │       │   ├── manifest.json     # Gemini/Copilot skill metadata
│   │       │   └── README.md
│   │       ├── doc-review-commands/  # Documentation management
│   │       │   ├── commands/
│   │       │   ├── tools/
│   │       │   ├── config/
│   │       │   ├── manifest.json
│   │       │   └── README.md
│   │       ├── sdd-git-commit/       # Git commit workflow
│   │       │   ├── commands/
│   │       │   ├── manifest.json
│   │       │   └── README.md
│   │       └── python-lint-fix/      # Lint automation
│   │           ├── commands/
│   │           ├── tools/
│   │           ├── manifest.json
│   │           └── README.md
│   └── python-repo-init/             # Python repo scaffolder (standalone plugin)
│       ├── .claude-plugin/
│       │   └── plugin.json
│       └── skills/
│           └── python-repo-init/
├── docs/
│   ├── lessons-learned.md            # Non-obvious findings and decisions
│   ├── skill-consumers.md            # Repos that bind ck skills
│   └── troubleshooting.md            # Install failures and fixes
├── README.md
└── CHANGELOG.md
```

______________________________________________________________________

## Compatibility

| Tool | Marketplace install | Direct install | Notes |
| -- | -- | -- | -- |
| **Claude Code** | ✅ `claude plugin marketplace add` | ✅ `claude plugin install owner/repo` | Full support |
| **Copilot CLI** | ✅ `copilot plugin marketplace add` | ✅ `copilot plugin install owner/repo` | Full support |
| **Gemini CLI** | ❌ No marketplace yet | ✅ `gemini skills install repo --path p/skill` | Full support |

______________________________________________________________________

## Docs

- [Lessons Learned](docs/lessons-learned.md) — non-obvious findings, gotchas, decisions
- [Skill consumers](docs/skill-consumers.md) — repos that bind ck skills, read by skill-review
- [Troubleshooting](docs/troubleshooting.md) — install failures and fixes

______________________________________________________________________

## Uninstall

```bash
# Claude Code
claude plugin uninstall ck
claude plugin uninstall python-repo-init

# Copilot CLI
copilot plugin uninstall ck
copilot plugin uninstall python-repo-init

# Manual
rm -rf ~/.claude/skills/<name>
```

______________________________________________________________________

## Contributing

Contributions welcome.

**Create and review skills with
[skill-creator](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/skill-creator/skills/skill-creator).**
Use it to draft a new skill, to review an existing one before a release, and
to test its `description` triggering. Install it in Claude Code with
`/plugin install skill-creator@claude-plugins-official`.

To add a new skill:

1. Small, general-purpose skill? Add `plugins/ck/skills/<your-skill>/` (`SKILL.md`, `commands/`, and any `tools/`/`docs/` it needs) alongside the existing bundled skills.
1. Skill needs its own bundled generator/templates or independent versioning? Create a standalone plugin at `plugins/<your-skill>/` with its own `.claude-plugin/plugin.json`, following the `python-repo-init` structure.
1. Add `manifest.json` (Gemini/Copilot skill metadata)
1. Register in `.claude-plugin/marketplace.json` (new standalone plugins only — skills added to `ck` don't need a separate entry)
1. Clear local cache and test install on both Claude Code and Copilot CLI
1. Submit a pull request

______________________________________________________________________

## License

MIT — see [LICENSE](LICENSE)

______________________________________________________________________

## Recommended Tools for AI Agents

To maximize the efficiency of AI agents (Claude Code, Copilot CLI, Gemini CLI, etc.), it is highly recommended to install the following tools:

- **[tokensave](https://github.com/aovestdipaperino/tokensave)**: Provides instant semantic results from a pre-built knowledge graph, making codebase analysis significantly faster and more token-efficient.
- **codebase-memory-mcp**: Provides persistent, long-term memory for your codebase across sessions, helping agents remember architectural decisions, previous bug fixes, and project-specific conventions.
- **[caveman](https://github.com/JuliusBrussee/caveman)**: An extension offering ultra-compressed communication modes and skills (like `caveman-review`, `caveman-commit`, and `cavecrew`) to drastically reduce token usage while preserving technical accuracy.
- **[modern-web-guidance](https://developer.chrome.com/docs/modern-web-guidance)**: Google Chrome's skill that keeps agents current on web best practices (HTML, CSS, client-side JS) instead of relying on outdated training data. Install with `npx modern-web-guidance@latest install`.
- **[pre-commit](https://pre-commit.com/)**: Essential for maintaining code quality. Combined with **[Ruff](https://github.com/astral-sh/ruff)** for Python, it allows agents to automatically fix linting and formatting issues before committing, ensuring a clean and consistent codebase.

______________________________________________________________________

**Links:** [GitHub](https://github.com/kimcharli/ck-skills) · [Issues](https://github.com/kimcharli/ck-skills/issues) · [Discussions](https://github.com/kimcharli/ck-skills/discussions)
