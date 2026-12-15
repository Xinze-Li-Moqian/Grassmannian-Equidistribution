# Expansion Review: `GE-X-morse-FrameExists`

## Provenance

- **Reviewer configuration:** `antigravity` / `Gemini 4 Neon (Medium)` (effort `default`), role `reviewer`, stage `expansion`
- **Review Task / Dispatch:** `task_7c78c6c283a7` / `ctx_88aa860e1817`
- **Orca session / terminal handle:** `orca_session_id:40317880-46f4-4e3e-bb6f-a28ec74add10` / `structworker_59b1e725-96ec-403d-a39d-e0ce622fbd6c`
- **Assigning lead:** Lead 10 (Task `task_005c2ad35f93`, Dispatch `ctx_92c4adedebae`, coordinator session `orca_session_id:73bc5d81-68ab-461b-aa9c-a789ff14754b`)
- **Independent copy recipient:** paper coordinator Run `run:run_cef001381d97`
- **Independence:** Authored nothing in package `literature` or target node `GE-X-morse-FrameExists`.
- **Review date:** 2026-12-14

## Summary of Verdicts

| Node | Scope | Verdict | Candidate Commit |
| --- | --- | --- | --- |
| `GE-X-morse-FrameExists` | `expansion` | **PASS** | `4345f27b2b5478ea2842a3e9593f7ed6879dd9dd` |

## Reviewed Candidate and Input Hashes

Candidate commit `4345f27b2b5478ea2842a3e9593f7ed6879dd9dd` ("Expand Morse connector construction and shallow case", verified identical to working tree prior to appending the Review log line):

```text
commit 4345f27b2b5478ea2842a3e9593f7ed6879dd9dd
sha256 86591e4929a2db96f67415897a368fca45087230cde155cb6c3ff6095397f9f0  blueprint/nodes/GE-X-morse-FrameExists.md
(computed by: campaign_ops.py receipt-hashes --commit 4345f27b2b5478ea2842a3e9593f7ed6879dd9dd blueprint/nodes/GE-X-morse-FrameExists.md)
```

Inspected local AFP source and frozen Lean files (computed by `shasum -a 256`):

```text
318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975  .lake/logs/lead8-Morse_Gromov_Theorem.thy
d513d8654100ea9a8d74d2fc79fc600bbb4f16d5eab2ff1dc87a2d7cd17b3cd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FrameExists.lean
ae1b08b29e9fdf3fa01223bd9894d6fface062d392d6d00f772f5729ee1f58d8  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Frame.lean
99bf329a9ce16c1edbcfe5fd6db05a4d7509fb37a4504b6f23c785d8fbcbbed2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Geodesic.lean
558265c8ba9623eb513b272a11d73aede63a91385aa9cc4fde16b45806191743  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Hyperbolic.lean
72c44e817f90e15fbf1bf711c2826f8f5936a1322f313ea5238ec62b23b3aeff  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TriangleSide.lean
3723759068cb03db81c33b1acb694842b910ce4acccc581d6deaa53d27aac6fd  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentGeometry.lean
3000547bb71d626458db5e5da755d8661ce824521ff20afb0ab50b9991b98d6f  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ProjectionFirstCrossing.lean
1eda390b13b7afa3b860bb0bdbaba8a2b80599e06876c972ffcd4266aaae4b80  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ProjectionBounds.lean
cb8ddc20cbd170c8528b6fb15d5e98fd5b181e696331c9822e39a10c9abd0920  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/QuasiconvexThickening.lean
ec118084ecc65515da06d47c6f030c51c418681c3f627c0ca5cfc4facfb742b2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentBetween.lean
adb735d5bb334c47419a7e4ab34a3497f9acdc48d0ae9788b463600ab36a2d7c  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Projection.lean
```

## Mechanical Checks

1. **Proof layout gate:**
   `python3 .../check_blueprint.py --proof-layout GE-X-morse-FrameExists`
   - `ok GE-X-morse-FrameExists: Proof layout as the sketch gate requires`
