# Coordinator checkpoint: Theorem 1.1 campaign (handover, 2026-12-13 ~16:35 EST)

Written by the Math Verification bot, which coordinated until now. From this handover it is the owner's
**Interaction session (owner relay)** only. You are the coordinator (Claude Opus 5.5 medium, per
`formalization.json` `roles.coordinator`), the canonical writer of `blueprint/` and the campaign
records. Owner's words: "你的角色应该是interaction", "项目下面有自己的orchestrator", "用 opus 5.5 medium".

## Goal and layout
- Goal: Theorem 1.1 (`thm:main`, GE-T1.1) proved in Lean, depending only on registered literature stubs, with a
  complete build, test and axiom run passing on CRC.
- Repository: `~/Documents/AI4Math/Grassmannian-Equidistribution`, local branch `formalize-thm11`.
  - `origin` is the collaborator's public repository. **Never push, never touch `main`.** Publishing is the owner's call.
- Layout:
  - `formalization.json`, `blueprint/` and `campaign/` are at the repository root.
  - The Lean project is `formalization_Yangyang/` (`verification.integration.lake_dir`). It depends by path on
    `../formalization`, the upstream strict library, which you never edit; you may copy or adapt from it into
    GrassmannianYangyang with attribution.
  - Mathlib a7bad5ae42e3 and TauCeti c7c4564a2d2b come through symlinks into `~/Documents/AI4Math/{Mathlib,Tau_Ceti}/<rev>`.
    Never run `lake update` or `lake exe cache get`, and never write into the shared store.
- Run:
  - `campaign_ops.py` and `integration_check.py` from the root;
  - `check_blueprint.py` from `formalization_Yangyang` with `--root ../blueprint`;
  - `quality_report.py` and `remote_verify.py` with `--lake-dir formalization_Yangyang`.
- Skill: `/Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization` (the owner's skill;
  do not modify it, and record frictions as `skill_issue` events).

## Owner rules (standing)
- **Every agent runs in the project folder itself** (`--worktree 'id:d52e0e35-4b54-4035-838d-8add9d608d74::/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution'`),
  never in a new-child worktree. The owner has said this three times.
  - Leads launch their workers and reviewers with `--worktree current`.
  - Everyone commits only owned paths, by pathspec, with no checkout, reset, stash, rebase or merge.
- Models (all in `formalization.json`):
  - math_orchestrator: Codex gpt-6.3-astra medium;
  - lead: Codex gpt-6.2-sol high;
  - workers: Astra medium and low;
  - reviewers: Opus 5.5 medium for Codex authors;
  - constitutional dual review: Opus 5.5 medium plus Antigravity gemini-4-neon-medium;
  - intake and verifier: gemini-4-hydrogen-medium.
- Workers compile only their own modules on the iMac. **Complete verification runs on CRC**, in a foreground herdr tab the owner can watch, never in the background:
  - SSH through the owner's control socket: `ssh -S ~/.ssh/crc-control.sock yli68@daccssfe.crc.nd.edu`;
  - job directories under `/groups/yli68/AI4Math/crc-jobs/`;
  - herdr is reached through Orca terminal `term_15d0f50b-f972-4b77-9c26-89915653a5ad` (shell zsh: run `setopt nobanghist`; never pass an empty file argument);
  - see `/groups/yli68/AI4Math/crc-jobs/20261213-ge-inventory-fix/run.sh` for a working job template, with the CA bundle exports;
  - `verification.setup` is still `pending`: wire `remote_verify.py` before the first milestone.
- Ask the owner only through `campaign_ops.py ask-owner` (the relay address is in `owner_relay`), and inform with `notify-owner`.
  Owner decisions are recorded with `--quote` and `--source`.

## Decisions recorded (campaign/events.jsonl, kind decision, by owner)
- Start formalizing in parallel with the source review; orchestrator effort is medium.
- Source-review finding 1: prove cited results where a proof is at hand, and stub the rest.
- Finding 2: Lemma 5.2 keeps the already-formalized return-perturbation route, the easier one. greenLine and
  primeReturnPerturbation are owner-approved non-paper inputs; the paper's Fermi and periodic route is a labelled alternative.
- Reviews use Opus medium; the second constitutional reviewer is Neon medium.
- Allocation q1213-162153: geometry + jacobi approved. Owner: "I changed my mind: Run them now without waiting for the pilot".
  campaign_ops gates leads on pilot acceptance and has no override, so I started both leads directly through Orca,
  with briefs from `campaign_ops.py brief`, and recorded `launched` lifecycle events. Their own worker launches stay gated
  until the pilot is accepted.

## State
- Phase 1 is recorded: blueprint-complete at 4d31009c1, 236 nodes, 536 inventory items, source review PASS
  (`campaign/reviews/source-recheck-thm11-blueprint-ctx_9328bd6bea25.md`).
- Constitutional surface: 27 nodes, statement-frozen at 4d31009c1. Both dual reviews passed 27/27
  (`campaign/reviews/constitutional-statement-{A,B}.md`). 7 candidates are deferred (DRAFT.md).
- **Pilot GE-S6-average**:
  - formalized; the provider reuses `tendsto_weighted_averages`, with the three standard axioms;
  - the integration gate (`campaign/reviews/conclusion-integration.json`) gives 14 PASS and 2 FAIL, both caused by the layout move:
    (a) provider-chronology dates the freeze to the move commit cb92b1094, because git follows the node only by its new path; the real freeze was 26d967132, before the move;
    (b) config-pins expects the path dependency GrassmannianEquidistribution under `formalization_Yangyang/.lake/packages`.
  - **Next**: resolve or document these two, launch the acceptance review (Opus medium), and record `accepted`. That unlocks the leads' worker launches.
- Live sessions in Run `run_cef001381d97` (take it over with `orca orchestration run-use --id run_cef001381d97`):
  - Lead geometry, `ctx_aa1c6a9af310`;
  - Lead jacobi, `ctx_ecf3b2e00f26`;
  - math_orchestrator `ctx_dfde080c3e22`: specifying about 200 scaffold nodes, in the order jacobi, measures, geodesics, currents, support, special, then the rest. It sends a status line per package.
- Live map: Orca terminal "Live blueprint map", `blueprint_map.py serve --root blueprint --port 8765` from the root.
- Outside the campaign, tracked by the relay bot:
  - a CRC run of the Lemma 5.2 branch;
  - an upstream inventory fix (branch `fix-inventory-root`; its CRC run is in herdr tab GE-invfix).
