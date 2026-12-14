# Geodesics · GE-S5-axis expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_26953720ea16`, Dispatch `ctx_e2b6a01c8108`, session `orca_session_id:7c9e51d0-72df-4c52-ba5f-5d8a669b1d21`, terminal `structworker_c4ccbd14-9e89-4074-9b7b-29f4de845d49`, Run `run_458a0e90ef7b` (assigning lead coordinator session `orca_session_id:43a6e245-df21-45c5-b6f8-31a56193f778`, Lead 6 source Task `task_0ea9d6c105ee` / Dispatch `ctx_e7f43c5d0ffd`). Authored nothing in `geodesics`.

## Per-node verdict

- `GE-S5-axis` (`GrassmannianYangyang.liftedAxis`): **PASS**

## Candidate receipt

```
commit 5e455024225a1778efe1620cdea0b4360b6de498
sha256 d23364d555c1623626079302f4b6c380e1d78d2cf4d2e7f712898128a0124ec3  blueprint/nodes/GE-S5-axis.md
sha256 419610ef1f565550edc85e0d63bcdb02c31687ddf0ccbbfce9e01770d81252b1  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean
sha256 7ba6b64c06407a74475dc369c609ccc077c927b24dbce1d89e6e981f4e9569de  blueprint/nodes/GE-S4-min.md
sha256 60d3a508990a2a5ec60549897847e6c9f3e3069834775af905ff0870ef6179a5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean
(computed by: campaign_ops.py receipt-hashes --commit 5e455024225a1778efe1620cdea0b4360b6de498 blueprint/nodes/GE-S5-axis.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean blueprint/nodes/GE-S4-min.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean)
```

Working-tree blobs of all four files matched commit `5e455024225a1778efe1620cdea0b4360b6de498` prior to appending the Review log line (`git diff 5e455024225a1778efe1620cdea0b4360b6de498 -- ...` was empty).

Mechanical checks run from `formalization_Yangyang` (no Lake build):

- `check_blueprint.py --root ../blueprint --proof-layout GE-S5-axis`:
  `ok GE-S5-axis: Proof layout as the sketch gate requires`
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-axis.md`:
  `OK ../blueprint/nodes/GE-S5-axis.md: 11 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 11 distinct name(s), 11 found in sources, 0 by Lean probe, 0 unresolved`

## Finding-by-finding review

### GE-S5-axis (`GrassmannianYangyang.liftedAxis`) — PASS

Reviewed `blueprint/nodes/GE-S5-axis.md` against `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean`, `blueprint/nodes/GE-S4-min.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean`, the frozen statement input definitions (`Represents.lean`, `NoConjugatePoints.lean`, `SmoothMetric.lean`, `MarkedOrbit.lean`, `GeodesicFlow.lean`, `BaseProjection.lean`, `UnitSphere.lean`), the source passage (`paper/sections/05-selection.tex:14-19`), and the strict library reference implementations (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean`, `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean`, `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/LengthLift.lean`, `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean`, `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean`, `formalization/GrassmannianEquidistribution/Topology/Covering/Loop.lean`).

1. **Step 1 — Lift through any initial point and pullback cover setup.**
   - Installs `g.toRiemannianMetric` on `M` and its pullback on `X = UniversalCover o`, using the manifold charts and `ConnectedSpace M` to obtain `LocallyPathConnectedSpace M`, `SemilocallySimplyConnectedSpace M`, `PathConnectedSpace M`, `SimplyConnectedSpace X`, `IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o)`, and `IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q`, matching `Proof.lean:65–74`.
   - Equips `X` with `TauCeti.MetricSpace.ofRiemannianMetric`, whose topology agrees with the covering topology and gives `IsRiemannianManifold 𝓘(ℝ, B) X`.
   - Identifies `β(t) = baseProjection g (geodesicFlow g t γ.point)` with `maximalGeodesic 𝓘(ℝ, B) M m v` via `GrassmannianEquidistribution.SmoothMetric.geodesic_unit` (`Geodesic.lean:52–54`), where `‖v‖ = 1`.
   - For any `x ∈ X` with `q x = m`, lifts `v` via surjectivity of `dq_x` to a unit tangent `u ∈ T_x X`, transfers geodesic completeness from compact `M` via `TauCeti.IsLocalRiemannianIsometry.isGeodesicallyCompleteAt_of_isCoveringMap`, obtains the complete unit-speed maximal geodesic `σ_x` with `q ∘ σ_x = β`, and identifies any continuous lift of `β` starting at `x` with `σ_x` via `IsCoveringMap.eq_of_comp_eq` on preconnected `ℝ`. Accurately generalizes `Axis.lean:51–74` to arbitrary `x` in the fiber over `m`.

