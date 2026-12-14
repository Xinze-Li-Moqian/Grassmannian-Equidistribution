# Expansion Review: `GE-S4-trackLimits` (currents)

## Provenance

- **Reviewer identity**: Dispatch `ctx_7d1b8f68b3f4` (Task `task_070a63444473`, Orca session `orca_session_id:c081528d-8918-4b8c-bfde-fc655748d5e3`, terminal handle `structworker_cbf042a3-856b-4253-b086-32868b8cf981`)
- **Configuration**: `antigravity` / `gemini-4-neon-medium` / `default`, role `reviewer`, stage `expansion`
- **Independence**: Authored nothing in `currents` (contributors recorded as `codex`).
- **Date**: 2026-12-13
- **Package**: `currents`
- **Target**: `GE-S4-trackLimits` (v1, difficulty `hard`, status `statement-frozen`, fingerprint `n1:00000000a404ab6a`)
- **Reviewed candidate commit**: `46252c6a23103cfca22c83f2804854ae5d1d8c33` (`Expand compactness exhaustion for the disk tracking limits`)

## Reviewed Artifacts and Hashes

Computed via `campaign_ops.py receipt-hashes --commit 46252c6a23103cfca22c83f2804854ae5d1d8c33`:

- `blueprint/nodes/GE-S4-trackLimits.md`: `288b6887c9cdeda69cbe6f67a6e9e2b6bbc92a229ca5c94fc84f90775b87cc10`
- `blueprint/nodes/GE-S4-diskGeometry.md`: `b2baf93941a118932eab35cbbf61affe56802a1126c5530e5032b8f285d4b30f`
- `blueprint/nodes/GE-S4-track.md`: `71c02033bfeb2844904caad1a90f20f6522c804208fbc5a2177c1b841a35566d`
- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean`: `0c3ccc811a0c534d952b7b1eb1ce8987143b27a4a98ba78fea8f31d684792646`
- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean`: `881069cac1bd19a36f4ce892503f801accf7c8699321725c01eaef51e77bad5d`

Untracked/saved review log (computed via `shasum -a 256`):

- `formalization_Yangyang/.lake/logs/currents-GE-S4-trackLimits-review.log`: `b260236c2d6240737e9eedb802df6ca9c469968585bb883163fdf84459f754b6`

## Checker Receipts

- `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S4-trackLimits` → exit 0:
  `ok GE-S4-trackLimits: Proof layout as the sketch gate requires`
- `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --check-names blueprint/nodes/GE-S4-trackLimits.md formalization_Yangyang/.lake/logs/currents-GE-S4-trackLimits-review.log` → exit 0:
  `OK check-names: 2 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`

## Verdict Summary

| Node | Scope | Verdict |
| --- | --- | --- |
| `GE-S4-trackLimits` | `expansion` | **PASS** |

## Step-by-Step Mathematical and Lean-Correspondence Review

### Target Statement vs. Saved Print
Checked `GrassmannianYangyang.trackLimits` in `formalization_Yangyang/.lake/logs/currents-GE-S4-trackLimits-review.log` (and `TrackLimits.lean`) against `GE-S4-trackLimits.md` and `GrassmannianYangyang.diskGeometry` (`currents-GE-S4-diskGeometry-review.log` and `DiskGeometry.lean`):
- The definitions of `disk`, `circle`, `ray`, `d`, and `back` match identically between `GE-S4-trackLimits` and `GE-S4-diskGeometry`.
- Side conditions `1 ≤ scale` and `0 ≤ D`, quasigeodesic inequalities `|t - s| / scale ≤ d (c s) (c t) ≤ scale * |t - s|`, compact chord hypotheses on `[a, b]` (`a ≤ b`), and all conclusions (distinct ordered ideal limits `a ≠ b`, full unit-speed line with ordered limits and bidirectional `D`-tracking, and both based half-rays for `ε ∈ {1, -1}` with starting point `c 0`, ordered limits `if ε = 1 then b else a`, and bidirectional `D`-tracking) are accurately reflected in the proof.

### Step 1: Describe recentered and reversed comparison lines
- **Assessment**: **Correct.** Splitting an isometric signed line through `a` into its nonnegative (`t ↦ γ t`) and reversed (`t ↦ γ (-t)`) unit-speed rays applies `GE-S4-diskGeometry`'s based-ray characterization (Clause 3(d), `∃! u : circle, ∀ t : ray, c t = line (a, u, t.val)`), giving directions `u_+, u_- ∈ circle`. Moving `a` to `0` maps the points at `t` and `-t` (`t > 0`) to `tanh(t/2) u_+` and `tanh(t/2) u_-`; distance `2t` forces `‖u_+ - u_-‖ = 2`, hence `u_- = -u_+`, so `γ(s) = line (a, u_+, s)` for all `s ∈ ℝ`. Joint continuity of `line : C(disk × circle × ℝ, disk)` is directly exported by `GE-S4-diskGeometry`.
- **Non-blocking note 1 (frozen input detail)**: `GrassmannianYangyang.diskGeometry` does not export Möbius invariance `d (back a x) (back a y) = d x y` as a standalone conjunct. Because `d` and `back` are explicit `let`-bound complex formulas in `trackLimits`, the formalizing worker can prove `d (back a x) (back a y) = d x y` directly by elementary algebra (the same two norm identities recorded in `GE-S4-diskGeometry` Step 2).
- **Non-blocking note 2 (typo)**: Line 35 of `blueprint/nodes/GE-S4-trackLimits.md` contains a literal tab character in `$\tanh(t/2)$` (bytes `$\x09anh(t/2)$`). Unambiguous in context.

