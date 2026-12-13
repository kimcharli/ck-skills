---
name: config-layers
description: Run device configuration as layers - a captured base (management, logins, secrets), rendered intent, rule-built overlays, and self-reverting temporary changes - where every push replaces the whole config in one commit. Use when asked to capture or find a device's base or pristine config, onboard a device, adopt whole-config push, change the base, make a temporary change, make a hand change survive a push, or explain why a push removed a line. Needs the repo's "Skill bindings" for config-layers.
---

# Config layers: base, intent, overlay, temporary

Proven on one repo and one vendor: Junos `set` format, ten devices (QFX, EX and an
SRX chassis cluster), roll-out and a hand-line removal test. Other vendors are not
verified. Read the bindings "Notes" before you trust a default here.

The running config of a device is the sum of named layers. Every push puts the whole sum
on the device in one candidate and one commit. A line that is in no layer does not
survive a push. The config stays clean, and a removal needs no hand `delete`.

| Layer | Holds | Source | Lifetime | Drift check |
| -- | -- | -- | -- | -- |
| **Base** | What the device needs before intent: management port and VR, logins, lab or vendor groups, secrets | Captured from the device: `<base file>` | Until a commit changes it | Compared |
| **Intent** | The design | Rendered: `<rendered config>` | Each render | Compared |
| **Overlay** | Extras built by a rule and kept out of intent (e.g. a test group) | `<overlay>` | Loaded by each push while the rule applies | Skipped; the rule checks it |
| **Temporary** | Experiments, fault injection, plan states | `<self-reverting commit>`, never confirmed | Minutes; the device rolls it back | Gone by the next check |

## Bindings first

Read the repo's `AGENTS.md` section `## Skill bindings` → `### config-layers`. Each
`<key>` below is a row of that table, and its "Notes" rows override the defaults here.
If the repo has no bindings for this skill, ask the user for the values the task needs.
Do not guess paths or commands.

Keys: `<owner>`, `<runner>`, `<capture>`, `<snapshot>`, `<base file>`, `<derive base>`,
`<render>`, `<rendered config>`, `<push>`, `<replace primitive>`,
`<self-reverting commit>`, `<overlay>`, `<prime>`, `<drift check>`, `<secrets policy>`,
`<decisions>`, `<record>`, `<pointer>`, `<commit>`.

**`<secrets policy>` has no default.** It says if base secrets (password hashes, keys,
SNMP communities) are tracked as captured, masked, or injected at push time. If the row
is missing, stop and ask `<owner>`. Never assume "tracked, not masked": that is an owner
ruling for a lab, not a safe default.

**Corrections.** Before you finish, if the user corrected your output, record it. A fact for this repo only goes in its `### config-layers` bindings, as a row or a "Notes" row. A lesson for any repo goes to `<skills repo>`, the git checkout this skill came from: `git -C "$SKILL_DIR" rev-parse --show-toplevel`, where `SKILL_DIR` is the base directory announced when this skill loaded. Add one line to its `docs/lessons-learned.md` `## Skill corrections` in the form shown there and commit it (a PR if you do not own its upstream). If you do not know `SKILL_DIR`, or it is not a git checkout, open an issue labelled `skill-correction` on <https://github.com/kimcharli/ck-skills> instead. Do not run the `git -C` command with an empty path: it answers for the repo you work in. Before you commit the line or open the issue, show the user the exact text and where it goes, and wait for an OK. Do not put a hostname, an address, a person, a customer, a config line or a secret in it.

## Invariants

Check each one before a push, and say which one a request would break.

1. **One push, one commit, whole config.** Under an exclusive lock: `<replace primitive>`
   (empty the candidate), load base, intent, overlay, then the self-reverting commit,
   reconnect, confirm. Never commit between the layers: a commit of the empty or partial
   candidate cuts management.
1. **No base, no push.** A device with no `<base file>` is refused. The push would remove
   its management.
1. **Every variation is intent, a rule, or temporary.** A hand change that must stay is
   made intent or a rule first (`rule-change` skill). Do not add a hand "adjustment"
   layer that is merged and kept: it brings drift back.
1. **The drift check compares the whole file.** `<drift check>` compares the running
   config with base plus intent. It skips only the overlay and lines the device writes by
   itself (e.g. a version line). Each extra line is a hand change or a stale line. Each
   missing line is a push that did not land.
1. **The base does not depend on the release.** An upgrade does not capture a new base.
   A line the device writes per release (version) is read from the device at push time,
   not kept in the base.
1. **Read the base before you commit it.** A stale or hand-made line in the capture stays
   in the base for good.

## Procedures

Every device command goes through `<runner>`. Get a "go" from `<owner>` for each device
write that the plan or chat has not approved yet. Read-only commands need no "go".

### A. Adopt the model on a site

1. Write a decision in `<decisions>` (`decision-capture` or `rule-change` skill). It
   names the layers, `<secrets policy>`, and what the drift check skips. Commit it first.
1. `<snapshot>` of the site as it runs: the recovery point.
1. Find the commit whose rendered config the devices run now (`rev`).
   `<derive base>` at `rev` gives: each running line that is not an intent line at `rev`,
   not in the overlay, and not a line the device writes by itself.
