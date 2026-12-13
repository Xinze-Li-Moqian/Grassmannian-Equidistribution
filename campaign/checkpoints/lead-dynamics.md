# Lead Checkpoint: `dynamics`

- **Lead:** Antigravity / Gemini 4 Neon (High) / `default` (`role: lead`, `package: dynamics`, `pool index 1 of 2`)
- **Orca Session ID:** `orca_session_id:b7c340b6-903f-4669-a67f-0dc7d0e1f7c8`
- **Source Task / Dispatch:** `task_a6897fe1dc43` / `ctx_dad8d2deef0d` (paper coordinator Run `run_cef001381d97`)
- **Intake Dispatch (routine reports/requests/receipts):** `dispatch:ctx_6b3063b291d6`
- **Lead Child Run:** `run_8534826cb7b3`
- **Last updated:** 2026-12-13

## Active Standing Workers (2/2 minimum provisioned, retained `--worktree current --keep-open`)
1. `dynamics-return-ks-jet-prepare` (`worker_hard`, `antigravity / gemini-4-neon-medium`, `--stage prepare`):
   - Task: `task_ad32e62de00c` · Dispatch: `ctx_e3b7872dbbc4` · Terminal: `null`
   - Targets: `GE-D2-KS`, `GE-D2-jet`, `GE-S2-spectrum`, `GE-L2.12`
   - Report: `campaign/worker-reports/dynamics-return-ks-jet-prepare.md` (DELIVERED & ACCEPTED; completion recorded in `campaign/events.jsonl`; retained `--keep-open`)
   - Named wait endpoint: stand by for fresh gated bounded proof launch on `GE-S2-spectrum` and `GE-L2.12` once frozen and sketched.
2. `dynamics-lift-homoclinic-prepare` (`worker_routine`, `antigravity / gemini-4-neon-low`, `--stage prepare`):
   - Task: `task_0c3e583d68dd` · Dispatch: `ctx_0aab5ab10b7c` · Terminal: `null`
   - Targets: `GE-S2-period`, `GE-S2-lift`, `GE-L2.13`, `GE-T2.14`, `GE-S2-cross`
   - Report: `campaign/worker-reports/dynamics-lift-homoclinic-prepare.md` (DELIVERED & ACCEPTED; completion recorded in `campaign/events.jsonl`; retained `--keep-open`)
   - Named wait endpoint: stand by for fresh gated bounded proof launch on `GE-S2-period`, `GE-S2-lift`, `GE-L2.13`, `GE-T2.14`, `GE-S2-cross` once frozen and sketched.

## Package Status (`dynamics`, 10 nodes)
All 10 nodes are currently `statement-specified` (v1, difficulty `standard`).
- **Wave 1 statement candidates compiled, linted (0 failing files), and module-consumer verified (2):**
  - `GE-S2-period` (claimed by `ctx_dad8d2deef0d`, committed at `829e7171f`): `GrassmannianYangyang.primePeriodsUpstairs` in `Frozen/Paper/PrimePeriodsUpstairs.lean` — passes `--review` except awaiting coordinator `statement_inputs` `+[GE-D1-flow, GE-D1-metric, GE-D1-sphere]`.
  - `GE-D2-return` (claimed by `ctx_dad8d2deef0d` after coordinator adopted `021e731b6` and released `math_orchestrator` claim at `064fb594e` / `msg_5c5b8d6eb096`): `GrassmannianYangyang.HasMultiplier` in `Frozen/Paper/HasMultiplier.lean` — compiled exit 0 (2.3s), `quality_report --json --linters` 0 failing files, `consumer-uses` passed, module consumer check exit 0; passes `--review` except awaiting coordinator `statement_inputs` `+[GE-D1-metric, GE-D1-sphere]`.
- **Coordinator authorizations (`msg_5c5b8d6eb096`):**
  - `021e731b6` adopted; instruct statement reviewer of `GE-D2-jet` to check Contreras p. 768 normalization (`α=2πa`, `b=4πβ`).
  - Authorized to claim and prepare frozen external stub candidates (`external: true`, `theorem ... := by sorry`) for `GE-X-symplecticReturn` (once `GE-D2-return` freezes) and `GE-X-contrerasOliveira` (once `GE-D2-KS` freezes), then dispatch Codex statement review with intake as report address.
- **Blocked on Wave 1 freeze (`GE-D2-return`) + `statement_inputs` edge additions (8):**
  - Wave 2 (after `GE-D2-return` freezes): `GE-D2-KS`, `GE-D2-jet`, `GE-S2-spectrum`, plus external stub `GE-X-symplecticReturn`.
  - Wave 3 (after `GE-D2-KS`, `GE-D2-jet` freeze): `GE-L2.12`, `GE-S2-lift`, `GE-L2.13`, `GE-T2.14`, `GE-S2-cross`, plus external stub `GE-X-contrerasOliveira`.

## Requested Coordinator Edge Additions (all accepted/upstream frozen geometry symbols required by `check_blueprint.py --review`)
- `GE-S2-period`: `+[GE-D1-flow, GE-D1-metric, GE-D1-sphere]`
- `GE-D2-return`: `+[GE-D1-metric, GE-D1-sphere]`
- `GE-D2-KS`: `+[GE-D1-metric]`
- `GE-D2-jet`: `+[GE-D1-metric]`
- `GE-S2-spectrum`: `+[GE-D1-metric, GE-D1-orbit]`
- `GE-L2.12`: `+[GE-D1-metric, GE-D1-orbit]`
- `GE-S2-lift`: `+[GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-orbit, GE-D2-return]`
- `GE-L2.13`: `+[GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-orbit]`
- `GE-T2.14`: `+[GE-D1-metric, GE-D1-sphere, GE-D1-flow]`
- `GE-S2-cross`: `+[GE-D1-metric, GE-D1-orbit]`

## Reviewer Independence Strategy
- Lead (`antigravity`) + both standing workers (`antigravity`) keep `codex` (`gpt-6.3-astra / medium`) completely uninvolved in authoring `dynamics`, enabling clean batched Codex cross-reviews for every statement and acceptance review without spending Claude quota.

## Next Actions
1. Commit `PrimePeriodsUpstairs.lean`, `blueprint/nodes/GE-S2-period.md`, both worker preparation reports, and this checkpoint by exact pathspec; send edge-addition request + `GE-S2-period` status + `GE-D2-return` / external-stub requests to intake (`dispatch:ctx_6b3063b291d6`).
2. Once coordinator adds `GE-S2-period` edges (and releases `GE-D2-return` if ready): re-run `--review`, launch batched Codex statement review (`GE-S2-period`, plus `GE-D2-return` if released).
3. As statements freeze in waves 1→2→3, expand proofs (standard difficulty → no separate expansion review required), compile sketches, launch gated proof work on our standing workers, run `integration_check.py dynamics`, and launch batched Codex acceptance review.
