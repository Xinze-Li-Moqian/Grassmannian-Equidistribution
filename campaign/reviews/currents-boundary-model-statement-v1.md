# Currents · Boundary and hyperbolic model v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_e7b9602fe580`, Dispatch `ctx_da88faa6f78e`, session `orca_session_id:e83575e3-5883-4247-8948-2ef7be36c191`, terminal `structworker_a99ac133-4ad0-4d3d-b850-a674fc15d01c`, assigning lead Run `run_9f77944b8d22` (source lead `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`).

## Per-node verdicts

- `GE-D4-current` (`GrassmannianYangyang.geodesicCurrents`): **PASS**
- `GE-S4-hyp` (`GrassmannianYangyang.auxiliaryHyperbolicModel`): **PASS**

## Candidate receipt

```
commit 65a4b302cdebe98c0c7909abddd56b3f66e9fb5b
sha256 f7445d236c086a2a635728e88bc3c1184c9c1fccceca537201777cdd634ddae4  blueprint/nodes/GE-D4-current.md
sha256 6fa18aaaccc423d46e6ebfbe886ed7176dab4740d711c0f0ae9a323b9430aa9c  blueprint/nodes/GE-S4-hyp.md
sha256 763d08eae7c04bb2a66e15acefec2c100aa168fc4544bf35f23844af9dd0ad44  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeodesicCurrent.lean
sha256 fd8797410882e45d6213e79c71e8991e0c83aa3931f8ea57ae6fe308265bcb3b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean
(computed by: campaign_ops.py receipt-hashes --commit 65a4b302cdebe98c0c7909abddd56b3f66e9fb5b blueprint/nodes/GE-D4-current.md blueprint/nodes/GE-S4-hyp.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeodesicCurrent.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean)
```

Working-tree blobs of all four candidate files matched `65a4b302cdebe98c0c7909abddd56b3f66e9fb5b` (`git diff` empty before appending the two verdict lines).

Validated print logs (checked via `check_blueprint.py --root ../blueprint --check-print`):