1. Read each base file. For each line, ask: is it management, login, a lab or vendor
   group, or a secret? A line that looks like design (VLAN, BGP, policy) is a stale hand
   change or `rev` is wrong. `<derive base>` should report how many intent lines at
   `rev` the device does not run. More than zero means a wrong `rev` or a device that is
   not as rendered. Fix that first.
1. Apply `<secrets policy>` to the base files. Commit the base files on their own.
1. `<render>`. Commit `<rendered config>` with the base section in it.
   Preview with no device session: `<drift check>` of the snapshot capture against
   the new files. Each device differs only by intent that is not pushed yet.
1. Push one device first (the canary), with a short self-reverting window. Check
   management, then `<drift check>`. Then push the rest.
1. Push every device again: nothing commits. A commit here means a line that the
   device changes by itself (see pitfalls).
1. `<drift check>` on a new capture of every device. Write the result in `<record>`.
   If something breaks, recover from the snapshot and fix the base, not the device.
1. Prove removal once, with `<owner>`'s go: commit one harmless hand line on one
   device, see `<drift check>` report it as the only extra line, push, see it gone.

### B. Onboard a new device

1. Put management in place with `<prime>` (or by hand on the console), then make a
   capture.
1. `<derive base>` for the device; read it (invariant 6); commit.
1. Add the device to intent, `<render>`, push with a short window, `<drift check>`.

### C. Push a change

1. Commit the intent, template or rule change, and the `<rendered config>` diff.
1. Before the push, run `<drift check>` on a fresh capture. Each extra line on the device
   will be removed by the push. List them and get `<owner>`'s word to remove them, or
   make them intent or a rule first.
1. `<push>`. An empty diff commits nothing. A load warning that is not in the bindings
   stops the push: read it before you add it to an ignore list.
1. `<drift check>` after the push.

### D. Temporary change

- Use `<self-reverting commit>` and never confirm it. The device removes it by itself,
  also when the session or the tool stops.
- Before the window starts, check that no other commit is pending and that the
  candidate is clean. A confirm by someone else in the window makes it permanent.
- To end it early, push (procedure C) or roll back. Do not delete the lines by hand.
- A change that must last longer than one window is an overlay (a rule builds it, each
  push loads it, the drift check skips it) or intent. It is never a hand change.

### E. Change the base

Rare: a new management address, a login, a lab or vendor group changes.

- Preferred: change `<base file>` in a commit, `<render>`, push (procedure C).
- If the device changed outside the repo and the change must stay: capture, run
  `<derive base>` with `rev` = the commit the device runs, read the diff, commit.
- A change that moves the management port can drop the session at commit time. Expect
  the reconnect to fail once; the self-reverting window is the safety net.

### F. Upgrade

The base does not change (invariant 5). After the upgrade, run `<drift check>`. A new
line that the release adds by default goes in the bindings "Notes" as a skip, or in the
base by a commit, with `<owner>`'s word. It never stays on the device by hand.

## Pitfalls seen

- A version line: the replace primitive removes it and no base holds it, so each push
  differs by that line alone. Read it from the device and load it back in the push.
- Clustered or chassis-HA devices can warn when the candidate is emptied (e.g. "delete
  all fabric member interfaces"). The same load puts the lines back. List the exact
  warning in the bindings, not a pattern.
- A commit that moves the management port drops the session before the reply. The old
  session can keep the exclusive lock until it times out. Kill it after the reconnect,
  then confirm.
- A candidate that is not clean, or a lock that is refused: stop. Never commit someone
  else's staged change.
- Another user's private edit session (Junos `configure private`) refuses the commit,
  also when that session is idle for days. Find it, and get `<owner>`'s go before you
  log it out.
- Some platforms write the version line back after a commit (Junos QFX, EX) and
  some do not (SRX). Test the push on each platform of the site, not one.
- `derive base` at the wrong `rev` puts old intent into the base. The intent-not-running
  count in procedure A step 4 catches it.

## Replace primitives

| Vendor | Empty and load | Self-reverting commit | Confirm |
| -- | -- | -- | -- |
| Junos (verified) | `configure exclusive`, `delete`, `load set` of all layers | `commit confirmed <min>` | `commit check` or `commit` |
| Junos, curly format | `load override` base, then `load merge` the other layers, same candidate | as above | as above |

Other vendors (Arista EOS config sessions with `rollback clean-config`, NX-OS
`configure replace`, IOS-XR `commit replace`) have the same idea. They are not verified
here. Test the primitive on a lab device before you put it in `<replace primitive>`.

## Commit

Use `<commit>`. One concern per commit, in this order: decision, base files, rendered
config, `<record>`. `git add` explicit paths. Never commit raw captures. Commit secrets
only as `<secrets policy>` says.

## Done when

- Every device on the site has a base, and `<drift check>` passes on a capture after the
  last push, or `<record>` says which device does not and why.
- No temporary change is left in an open window, or `<record>` names it.
- `<pointer>` says the state of the site and what waits for `<owner>`.
- The final message gives: the devices pushed, the drift-check result as "n of m", and
  what was not checked.
