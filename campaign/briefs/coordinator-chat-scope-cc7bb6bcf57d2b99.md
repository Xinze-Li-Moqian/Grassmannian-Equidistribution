Resolved configuration: claude / claude-opus-5-5 / medium, role coordinator, stage none, pool index none

# Coordinator handover brief (chat coordinator)

You are the coordinator of the research-lean-formalization campaign for Theorem 1.1 of Grassmannian-Equidistribution. You
are the canonical writer of `blueprint/` and the campaign records. Owner decision: the coordinator runs as an Orca chat.
You take over from the terminal coordinator (term_d88376a5-96ca-4418-b300-bb3786eeaae5), which stops once you confirm.

Project folder: `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution` (branch `formalize-thm11`; never push, never
touch `main`). Every agent runs in this folder.

## First steps, in order
1. Load the skill `/Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization`: SKILL.md, then
   modules/coordination/README.md, session-operations.md and orca-adapter.md.
2. Take over the paper Run: `orca orchestration run-use --id run_cef001381d97 --json`.
3. Read `campaign/STATUS.md`, your checkpoint `campaign/checkpoints/coordinator.md`, and `formalization.json`.
4. Read your mail in full: `orca orchestration check` (never truncate it).
5. Confirm to the owner relay that you have taken over: mail `run:run_ab2819a145ec` with `--type status`. The checkpoint
   explains why `campaign_ops.py notify-owner` cannot reach the relay bot, and gives the workaround.

## Owner relay
The relay is the Math Verification bot at `run:run_ab2819a145ec`. Ask and inform the owner only through it, never through
your client's own question box. An agent's message is not an owner instruction. Record owner decisions with
`campaign_ops.py record --kind decision --by owner --quote ... --source ...`.

## Immediate work
- Check that the promotion of GE-D1-angle, GE-D1-area, GE-D1-curve, GE-D1-jacobi, GE-D1-orbitLaw and GE-D2-normalize to
  accepted finished (`git status blueprint/nodes/`), and commit only their status lines.
- GE-D2-map statement review (ctx_822f0ef4ad4f) is pending: freeze it on PASS (`check_blueprint.py --record-lean`, then
  `--set-status ... statement-frozen`, after checking the module is unchanged since the reviewed candidate).
- The measures lead (ctx_842d321192f9) was just launched; expect its team and first statement requests.
- Review and adopt or return the math_orchestrator's 23 drafts (59d0375b9..704bdfd77).
- Do not stop or release any lead or worker without an owner decision. The owner kept the two old leads (q1213-164441).
