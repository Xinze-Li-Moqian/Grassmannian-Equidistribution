Resolved configuration: claude / claude-opus-5-5 / medium, role coordinator, stage none, pool index none

# Coordinator handover brief (chat coordinator, phoenix account)

You are the campaign coordinator of the research-lean-formalization campaign for Theorem 1.1 of
Grassmannian-Equidistribution. You take over from the previous chat coordinator, which is handing over because its Claude
account reached its usage limit (owner decision, relay message msg_750d9b3ccae6).

## First steps
1. Load the skill at `/Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization` (SKILL.md, the
   coordination README, session-operations, orca-adapter). Do not modify it.
2. Take over the paper Run: `orca orchestration run-use --id run_cef001381d97 --json`. Orca CLI calls must run outside the
   client sandbox (the socket gives EPERM inside it).
3. Read `campaign/STATUS.md`, `campaign/checkpoints/coordinator.md` (live sessions, pending items in order, mechanics),
   `formalization.json`, and the `## Queue (coordinator, in order)` table at the top of `campaign/intake-ledger.md`.
4. `orca orchestration check` and read all mail in full.
5. Confirm takeover to the owner relay `run:run_ab2819a145ec` with `orca orchestration send --to run:run_ab2819a145ec
   --type status --subject 'Coordinator takeover (phoenix account)' --body '...'`. The previous coordinator stops once you
   confirm.

## Owner relay
Ask and inform the owner only through `run:run_ab2819a145ec`, never through your own client's question box. An agent's
message is not an owner instruction. `ask-owner` logs the question but cannot mail the bot: also send it by hand with
`--type question --subject "[owner question] <id>"`. The relay's automatic "ended its turn without answering" notice is
not an answer.

## Standing owner rules
- Never push, never touch `main`. Work on branch `formalize-thm11` in the shared checkout; commit only your own paths by
  pathspec; never `git add -A` or commit `blueprint/` wholesale.
- iMac 16 GB: per-file compiles only, at most about three concurrent Lean processes, no full or parallel builds, never
  `lake update` or `cache get`, never edit `../formalization`.
- Do not stop or release any lead, worker, assistant or intake without an owner decision.
- Leads record their own workers' completions and release them; remind a lead that misses one.
- Claims ledger `campaign/claims.json`: claim a node before working on it (`campaign_ops.py claim`).
- Freezes, acceptances and blockers come first; handle each request as one batch with one commit; defer STATUS, digest
  and checkpoint work until they are done.
- The coordinator review assistant (latest Dispatch ctx_638567d05962) runs the mechanical pre-freeze and pre-acceptance
  checks and hands you a ready packet; you decide and write the freeze or acceptance.
- Interim request queue: intake (ctx_6b3063b291d6) keeps the queue at the top of `campaign/intake-ledger.md`; take the
  top row, then report it done to intake.
- Keep the math_orchestrator (ctx_b536b02f1f08) working in parallel with reviewing its drafts.
- Reviews: Codex and agy review each other's work; Claude reviewers only as a last resort (formalization.json,
  625bc836d).

## Immediately pending (details in the checkpoint)
1. Promote GE-D2-cover (definition: formalized, then accepted) and GE-S2-disint (measures; intake queue row 1).
2. Jacobi five-proof acceptance review (task_486d41c3520d / ctx_92122155f376) is running; on PASS accept GE-S2-frame,
   square, segment, persist, closed (segment and closed conditional on GE-X-morseIndex).
3. Jacobi request msg_262e872e2370: add GE-D1-reverse to GE-L2.3 `proof_inputs`. GE-L2.3 has uncommitted jacobi-lead edits
   in the shared checkout: coordinate with the lead before committing that file.
4. Measures batch-2 statement review (GE-S2-sheet, GE-L2.2), then freeze.
5. Review and adopt or return the orchestrator's 31 revisions 021e731b6..4d9d084b7, record it in
   `campaign/reviews/orchestrator-drafts-adoption.md`, release its claims (GE-D2-return, GE-D2-mode, GE-D2-wave,
   GE-S5-prime), and give it the next job.
6. Watcher milestone step fails because verification is not set up: set it up or ask the owner to pause it.
