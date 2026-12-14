# Currents · Disk Möbius isometry calculation — worker report

2026-12-13. Worker: `antigravity / Gemini 4 Neon (Medium) / default`, role `worker_hard`, stage `proof`, pool index 1. Task `task_e7c512c382d2`, Dispatch `ctx_0c3aa5c6365d`, session `orca_session_id:cc8f3c42-5dbd-4473-9e06-2d79d7569e0c`. Source lead: `codex / gpt-6.2-sol / high` (`task_746f5efa196d`, `ctx_ba9c3ab674ba`).

## Summary

Proved the bounded analytic helper `GrassmannianYangyang.Internal.diskMobiusGeometry` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean` for Steps 4 and 5 of `GE-S4-disk` using the Möbius map `μ(z) = (z - a) / (1 - conj a * z)` and its inverse `μ_{-a}`. All 9 supporting definitions and lemmas in the module are `private`, and the module depends only on Mathlib (no dependency on `HyperbolicDiskModel` or any unproved input). Target node `GE-S4-disk` remains open (`statement-frozen`); no blueprint status, frozen file, or other provider was modified.

## Worktree, branch, and committed receipt

- Worktree: `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution`
- Branch: `formalize-thm11`
- Lean module commit: `e52294e983c4baaa6454a7e1dc1f6bbd9776284c`

Pasted from `campaign_ops.py receipt-hashes --commit e52294e983c4baaa6454a7e1dc1f6bbd9776284c formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean`:

```text
commit e52294e983c4baaa6454a7e1dc1f6bbd9776284c
sha256 4c92c0f36e1b3342adbdab3f7c29fe591cd4d1f1fd791a878e5be8337c02880e  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean
(computed by: campaign_ops.py receipt-hashes --commit e52294e983c4baaa6454a7e1dc1f6bbd9776284c formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean)
```

## Declarations proved

- `GrassmannianYangyang.Internal.diskMobiusGeometry` in module `GrassmannianYangyang.Provider.Paper.HyperbolicDiskMobius` (`formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean`), matching the exact bounded contract:
  - `μ.source = Disk ∧ μ.target = Disk ∧ μ a = 0`
  - `∀ z ∈ Disk, ContDiffAt ℝ ∞ μ z` and `∀ z ∈ Disk, ContDiffAt ℝ ∞ μ.symm z`
  - `∀ z ∈ Disk, ∀ v : ℂ, (1 - ‖z‖ ^ 2) * ‖fderiv ℝ μ z v‖ = (1 - ‖μ z‖ ^ 2) * ‖v‖`
  - `∀ z ∈ Disk, ‖μ z‖ / Real.sqrt (1 - ‖μ z‖ ^ 2) = ‖a - z‖ / Real.sqrt ((1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2))`

## Changed files

- `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean`
- `campaign/worker-reports/currents-disk-mobius-proof-v1.md`

## Checks, commands, exits, and logs

1. **Single-module Lean elaboration** (no Lake build, no shared writes):
   - Command: `cd formalization_Yangyang && lake env lean GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean > .lake/logs/currents-disk-mobius-isometry-calculation.log 2>&1; echo "exit=$?"`
   - Exit: `0`
   - Log: `formalization_Yangyang/.lake/logs/currents-disk-mobius-isometry-calculation.log` (empty — 0 errors, 0 warnings)

2. **Quality report and Lean linters**:
   - Command: `cd formalization_Yangyang && lake env python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/quality/quality_report.py /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean --json --linters`
   - Exit: `0` (`"failing_files": 0`; info items only: `6 nlinarith call(s)`, `9 private declaration(s)`)

3. **Exact contract check and axiom probe** (outside library in scratch file):
   - Command: `cd formalization_Yangyang && lake env lean <scratch>/axiom_probe.lean > .lake/logs/currents-disk-mobius-axiom-probe.log 2>&1; echo "exit=$?"`
   - Exit: `0`
   - Log: `formalization_Yangyang/.lake/logs/currents-disk-mobius-axiom-probe.log`
   - Output: `'GrassmannianYangyang.Internal.diskMobiusGeometry' depends on axioms: [propext, Classical.choice, Quot.sound]` (no `sorryAx`)

## Steps expanded / Blockers

- Steps expanded: none.
- Blockers: none.
