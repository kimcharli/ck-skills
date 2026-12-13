# Tasks

> **Status**: APPROVED
> **Requires**: `specs/design.md` APPROVED
> **Last updated**: 2026-12-12

______________________________________________________________________

## Rules

- Tasks are executed in order unless marked `[parallel]`
- Commit after EACH task using Conventional Commits (`feat(scope): <title>`),
  with `Task: TN` in the body
- Mark `[x]` before committing
- If a task reveals new requirements → STOP, update `specs/requirements.md` first

______________________________________________________________________

## Task List

### Phase 1: Foundation

- [x] **T01** — Project scaffold `[no deps]`
- [x] **T02** — Initial README and documentation `[deps: T01]`
- [x] **T03** — Standardized Markdown lint configuration `[deps: T01]`

### Phase 2: Skills Development

- [x] **T04** — Implement `sdd-project-init` `[deps: T01]`
- [x] **T05** — Implement `python-lint-fix` `[deps: T01]`
- [x] **T06** — Implement `sdd-git-commit` `[deps: T01]`

### Phase 3: Project Governance

- [x] **T07** — Create `specs/` directory and initial spec files `[deps: T01]`
- [x] **T08** — Create `AGENTS.md` for consistent project constitution `[deps: T07]`

### Phase 4: Cross-Runner Compatibility

- [x] **T09** — Dynamic base directory detection in `install.sh` `[deps: T04, T05, T06]`
- [x] **T10** — Implement automated path patching (`~/.claude` → dynamic) `[deps: T09]`
- [x] **T11** — Dynamic uninstallation logic in `uninstall.sh` `[deps: T09]`

### Phase 5: Full Modern Architecture (Skills-Only)

- [x] **T12** — Refactor `install.sh` to use `skills/` root only `[deps: T09]`
- [x] **T13** — Remove global `commands/` shims from all plugins `[deps: T12]`
- [x] **T14** — Update `uninstall.sh` to reflect new directory structure `[deps: T11, T12]`
- [x] **T15** — Update READMEs and usage docs to focus on natural language `[deps: T13]`
- [x] **T16** — Implement automatic symlinking for Claude discovery in `install.sh` `[deps: T12]`
- [x] **T17** — Verify autonomous activation via `SKILL.md` in Gemini/Claude `[deps: T12]`
- [x] **T18** — Implement `docs/agents/AGENTS-gemini.md` with strict SDD "Two-Commit" workflow `[deps: T08]`

### Phase 6: Quality Automation

- [x] **T19** — Migrate to pre-commit Option A workflow `[deps: T05, T18]`
- [x] **T25** — Sync pre-commit hooks with 49415-neu (ruff v0.17.5, JSON/key/large-file checks, BATS pre-push) and fix the ruff findings it surfaces `[deps: T19]`

### Phase 7: Governance Maintenance

- [x] **T20** — Refresh `AGENTS.md`: current structure, gate scope, dedupe conventions; gitignore `graphify-out/` `[deps: T08]`
- [x] **T21** — Add plugin architecture, testing loop, Definition of Done, and Conventional Commits rule to `AGENTS.md` `[deps: T20]`
- [x] **T22** — Fix stale script path in `tests/create-project.bats` after the plugin consolidation `[deps: T04]`
- [x] **T23** — Run `bats tests/` in CI on every push and PR `[deps: T22]`
- [x] **T26** — Fix `create-project.sh` `sed_escape` to escape the `|` delimiter (a `|` in a flag value broke or injected into the sed command) `[deps: T22]`

### Phase 8: Tool-Neutral Install

- [ ] **T24** — Installer for `~/.agents/skills/<name>/` (copy default, `--link`, per-tool symlinks, self-contained skill paths) per design Decision 4 `[deps: T16]`

### Phase 9: Skill Audit Fixes

- [x] **T27** — `doc-review-commands` `analyzer.sh`: `all` changes no file, no `npm install -g`, no cache shared between repos, runs on bash 3.2; add `tests/analyzer.bats` (`specs/skill-audit-fixes-plan-2026-12-12.md` item 2) `[deps: T23]`

______________________________________________________________________

## Completed

- **T01** — Project scaffold
- **T02** — Initial README and documentation
- **T03** — Standardized Markdown lint configuration
- **T04** — Implement `sdd-project-init`
- **T05** — Implement `python-lint-fix`
- **T06** — Implement `sdd-git-commit`
- **T07** — Create `specs/` directory and initial spec files
- **T08** — Create `AGENTS.md` for consistent project constitution
- **T09** — Dynamic base directory detection in `install.sh`
- **T10** — Implement automated path patching
- **T11** — Dynamic uninstallation logic in `uninstall.sh`
- **T12** — Refactor `install.sh` to use `skills/ck/` root only
- **T13** — Remove global `commands/` shims from all plugins
- **T14** — Update `uninstall.sh` to reflect new directory structure
- **T15** — Update READMEs and usage docs to focus on natural language
- **T16** — Implement automatic symlinking for Claude discovery
- **T17** — Verify autonomous activation via `SKILL.md`
- **T18** — Implement `docs/agents/AGENTS-gemini.md` with strict SDD "Two-Commit" workflow
- **T19** — Migrate to pre-commit Option A workflow
- **T20** — Refresh `AGENTS.md` and gitignore `graphify-out/`
- **T21** — `AGENTS.md`: architecture, testing, Definition of Done, commit style
- **T22** — Fix stale script path and work/ wipe in `tests/create-project.bats`
- **T23** — Run BATS in CI (`.github/workflows/bats.yml`)
- **T25** — Sync pre-commit hooks with 49415-neu; fix surfaced ruff findings
- **T26** — Escape `|` in `create-project.sh` sed substitution
- **T27** — `analyzer.sh`: read-only `all`, no global install, no shared cache, runs on bash 3.2; `tests/analyzer.bats`

______________________________________________________________________

_No code changes without a task entry above_
