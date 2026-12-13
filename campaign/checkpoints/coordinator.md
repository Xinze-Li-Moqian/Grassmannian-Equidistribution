# Coordinator checkpoint: Theorem 1.1 campaign

## Update 2026-12-13 ~17:08 EST (chat coordinator)
The chat coordinator now holds run_cef001381d97; the terminal coordinator has stopped. See the hand-written notes in
campaign/STATUS.md for this session's freezes, the adopted orchestrator drafts, the open owner question q1213-170556
(geometry lead close and free slot) and what is in flight. The text below is the earlier handover and is partly superseded
(geometry is complete; the six definitions and GE-D2-index are done).

# (earlier) Coordinator checkpoint: Theorem 1.1 campaign (handover to the chat coordinator, 2026-12-13 ~17:05 EST)

Written by the terminal coordinator (Claude Opus 5.5 medium, terminal term_d88376a5-96ca-4418-b300-bb3786eeaae5), which
coordinated from about 16:30 EST. Owner decision (recorded): the coordinator moves to an Orca chat ("coordinator要用chat";
"Patch the skill to allow a chat coordinator, then hand over"). The Math Verification bot is the owner relay only.

## Take over
1. `orca orchestration run-use --id run_cef001381d97 --json` (paper Run; leads and reviewers report here).
2. Read `campaign/STATUS.md` (generated facts plus coordinator notes), this file, and `formalization.json`.
3. Read all mail in full: `orca orchestration check` (never truncate it).
Skill: `/Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization`. Do not modify it; record frictions as
`skill_issue`.

## Layout and standing owner rules
- Repo `~/Documents/AI4Math/Grassmannian-Equidistribution`, branch `formalize-thm11`. Never push, never touch `main`.
- `formalization.json`, `blueprint/` and `campaign/` are at the repo root. The Lean project is `formalization_Yangyang/`, which
  depends by path on `../formalization` (the strict library: never edit it).
- Run `campaign_ops.py` and `integration_check.py` from the root. Run `check_blueprint.py` from `formalization_Yangyang` with
  `--root ../blueprint`.
- **Everyone runs in the project folder**:
  `--worktree 'id:d52e0e35-4b54-4035-838d-8add9d608d74::/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution'`;
  leads use `--worktree current`. Commit only owned paths, by pathspec. Leads have uncommitted work in the shared checkout:
  never `git add -A` or commit `blueprint/` wholesale, and stage only your own hunks (`git apply --cached` of a diff against
  HEAD works).
- iMac: 16 GB. Per-file compiles only, at most about three concurrent Lean processes, no full or parallel builds. Complete
  verification runs on CRC (see the old checkpoint text in git history, `git show ffc583d4e:campaign/checkpoints/coordinator.md`,
  for the herdr/CRC details). `verification.setup` is still `pending`.
- The owner authorized (q1213-163935) a targeted iMac build writing missing TauCeti oleans into the shared store. It was done
  by the jacobi lead and succeeded. Never run `lake update` or `cache get`.
- Pools (owner, 721f6ad46): lead = Codex gpt-6.2-sol high / Neon high; worker_hard = Astra medium / Neon medium;
  worker_routine = Astra low / Neon low. When the Codex weekly reading passes 85%, record
  `campaign_ops.py usage-stop --agent codex --reason ...`, and clear it after the reset.
- Reviewers: different agent from every contributor (Codex/Neon authors get Claude Opus medium).

## Owner relay: known defect, use this workaround
`ask-owner` and `notify-owner` log the item but cannot mail the relay bot: Orca refuses untyped mail to a bot (skill_issue).
After `ask-owner` logs id `qMMDD-HHMMSS`, forward it yourself:
`orca orchestration send --to run:run_ab2819a145ec --type question --subject "[owner question] <id>" --body "<question, options, context, and: record with campaign_ops.py answer --id <id> ...>" --json`
(`--type status` for notes). The relay records answers with `campaign_ops.py answer`. If the relay only mails the answer text,
record it yourself with `answer --id ID --option N [--approve PKG]`. Automatic "ended its turn without answering" notices are
not answers. Orca CLI calls need to run outside the client sandbox (EPERM on the socket).

## State at handover
- Phase 1 recorded (236 nodes, no scaffolds). The 27 constitutional nodes are frozen with dual review.
- **Pilot GE-S6-average accepted** (2b134c901). Its integration FAILs (provider-chronology: rename not followed;
  config-pins: path dependency) are checker defects, recorded as skill_issues and verified by the acceptance reviewer.
- **Accepted geometry definitions:** the 18 constitutional ones (c5ba6a97c). Frozen at 2a5f57204: GE-D1-angle, GE-D1-area,
  GE-D1-curve, GE-D1-jacobi, GE-D1-orbitLaw, GE-D2-normalize. Their promotion to accepted was running at handover; check
  `git status blueprint/nodes/` and commit their status lines if they are not yet committed.
- **GE-D2-index**: statement review PASS (ctx_44b5648dadaf, report campaign/reviews/GE-D2-index-statement.md). Its freeze
  (record-lean plus set-status statement-frozen) was running at handover; verify and commit the node, the report and the
  review line.
- Allocation in force: geometry, jacobi (q1213-163933), measures (q1213-165026). `max_leads` 3 (owner, "派出第三个").
- The orchestrator's 23 source/scope drafts (59d0375b9..704bdfd77, authorship recorded with `contribute`) still need the
  coordinator's review before adoption. The orchestrator also proposed seven external children for special cases.

## Live sessions
| Role | Dispatch | Run it coordinates | Notes |
| --- | --- | --- | --- |
| Lead geometry (Codex sol high) | ctx_aa1c6a9af310 | run_7fef509addb7 | Checkpoint `campaign/checkpoints/lead-geometry.md`. GE-D2-map is under review (ctx_822f0ef4ad4f). Started by the old bot outside campaign_ops. |
| Lead jacobi (Codex sol high) | ctx_ecf3b2e00f26 | run_ddd112c20fc9 | Checkpoint `campaign/checkpoints/lead-jacobi.md`. Next: frame and Morse stub reviews; GE-X-morseIndex was waiting on the GE-D1-jacobi freeze, now done. Started by the old bot. |
| Lead measures (Antigravity Neon high) | ctx_842d321192f9 | its own, to be created | Launched by me through campaign_ops (task_4458ab425f65); worker team still to provision. |
| math_orchestrator (Codex Astra medium) | ctx_e7ae844b6193 | n/a | Finished (worker_done) and kept open; give it the next planning job or release it. |

**Owner decision q1213-164441: keep the two old leads as they are.** Do not stop or release them. They cannot be closed by
campaign_ops (no terminal handle in their launch record; skill_issue). The three dead lead records (ctx_50e14ff970f8,
ctx_1839da1e0359, ctx_e01df93a35db) were recorded ended by hand, with Orca evidence and owner authorization
(msg_ca26a108d33e).

## Open items
- No open owner questions at handover (check `campaign_ops.py questions`).
- Pending reviews: GE-D2-map statement (geometry, ctx_822f0ef4ad4f).
- Skill issues recorded this session: provider-chronology rename, config-pins path dependency, relay `--type`, unclosable
  bot-started leads.
- Next steps: adopt or return the orchestrator drafts; freeze GE-D2-map on PASS; watch the measures lead's team provisioning;
  set up `verification.setup` / `remote_verify.py` before the first milestone.