### Step 2: Exhaust the two based half-paths
- **Assessment**: **Correct.**
  - Positive half-path uses `[0, n]` directly; negative half-path uses `[-n, 0]` and reverses time from `line_n L_n = c 0` (`γ_n t = line_n (L_n - t)`), which by Step 1 is `line (c 0, v_n, t)`. In both cases `L_n = d (c 0) (c (±n)) ≥ n / λ`.
  - Compactness of `circle` yields a convergent subsequence of directions `v_{n_k} → v`, defining the limiting ray `l t = line (c 0, v, t)` based at `c 0`.
  - Forward matching bound (fixed `s ≥ 0`): for `n_k ≥ s`, a match `t_k ∈ [0, L_{n_k}]` satisfies `0 ≤ t_k = d (c 0) (γ_{n_k} t_k) ≤ d (c 0) (c (ε s)) + d (c (ε s)) (γ_{n_k} t_k) ≤ λ s + D`.
  - Reverse matching bound (fixed `t ≥ 0`): eventually `t ≤ n_k / λ ≤ L_{n_k}`, and a match `s_k ∈ [0, n_k]` satisfies `0 ≤ s_k ≤ λ d (c 0) (c (ε s_k)) ≤ λ (d (c 0) (γ_{n_k} t) + D) = λ (D + t)`.
  - Extracting further subsequences in these compact intervals and applying joint continuity of `line`, continuity of `c`, and compatibility of `d` with the disk topology (`μ` from `GE-S4-diskGeometry`) preserves the exact constant `D` in both directions.
  - Consistent with `GE-S4-track` Step 4 (and cleanly adapts the negative half-ray to the `[a, b]` chord interface of `trackLimits`).

### Step 3: Exhaust the signed path with a compact set of centers
- **Assessment**: **Correct.**
  - On `[-n, n]`, choosing `τ_n ∈ [0, L_n]` with `d (c 0) (line_n τ_n) ≤ D` and recentering `γ_n(t) = line_n (τ_n + t)` places the center `a_n = γ_n 0` in the closed `d`-ball of radius `D` about `c 0`, which is compact in the disk topology by `ProperSpace` and topology compatibility in `GE-S4-diskGeometry`.
  - Both available chord lengths `τ_n` and `L_n - τ_n` are at least `n / λ - D` by the triangle inequality from `c 0` and the lower quasigeodesic bound.
  - Compactness of `closedBall (c 0) D × circle` yields a convergent subsequence `(a_{n_k}, u_{n_k}) → (a_*, u_*)` and limiting unit-speed line `γ_* t = line (a_*, u_*, t)`.
  - Forward matching bound (fixed `s ∈ ℝ`): `|t_k| = d a_{n_k} (γ_{n_k} t_k) ≤ d a_{n_k} (c 0) + d (c 0) (c s) + d (c s) (γ_{n_k} t_k) ≤ 2D + λ |s|`.
  - Reverse matching bound (fixed `t ∈ ℝ`): eventually `|t| ≤ n_k / λ - D`, so `t ∈ [-τ_{n_k}, L_{n_k} - τ_{n_k}]`, and a match `s_k ∈ [-n_k, n_k]` satisfies `|s_k| ≤ λ d (c 0) (c s_k) ≤ λ (d (c 0) a_{n_k} + |t| + D) ≤ λ (2D + |t|)`.
  - Subsequence extraction and joint continuity preserve the exact constant `D` in both directions. Matches `GE-S4-track` Step 5.

### Step 4: Identify and distinguish the ideal limits
- **Assessment**: **Correct.**
  - From `d(z, w) ≤ D`, `‖z - w‖ ≤ sinh(D/2) sqrt((1 - ‖z‖^2)(1 - ‖w‖^2))`, which tends to `0` as either point approaches `circle`.
  - For either half-ray, matched comparison times satisfy `t(s) ≥ s / λ - D → ∞`, so `c(ε s)` tends to the corresponding ray's ideal end `e_ε`.
  - If `e_{-1} = e_1`, `GE-S4-diskGeometry` Clause 3(d) gives the same explicit formula for both rays based at `c 0`, so `l_{-1} = l_1`. Reverse-matching at large `t` gives `s_+, s_- ≥ (t - D) / λ`, yielding `2 (t - D) / λ^2 ≤ (s_+ + s_-) / λ ≤ d (c s_+) (c (-s_-)) ≤ 2D`, a contradiction for large `t`. Hence `e_{-1} ≠ e_1`.
  - Reverse-matching points along either end of `γ_*` gives path parameters with `|s_k| → ∞` (by the upper quasigeodesic bound and triangle inequality); passing to a constant-sign subsequence identifies each end of `γ_*` with one of `e_{-1}, e_1`. Since `γ_*` has two distinct ends, the end sets coincide, and optional time reversal `t ↦ γ_* (-t)` enforces the prescribed order `(e_{-1}, e_1)` while preserving unit speed and both full-line `D`-tracking bounds.
  - **Non-blocking note 3 (frozen input detail)**: `GrassmannianYangyang.diskGeometry` exports `back a (-u.val) ∈ circle` and `back a u.val ∈ circle`, not `back a (-u.val) ≠ back a u.val` explicitly; the worker obtains `back a (-u.val) ≠ back a u.val` in a few lines of algebra from the explicit formula for `back` (`2 u (1 - ‖a‖^2) ≠ 0`).
  - Matches `GE-S4-track` Step 6.

## What Was Not Checked

- No Lake build or Lean proof compilation was run (forbidden by the review brief).
- `GE-S4-diskGeometry` proof internals were not re-audited (already expansion-reviewed and passed); only its frozen Lean statement (`currents-GE-S4-diskGeometry-review.log` and `DiskGeometry.lean`) was checked as the input interface.
