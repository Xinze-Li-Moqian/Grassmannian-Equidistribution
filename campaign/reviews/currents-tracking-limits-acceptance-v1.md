# Currents · Tracking limits acceptance review v1

## Provenance

- **Date**: 2026-12-14
- **Reviewer identity**: Dispatch `ctx_2a059f5e8d0d` (Task `task_b7d953d05e13`, Orca session `orca_session_id:b8ecdf68-7f8d-45a6-8a51-c08f0fcd30b0`, terminal handle `structworker_354870f8-8a6d-4582-bbb6-62662fe5d743`)
- **Configuration**: `antigravity` / Gemini 4 Neon (Medium) / `default`, role `reviewer`, stage `acceptance`
- **Independence**: Authored nothing in `currents` (contributors recorded as `codex`; Lead 1 Run `run:run_9f77944b8d22`, source Task `task_746f5efa196d`, source Dispatch `ctx_ba9c3ab674ba`).
- **Package**: `currents` (one-active-node review: `GE-S4-trackLimits` only)
- **Delivery**: Assigning lead via Task `task_b7d953d05e13` (`run:run_9f77944b8d22`), and independent immutable copy to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-Node Verdict

| Node | Declaration | Scope | Conditional on | Verdict |
| --- | --- | --- | --- | --- |
| `GE-S4-trackLimits` | `GrassmannianYangyang.trackLimits` (`n1:00000000a404ab6a`) | `acceptance` | none (unconditional) | **PASS** |

## Reviewed Candidate and File Hashes

- **Candidate commit**: `e607df8493799a9abf849e56e042b31c2d40d3b1` (`Record unconditional integration of tracking limits`, on `formalize-thm11`, contained in main HEAD `03fafdeac04d24946803f678e81c0f50a05e8f30`).
- **Working-tree check**: `git diff e607df8493799a9abf849e56e042b31c2d40d3b1` against the working tree was empty for all reviewed node, Lean, and manifest files prior to appending the acceptance verdict line.

Committed blob hashes (computed by `campaign_ops.py receipt-hashes --commit e607df8493799a9abf849e56e042b31c2d40d3b1 blueprint/nodes/GE-S4-trackLimits.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean blueprint/nodes/GE-S4-diskGeometry.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean campaign/reviews/currents-tracking-limits-integration.json campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md`):

```
commit e607df8493799a9abf849e56e042b31c2d40d3b1
sha256 5b7044fdfe2a8a759aded7b4c7220f1efe8f1f8947751fb9ad3c3f21a8883656  blueprint/nodes/GE-S4-trackLimits.md
sha256 57ebe3b8d8322367d0dba1680b3cfc15a69254fbf93fbcc60be65c09bf6aea33  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean
sha256 904482aae17081ba6cb090f756a2e7a48aa0d08300507db9eacf3c954d6e9ad6  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean
sha256 294b58f6028097a631f9a679fa9c60ba8a34c4154f5f041c0ed505522d695404  blueprint/nodes/GE-S4-diskGeometry.md
sha256 fdd995854c574a87a9f28e6bd46495cfdfca6b547960afa84a63d50b545216e5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean
sha256 97584e91511b6ed97832e24af549232638ac00efdf333723d2024c6ee0fada3f  campaign/reviews/currents-tracking-limits-integration.json
sha256 13baa56005fd447498bb3f8f54d63f3224b7201bca942d173f2250ca89372750  campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md
sha256 53cd44d42a8900a72b884ab112731ae051cb005ffc604b43b86c74eb7c9f7aa0  campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md
```

Saved untracked axiom log (computed by `shasum -a 256`):

- `formalization_Yangyang/.lake/logs/currents-GE-S4-trackLimits-linked-axioms.log`: `sha256 0e8ea8744f9d0da93fecd90bd7721b242183ea989efec40b2c49c31d4378cc94`
  - Reports only standard logical axioms `[propext, Classical.choice, Quot.sound]` for both `GrassmannianYangyang.trackLimits` and `GrassmannianYangyang.Provider.trackLimits`.

## Mechanical Receipts and Chronology

