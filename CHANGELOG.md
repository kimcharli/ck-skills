# Changelog

All notable changes to doc-review-commands will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [ck 1.13.0] - 2026-12-14

### Added

- **lab-iteration**, **lab-test-plan**, **jtac-case-draft**: an optional `<result matrix>` binding (generated file, notes file, state-declaration file, generate command, and staleness check). `lab-iteration` declares non-commit state (including release), updates and validates the matrix without silent same-combination overwrites, revises notes, stages the state-declaration file with the matrix, and proposes a matrix in a separate commit when results span two or more combinations. `lab-test-plan` reads existing combinations and lists the matrix, notes, and state declaration under Commit sequence and Verification. `jtac-case-draft` cross-checks releases, counts, and workarounds against `<result matrix>` when bound.

### Fixed

- **skill-review**: static binding checks exempt keys marked `optional` instead of flagging repos that omit them as `broken binding`.

## [python-repo-init 1.2.1] - 2026-12-12

### Security

- The skill pre-approves only its own generator (`allowed-tools: Bash(python3 "${CLAUDE_SKILL_DIR}/scripts/generate.py" *)`). It pre-approved every `python3` command before, so any Python code could run with no permission prompt in the turn that invoked the skill. The `/python-repo-init` command no longer carries a `Bash` grant of its own.

### Fixed

- The plugin `description` in `plugin.json` is the same as in `marketplace.json` again.

## [ck 1.12.0] - 2026-12-12

### Security

- **Corrections step** in the eleven skills that have it (`config-layers`, `jtac-case-draft`, `junos-image-upgrade`, `lab-iteration`, `lab-test-plan`, `meeting-recap`, `mop-live-evidence`, `mop-note`, `mop-state-audit-rule`, `mop-window-closeout`, `rule-change`): the agent shows the user the exact text and where it goes, and waits for an OK, before it commits a correction to the skills repo or opens an issue. The text holds no hostname, address, person, customer, config line or secret. With no known skill directory the agent no longer runs `git -C ""`, which answered for the repo in use.
- **skill-review**: the review checks that each bound command resolves (`command -v`) and does not run it. It ran every bound command with `--help` before, and a tool that ignores unknown flags would have run for real.

### Fixed

- **doc-review-commands**: `tools/analyzer.sh` did not start on macOS (bash 3.2 syntax error, then a bash 4 only array), and `structure` and `categorize` stopped on a config path that did not exist. It runs now, and it keeps a root `AGENTS.md` at the root instead of proposing `docs/`. New `tests/analyzer.bats`.
- **doc-review-commands**: `analyzer.sh all` changes no files, as `SKILL.md` says. It ran `markdownlint --fix` and `prettier --write` on the whole repo before. `lint` is the one subcommand that rewrites files.

### Removed

- **doc-review-commands**: `analyzer.sh` does not run `npm install -g` any more. `lint` prints the install command and stops when a tool is missing, and the QA workflow asks before an install.
- **doc-review-commands**: the `analyzer.sh` result cache in `~/.cache/doc-review` and its `cache` and `clear-cache` subcommands. The cache was not keyed by repo, so one repo's result showed in another.

## [ck 1.11.0] - 2026-12-12

### Added

- **config-layers**: run device configuration as layers (a captured base, rendered intent, rule-built overlays, self-reverting temporary changes) where every push replaces the whole config in one commit. Procedures to adopt the model, onboard a device, push, make a temporary change, change the base and upgrade; the secrets policy is a required binding with no default. Proven on 52648-space-x quincy-lab (Junos, decision 0077).

### Changed

- **lab-iteration**: the push step covers a push that replaces the whole config, not only a merge-type push.

## [ck 1.10.0] - 2026-12-11

### Added

- **Corrections step** in the ten skills that read `## Skill bindings` (`jtac-case-draft`, `junos-image-upgrade`, `lab-iteration`, `lab-test-plan`, `meeting-recap`, `mop-live-evidence`, `mop-note`, `mop-state-audit-rule`, `mop-window-closeout`, `rule-change`): when the user corrects the output, the agent records it in the repo's bindings (one repo) or in the skills repo the skill came from (any repo), with an issue labelled `skill-correction` as the fallback for installs that are not a git checkout.