2. **Unelided statement and definition-body review prints (`check_blueprint.py --root ../blueprint --review <ID>` from `formalization_Yangyang`):**
   - `GE-X-morse-FrameExists` (`GrassmannianYangyang.Hyperbolic.existsMorseFrame`): `[statement checked]`, zero elisions.
   - `GE-X-morse-Frame` (`GrassmannianYangyang.Hyperbolic.MorseFrame`): `[statement checked]`, definition body printed, 1 consumer-use block elaborates downstream.
   - `GE-X-morse-Geodesic` (`GrassmannianYangyang.Hyperbolic.HasSegments`): `[statement checked]`, definition body printed, 1 consumer-use block elaborates downstream.
   - `GE-X-morse-Hyperbolic` (`GrassmannianYangyang.Hyperbolic.ProductBound`): `[statement checked]`, definition body printed, 1 consumer-use block elaborates downstream.
3. **Cited reports (`--check-names`):**
   - `GE-X-morse-FrameExists.md` cites only the AFP source `Morse_Gromov_Theorem.thy` and no separate local worker report/packet, so no `--check-names` target report is referenced.

---

## Node Review: `GE-X-morse-FrameExists` — **PASS**

### Frozen Statement, Dependencies, and Consumer Compatibility

- **Frozen statement match:** The displayed statement in `blueprint/nodes/GE-X-morse-FrameExists.md` matches `GrassmannianYangyang.Hyperbolic.existsMorseFrame` in `Frozen/Hyperbolic/FrameExists.lean` (fingerprint `n1:000000003b55924d`) verbatim.
- **Exact dependency check:** Every frozen input used across Steps 1–4 (`ProductBound`, `HasSegments`, `MorseFrame`, `SegmentBetween`, `IsProjection`, `triangleSideBounds`, `segmentGeometry`, `quasiconvexThickening`, `projectionFirstCrossing`, `projectionBounds`) matches the exact types, hypotheses, and constants invoked in the expanded proof.
- **Consumer compatibility (`ForwardTracking` and `PotentialGain`):**
  - `GE-X-morse-ForwardTracking` Step 2 enters the large-product branch `18 * η < Metric.gromovProduct (f z) (f u) (f v)` (AFP `L = 18 * delta`, line 1211 and `case False` at line 1267), restricts `ContinuousOn f (Icc a b)` to `Icc u v` with `z ∈ Icc u v`, and calls `existsMorseFrame` to obtain `MorseFrame η u l z r v f p H m`, which it passes directly to `morsePotentialGain`.
  - `GE-X-morse-PotentialGain` relies on every conjunct of `MorseFrame`: `l ∈ Icc u z`, `r ∈ Icc z v`, `SegmentBetween H (f z) m`, `∀ t ∈ Icc u v, IsProjection H (f t) (p t)`, both `14 * η` projection gaps (preserving symmetry under parameter reflection `t ↦ -t`), the `20 * η` cross-interval projection bound, and the `22 * η` Gromov-product comparison. All eight conjuncts are established in `GE-X-morse-FrameExists`.

### Step-by-Step Mathematical Verification

- **Step 1 (Connector construction and nearest-point projections):**
  - With `P = Metric.gromovProduct (f z) (f u) (f v) > 18 * η`, `0 ≤ δ` (`hδ.1`), and `δ < η` (`hη`), we have `0 < η` and `18 * η < P`.
  - `hX (f u) (f v)` provides `c : ℝ → X` with `SegmentMap c (f u) (f v)`. Setting `s_m = Metric.gromovProduct (f u) (f z) (f v)` and `m = c s_m`, Mathlib's `Metric.gromovProduct_nonneg` and `Metric.gromovProduct_le_dist_right` give `s_m ∈ Icc 0 (dist (f u) (f v))`, so `m ∈ G := c '' Icc 0 (dist (f u) (f v))`, `dist (f u) m = s_m`, and `dist m (f v) = dist (f u) (f v) - s_m`.
  - `triangleSideBounds hδ hc` yields `dist (f z) m ≤ P + 2 * δ` (first conjunct) and `P ≤ Metric.infDist (f z) G ≤ dist (f z) m` (second conjunct plus `Metric.infDist_le_dist_of_mem` since `m ∈ G`). Exact match with AFP lines 1268–1278.
  - `hX (f z) m` supplies a segment map `c_H` from `f z` to `m`, defining `H := c_H '' Icc 0 (dist (f z) m)` with `SegmentBetween H (f z) m`.
  - `segmentGeometry hH` gives `IsCompact H`, `f z ∈ H`, and `m ∈ H`. By compactness and nonemptiness (`IsCompact.exists_infDist_eq_dist`), classical choice selects `p : ℝ → X` with `IsProjection H (f t) (p t)` for every `t : ℝ` (in particular on `Icc u v`). Since `f z ∈ H`, `Metric.infDist (f z) H = 0`, so `dist (f z) (p z) = 0`, i.e., `p z = f z`. Setting `α_t = dist (f z) (p t)` gives `α_z = 0`. Exact match with AFP lines 1280–1301.

