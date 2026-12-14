# Coordinator checkpoint: Theorem 1.1 campaign (chat coordinator, phoenix account, 2026-12-13 ~18:40 EST)

This coordinator: orca_session_id:7e1fa106-… (Claude Opus 5.5 medium), which took over from 780e853f-… (handover 2). Earlier checkpoints are in git history.

## Take over
1. `orca orchestration run-use --id run_cef001381d97 --json` (paper Run). Orca CLI calls need to run outside the client
   sandbox (EPERM on the socket).
2. Read `campaign/STATUS.md`, this file, `formalization.json`, the queue at the top of `campaign/intake-ledger.md`.
3. `orca orchestration check` in full; confirm takeover to the owner relay `run:run_ab2819a145ec` (--type status).

## Layout and mechanics (unchanged)
- Repo `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution`, branch `formalize-thm11`. Never push, never touch main.
- Skill `/Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization` (read SKILL.md, coordination README,
  session-operations, orca-adapter). Run `campaign_ops.py` from the repo root; `check_blueprint.py` from
  `formalization_Yangyang` with `--root ../blueprint`.
- Shared checkout: leads have uncommitted work; commit only your own paths by pathspec, never `git add -A`. In zsh, pass
  several paths as an array (`F=(a b); git commit -- $F`), not a space-joined string.
- Freeze: commit the report + node Review-log line, then per node `--record-lean ID` and `--set-status ID statement-frozen`,
  then commit the nodes. Proof promotion: one stage at a time (zero-child leaves: statement-frozen -> sketched ->
  formalized). Definitions: formalized -> accepted (definition gate).
- Registration: add `lean_target`/`lean_module` and edges to front matter. A helper script for this is easy to rewrite
  (front-matter regex on `statement_inputs`/`proof_inputs`).
- Owner relay `run:run_ab2819a145ec` (Math Verification bot). `ask-owner` logs but cannot mail the bot: forward by hand with
  `orca orchestration send --to run:run_ab2819a145ec --type question --subject "[owner question] <id>" --body ...`. The
  relay's "ended its turn without answering" notice is not an answer.
- iMac 16 GB: per-file compiles, at most ~3 Lean processes, no full builds, never `lake update` / `cache get`. Targeted
  strict/TauCeti builds for a lead are covered by owner answer q1213-163935 (record each as a coordinator decision; no
  Mathlib rebuild).

## Standing owner rules (all recorded as owner decisions in events.jsonl)
1. Leads record their own workers' completions (`record --kind completion --package P --summary '<accepted|rejected>:
   <report>' --dispatch D`) and release them; the coordinator does not record them; remind a lead that misses one.
2. Claims ledger `campaign/claims.json` (`campaign_ops.py claim take|release|show`): claim before working; claim work you
   assign outside a launch.
3. Freezes, acceptances and blockers first, each request as one batch with one commit; defer STATUS/digest/checkpoint.
4. The review assistant does the mechanical pre-freeze/pre-acceptance checks and hands a ready packet; you decide and
   write. It may not freeze, accept or check what it authored.
5. Interim queue: intake keeps `## Queue (coordinator, in order)` at the top of `campaign/intake-ledger.md` (tiers:
   blocker; ready_for_review; interface_change/unblocking_export; other; leads with no running worker first, then oldest).
   Take the top row; report done to intake. A `campaign_ops.py queue` command is coming to replace it.
6. Keep the math_orchestrator busy in parallel with reviews of its drafts.
7. Do not stop or release any lead, worker, assistant or intake without an owner decision.

## New owner rules this session (recorded in events.jsonl)
8. The relay (interaction owner) manages the live map and the session watcher; nobody else starts/stops/restarts them.
9. The relay owns CRC remote verification (verification.remote); the watcher milestone problem is off the coordinator list.
10. Lead launches always use --keep-open. The dynamics lead was launched without it: if Orca closes it, relaunch at once
    with --keep-open (--retry-of its Dispatch or same package and brief) without asking, and record it.
11. Leads and reviewers report to intake (dispatch:ctx_6b3063b291d6); only blockers/urgent go directly to the coordinator,
    with a copy to intake. Owner and relay messages still come to the coordinator.
12. max_leads 4 (dynamics approved, q1213-180128). When the jacobi lead finishes, its slot may pass to the next ready package
    (next by --ready packages: fourier, currents, geodesics).
13. The math_orchestrator drafts Lean statements for all statement-specified nodes of unstaffed packages (Drafts/<Pkg>.lean,
    Drafts/INDEX.md), one package per batch, contribute --nodes, releases claims after each batch.
Mechanics: never `git commit --amend` (shared checkout; see git log around 379426097). Commit only your own hunk of a file
others edit by staging a constructed blob (git hash-object -w; git update-index --cacheinfo) and `git commit` without
pathspec. `record` refuses a coordinator decision whose summary mentions "owner": cite the answer id instead.

14. Automatic mechanical freezes by intake are coming (msg_d1d4b4da8e22); until the relay says live, keep freezing.
15. Freeze each node of a batched statement review as soon as its own verdict is PASS; return only failed or disputed
    nodes (owner msg_a76c360d9444). Reviewers publish per-node verdicts, incrementally for big batches.