### Changed

- **skill-review**: finds the skills repo from the installed skill, reads `docs/skill-consumers.md` by remote URL, and reads open `skill-correction` issues when `gh` is available.
- `docs/skill-consumers.md` lists repos by git remote URL instead of local paths.

### Fixed

- **network-topology-svg**: the `preview.py` command in step 4 had `<dir>` mangled into `<dir >` by mdformat; the arguments are quoted now.

## [ck 1.9.0] - 2026-12-11

### Changed

- **skill-review**: reads the project repos from `docs/skill-consumers.md` instead of asking which folders to search, checks that each listed repo still has its binding tables, and reads corrections from the new `## Skill corrections` section of `docs/lessons-learned.md`.

## [ck 1.8.1] - 2026-11-25

### Fixed

- **sdd-project-init**: `create-project.sh` now escapes `|` in flag values. A `|` in `--purpose` or another value used to break the sed substitution, or inject sed flags.

## [ck 1.8.0] - 2026-11-25

### Added

- **mop-live-evidence**: Write and run read-only ad-hoc live evidence capture scripts (`collect.py`) feeding `mop-note` evidence ledgers.
- **mop-note**: Write or update evidence-backed network operational notes, outage analyses, post-mortems, and bespoke cutover MOP notes.
- **mop-state-audit-rule**: Add a new state collector item and declarative audit rule with decision record, specs, and tests.
- **mop-window-closeout**: Post-maintenance-window reconciliation workflow (archive pull, compare, pinning, topology rebuild, findings, pointer refresh).
  These four read repo-specific paths and commands from the repo's `AGENTS.md` `## Skill bindings` table.
- **network-topology-svg**: Draw hand-placed SVG network topologies with interface tags, matching cable lists, and a Quick Look preview helper (`scripts/preview.py`).
- **securecrt-session**: List, create, or update SecureCRT `.ini` sessions via `scripts/crt_session.py`.

## [ck 1.7.0] - 2026-11-25

### Added

- **lab-iteration**: Roll a rendered change out to a lab, run a numbered test iteration, record the result.
- **rule-change**: Owner ruling to decision record, rule-catalogue entry and implementation in three commits.
- **lab-test-plan**: Write, run and close a lab experiment plan before any test that changes device state.
- **junos-image-upgrade**: Upgrade or downgrade Junos on lab devices and record the release steps.
- **meeting-recap**: File a pasted meeting recap verbatim and carry its action items into the to-do list.
- **jtac-case-draft**: Draft or update a vendor (JTAC) case from lab evidence.
  These six read their repo-specific paths and commands from the repo's
  `AGENTS.md` `## Skill bindings` table.
- **skill-review**: Evidence-based periodic review and revision of agent skills; log in `docs/skill-reviews.md`.
- **docs/skill-reviews.md**: review log used by `skill-review`.

## [ck 1.6.0] - 2026-11-03

### Changed

- **Self-contained skill paths**: `python-lint-fix`, `sdd-project-init`,
  `doc-review-commands` and `agents-md` now run their bundled scripts and
  templates from the skill's own directory, so they work when installed
  outside this repo (e.g. `~/.agents/skills/`).
- **`sdd-git-commit`**: follows the repo's own `AGENTS.md` rules first, uses
  the repo's existing task and session files, adds CHANGELOG entries only for
  user-visible changes, re-stages only already-staged files after a formatter
  (no `git add -u`), and no longer amends or pushes unasked.
- **`doc-review-commands`**: lists all seven workflows as files to read,
  including `quick` and `help`.
- **`python-lint-fix`**: one way to run pre-commit (`uvx pre-commit`).
- **Descriptions**: rewrote the `sdd-git-commit`, `sdd-project-init`,
  `doc-review-commands` and `python-lint-fix` descriptions so they say when to
  use each skill.

## [ck 1.5.0] - 2026-10-27

### Added