- **Scoped integration manifest** (`campaign/reviews/currents-tracking-limits-integration.json`): `verdict: "PASS"`, `conditional_on: {}`, `GE-S4-trackLimits: "proved"`, live fingerprint `n1:00000000a404ab6a` matches recorded fingerprint, `importers` (`GE-S4-track`) preserves its fingerprint `n1:0000000003eb1283`, `quality` reports 0 failing files (528 lines in `Provider/Paper/TrackLimits.lean`), `joint-import` reports 0 unnamed instances, `holes` reports 0 hits.
- **Provider and review chronology** (`git log --oneline --stat e607df8493799a9abf849e56e042b31c2d40d3b1` on node, frozen, and provider files):
  1. `d92e33352`: Specified `GE-S4-trackLimits`.
  2. `0bf1babb6`: Stated `Frozen/Paper/TrackLimits.lean`.
  3. `9b289b05d`: Published independent statement review (`ctx_57943116ca52`, PASS).
  4. `3b6aa5d14`: Froze `GE-S4-trackLimits`.
  5. `46252c6a2`: Expanded compactness exhaustion.
  6. `ec577bdb1`: Published independent expansion review (`ctx_7d1b8f68b3f4`, PASS).
  7. `c71d68108`: First committed `Provider/Paper/TrackLimits.lean` (strictly after freeze and expansion review).
  8. `2ab9b961b`: Updated `Lean correspondence` on `GE-S4-trackLimits.md`.
  9. `899412697`: Linked `Provider.trackLimits` into `Frozen/Paper/TrackLimits.lean` and promoted to `formalized`.
  10. `e607df849`: Recorded unconditional integration manifest.