16. Automatic freezes live (msg_608e49ddfaeb) and automatic promotions/acceptances live (msg_f5e693281bfe): intake runs
    freeze-due / advance-due. Coordinator keeps constitutional nodes, failed/disputed/stale reviews, doubts, interface changes.
17. Up to 4 concurrent statement-review batches (msg_5649a4be29dc); if 15-min load > 12 at two consecutive checks drop to 2
    and tell the relay.
18. Lead pause rule (msg_4d26d5da9a5d): 15-min load > 12 at two consecutive checks -> pause one lead at a safe point (never
    currents, never one closing out; dynamics before conclusion); resume below 8; record and tell the relay.
19. Milestone audits: relay runs CRC via the CRC assistant (ctx_c57d8c9165bd); coordinator verifies the manifest sha256 and
    commits exactly its files (first: 20261213T2340Z-9b63d6d6, d7742ca85, statuses re-applied 1ec59a092 after checker fix).

## Live sessions (paper Run unless stated)
| Role | Dispatch (latest) | Own Run | State |
| --- | --- | --- | --- |
| Lead jacobi (codex sol high) | ctx_ecf3b2e00f26 | run_ddd112c20fc9 | 5 accepted (frame, square, persist; segment, closed cond. GE-X-morseIndex); GE-L2.3, GE-L2.4 formalized cond.; GE-D2-index formalized; GE-L2.5 sketched; covector proof worker ctx_2bbd1a3d160b; index acceptance review running (config-pins disposition recorded 8d08f5d3a). |
| Lead currents (codex sol high, keep-open) | ctx_ba9c3ab674ba | own Run (to create) | launched c1fc842b3 in the freed measures slot (q1213-183840); starts from Drafts/Currents.lean. Measures lead released, all 10 accepted (GE-S2-liouville, GE-L2.1 cond. GE-X-liouville). |
| Lead conclusion (codex sol high) | ctx_58bf1285d338 | run_e20c634ce13c | glue, lower, sum, dense formalized (linked 805499a47); O, empty sketched; Hopf frozen with passed expansion; new child GE-S6-hopfIndex (statement-specified, 1603fbd08) needs Lean decl + Antigravity statement review; integration rerun after f50407512. |
| Lead dynamics (agy neon high, NO keep-open) | ctx_dad8d2deef0d | run_8534826cb7b3 | launched 088f0e53e; GE-D2-return released to it (064fb594e); ten statement edge sets done (18ac385fe); prepares GE-X-symplecticReturn / GE-X-contrerasOliveira stubs for coordinator freeze on Codex PASS. |
| Intake (agy hydrogen medium) | ctx_6b3063b291d6 | - | standing; idle-escalations are expected. |
| Coordinator assistant (freeze candidates, codex astra medium, keep-open) | ctx_8faa6c2760cb | - | owner msg_61ffe3d4a39d: builds freeze candidates from Drafts for lead-less packages (not currents); selection batch f826ce280 under review ctx_53f28653138d (neon); max two review batches at once; I freeze on PASS. |
| Coordinator review assistant (codex astra medium) | ctx_638567d05962 | - | standing; packets a1a88d117 (jacobi five) and 47d82e37b (measures batch 2). |
| math_orchestrator (codex astra medium) | ctx_ff696098b8fe (follow-up of ctx_b536b02f1f08) | - | Lean statement drafts, fourier first. Still holds GE-D2-mode, GE-D2-wave, GE-S5-prime claims from the 021e731b6..4d9d084b7 revisions. |
Released this session (owner msg_95250f3389a7): ctx_a761265e06d1, ctx_acd153d0d9d9, ctx_7ba8cbfaea66 (coordinator assistant).

## Pending (rewritten 19:10 EST)
- Reviews running: angular ctx_534e4deb1cf6 (5 nodes at 05059b978f31; GE-S4-bigon FAIL -> assistant revises, relaunch on
  receipt); density ctx_630f15fb4d26 (7 nodes at 42e3c8bed; GE-S3-sequences held for the orchestrator's saddle narrowing,
  next density batch); currents lead's own review ctx_eefd31081690.
- Assistant (ctx_8faa6c2760cb) next candidate: GE-D5-conformal + GE-S1-generic (block conclusion GE-S6-flat, GE-S6-C);
  then the remaining ~45 candidates in dependency order. Launch each review on receipt, up to 4 at once.
- Orchestrator ctx_ff696098b8fe: GE-S3-sequences narrowing, then Drafts/INDEX.md coordinate conventions.
- Jacobi lead closed out and released (63633b0c9). Leads now: currents, conclusion, dynamics (3 of 4 slots).
  A freed slot can be filled without the load rule; next by owner order (selection and angular are covered by the assistant).
- Fifth lead / pause: check `uptime` at each boundary. 19:03 load 7.98 / 9.87 / 11.36.
- Done this stretch: froze GE-X-symplecticReturn + dynamics wave 3 (605243f2c); accepted GE-S2-covector, GE-L2.5
  (e8cb4e586); GE-S6-hopfIndex, GE-S6-Hopf formalized cond. (a83926555); currents edges and hopfIndex jacobi edge (497b03cd3).