- **Step 2 (Endpoint coordinate lower bounds and two-sided first crossings):**
  - Since `m ∈ H` and `IsProjection H (f u) (p u)`, `dist (f u) (p u) ≤ dist (f u) m`. The triangle inequality gives `α_u = dist (f z) (p u) ≥ dist (f u) (f z) - dist (f u) m`. Substituting `dist (f u) m = (dist (f u) (f z) + dist (f u) (f v) - dist (f z) (f v)) / 2` yields `dist (f u) (f z) - dist (f u) m = (dist (f z) (f u) + dist (f z) (f v) - dist (f u) (f v)) / 2 = P`, so `α_u ≥ P`.
  - Symmetrically, `dist (f v) (p v) ≤ dist (f v) m = dist (f u) (f v) - dist (f u) m`, and `dist (f v) (f z) - (dist (f u) (f v) - dist (f u) m) = P`, giving `α_v ≥ P`. Exact match with AFP lines 1305–1312 and 1354–1364.
  - `(quasiconvexThickening hδ hX).1 (f z) m H hH` gives `IsQuasiconvex 0 H`.
  - **Left crossing on `[u, z]`:** `u ≤ z` from `hz`, `ContinuousOn f (Icc u z)` by restriction of `hf`, `IsProjection H (f t) (p t)` on `Icc u z`, and threshold `d_L = 18 * η + α_u - P`. Since `0 < η`, `α_u ≥ P`, and `18 * η < P`:
    - `4 * η + 2 * 0 = 4 * η ≤ 18 * η ≤ d_L`,
    - `d_L < α_u = dist (p u) (f z) = dist (p u) (p z)`.
    Hence `projectionFirstCrossing` applies with `K = 0` and produces `l ∈ Icc u z` satisfying `dist (p u) (p l) ≥ d_L - 4 * η = 14 * η + (α_u - P) ≥ 14 * η` and `∀ s ∈ Icc u l, dist (p u) (p s) ≤ 18 * η + α_u - P`. Exact match with AFP lines 1320–1340.
  - **Right crossing on `[z, v]` via reflection:** Applying `projectionFirstCrossing` to `t ↦ f (-t)` and `t ↦ p (-t)` on `Icc (-v) (-z)` (`-v ≤ -z`, continuity and projection preserved under `t ↦ -t`) with `K = 0` and threshold `d_R = 18 * η + α_v - P ∈ Icc (4 * η) α_v` produces `r' ∈ Icc (-v) (-z)`. Setting `r = -r'` yields `r ∈ Icc z v`, `dist (p v) (p r) ≥ d_R - 4 * η = 14 * η + (α_v - P) ≥ 14 * η`, and `∀ t ∈ Icc r v, dist (p v) (p t) ≤ 18 * η + α_v - P`. Cleanly matches AFP's `quasi_convex_projection_small_gaps'` (lines 1372–1392) using only the frozen prefix form.

- **Step 3 (Projection coordinate bounds and `20η` cross-interval bound):**
  - For `s ∈ Icc u l`, `p u, p s ∈ H`, so `segmentGeometry hH` gives `dist (p u) (p s) = |α_u - α_s|`. From Step 2, `α_u - α_s ≤ |α_u - α_s| ≤ 18 * η + α_u - P`, so `α_s ≥ P - 18 * η`.
  - Symmetrically, for `t ∈ Icc r v`, `α_v - α_t ≤ |α_v - α_t| = dist (p v) (p t) ≤ 18 * η + α_v - P`, so `α_t ≥ P - 18 * η`.
  - Since every `q ∈ H` has `q = c_H τ` for some `τ ∈ Icc 0 (dist (f z) m)`, we have `dist (f z) q = τ ≤ dist (f z) m ≤ P + 2 * δ` (Step 1). Thus both `α_s` and `α_t` lie in `[P - 18 * η, P + 2 * δ]`.
  - By `segmentGeometry hH`, `dist (p s) (p t) = |α_s - α_t| ≤ (P + 2 * δ) - (P - 18 * η) = 18 * η + 2 * δ ≤ 20 * η` (using `δ < η`).
  - Note: this coordinate-interval argument simplifies AFP's `P0`/`P` case split (lines 1405–1464) while producing the exact same `20 * η` bound with no gap.

- **Step 4 (Gromov-product comparison with `22η` loss):**
  - For `s ∈ Icc u l ⊆ Icc u v`, `projectionBounds hδ hH_qc (hp s) (hp s)` with `K = 0` and `q = f z ∈ H` gives `dist (f s) (p s) + α_s ≤ dist (f s) (f z) + 4 * δ`.
  - Expanding `Metric.gromovProduct (f z) (f s) (p s) = (dist (f z) (f s) + α_s - dist (f s) (p s)) / 2` yields `Metric.gromovProduct (f z) (f s) (p s) ≥ α_s - 2 * δ ≥ P - 18 * η - 2 * δ`.
  - Symmetrically, for `t ∈ Icc r v ⊆ Icc u v`, `Metric.gromovProduct (f z) (p t) (f t) ≥ α_t - 2 * δ ≥ P - 18 * η - 2 * δ`.
  - For `p s, p t ∈ H`, `dist (p s) (p t) = |α_s - α_t|` gives `Metric.gromovProduct (f z) (p s) (p t) = (α_s + α_t - |α_s - α_t|) / 2 = min α_s α_t ≥ P - 18 * η` (hence also `≥ P - 18 * η - 2 * δ` since `0 ≤ δ`).
  - Applying `hδ.2` (`ProductBound X δ`) twice at basepoint `f z`:
    1. along `(f s, p s, p t)`: `Metric.gromovProduct (f z) (f s) (p t) ≥ min (P - 18 * η - 2 * δ) (P - 18 * η) - δ = P - 18 * η - 3 * δ`;
    2. along `(f s, p t, f t)`: `Metric.gromovProduct (f z) (f s) (f t) ≥ min (P - 18 * η - 3 * δ) (P - 18 * η - 2 * δ) - δ = P - 18 * η - 4 * δ` (using `0 ≤ δ`).
  - Since `δ < η`, `P - 18 * η - 4 * δ ≥ P - 22 * η`, i.e., `Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η`. Exact match with AFP `Rec` (lines 1480–1539).

### Non-blocking Editorial Notes

1. Step 1 defines the point `π` at parameter `P` on `H` (well-defined since `0 < 18 * η < P ≤ dist (f z) m`, mirroring AFP's `pi_z`), though Steps 2–4 work cleanly via the coordinate `α_t = dist (f z) (p t)` without referencing `π` again. Harmless.
2. In Step 3, obtaining `α_t ≤ dist (f z) m` from `p t ∈ H` and `SegmentBetween H (f z) m` unfolds `SegmentBetween` (so `GE-X-morse-SegmentBetween` and `GE-X-morse-SegmentMap` will naturally appear in `proof_inputs` at sketch/formalization time alongside the planned dependencies already listed in `## Lean correspondence`).
3. `## Lean correspondence` still carries the pre-freeze boilerplate sentence ("The displayed Lean statement is a draft pending freeze eligibility and elaboration"), even though `status: statement-frozen` and `## Open issues` notes the freeze. Non-blocking; can be updated at sketch/formalization time.

---

## What Was Not Checked

- **Provider Lean proof compilation:** Outside the scope of this expansion review; no provider file exists yet and no `lake build` of a provider was run.
- **Upstream AFP mirror fetch:** Source correspondence was checked against the local project copy `.lake/logs/lead8-Morse_Gromov_Theorem.thy` (sha256 `318c5255…`); the upstream GitHub URL was not fetched over the network.
- **Proofs of frozen dependencies:** `projectionFirstCrossing` and `quasiconvexThickening` remain frozen stubs (`sorry`) and their proofs are outside the scope of this expansion review (`triangleSideBounds`, `segmentGeometry`, and `projectionBounds` are already proved/formalized).
