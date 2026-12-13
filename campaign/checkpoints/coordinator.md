# Coordinator checkpoint: Theorem 1.1 campaign (handover 2, chat coordinator -> new chat coordinator, 2026-12-13 ~17:41 EST)

Written by the chat coordinator (Claude Opus 5.5 medium, orca_session_id:780e853f-…), which hands over because its Claude
account (yli68) hit its 5-hour limit; Claude launches now use the new account (owner decision, msg_750d9b3ccae6).
Earlier checkpoints are in git history (`git log -p campaign/checkpoints/coordinator.md`).

## Take over
1. `orca orchestration run-use --id run_cef001381d97 --json` (paper Run). Orca CLI calls need to run outside the client
   sandbox (EPERM on the socket).
2. Read `campaign/STATUS.md` (facts + hand notes), this file, `formalization.json`, the top of `campaign/intake-ledger.md`
   (the request queue).
3. `orca orchestration check` in full. Then confirm takeover to the owner relay by replying to its handoff message.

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

## Live sessions (paper Run unless stated)
| Role | Dispatch (latest) | Own Run | State |
| --- | --- | --- | --- |
| Lead jacobi (codex sol high) | ctx_ecf3b2e00f26 | run_ddd112c20fc9 | 5 proofs formalized (899ae8343); integration config-pins disposed; acceptance review next. GE-L2.3/2.4 in progress. |
| Lead measures (agy neon high) | ctx_842d321192f9 | run_31f10e353a83 | 8 frozen (5c9d5a35a); GE-L2.1 sketched (dac2a7928); proof workers next; batch-2 review (GE-S2-sheet, GE-L2.2) running. Asks to promote GE-D2-cover and GE-S2-disint (pass --lean as proved). |
| Lead conclusion (codex sol high) | ctx_58bf1285d338 | run_e20c634ce13c | GE-S6-GB + 8 statements frozen (7e88a3086). Prose nits optional: GE-S6-dense first Statement sentence; drop GE-D2-cover link in GE-S6-Hopf Conventions. |
| Intake (agy hydrogen medium) | ctx_6b3063b291d6 | - | standing; keeps the queue. Idle-escalations from Orca are expected. |
| Coordinator assistant (codex astra medium) | ctx_7ba8cbfaea66 | - | 13 readiness packets done (campaign/assistant-packets/readiness-*.md); idle. |
| Coordinator review assistant (codex astra medium) | ctx_638567d05962 | - | standing; measures batch-1 packet 3e03d1ec0 done. |
| math_orchestrator (codex astra medium) | ctx_b536b02f1f08 | - | Finished: 31 node revisions 021e731b6..4d9d084b7 across 13 packages (global choices from the packets). NOT YET REVIEWED. Claimed nodes GE-D2-return, GE-D2-mode, GE-D2-wave, GE-S5-prime: release after review. |
Follow-ups to a retained worker: one message to its latest Dispatch; it discovers its own Task/Dispatch.
Geometry lead ctx_aa1c6a9af310 released and recorded ended (q1213-170556). max_leads 3; allocation approved: geometry
(done), jacobi, measures, conclusion.

## Pending for the successor (in queue order)
1. GE-D2-cover and GE-S2-disint promotion (measures, msg_56474f6b0576).
2. Jacobi acceptance review result, then acceptance of GE-S2-frame/square/segment/persist/closed (segment and closed
   conditional on GE-X-morseIndex).
3. Measures batch-2 statement review (GE-S2-sheet, GE-L2.2), then freeze.
4. Review the orchestrator's 31 revisions (021e731b6..4d9d084b7; split read-only checks across subagents; record the
   adoption in campaign/reviews/orchestrator-drafts-adoption.md); then give it its next job.
5. Watcher blocker: `remote_verify.py milestone` fails because verification is not set up (event ~line 868). Either set up
   `verification.setup`/remote (CRC; see `git show ffc583d4e:campaign/checkpoints/coordinator.md`) or ask the owner to
   pause the watcher's milestone step.
6. Later: create GE-S5-smoothReturn (geodesics, replaces GE-S5-prime's GE-X-primeReturnPerturbation edge) and the seven
   special literature children (GE-X-RHW, GE-X-Han, GE-X-BLP-genusZero, GE-X-GR-*) when those packages are staffed.

## Open skill issues recorded this campaign (selection)
provider-chronology rename; config-pins path dependency (integration_check); relay mail needs `--type`; leads without a
terminal handle cannot be closed by `close` (end recorded by hand); `contribute` refuses a follow-up Dispatch whose
original launch has no session (register under the original Dispatch).
