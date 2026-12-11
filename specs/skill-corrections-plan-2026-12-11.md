# Plan: skill corrections from any repo and any user (2026-12-11)

Status: approved by ckim on 2026-12-11 ("go", both defaults). Executes this
session.

## Context

ck 1.9.0 added `docs/skill-consumers.md` and a `## Skill corrections` log, and
a rule in ckim's personal `~/.config/.agents/AGENTS.md` to record corrections.
That does not reach collaborators, and Zed does not read that file
(it reads `~/.config/zed/AGENTS.md`). The consumer list also holds paths that
only work on ckim's machine. ckim wants the skills used in other repos and by
other people, with the skills repo named by role, not by a personal path.

## Scope rulings

- `<skills repo>` is resolved from the installed skill:
  `git -C "$SKILL_DIR" rev-parse --show-toplevel`. No environment variable
  (dropped by design: every collaborator would have to set it).
- Not a git checkout (a marketplace install or a copy): open an issue labelled
  `skill-correction` on `https://github.com/kimcharli/ck-skills`. A fork edits
  that URL.
- Collaborators send corrections as a PR that adds a line to the log (default
  1). Issues are only the fallback above.
- `docs/skill-consumers.md` stays one shared list, keyed by git remote URL
  (default 2). Each reviewer maps a URL to a local checkout.
- No new skill for corrections (dropped by design: a skill loads on a matching
  request, and "the user corrected the output" is not a request).

## Items to execute

1. **Corrections step in the 10 skills that read bindings**:
   `plugins/ck/skills/{jtac-case-draft,junos-image-upgrade,lab-iteration,lab-test-plan,meeting-recap,mop-live-evidence,mop-note,mop-state-audit-rule,mop-window-closeout,rule-change}/SKILL.md`.
   Add one paragraph at the end of `## Bindings first`: record the correction
   in the repo's bindings (one repo) or in `<skills repo>` (any repo), with
   the `<skills repo>` rule above.
1. **`plugins/ck/skills/skill-review/SKILL.md`**: define `<skills repo>` the
   same way; step 2 "Corrections" also reads open `skill-correction` issues
   when `gh` is available; step 1 maps consumer URLs to local checkouts.
1. **`docs/skill-consumers.md`**: key by remote URL.
1. **`docs/lessons-learned.md` `## Skill corrections`**: say who writes there
   (a commit or a PR) and the issue fallback.
1. **`plugins/ck/skills/network-topology-svg/SKILL.md` line 69**: mdformat
   turned `<dir>/topology.svg` into `<dir >/topology.svg`. Quote the
   arguments.
1. **Release**: ck 1.10.0 in `plugins/ck/.claude-plugin/plugin.json` and
   `.claude-plugin/marketplace.json`; `CHANGELOG.md`.
1. **52648-space-x `AGENTS.md` `## Skill bindings`**: replace the personal path
   with the ck-skills URL.
1. **`~/.config/.agents/AGENTS.md`**: remove the `## Skills` section (the
   skills carry the rule now).

## Parked / deferred

- Reverse pointer in `49415-neu/AGENTS.md`: not approved; ckim decides.
- The `skill-correction` label does not exist on GitHub yet; the first issue,
  or ckim, creates it.

## Commit sequence

1. ck-skills: `docs(specs): plan for skill corrections from any repo and user`
1. ck-skills: `feat(ck): skills record corrections to the skills repo they came from (ck 1.10.0)` (items 1–4, 6)
1. ck-skills: `fix(ck): quote the preview.py arguments in network-topology-svg` (item 5, in the 1.10.0 CHANGELOG)
1. 52648-space-x: `docs(agents): name ck-skills by URL in Skill bindings` (item 7)
1. `~/.config`: `docs(agents): drop the Skills section, the skills carry it` (item 8)

## Verification

- `uvx pre-commit run --files <changed files>` passes in ck-skills, and no
  unrelated lines change.
- `grep -c "skill-correction" plugins/ck/skills/*/SKILL.md` is 1 or more for
  each of the 10 skills and for `skill-review`, and 0 for the rest.
- `git -C ~/.agents/skills/lab-iteration rev-parse --show-toplevel` prints the
  ck-skills checkout.
- Frontmatter guard passes; no `description` changes.