- **Frozen diff since freeze** (`git diff 3b6aa5d14c6b22f1f7f2ec99d4510f1de9c1f4cf e607df8493799a9abf849e56e042b31c2d40d3b1 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean`): only adds private `import GrassmannianYangyang.Provider.Paper.TrackLimits` and replaces `by sorry` with `Provider.trackLimits`. No statement or public import change.
- **Name check** (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S4-trackLimits.md ../campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md ../campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md ../campaign/reviews/currents-tracking-limits-integration.json`):
  - `OK ../blueprint/nodes/GE-S4-trackLimits.md: 0 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md: 4 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/currents-tracking-limits-integration.json: 0 name(s) resolved, 0 unresolved`
  - `FAIL ../campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md`: 2 unresolved tokens — `atBot` (a valid Mathlib identifier whose Lean probe failed due to an unrelated `TauCeti` import error in the probe script) and `divByZero` (the `--review` edge-case warning label quoted in backticks, not a Lean declaration). Non-blocking; no invented or broken Lean names in any reviewed document.

## Finding-by-Finding Mathematical and API Review

1. **Exact frozen v1 interface and consumer compatibility — PASS**
   - `GrassmannianYangyang.trackLimits` in `Frozen/Paper/TrackLimits.lean` preserves the exact v1 statement reviewed in `currents-disk-limits-and-boundary-statement-v1.md` and printed in `currents-GE-S4-trackLimits-review.log`.
   - The Poincaré disk primitives (`disk`, `circle`, `ray`, `d`, `back`) match `GE-S4-diskGeometry` (`DiskGeometry.lean`) and consumer `GE-S4-track` (`UniformHyperbolicTracking.lean`) identically.
   - Edge-case flags (division by zero and `Real.sqrt` on negative arguments) are harmless on the stated domain (`‖z.val‖ < 1`, `‖w.val‖ < 1`, `1 ≤ scale`, `2 ≠ 0`, and `‖(Real.tanh (t / 2) : ℂ) * u.val‖ < 1`).

2. **Input interface fidelity (`GE-S4-diskGeometry`) — PASS**
   - `Provider/Paper/TrackLimits.lean` imports only `GrassmannianYangyang.Frozen.Paper.DiskGeometry` (already `accepted` and unconditional) plus `Mathlib.Tactic.Linarith` and `Mathlib.Tactic.Ring`.
   - Every use of `diskGeometry` matches its exact frozen Lean body:
     - `diskGeometry.1` supplies the proper metric space `μ` on `Disk` whose topology equals the subspace topology and whose distance equals `d` (used in `tri`, `sym`, `UnitLine.cont`, and `exhaust`).
     - `diskGeometry.2.2` supplies the continuous Möbius line family `model`, its `atTop` boundary limit `back a u ∈ circle`, and the based-ray classification and uniqueness by ideal end (used in `endExists` and `rayUnique`).

3. **Common ultrafilter compact exhaustion and exact matching bound — PASS**
   - `U := Ultrafilter.of (atTop : Filter ℕ)` refines `atTop`, so `large r` holds along `U` for all `r : ℝ`.
   - `compactLimit`, `projectTime`, `moving`, and `passMatches` work in any proper metric space:
     - Pointwise limits `g n t → l t` along `U` exist by compactness of `closedBall (c 0) (D + |t|)`.
     - Unit speed `Speed l` passes to the limit by `tendsto_nhds_unique`.
     - Forward matching (`s ∈ J`): parameter bound `|t| ≤ 2 * D + K * |s|` restricts to the compact set `Icc (-R) R ∩ J`; `projectTime` extracts `u n → t ∈ J` along `U`, `moving` uses unit speed of `g n` to give `g n (u n) → l t`, and `le_of_tendsto` preserves the **exact** bound `D`.
     - Reverse matching (`t ∈ J`): lower quasigeodesic bound gives `|s| ≤ (2 * D + |t|) * K`; `projectTime` extracts `u n → s ∈ J` along `U`, upper quasigeodesic bound gives `c (u n) → c s`, and `le_of_tendsto` preserves the **exact** bound `D`.
     - Basepoint preservation (`∀ n, g n 0 = c 0 → l 0 = c 0`) holds by `tendsto_nhds_unique`.
   - `half`, `reverseChord`, and `whole` apply `passMatches` to `[0, n]`, reversed `[-n, 0]` (starting at `c 0`), and recentered `[-n, n]` (shifted by `k n` with `dist (c 0) (g n (k n)) ≤ D`, where both chord half-lengths are at least `n / K - D`).
   - **Expansion correspondence**: The approved expansion used subsequences of Möbius parameters `(a_n, u_n)` in `closedBall (c 0) D × circle`; the provider achieves the same exhaustion more cleanly via pointwise ultrafilter limits in the proper metric space `(Disk, μ)` and invokes `GE-S4-diskGeometry`'s ray classification afterward. This refinement is mathematically sound, avoids extra Möbius-invariance algebra, and is accurately documented in `GE-S4-trackLimits.md` (`Lean correspondence`).

4. **Distinct ordered ideal ends and full-line orientation — PASS**
   - `closeBound` and `transfer` derive `dist x.val y.val ≤ Real.sinh (D / 2) * Real.sqrt (1 - ‖y.val‖ ^ 2)` from `d x y ≤ D`, transferring boundary limits across `D`-close sequences.
   - `endExists` extracts the `atTop` ideal end of any `UnitLine` from `diskGeometry.2.2`; `pathEnd` transfers the positive and negative based-ray ends to `c` and `rev c` (`past` converts `EndAt (rev c) a` to `atBot` convergence).
   - `distinct` proves `a ≠ b`: assuming `a = b`, `rayUnique` identifies the positive and negative based comparison rays `g t = l t` for `t = D + K * (2 * D * K) + 1 ≥ 0`; reverse matches `s, r ≥ 0` satisfy `(s + r) / K ≤ d (c (-r)) (c s) ≤ 2 * D`, contradicting `t ≤ K * s + D`.
   - `atInfinity` and `identify` show that along `U`, matched parameters `u n` for `c n` on the full line `l` tend to `atTop` or `atBot`, forcing each end of `c` (and `rev c`) to belong to `{x, y}`, the past and future ends of `l`. Since `a ≠ b`, `ordered` selects either `l` or `rev l` to match the ordered pair `(a, b)` while preserving unit speed and bidirectional `D`-tracking.
   - `basedRay` packages the two restricted continuous rays `C(Ray, Disk)` for `ε = 1` and `ε = -1` with basepoint `c 0`, unit speed, ordered ideal end `if ε = 1 then b.val else a.val`, and bidirectional `D`-tracking.

5. **Non-blocking note**
   - `blueprint/nodes/GE-S4-trackLimits.md` line 38 contains a literal tab character inside `$\tanh(t/2)$` (previously noted in the expansion review; purely cosmetic).

## What Was Not Checked

- No Lake build, compilation, or live `--lean` / `--deep` run was executed (forbidden by the review brief; validated integration manifest `currents-tracking-limits-integration.json` and saved axiom log `currents-GE-S4-trackLimits-linked-axioms.log` were inspected directly).
- `GE-S4-diskGeometry` proof internals were not re-audited (already accepted in `campaign/reviews/currents-disk-geometry-acceptance-v1.md`); only its frozen interface `DiskGeometry.lean` was verified against all uses in `Provider/Paper/TrackLimits.lean`.
