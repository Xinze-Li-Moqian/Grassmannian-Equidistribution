# Statement Review: `closing` helpers (`closing-helpers-statement-v1`)

## Provenance

- **Date:** 2026-12-14
- **Reviewer:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Role / Stage:** `reviewer` / `statement` (independent; authored nothing in package `closing`)
- **Orca Session:** `orca_session_id:40017721-944d-437b-817a-5acb2fda76c3`
- **Terminal Handle:** `structworker_d8d23807-e0ab-4599-a475-eb4564f06598`
- **Task / Dispatch:** `task_9342665a8cb4` / `ctx_f507c956cec4`
- **Assigning Lead Session:** `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`
- **Independent Copy Targets:** intake `dispatch:ctx_6b3063b291d6`, coordinator `run:run_cef001381d97`

## Candidate Commit and Verified File Hashes

Verified with `campaign_ops.py receipt-hashes --commit e2582c8e88631aec48e0ae3fc79b2a4e0ac57e98 ...`:

- **Candidate commit:** `e2582c8e88631aec48e0ae3fc79b2a4e0ac57e98` (`Mark the closing argument references that need adaptation`)
- `25ee28eaa26f19f4a6be4de180512c7c8f2ff2722ff576cf006351f3ff42a142`  `blueprint/nodes/GE-S1-directions.md`
- `15850ea09408b1fde1d3c1cab419810afb88b782a605e69ddbf036025778b7a1`  `blueprint/nodes/GE-S1-approx.md`
- `162525193238410849da1fc73159fc1281c67158a298bfc1fccf95c8e4fb36c9`  `blueprint/nodes/GE-S1-jet.md`
- `ed9a7f05140013f42be597b5639844038fd84d471c8d102855e90a70fa3f31cb`  `blueprint/nodes/GE-S1-pullback.md`
- `b971ed20a674b4cefeaac2b542da8f36bf84cd66e449684455664bafb37ef383`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DenseDirections.lean`
- `16502b66bd1ff82e7c29913c28f1add5b643643b80d1f69d9d44e480f4945cbf`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ApproximatePeriodicMarks.lean`
- `d0eda4892dc98eaa3766e6c53f031970928c683408ee933e2bcf90b9361e88d8`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/RealizeTangentJet.lean`
- `032d296ab64ee27d5d2cf6f2334e7ce66c984ee0e1b821bd3725e98f6dd771f5`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PullbackPeriodicMarks.lean`

## Summary of Verdicts

| Node | Declaration | `--review` Check | Verdict |
| --- | --- | --- | --- |
| `GE-S1-directions` | `GrassmannianYangyang.denseDirections` | Exit 0, complete print, 0 elisions | **PASS** |
| `GE-S1-approx` | `GrassmannianYangyang.approximatePeriodicMarks` | Exit 0, complete print, 0 elisions | **PASS** |
| `GE-S1-jet` | `GrassmannianYangyang.realizeTangentJet` | Exit 0, complete print, 0 elisions | **PASS** |
| `GE-S1-pullback` | `GrassmannianYangyang.pullbackPeriodicMarks` | Exit 0, complete print, 0 elisions | **PASS** |

## Mechanical Statement Checks

Ran serially in `formalization_Yangyang/`:

1. `python3 .../check_blueprint.py --root ../blueprint --review GE-S1-directions` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 6 statement inputs (`GE-D1-line`, `GE-D1-flow`, `GE-D1-reverse`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-lines`) recorded `audited`.
2. `python3 .../check_blueprint.py --root ../blueprint --review GE-S1-approx` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 4 statement inputs (`GE-D1-flow`, `GE-D1-sphere`, `GE-D2-radial`, `GE-D1-metric`) recorded `audited`.
3. `python3 .../check_blueprint.py --root ../blueprint --review GE-S1-jet` — exit 0, `[statement checked]`, 0 elisions (`⋯`), statement input (`GE-D1-metric`) recorded `audited`.
4. `python3 .../check_blueprint.py --root ../blueprint --review GE-S1-pullback` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 3 statement inputs (`GE-D1-flow`, `GE-D1-sphere`, `GE-D1-metric`) recorded `audited`.

## Node-by-Node Statement Review

### 1. `GE-S1-directions` (`GrassmannianYangyang.denseDirections`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S1-directions.md` and `audit/CLOSING_LEMMA.md:39-47` (plus `paper/sections/01-introduction.tex:83-91`). For any fixed smooth metric `g : SmoothMetric B M` on a closed, connected, smooth 2-manifold `M` (no orientability assumption), if `lineProjection g '' {z : UnitSphere g | ∃ t : ℝ, 0 < t ∧ geodesicFlow g t z = z}` is dense in `TangentLines g`, then `{z : UnitSphere g | ∃ t : ℝ, 0 < t ∧ geodesicFlow g t z = z}` is dense in `UnitSphere g`.
- **No sequence or equidistribution hypothesis:** Verified that the hypothesis is directly the density of the image of *all* periodic unit vectors under `lineProjection g`, without any sequence `γ : ℕ → MarkedOrbit g` or equidistribution assumption.
- **Interface compatibility:** Connects cleanly from `GE-T1.1` (`theorem11`, whose dense union of projected orbits is a subset of the projected periodic-vector set by the additive flow law) to `GE-C1.2` Step 1 and `GE-S1-approx`.
- **Revised adaptation markings:** Verified `Directions.lean:36` (`dense_periodic_of_dense_lines`, which takes a sequence `γ`) and `Surfaces.lean:72` (`periodic_directions_of_grassmannian`, which takes `γ` and `ProjectedEquidistributed`). Both are accurately marked `Adapt`.

### 2. `GE-S1-approx` (`GrassmannianYangyang.approximatePeriodicMarks`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S1-approx.md` and `audit/CLOSING_LEMMA.md:48-54`. Given `g : SmoothMetric B M`, density in the smooth metric topology (`chartCInftyTopology` via `open scoped GrassmannianEquidistribution.SmoothMetric TauCeti.MetricCInfty`) of metrics with dense periodic unit vectors, and `z : UnitSphere g`, produces sequences `h : ℕ → SmoothMetric B M`, `w : ∀ n, UnitSphere (h n)`, and `T : ℕ → ℝ` such that `h n → g` smoothly, `(w n).val → z.val` in the fixed total tangent bundle `TM = TangentBundle 𝓘(ℝ, B) M`, and `0 < T n ∧ geodesicFlow (h n) (T n) (w n) = w n` for all `n`.
- **Varying metrics, fixed `TM`, positive periods:** Verified that `w n : UnitSphere (h n)` varies over the unit spheres of `h n`, while convergence `(w n).val → z.val` is stated in the fixed total tangent bundle `TangentBundle 𝓘(ℝ, B) M`. Periods satisfy `0 < T n` with no spurious uniform bound.
- **Interface compatibility:** Hypothesis matches the output of `GE-C1.2` Step 1 (combining `GE-T1.1`, `GE-S1-directions`, and `GE-S3-baire`); conclusion feeds directly into `GE-S1-jet` and `GE-S1-pullback` in `GE-C1.2` Steps 2–3.
- **Revised adaptation markings:** Verified `Rescaling.lean:31` (`exists_normalization`), `Rescaling.lean:51` (`dense_periodic_rescale`), and `Proof.lean:29` (`closing_of_dense_periodic_metrics`). All three are accurately marked `Adapt` with the note that they cover ingredients only.

### 3. `GE-S1-jet` (`GrassmannianYangyang.realizeTangentJet`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S1-jet.md` and `audit/CLOSING_LEMMA.md:55-75`. Given `z : TM` with `z.snd ≠ 0` and `w : ℕ → TM` with `w n → z`, produces `F : ℕ → M ≃ₘ^∞⟮IB, IB⟯ M` and a common compact set `K : Set M` with `K ⊆ (chartAt B z.proj).source` such that:
  1. `∀ n, EqOn (F n) id Kᶜ` (common compact support in the single chart at `z.proj`);
  2. Smooth convergence to `id` in charts: for every `x : M` and compact `K' ⊆ (chartAt B x).target`, eventually `MapsTo (F n) ((chartAt B x).symm '' K') (chartAt B x).source` and for every `k : ℕ`, `iteratedFDeriv ℝ k ((chartAt B x) ∘ F n ∘ (chartAt B x).symm)` converges uniformly on `K'` to `iteratedFDeriv ℝ k id`;
  3. Eventual exact tangent-map realization: `∀ᶠ n in atTop, tangentMap IB IB (F n) z = w n`.
- **No spurious parameters:** Unused `g : SmoothMetric B M` is omitted by Lean from the elaborated signature. Inner `K : Set B` shadows outer `K : Set M` only inside the universal quantifier with no ambiguity.
- **Tail reindexing check:** Reindexing `(h, a, T, F)` by a common tail `j ↦ N + j` (for `N` from `eventually_atTop` on `tangentMap IB IB (F n) z = w n`) preserves `Tendsto` for `h` and `a`, preserves eventual `MapsTo` and `TendstoUniformlyOn` at every derivative order `k` in every chart, preserves `0 < T` and periodicity, and upgrades eventual jet equality to `∀ j, tangentMap IB IB (F (N + j)) z = (a (N + j)).val`, matching the all-index premise of `GE-S1-pullback` exactly.
- **Revised adaptation markings:** Verified `TangentMotion.lean:61` (`exists_smooth_tangent_motion`), whose proof constructs `chartExtend` on a compact closed ball in `extChartAt` but omits the common compact support from its theorem statement. Marking it `Adapt` with that explanation is accurate.

### 4. `GE-S1-pullback` (`GrassmannianYangyang.pullbackPeriodicMarks`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S1-pullback.md` and `audit/CLOSING_LEMMA.md:77-86`. Given `g : SmoothMetric B M`, `z : UnitSphere g`, `h k : ℕ → SmoothMetric B M` with `h n → g`, `F : ℕ → Diff` converging smoothly to `id` in charts (identical clause to `GE-S1-jet`), exact pointwise pullback bilinear-form identity `(k n).inner x v w = (h n).inner (F n x) (mfderiv IB IB (F n) x v) (mfderiv IB IB (F n) x w)` for all `n, x, v, w`, periodic marks `a n : UnitSphere (h n)` with `(a n).val → z.val`, exact all-index total tangent-map equality `tangentMap IB IB (F n) z.val = (a n).val`, and positive periods `T n > 0` with `geodesicFlow (h n) (T n) (a n) = a n`, concludes:
  1. `Tendsto k atTop (𝓝 g)` in the smooth metric topology;
  2. For every `n`, `(k n).inner z.val.proj z.val.snd z.val.snd = 1` and `∃ w : UnitSphere (k n), w.val = z.val ∧ geodesicFlow (k n) (T n) w = w`.
- **Exact tangent-map and period identities:** Verified that `tangentMap IB IB (F n) z.val = (a n).val` enforces both base-point and fiber-velocity equality, and the conclusion preserves the exact unchanged period `T n` and matches `GE-C1.2` (`GrassmannianYangyang.corollary12`) directly when paired with `0 < T n`.
- **Revised adaptation markings:** Verified `Pullback.lean:47` (`return_pullback`, accurately marked `Import` as it applies verbatim at each index `n`) and `Pullback.lean:68` (`close_at_fixed_metric`, accurately marked `Adapt` since it holds the metric fixed rather than varying `h n → g`).

## Scope Not Checked

- This is a **statement review only**. No proofs, proof sketches, full builds, axiom closures (`--lean` / `--deep`), or edits to `formalization/` or `formalization_Yangyang/` were performed.