2. **Step 2 — Monodromy selection, covering uniqueness on both domains, and deck translation.**
   - From `g.represents δ γ` (`FreeClass.lean:43–44`), unpacks the continuous monodromy witness `ℓ : C(unitInterval, X)` with `q ∘ ℓ = (fun s ↦ β (s * T))` and `ℓ 1 = δ • ℓ 0`. Applying Step 1 at `x = ℓ 0` and covering uniqueness (`IsCoveringMap.eq_of_comp_eq`) on preconnected `[0, 1]` yields `σ_x T = ℓ 1 = δ • σ_x 0`, proving the first conjunct of `liftedAxis`.
   - For any `c` satisfying `lifts c`, uses `γ.apply_period` and the flow law to obtain `β (t + T) = β t`. Both `t ↦ c (t + T)` and `t ↦ δ • c t` are continuous lifts of `β` agreeing at `0` by `lifts c`; covering uniqueness on preconnected `ℝ` gives `∀ t : ℝ, c (t + T) = δ • c t` (matching `Axis.lean:81–89`).
   - Induction on `n : ℕ` (base `δ^0 = 1`, step applying `c (n * T + T) = δ • c (n * T)` and `mul_smul` with `pow_succ'`) gives `c (n * T) = δ^n • c 0` for all `n : ℕ`, including `n = 0`.

3. **Step 3 — Clamped competitor lift.**
   - From `HasMonodromy (UniversalCover.proj (x₀ := o)) a (fun t ↦ b t.val)` (for either `a = δ` or `a = δ⁻¹`), unpacks `ℓ : C(unitInterval, X)` and defines `p = ℓ ∘ Set.projIcc 0 1 zero_le_one`. Continuity follows from `ℓ.continuous.comp continuous_projIcc`; because `projIcc 0 1` is the identity on `[0, 1]`, `EqOn (q ∘ p) b (Icc 0 1)` and `p 1 = a • p 0` hold directly, preserving `a` in both orientation cases. Accurately adapts `LengthLift.lean:47–62`.

4. **Step 4 — Exact application of `GE-S4-min` and lower bound on the endpoint-constrained infimum.**
   - Every hypothesis of `GrassmannianYangyang.universalCoverMinimization` (`UniversalCoverMinimization.lean:20–40`) is satisfied by the exact types and instances constructed in Step 1: 2D `B`, compact connected Hausdorff smooth `M`, `X = UniversalCover o` with `MetricSpace.ofRiemannianMetric`, pulled-back smooth `RiemannianBundle`, `IsRiemannianManifold 𝓘(ℝ, B) X`, `SimplyConnectedSpace X`, `g : SmoothMetric B M`, `hg : NoConjugatePoints g`, `q = UniversalCover.proj (x₀ := o)`, `IsCoveringMap q`, and `IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q`.
   - Applying the fourth conjunct of `universalCoverMinimization` to `c = σ_x` (complete unit-speed geodesic from Step 1) at `s = 0` and `t = r = n * T ≥ 0` gives `dist (c 0) (c r) = |r - 0| = r` (including `n = 0`, where `r = 0`). Step 2 identifies `c r = δ^n • x`, so `edist x (δ^n • x) = ENNReal.ofReal r`.
   - For any admissible competitor `p` (`Continuous p`, `p 0 = x`, `p 1 = δ^n • x`, `IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (q ∘ p) 0 1`), induction on the piecewise `C¹` witness (lifting `C¹` regularity via local diffeomorphism of `q`, identifying piece lengths via local isometry, applying the Riemannian `edist ≤ pathELength` bound on each piece, and combining via `edist_triangle` and `pathELength_add`, matching `LengthLift.lean:29–45`) yields `ENNReal.ofReal r ≤ g.loopLength (q ∘ p)`, hence the same lower bound for the infimum.

5. **Step 5 — Rescaled axis witness and upper bound (including `n = 0`).**
   - Sets `p s = c (r * s)` with `r = n * T ≥ 0`. It is continuous with `p 0 = x` and `p 1 = c r = δ^n • x`.
   - Projects to `s ↦ β (r * s) = maximalGeodesic 𝓘(ℝ, B) M m (r • v)` by `GrassmannianEquidistribution.SmoothMetric.geodesic_smul` (`Geodesic.lean:56–61`). Compactness gives full geodesic interval for `r • v`, so `q ∘ p` is `C¹` (hence piecewise `C¹` on `[0, 1]` as a single piece).
   - `TauCeti.Manifold.pathELength_maximalGeodesic` (as used in `Proof.lean:48–51`) gives `g.loopLength (q ∘ p) = ENNReal.ofReal (‖r • v‖ * (1 - 0)) = ENNReal.ofReal r` since `‖v‖ = 1` and `r ≥ 0`, uniformly covering `n = 0` (constant path of length `0`).
   - Together with Step 4, this proves exact equality of the endpoint-constrained infimum to `ENNReal.ofReal (n * γ.period)` for all `n : ℕ`.

6. **Dependencies, Lean correspondence, and Open issues.**
   - `proof_inputs` lists only `[GE-S4-min]`; no `GE-X-morseTracking` dependency is claimed.
   - Lean correspondence accurately cites `Axis.lean:51–89`, `LengthLift.lean:47–62`, `lift_edist_le_length`, and `GrassmannianYangyang.universalCoverMinimization`.
   - Open issues properly marks `[filled]` for identifying the upstairs distance with the frozen endpoint-constrained infimum and covering `n = 0`.

No defects found.

## What was not checked

- Did not run any Lake build, `check_blueprint.py --review` Lean probe, `lake update`, or `cache get` (per task instructions: review using pinned sources and existing evidence without a Lake build).
- Did not inspect TauCeti internal proof bodies beyond the verified call sites in `formalization/GrassmannianEquidistribution/`.
- Did not create a Git commit or modify any file other than this report and the single `expansion` line appended to the Review log of `blueprint/nodes/GE-S5-axis.md`.