- **`agents-md` global `AGENTS.md` template**: added
  `plugins/ck/skills/agents-md/templates/global-AGENTS.md`, merging
  [Ponytail](https://github.com/dietrichgebert/ponytail/blob/main/AGENTS.md)'s
  lazy-senior-developer / smallest-complete-change rules with global verification,
  safety, git, STE-style communication, and `uv`/`mise` defaults, and wired
  `plugins/ck/skills/agents-md/SKILL.md` and `docs/global-repo-docs/sharing-global-agents.md`
  to reference it.

## [ck 1.4.0] - 2026-10-18

### Added

- **`agents-md` skill**: audits, splits, and wires up global (`~/.agents/AGENTS.md`)
  and repo-level `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, and
  `.github/copilot-instructions.md` files using the 5-layer context hierarchy and
  6-step placement sieve from `docs/global-repo-docs/`.

## [ck 1.3.0] - 2026-10-18

### Added

- **`ste-procedure` skill**: writes and revises operational procedures (MOPs,
  runbooks, change, cutover, and rollback plans) in Simplified Technical English
  style based on ASD-STE100. Enforces short imperative steps, cautions before the
  step, a measurable `Expected:` result and `If not:` action per step, abort
  criteria, and rollback. Not certified STE100: the official dictionary is not
  checked.

## [python-repo-init 1.2.0] - 2026-09-02

Backported from the conventions proven in the `46137-darden-l3-prep` project
repo, which ran this scaffold in anger and diverged in four useful ways.

### Added

- **`templates/specs/project.md`** — repo map, improvement routing, and a
  concrete escalation threshold, split out of `AGENTS.md`. Keeps the
  always-loaded file purely behavioral instead of spending its line budget on
  a directory listing.
- **`templates/specs/improvements.md`** — append-only improvement-proposal log
  with an agent-proposes / human-decides protocol: four named triggers, max
  three proposals per session, agents never change a status, and rejected
  entries stay permanently so the same proposal is not made twice.
- **`AGENTS.md` Output Discipline section** — enforceable budgets (per user
  request, not per step): edit-never-rewrite with a 30% threshold, silence
  between tool calls, no preamble, a 4-sentence prose budget that counts
  headers and bullets, a 3-line risk cap, and a fixed closing-report shape.
- **`AGENTS.md` Improvement Proposals section** — propose-never-apply, with
  acceptance explicitly not constituting authorization to apply.
- **Symlinked tool pointers, opt-in.** `check_repo_conventions.py` check 3 now
  exempts a pointer that is a symlink to `AGENTS.md` from the thinness and
  must-reference rules and validates its link target instead. Previously such
  a repo passed locally (where `git show :path` yields the link target) but
  failed in CI (where the checkout dereferences to a 90-line file) — a silent
  local/CI split. `generate.py` now preserves symlinks in `templates/` rather
  than dereferencing them into duplicate files.

### Fixed

- **Sibling-manifest provenance escape hatch now actually works.**
  `specs/workflow.md` Section 5a has always documented `<file>.manifest.yaml`
  as the provenance carrier for formats that cannot hold an inline `#` comment
  (binary, or a CSV whose first line a strict importer reads as the column
  header), but `check_repo_conventions.py` never implemented it and rejected
  those files unconditionally. Spec/code drift, closed.

### Changed

- `AGENTS_MD_MAX_LINES` 70 → 90. The added content is behavioral; the repo-map
  content that used to consume the budget moved to `specs/project.md`.

## [Unreleased] - 2026-07-10

### Changed

- **BREAKING: Consolidated 5 flat-form plugins into a single `ck` umbrella plugin**:
  `python-lint-fix`, `sdd-project-init`, `doc-review-commands`, `sdd-git-commit`, and
  `skill-builder` moved from independent top-level plugins (`plugins/<name>/`) into
  `plugins/ck/skills/<name>/`, matching the nested `skills/<name>/SKILL.md` layout
  Anthropic's plugin docs recommend for plugins that bundle more than one skill.
  `python-repo-init` is unaffected and remains a standalone plugin.
- **`marketplace.json`**: removed the 5 old plugin entries; added a single `ck` entry
  (`source: ./plugins/ck`). Existing installs of the 5 individual plugin names will no
  longer resolve — reinstall via `claude plugin install ck@ck-skills` (or the Copilot
  CLI equivalent).
- Dropped each moved skill's per-skill `install.sh`/`uninstall.sh`/`.claude-plugin/`
  (superseded by the shared `plugins/ck/.claude-plugin/plugin.json`); manual install is
  now a plain copy into `~/.claude/skills/<name>`.
- Updated root `README.md` (Available Skills table, install instructions for all three
  CLIs, repository structure diagram, uninstall instructions, contributing guide) to
  reflect the new layout.

### Added

- **python-repo-init Plugin (1.0.0)**: New plugin that scaffolds a Python repo pre-wired with spec-first, agent-agnostic workflow governance (AGENTS.md + thin per-tool pointers, `specs/` session handoff via NEXT.md, stdlib-only pre-commit convention guard + CI, uv/mise tooling with adjustable `--python` version, lifecycle-staged `data/` layout). Registered in marketplace; skill lives at `skills/python-repo-init/` per Claude Code plugin layout; `/python-repo-init` command included. Author defaults to `git config user.name`; generator is cwd-independent and reports `--force` overwrites.

## [Unreleased] - 2026-04-09

### Added

- **pre-commit Integration**: Added `.pre-commit-config.yaml` with ruff, ruff-format, mdformat (GFM/frontmatter/tables/shfmt plugins), markdownlint (`--fix`), and pytest (pre-push stage).
- **CI Workflow**: Added `.github/workflows/pre-commit.yml` (dormant; `workflow_dispatch` only until activated).
- **Analysis Doc**: Added `docs/pre-commit-integration-analysis.md` comparing ruff/pre-commit options.

### Changed

- **`lint-fix.sh` Refactored**: Repurposed from a lint runner to an environment health checker; verifies uv, pre-commit, git hook installation, `.pre-commit-config.yaml` presence, and markdownlint version (≥ 0.45.0).
- **`python-lint-fix` SKILL.md**: Updated to reflect pre-commit as primary gate; lint-fix.sh described as health checker.
- **`AGENTS.md`**: Updated AI Agent Workflow section to use `uv run pre-commit install` and reference lint-fix.sh as environment verifier.
- **MD060 Policy**: Finalized `.markdownlint.json` MD060 style as `aligned` to match `mdformat-tables` behavior and avoid recurring table-style conflicts.
- **Marketplace/Plugin Versioning**: Bumped marketplace package version to `1.0.1` and `python-lint-fix` plugin version metadata to `1.1.0`.

### Fixed

- **MD060 Errors**: Fixed table separator rows across `docs/pre-commit-integration-analysis.md` to comply with compact style.

## [Unreleased]

### Fixed

- **Skill Metadata**: Reverted `SKILL.md` files to standard YAML frontmatter to fix Gemini CLI installation regression.

### Added

- **Dynamic Installation Paths**: Updated all `install.sh` and `uninstall.sh` scripts to automatically detect and support `~/.agents` (Gemini CLI) and `~/.claude` (Claude Code) base directories.
- **Automated Path Patching**: Implemented `perl`-based automated patching of hardcoded `~/.claude` references in `.md`, `.json`, and `SKILL.md` files during installation to match the actual installation path.
- **Generic CLI Support**: Standardized success and usage messages to be tool-agnostic, supporting a wider range of AI CLI runners.
- **Automated Validation**: Created `validate-skill.sh` to ensure `SKILL.md` files remain compliant with Gemini CLI requirements.

### Planned

- Diagram generation sub-command
- Multi-language template support
- CI/CD integration mode

## [1.0.0] - 2025-10-24

### Added

- Initial release of modular documentation system
- 6 core commands: main, analyze, core, sdd, qa, help
- External bash analyzer tool for instant analysis
- Pattern-based file categorization system
- SDD (Specification-Driven Development) support
- Quality validation with 7-category scoring
- Professional documentation templates
- Installation and uninstallation scripts
- Comprehensive documentation and examples

### Performance

- 88% token reduction vs monolithic commands
- 70% faster execution with focused sub-commands
- Sub-second analysis with external tools

### Architecture

- Modular folder structure
- Self-contained system (commands + config + tools)
- Dual tool path support (local + global)
- Progressive disclosure pattern
- Zero external dependencies (bash only)

[1.0.0]: https://github.com/kimcharli/doc-review-commands/releases/tag/v1.0.0
[unreleased]: https://github.com/kimcharli/doc-review-commands/compare/v1.0.0...HEAD
