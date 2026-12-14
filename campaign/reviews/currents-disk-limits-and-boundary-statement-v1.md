# Currents · Disk limits and boundary statement review v1

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_a0f8cda0db3a`, Dispatch `ctx_57943116ca52`, session `orca_session_id:635474d0-b648-4013-801c-6989af5218ae`, terminal `structworker_c790191c-4938-4d57-ae7e-39093ce210cd`, assigning lead Run `run:run_9f77944b8d22` (source Task `task_746f5efa196d`, source Dispatch `ctx_ba9c3ab674ba`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdicts

- `GE-S4-trackLimits` (`GrassmannianYangyang.trackLimits`): **PASS**
- `GE-S4-diskBoundary` (`GrassmannianYangyang.poincareDiskBoundary`, `fingerprint: n1:00000000bcdf0710`): **PASS**

## Candidate and print-log receipts

Candidate commit: `0bf1babb6513d549acdf0452b962d9478e601817` (`State compact matching limits in the Poincaré disk`).

Node and Lean files (computed by `campaign_ops.py receipt-hashes --commit 0bf1babb6513d549acdf0452b962d9478e601817 blueprint/nodes/GE-S4-trackLimits.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean blueprint/nodes/GE-S4-diskBoundary.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PoincareDiskBoundary.lean blueprint/nodes/GE-S4-diskGeometry.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean`; working-tree diff vs candidate was empty for all four reviewed target files before appending verdict lines):

```
commit 0bf1babb6513d549acdf0452b962d9478e601817
sha256 a71466157f9fa98e9b01c0310f0a99717c6d3ed002075fcee5a90fb354543881  blueprint/nodes/GE-S4-trackLimits.md
sha256 0c3ccc811a0c534d952b7b1eb1ce8987143b27a4a98ba78fea8f31d684792646  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean
sha256 fb19b32840308263e217747fb5a05a2a5c9241aebae71e73a30033e7a6160568  blueprint/nodes/GE-S4-diskBoundary.md
sha256 c172c1e0e3416ae11b1783b26f3f6790cd6d7ee021794747d81300ba699527dc  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PoincareDiskBoundary.lean
sha256 b2baf93941a118932eab35cbbf61affe56802a1126c5530e5032b8f285d4b30f  blueprint/nodes/GE-S4-diskGeometry.md
sha256 881069cac1bd19a36f4ce892503f801accf7c8699321725c01eaef51e77bad5d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean
```

Saved `--review` print logs verified with `shasum -a 256` and `check_blueprint.py --root ../blueprint --check-print` (both report `0 elisions, 0 printer failures/fallbacks, 0 Lean errors`, matching their `-print-check.log` files):

- `formalization_Yangyang/.lake/logs/currents-GE-S4-trackLimits-review.log`: `sha256 b260236c2d6240737e9eedb802df6ca9c469968585bb883163fdf84459f754b6` (7108 bytes)
- `formalization_Yangyang/.lake/logs/currents-GE-S4-diskBoundary-review.log`: `sha256 5b7273d96b06f9604995e58bc6d89b0b83fc60c3d50e974f5d52191661295a51` (3790 bytes)

## Node-by-node comparison

### 1. `GE-S4-trackLimits` (`GrassmannianYangyang.trackLimits`) — PASS

- **Source / consumer:** Internal tracking child (`variant: project`, `proof_inputs: [GE-S4-diskGeometry]`), sole consumer `GE-S4-track` (Steps 4–6 of its passed expansion, `paper/sections/04-currents.tex:78-85`), `blueprint/nodes/GE-S4-trackLimits.md`.
- **Statement check:**
  - Explicit Poincaré disk primitives: `disk := Metric.ball (0 : ℂ) 1`, `circle := Metric.sphere (0 : ℂ) 1`, `ray := Set.Ici (0 : ℝ)`, explicit Poincaré distance `d z w = 2 * Real.arsinh (‖z - w‖ / √((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))`, and Möbius back-map `back a z = (z + a) / (1 + star a * z)`. Every formula matches `GE-S4-track` (`UniformHyperbolicTracking.lean`) and `GE-S4-diskGeometry` (`DiskGeometry.lean`) identically.
  - Quasigeodesic input: `c : C(ℝ, disk)`, `scale D : ℝ`, `1 ≤ scale`, `0 ≤ D`, and `|t - s| / scale ≤ d (c s) (c t) ≤ scale * |t - s|` for all `s, t : ℝ`. Matches `GE-S4-track` verbatim.
  - Compact-interval matching input: for every `a ≤ b`, there exist `u : circle` and `line : C(ℝ, disk)` with `(line t).val = back (c a) ((Real.tanh (t / 2) : ℂ) * u.val)`, `line 0 = c a`, `line (d (c a) (c b)) = c b`, unit-speed `d (line s) (line t) = |t - s|`, and bidirectional matching within `D` between `s ∈ Icc a b` and `t ∈ Icc 0 (d (c a) (c b))`. The degenerate case `a = b` holds cleanly (with `d (c a) (c a) = 0`, any `u : circle`, `Icc 0 0 = {0}`, and `d (c a) (line 0) = 0 ≤ D`), and for `a < b` it is directly supplied by `GE-S4-diskGeometry` and `GE-X-morseTracking`.
  - Conclusions: asserts distinct `a, b : circle` (`a ≠ b`) with `Tendsto (fun t ↦ (c t).val) atBot (𝓝 a.val)` and `Tendsto (fun t ↦ (c t).val) atTop (𝓝 b.val)`, a unit-speed full hyperbolic line `line : C(ℝ, disk)` with the same ordered ideal limits `a` (at `atBot`) and `b` (at `atTop`) tracking `c` in both directions within `D`, and for each `ε ∈ {1, -1}` a unit-speed ray `l : C(ray, disk)` based at `l ⟨0, le_rfl⟩ = c 0` with `atTop` limit `if ε = 1 then b.val else a.val` tracking `s ↦ c (ε * s.val)` in both directions within the same `D`. This matches the conclusion of `GE-S4-track` verbatim (`le_rfl` and `le_refl 0` are definitionally equal).
  - Mathematical soundness: the hypothesis suffices to prove all conclusions (for the negative ray, reversing the chord on `[-n, 0]` yields a unit-speed ray starting at `c 0`, which `GE-S4-diskGeometry` represents as `back (c 0) (tanh(t/2) * v_n)`, and compactness of `circle` and closed disk balls passes to the limit with the exact constant `D`).
- **Checked Lean edge-case flags:** `divByZero` and `Real.sqrt` are harmless on the stated domain: `‖z.val‖ < 1` and `‖w.val‖ < 1` keep `(1 - ‖z.val‖^2) * (1 - ‖w.val‖^2) > 0`; `1 ≤ scale` keeps `scale > 0`; `2 ≠ 0`; and `‖(Real.tanh (t / 2) : ℂ) * u.val‖ < 1` together with `‖(c a).val‖ < 1` keeps `1 + star (c a).val * z ≠ 0`.
- **Assessment:** Exact match with Statement, Conventions, `GE-S4-diskGeometry`, and consumer `GE-S4-track`.

### 2. `GE-S4-diskBoundary` (`GrassmannianYangyang.poincareDiskBoundary`) — PASS

- **Frozen record:** Unchanged frozen statement, `fingerprint: n1:00000000bcdf0710`, shared since `2026-12-13` with cross-package consumer `GE-S5-limit` (in package `selection`) in addition to `GE-S4-hyp` (in package `currents`).
- **Statement check:**
  - Universe polymorphism: `{Γ : Type u} [Group Γ]` handles `FundamentalGroup M o` cleanly for both `GE-S4-hyp` and `GE-S5-limit`.
  - Subspaces and metric: `disk := Metric.ball (0 : ℂ) 1`, `closedDisk := Metric.closedBall (0 : ℂ) 1`, `circle := Metric.sphere (0 : ℂ) 1` (all carrying subspace topologies of `ℂ`), and `d z w = 2 * Real.arsinh (‖z - w‖ / √((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))`, matching `GE-S4-hyp` (`AuxiliaryHyperbolicModel.lean`) and `GE-S5-limit` (`DiagonalMeasureLimit.lean`) identically.
  - Isometry and extension predicates: `preservesDistance F` requires `d (F z) (F w) = d z w` for `F : Equiv.Perm disk` without restricting orientation (permitting both orientation-preserving and orientation-reversing isometries). `extendsToClosedDisk F A` for `A : closedDisk ≃ₜ closedDisk` requires agreement with `F` on `disk` (via `Metric.ball_subset_closedBall`) and bidirectional boundary preservation `‖z.val‖ = 1 ↔ ‖(A z).val‖ = 1`.
  - Clause 1: every distance-preserving `F : Equiv.Perm disk` admits a unique `A : closedDisk ≃ₜ closedDisk` satisfying `extendsToClosedDisk F A`.
  - Clause 2: every group homomorphism `action : Γ →* Equiv.Perm disk` into distance-preserving permutations admits a unique pair `extension : (Γ →* (closedDisk ≃ₜ closedDisk)) × (Γ →* (circle ≃ₜ circle))` extending `action` on `disk` and restricting compatibly on `circle` (`Metric.sphere_subset_closedBall`). Function-composition multiplication matches across `Equiv.Perm disk`, `closedDisk ≃ₜ closedDisk`, and `circle ≃ₜ circle`.
  - Consumer compatibility (`GE-S5-limit`): Step 3 of `blueprint/nodes/GE-S5-limit.md` conjugates the deck action on `UniversalCover o` by `e : UniversalCover o ≃ₜ disk` to obtain `FundamentalGroup M o →* Equiv.Perm disk` preserving `d`, then applies Clause 2 directly to recover `deck` and `boundary` for `GE-S4-domain`, `GE-S4-radon`, and `GE-P4.3`.
  - Non-blocking prose note: `blueprint/nodes/GE-S4-diskBoundary.md` still contains the original creation note `(its sole consumer)` referring to `GE-S4-hyp`; the Lean statement itself is fully general and unaffected.
- **Checked Lean edge-case flags:** `divByZero` and `Real.sqrt` occur only in `d` on `Metric.ball (0 : ℂ) 1`, where `(1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2) > 0`.
- **Assessment:** Exact match with Statement, Conventions, `GE-S4-hyp`, and the new cross-package consumer `GE-S5-limit`.

## What was not checked

- No Lake build, compilation, or proof verification was performed (statement-stage review only, using validated `--review` / `--check-print` logs and pinned candidate blobs).
- No expansion or proof-sketch check was performed (those belong to the expansion/proof stages; `GE-S4-diskBoundary` was already accepted on its proof in `campaign/reviews/currents-definitions-boundary-acceptance-v1.md`).