```
OK .lake/logs/currents-GE-D4-current-review.log: 5791 bytes uncompressed, sha256 f4fc35e5a65b02d688c95274fb8de8a6bacdba66594d25325352cb0482683293; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK .lake/logs/currents-GE-S4-hyp-review.log: 5960 bytes uncompressed, sha256 a3c4b8b1b230220ec9484ce8947f2e9efc90b9c4e2b725e34f299fe7fa708a4b; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Source passages

- `overleaf/sections/04-currents.tex:3-8`:
  "Throughout this section $\chi(M)<0$. Fix an auxiliary hyperbolic metric and identify the ideal boundary of the universal cover $\widetilde M$ with a circle. A geodesic current is a $\pi_1(M)$-invariant Radon measure on the space of unordered pairs of distinct points of this circle. Convergence is tested on continuous compactly supported functions."
- `paper/sections/04-currents.tex:9-13`:
  "Fix an auxiliary hyperbolic metric, so the ideal boundary of the universal cover $\widetilde M$ is a circle. A geodesic current is a $\pi_1(M)$-invariant Radon measure on the space of unordered pairs of distinct points of this circle. Convergence is tested on continuous compactly supported functions."

## Finding-by-finding review

### GE-D4-current (`GrassmannianYangyang.geodesicCurrents`) — PASS

Compared the elaborated type and full definition body in `currents-GE-D4-current-review.log` (lines 1–101, 0 elisions) against `overleaf/sections/04-currents.tex:3-8`, `paper/sections/04-currents.tex:9-13`, and `blueprint/nodes/GE-D4-current.md`.

- **Boundary-pair coefficient quotient.** The carrier type `E := {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}` with the subspace topology from `ℂ × ℂ` realizes `((S¹ × S¹) \ Δ) / swap` with its quotient topology. The map `(a, b) ↦ (a + b, a * b)` from compact `S¹ × S¹` to Hausdorff `ℂ × ℂ` identifies pairs with the same monic quadratic `(X - a)(X - b)`, so its fibers are exactly the swap orbits `{(a, b), (b, a)}`; hence it induces a homeomorphism `(S¹ × S¹) / swap ≃ₜ im`, and restricting to the open saturated complement of the diagonal `Δ` yields a homeomorphism `((S¹ × S¹) \ Δ) / swap ≃ₜ E` with the subspace topology. `E` is locally compact, Hausdorff, second-countable, and σ-compact, with its Borel σ-algebra inherited from `ℂ × ℂ`.
- **Induced deck action semantics.** The parameter `action : Γ →* (E ≃ₜ E)` is a group homomorphism into `E ≃ₜ E`, whose Mathlib `Group` multiplication is composition `(f * g) x = f (g x)`, giving a left action by homeomorphisms on `E`. Every `action a` is continuous and hence Borel measurable, so `∀ a : Γ, μ.map (action a) = μ` expresses exact pushforward `Γ`-invariance of the measure `μ` on `E` (matching the induced diagonal action from `GE-S4-hyp`'s boundary circle action without quotienting `E` by `Γ`).
- **Radon regularity.** The predicate `MeasureTheory.Measure.Regular μ` requires `IsFiniteMeasureOnCompacts μ`, `OuterRegular μ`, and `InnerRegularWRT μ IsCompact IsOpen`. Because `E` is locally compact, Hausdorff, second-countable, and σ-compact, `Measure.Regular μ` coincides with positive Borel Radon measures finite on compact sets, with no total mass bound.
- **Compactly supported tests and vague topology.** The second projection `TopologicalSpace.induced (fun μ (f : CompactlySupportedContinuousMap E ℝ) ↦ ∫ x, f x ∂μ) inferInstance` pulls back the product topology on `(E →C_c ℝ) → ℝ` along integration against every real-valued continuous compactly supported test function `f ∈ C_c(E, ℝ)`. For every `μ ∈ (geodesicCurrents action).1`, finiteness on compact sets ensures every `f ∈ C_c(E, ℝ)` is Bochner-integrable with respect to `μ`, so convergence in `(geodesicCurrents action).2` restricted to currents is exact vague convergence on all `ψ ∈ C_c(E)`. The consumer-use block in `GE-D4-current.md` elaborates downstream per the validated log.

No defects found.

### GE-S4-hyp (`GrassmannianYangyang.auxiliaryHyperbolicModel`) — PASS

Compared the elaborated type in `currents-GE-S4-hyp-review.log` (lines 1–70, 0 elisions) against `overleaf/sections/04-currents.tex:3-6`, `paper/sections/04-currents.tex:9-13`, `blueprint/nodes/GE-S4-hyp.md`, and inputs `GE-D1-metric`, `GE-D4-chi`, `GE-S6-GB`.

- **Hypotheses and surface conventions.** The model space `B` is a 2-dimensional real inner product space (`Fact (finrank ℝ B = 2)`); `M` is a smooth (`∞`), boundaryless (`𝓘(ℝ, B)`), compact, Hausdorff, second-countable, connected Borel manifold with basepoint `x₀ : M` and `surfaceEuler B M < 0`. No orientability assumption is imposed, matching the nonorientable-allowed surface convention.
- **Exact Poincaré normalization.** The witness `h : SmoothMetric B M` satisfies `∀ x : M, h.scalarCurvature x = -2`, which in TauCeti's convention (`Scalar = n(n-1)κ` in dimension `n = 2`, consistent with `GE-S6-GB` and `TauCeti.HyperbolicMetric`) is exact constant Gaussian curvature `K = -1`. On `UniversalCover x₀`, the local `RiemannianBundle` instance installs the pullback metric `(h.universalCover x₀).toRiemannianMetric` (which is the unique source of `ENorm` on the semireducible `TangentSpace 𝓘(ℝ, B) x` for `Manifold.riemannianEDist`). The target distance (local binding diskDistance, equal to `2 * Real.arsinh (‖z - w‖ / √((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))`) is the exact curvature `-1` Poincaré unit-disk distance (since `sinh(d(z, w)/2) = |z - w| / √((1 - |z|²)(1 - |w|²))`, matching `d(0, r) = 2 artanh r = ∫₀ʳ 2 dt / (1 - t²)`). The division-by-zero and `Real.sqrt` flags in the review print are harmless: the distance function is only evaluated at `(e x).val, (e y).val ∈ Metric.ball 0 1`, where `1 - ‖z‖² > 0` and `1 - ‖w‖² > 0`, so the radicand and denominator are strictly positive and the distance is nonnegative (no `ENNReal.ofReal` clipping).
- **Single disk and boundary conjugacy.** A single homeomorphism `e` from `UniversalCover x₀` to `Metric.ball (0 : ℂ) 1` identifies `Manifold.riemannianEDist` with `ENNReal.ofReal` of the Poincaré disk distance and conjugates the canonical left deck action `•` of `FundamentalGroup M x₀` on `UniversalCover x₀` to `action` on `Metric.closedBall (0 : ℂ) 1` restricted to the open disk. Both `MulAction (FundamentalGroup M x₀) (UniversalCover x₀)` and the `Group` structure on `Homeomorph` (`Homeomorph.mul_apply`: `(f * g) x = f (g x)`) are left actions, so the conjugacy `(action a (e x)).val = (e (a • x)).val` has matching variance. The restriction `(action a z).val = (boundary a z).val` on `Metric.sphere (0 : ℂ) 1` uniquely fixes `boundary` by density of the open disk in the Hausdorff closed disk.
- **Full deck action including orientation reversals.** Neither `M` nor `action`/`boundary` restricts to orientation-preserving maps: `closedDisk ≃ₜ closedDisk` and `unitCircle ≃ₜ unitCircle` include both Möbius and anti-Möbius hyperbolic isometries. The remaining four conjuncts explicitly assert that the deck action is isometric (`riemannianEDist (a • x) (a • y) = riemannianEDist x y`), free (`a • x = x → a = 1`), properly discontinuous (`{a | ∃ x, x ∈ K ∧ a • x ∈ K}.Finite` for compact `K`), and cocompact (`∃ K, IsCompact K ∧ ∀ x, ∃ a, a • x ∈ K`).

No defects found.

## Evidence and limits

- Checked candidate blobs at `65a4b302cdebe98c0c7909abddd56b3f66e9fb5b`, source passages in `overleaf/sections/04-currents.tex` and `paper/sections/04-currents.tex`, input nodes `GE-D1-metric`, `GE-D4-chi`, `GE-S6-GB`, and upstream Mathlib/TauCeti definitions (`MeasureTheory.Measure.Regular`, `CompactlySupportedContinuousMap`, `Homeomorph.mul_apply`, `TauCeti.UniversalCover` action, `Bundle.ContMDiffRiemannianMetric.universalCover`, `scalarCurvature`, `exists_hyperbolicMetric_metric_eq_rescale`).
- Reused validated mechanical prints `currents-GE-D4-current-review.log` and `currents-GE-S4-hyp-review.log` after verifying them with `check_blueprint.py --root ../blueprint --check-print`.
- Per the resource limit, did not run any Lake build, cache get, or package update. Statement review only: no proof, expansion, acceptance, or freeze verdict is given; `GE-D4-mass` and `GE-S4-min` are outside this batch.
