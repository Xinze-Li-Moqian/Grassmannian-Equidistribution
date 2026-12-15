# Author Preparation Report: `GE-S4-frame` and `GE-S4-diff` (`angular-prep-frame-diff`)

## 1. Provenance and Pinned Environment

- **Package / Stage / Role**: `angular` / `prepare` / `worker_hard` (pool index 1 of 2)
- **Agent / Model / Effort**: `antigravity` / `gemini-4-neon-medium` / `default`
- **Task / Dispatch / Session**: `task_28eb9894cd77` / `ctx_61774e2227e3` / `orca_session_id:cb75b83b-a2e5-483f-8865-2ff80e03cccf`
- **Assigning Lead**: `task_fabe2c10b51b` / `ctx_45ed61a6f73b` (lead `angular`)
- **Main Checkout HEAD**: `adbd54ee950aec4c7d94dfcb84675e1246dde44a`
- **Campaign Lake Project**: `formalization_Yangyang/`
  - `lean-toolchain`: `leanprover/lean4:v4.37.0-rc2`
  - `mathlib`: `a7bad5ae42e320dcf36ebf887120108d5239c727`
  - `TauCeti`: `c7c4564a2d2b8569c6b0b754ab2de02515355909`
  - `GrassmannianEquidistribution`: local path `../formalization`
- **Boundary**: Report-only preparation. No Lean files edited, no tactic/proof blocks written, no builds or compiler experiments run, no canonical blueprint or `formalization/` files modified.

### Input File Hashes (SHA256)

| Path | SHA256 |
| --- | --- |
| `blueprint/nodes/GE-S4-frame.md` | `50617466a1d89e38203384e09b5946fee314739a2876f5ba6374aaa659b58b58` |
| `blueprint/nodes/GE-S4-diff.md` | `cbbafe3a04f52f4307ddc9681fb88a092071782ea6aad1e155275ce0dc026c00` |
| `blueprint/nodes/GE-S4-sine.md` | `33347d83bae0bfdeeb268631786f85d03e2bdba624ef84c01c086d533d45d39d` |
| `blueprint/nodes/GE-S2-disint.md` | `e9f441bb9370fe9f442c01ce54d06d4756b2af37f9cc6f8188996cdb95c92ef9` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean` | `dc1b1d86bd7ce12f6ad448e98212b1e0b35d03932067b4beb4d951061e49f0c6` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean` | `7cffeef932526fb1fb06b7881190b18bfb382a70a46601fd27e5bcf4cf8265aa` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean` | `7c156305ad4acbafc989f73421cf118b63171c5b67083b6be600499a2ce5f2c6` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Disintegration.lean` | `aa2989d22a7e423e88b32cfd71df37100925dd6c5183f417376c321d1612247d` |
| `paper/sections/04-currents.tex` | `d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8` |

---

## 2. Frozen Target Statements and Exact Dependency Signatures

### 2.1 Frozen Targets

1. **`GE-S4-frame`** — `GrassmannianYangyang.angularFrameError`
   - File: `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean:34-71`
   - Source: `paper/sections/04-currents.tex:325-340`
   - Exact signature:
     - Context: `{B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]` and `(g : SmoothMetric B M)`, with `S := UnitSphere g`, `p := baseProjection g`, `Φ := geodesicFlow g`, `A₀ := (area g : Measure M)`.
     - Theorem: `angularFrameError (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g) (T : M → S → S) : Transport T → (BallMassBound) ∧ (SmoothFramePartitionAndIntegratedError)`.
     - Four conjuncts inside the conclusion:
       1. **Uniform ball mass**: `∃ C : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M, |(∫ y, ball ε x y ∂A₀) - 1| ≤ C * ε ^ 2`.
       2. **Finite smooth orthonormal frame partition with margin `r > 0`**: `∃ n U φ e f C r`, `0 < C`, `0 < r`, `∑ i : Fin n, φ i x = 1`, `IsOpen (U i)`, `ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ (φ i)`, `0 ≤ φ i x`, `IsCompact (tsupport (φ i))`, `tsupport (φ i) ⊆ U i`, `ContMDiffOn 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (e i x).val) (U i)` (and same for `f i`), `∀ x ∈ U i, p (e i x) = x ∧ p (f i x) = x ∧ dot (e i x) (f i x) = 0`, and `∀ x y, x ∈ tsupport (φ i) → d x y < r → y ∈ U i`.
       3. **Pointwise `O(d(p z, p w))` angle error**: `∀ i z w, p z ∈ tsupport (φ i) → d (p z) (p w) < r → |angular i z w - sine z (T (p z) w)| ≤ C * d (p z) (p w)`, where `angular i z w := |dot z (e i (p z)) * dot w (f i (p w)) - dot z (f i (p z)) * dot w (e i (p w))|`.
       4. **Uniform integrated error**: `∀ δ > 0, ∀ᶠ ε in 𝓝[>] 0, ∀ ρ : Measure S, IsFiniteMeasure ρ → ρ.map p = A₀ → |total ρ T ε - (∫ z, ∫ w, ball ε (p z) (p w) * F z w ∂ρ ∂ρ)| < δ`, where `F z w := ∑ i : Fin n, φ i (p z) * angular i z w`.

2. **`GE-S4-diff`** — `GrassmannianYangyang.angularDifferentiation`
   - File: `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean:37-61`
   - Source: `paper/sections/04-currents.tex:347-357`
   - Exact signature:
     - Same geometric context `(g : SmoothMetric B M)` and verbatim local definitions `dot`, `sine`, `d`, `Transport`, `ball`, `kernel`, `total`.
     - Additional definitions:
       - `energy (κ : Kernel M S) := ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂A₀`
       - `Disintegration (ν : Measure S) (κ : Kernel M S) := IsMarkovKernel κ ∧ (A₀).bind κ = ν ∧ (∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x)`
     - Theorem: `angularDifferentiation (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g) (ν : Measure S) (κ : Kernel M S) (T : M → S → S) : Transport T → IsFiniteMeasure ν → ν.map (reversal g) = ν → (∀ t : ℝ, ν.map (Φ t) = ν) → ν.map p = A₀ → Disintegration ν κ → Tendsto (total ν T) (𝓝[>] 0) (𝓝 (energy κ))`.

3. **Proof Inputs for `GE-S4-diff`**
   - **`GE-S4-sine`** — `GrassmannianYangyang.sineSeries` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean:12-15`):
     - `let a := fun (n : ℕ) (t : ℝ) ↦ (4 / π) * Real.cos (2 * (n + 1) * t) / (4 * (n + 1 : ℝ) ^ 2 - 1)`
     - `(∀ t : ℝ, HasSum (fun n ↦ a n t) (2 / π - |Real.sin t|)) ∧ ∃ b : ℕ → ℝ, Summable b ∧ ∀ (n : ℕ) (t : ℝ), |a n t| ≤ b n`.
   - **`GE-S2-disint`** — `GrassmannianYangyang.disintegrationAdmissible` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Disintegration.lean:26-43`, audited; note the file name is `Disintegration.lean`, not `DisintegrationAdmissible.lean`).
     - **Important observation**: `angularDifferentiation` already receives `(κ : Kernel M S)` and `Disintegration ν κ` (`IsMarkovKernel κ ∧ A₀.bind κ = ν ∧ ∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x`) directly as hypotheses! Thus `GE-S4-diff` does not need to invoke `disintegrationAdmissible` to construct `κ`; instead it uses `MeasureTheory.Measure.integral_bind` (`TauCeti/MeasureTheory/Integral/Bind.lean:116`) directly on `A₀.bind κ = ν`. (Note also that `GE-S4-diff` does not actually need flow or reversal invariance once `Disintegration ν κ` is supplied, though both are available in its context.)

---

## 3. Verified Pinned APIs (`TauCeti`, `Mathlib`, `GrassmannianEquidistribution`)

### 3.1 Riemannian Metric, Distance, Geodesic Flow, and Injectivity Radius

| Declaration | Module & Line | Exact Signature / Role |
| --- | --- | --- |
| `GrassmannianEquidistribution.SmoothMetric.area` | `formalization/.../Paper/Definitions/Measures/Borel.lean:68-71` | `def area (g : SmoothMetric B M) : FiniteMeasure M := ⟨riemannianVolume I M, inferInstance⟩` |
| `GrassmannianEquidistribution.UnitTangent.velocity_lift` | `formalization/.../Geometry/Manifold/Riemannian/UnitTangent.lean:81-85` | `(flow I M t z).val = TotalSpace.mk' B (maximalGeodesic I M z.val.proj z.val.snd t) (curveVelocity I (maximalGeodesic I M z.val.proj z.val.snd) t)` |
| `GrassmannianEquidistribution.UnitTangent.geodesic` | `formalization/.../Geometry/Manifold/Riemannian/UnitTangent.lean:87-94` | `IsGeodesicCurveOnFrom I (fun t ↦ (flow I M t z).val.proj) univ z.val.proj z.val.snd` |
| `TauCeti.MetricSpace.ofRiemannianMetric` | `TauCeti/Geometry/Manifold/Riemannian/Distance.lean:636-639` | `@[expose, reducible] def MetricSpace.ofRiemannianMetric [T3Space M] [PreconnectedSpace M] : MetricSpace M` (topology defeq to manifold topology; satisfies `IsRiemannianManifold I M` via line 643) |
| `TauCeti.Manifold.dist_le_toReal_pathELength` | `TauCeti/Geometry/Manifold/Riemannian/Distance.lean:481-486` | `dist x y ≤ (pathELength I γ a b).toReal` for `C¹` curve `γ` from `x` to `y` on `[a, b]` |
| `TauCeti.Manifold.exists_riemannianExp_eq_and_norm_eq_dist` | `TauCeti/Geometry/Manifold/Riemannian/Geodesic/Minimizing.lean:221-224` | `(ha : expDomain I M p = univ) (q : M) → ∃ v : TangentSpace I p, riemannianExp I M p v = q ∧ ‖v‖ = dist p q` |
| `TauCeti.Manifold.injectivityRadius_pos` | `TauCeti/Geometry/Manifold/Riemannian/Geodesic/InjectivityRadius/Basic.lean:325` | `theorem injectivityRadius_pos [CompactSpace M] : 0 < injectivityRadius I M` |
| `TauCeti.Manifold.isNormalDomain_ball_of_lt_injectivityRadiusAt` | `TauCeti/Geometry/Manifold/Riemannian/Geodesic/InjectivityRadius/Basic.lean:110-115` | `(hr₀ : 0 < r) (hr : ENNReal.ofReal r < injectivityRadiusAt I M p) → IsNormalDomain I M p (Metric.ball 0 r)` |

### 3.2 Normal-Coordinate Ball Area `1 + O(ε²)` (Günther + Bishop-Ricci Route)

Instead of performing a uniform-in-`x` multivariate Taylor expansion of `normDet (mfderiv (riemannianExp I M x))`, TauCeti already proves **both** constant-curvature comparison bounds on normal balls, which in dimension 2 yield `1 ± C ε²` uniformly in `x` with closed-form `cos`/`cosh` formulas:

| Declaration | Module & Line | Exact Signature / Role |
| --- | --- | --- |
| `CovariantDerivative.hasSectionalCurvatureAt_scalarCurvature_div_two` | `TauCeti/.../CovariantDerivative/Curvature/Polarization.lean:270` | In `finrank ℝ (TangentSpace I x) = 2`, sectional curvature at `x` equals `scalarCurvature x / 2` |
| `ContMDiffRiemannianMetric.continuous_scalarCurvature` | `TauCeti/.../CovariantDerivative/Curvature/Scalar/Basic.lean:315` | `Continuous g.scalarCurvature` (gives uniform `|K(x)| ≤ Λ` on compact `M`) |
| `CovariantDerivative.exists_bound_abs_ricciTensor_unit_of_isCompact` | `TauCeti/.../CovariantDerivative/Curvature/Ricci/Bounds.lean:34-36` | `∃ C ≥ 0, ∀ x ∈ K, ∀ v, ‖v‖ = 1 → |cov.ricciTensor x v v| ≤ C` |
| `TauCeti.guenther_of_sectionalCurvature_le` | `TauCeti/.../VolumeDensity/Guenther.lean:147-160` | Lower bound: `ENNReal.ofReal (n * modelBallVolume κ n r) * volume (Metric.ball 0 1) ≤ riemannianVolume I M (Metric.ball p r)` for `0 < r ≤ π / √κ`, `exp_p` injective on `ball 0 r`, `K ≤ κ` |
| `TauCeti.Manifold.IsNormalDomain.riemannianVolume_ball_le_model_of_ricci` | `TauCeti/.../VolumeDensity/Ricci.lean:52-62` | Upper bound: `riemannianVolume I M (Metric.ball p r) ≤ ENNReal.ofReal (n * modelBallVolume κ n r) * volume (Metric.ball 0 1)` for `ball 0 r ⊆ U` normal domain and `Ric ≥ (n-1) κ g` |
| `TauCeti.modelBallVolume_two_dim_of_pos` | `TauCeti/.../Trigonometric/Curvature/Volume.lean:137-139` | `0 < κ → modelBallVolume κ 2 r = (1 - Real.cos (√κ * r)) / κ` |
| `TauCeti.modelBallVolume_two_dim_of_neg` | `TauCeti/.../Trigonometric/Curvature/Volume.lean:148-150` | `κ < 0 → modelBallVolume κ 2 r = (Real.cosh (√(-κ) * r) - 1) / (-κ)` |
| `EuclideanSpace.volume_ball` | `Mathlib/MeasureTheory/Measure/Lebesgue/VolumeOfBalls.lean:308-310` | `volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) 1) = ENNReal.ofReal π` (since `√π ^ 2 / Gamma (2 / 2 + 1) = π / Gamma 2 = π`) |
| `TauCeti.riemannianVolume_sphere_eq_zero_of_completeSpace` | `TauCeti/.../VolumeDensity/GeodesicSpheres.lean:82-84` | `riemannianVolume I M (sphere p r) = 0` for `0 < r` on complete `M` |

### 3.3 Smooth Local Orthonormal Frames, Partitions of Unity, and Connection Derivative

| Declaration | Module & Line | Exact Signature / Role |
| --- | --- | --- |
| `TauCeti.exists_isLocalFrameOn_orthonormal` | `TauCeti/Geometry/Manifold/VectorBundle/GramSchmidt.lean:219-221` | `∀ x₀ : M, ∃ U, IsOpen U ∧ x₀ ∈ U ∧ ∃ u : Fin (finrank ℝ F) → Π x : M, V x, IsLocalFrameOn I F n u U ∧ ∀ x ∈ U, Orthonormal ℝ (u · x)` |
| `SmoothPartitionOfUnity.exists_isSubordinate` | `Mathlib/Geometry/Manifold/PartitionOfUnity.lean:559-560` | `(hs : IsClosed s) (U : ι → Set M) (ho : ∀ i, IsOpen (U i)) (hU : s ⊆ ⋃ i, U i) → ∃ f : SmoothPartitionOfUnity ι I M s, f.IsSubordinate U` |
| `GrassmannianEquidistribution.Surface.spin` & `contMDiffOn_spin` & `covariant_frame` | `formalization/.../Geometry/Manifold/Riemannian/Surface/Connection.lean:37-61` | `spin s i x := ⟪s 1 x, D (s 0) x (s i x)⟫`, smooth on `U`, and `D (s 0) x v = ω(v) • s 1 x`, `D (s 1) x v = -ω(v) • s 0 x` |
| `CovariantDerivative.IsMetricCompatible.hasDerivAt_inner_alongCurve` | `TauCeti/.../CovariantDerivative/AlongCurve/Metric.lean:399-408` | `HasDerivAt (fun r ↦ ⟪V r, W r⟫) (⟪alongCurve cov γ V t, W t⟫ + ⟪V t, alongCurve cov γ W t⟫) t` |

### 3.4 Differentiation, Disintegration, Kernel Measurability, and Dominated Convergence

| Declaration | Module & Line | Exact Signature / Role |
| --- | --- | --- |
| `Vitali.vitaliFamily` | `Mathlib/MeasureTheory/Covering/Vitali.lean:458-461` | `(μ : Measure α) [IsLocallyFiniteMeasure μ] (C : ℝ≥0) (h : ∀ x, ∃ᶠ r in 𝓝[>] 0, μ (closedBall x (3 * r)) ≤ C * μ (closedBall x r)) → VitaliFamily μ` |
| `VitaliFamily.ae_tendsto_average` | `Mathlib/MeasureTheory/Covering/Differentiation.lean:867-869` | `(hf : LocallyIntegrable f μ) → ∀ᵐ x ∂μ, Tendsto (fun a ↦ ⨍ y in a, f y ∂μ) (v.filterAt x) (𝓝 (f x))` |
| `MeasureTheory.Measure.integral_bind` | `TauCeti/MeasureTheory/Integral/Bind.lean:116-118` | `(hK : AEMeasurable K μ) (hf : Integrable f (μ.bind K)) → ∫ x, f x ∂μ.bind K = ∫ a, ∫ x, f x ∂K a ∂μ` |
| `MeasureTheory.StronglyMeasurable.integral_kernel` | `Mathlib/Probability/Kernel/MeasurableIntegral.lean:56-57` | `(hf : StronglyMeasurable f) → StronglyMeasurable fun x ↦ ∫ y, f y ∂κ x` |
| `MeasureTheory.StronglyMeasurable.integral_kernel_prod_right` | `Mathlib/Probability/Kernel/MeasurableIntegral.lean:78-79` | `(hf : StronglyMeasurable (uncurry f)) → StronglyMeasurable fun x ↦ ∫ y, f x y ∂κ x` |
| `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` | `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:68-72` | Filter-version DCT for `[l.IsCountablyGenerated]` (such as `𝓝[>] 0`) |
| `MeasureTheory.hasSum_integral_of_dominated_convergence` | `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:78-84` | Termwise `HasSum` integration for countable index sets |
| `tendsto_tsum_of_dominated_convergence` | `Mathlib/Analysis/Normed/Group/Tannery.lean:47-52` | Swaps `Tendsto` along filter `𝓕` with `∑' k` under a `Summable bound` |

---

## 4. Step-by-Step Proof Expansion Route: `GE-S4-frame` (`angularFrameError`)

### Constant Dependency Graph
1. `MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M` (compact `M` ⇒ `CompleteSpace M`, `T3Space M`, `PreconnectedSpace M` from `ConnectedSpace M`).
2. `r_inj > 0`: positive real strictly below `injectivityRadius 𝓘(ℝ, B) M` (from `injectivityRadius_pos`).
3. `Λ > 0`: uniform curvature bound on compact `M` such that `|scalarCurvature x / 2| ≤ Λ` and `|ricciTensor x v v| ≤ Λ * ‖v‖²` for all `x : M` and `v : TangentSpace 𝓘(ℝ, B) x`.
4. `ε₀ := min r_inj (min (π / √Λ) (1 / √Λ)) > 0`, `C₀ := Λ / 6` (depends only on `g` via `r_inj, Λ`).
5. Finite open cover `(U i)_{i : Fin n}` with smooth orthonormal frames `(e i, f i)` on `U i`, smooth partition of unity `φ : Fin n → M → ℝ` subordinate to `U` (`tsupport (φ i) ⊆ U i`).
6. Compact collar neighborhoods `K i` with `tsupport (φ i) ⊆ interior (K i) ⊆ K i ⊆ U i` (exists by compactness of `tsupport (φ i)` and regularity/local compactness of `M`).
7. `r_cov > 0`: uniform margin so that `∀ i, ∀ x ∈ tsupport (φ i), ∀ y, d x y < r_cov → y ∈ K i` (minimum over `i : Fin n` of `infDist` from compact `tsupport (φ i)` to closed `(interior (K i))ᶜ`).
8. `r_T > 0`: radius from `Transport T`. Set `r := min r_cov r_T > 0`.
9. `M_i ≥ 0`: supremum of `|spin_i 0 x| + |spin_i 1 x|` on compact `K i` (via `contMDiffOn_spin` and `IsCompact.exists_bound_of_continuousOn`). Set `C := max 1 (max_i M_i) > 0`.
10. Integrated error threshold: given `δ > 0`, choose `ε_δ := min (min r ε₀) (min (1 / √(2 * C₀)) (δ / (2 * C * A₀.real univ + 1)))` (so `∫ y, ball ε x y ∂A₀ ≤ 2` and `2 * C * ε * A₀.real univ < δ`).

### Step-by-Step Expansion

- **Step F1 (Identify `d x y` with `dist x y`)**:
  Install `letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩` and `letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M`. Prove `∀ x y : M, d x y = dist x y`:
  - `dist x y ≤ d x y`: for any `t ≥ 0` and `z : S` with `p z = x`, `p (Φ t z) = y`, the curve `γ s := p (Φ s z)` is a smooth unit-speed geodesic (`UnitTangent.geodesic`, `UnitTangent.velocity_lift`) with `pathELength 𝓘(ℝ, B) γ 0 t = ENNReal.ofReal t`, so `dist_le_toReal_pathELength` gives `dist x y ≤ t`. Taking `sInf` (nonempty by the next bullet) gives `dist x y ≤ d x y`.
  - `d x y ≤ dist x y`: if `x = y`, take `t = 0` and any `z : S` over `x` (exists since `finrank ℝ B = 2`). If `x ≠ y`, `CompactSpace M` gives `CompleteSpace M`, hence `expDomain 𝓘(ℝ, B) M x = univ`; `exists_riemannianExp_eq_and_norm_eq_dist` gives `v ∈ T_x M` with `exp_x v = y` and `‖v‖ = dist x y > 0`. Normalizing `u := ‖v‖⁻¹ • v` yields `z : S` with `p z = x` and `p (Φ (dist x y) z) = maximalGeodesic x u (dist x y) = exp_x v = y`, witnessing `dist x y ∈ {t ≥ 0 | ...}`.
  - Immediate corollary: `d` is symmetric, continuous, and `{y | d x y < ε} = Metric.ball x ε`, so `∫ y, ball ε x y ∂A₀ = A₀.real (Metric.ball x ε) / (π * ε ^ 2)` for `ε > 0`.

- **Step F2 (Uniform ball area `1 + O(ε²)`)**:
  - From `injectivityRadius_pos`, choose `r_inj > 0` with `ENNReal.ofReal r_inj < injectivityRadius 𝓘(ℝ, B) M`. Then for every `x : M` and `0 < ε ≤ r_inj`, `Metric.ball (0 : TangentSpace 𝓘(ℝ, B) x) ε` is a normal domain at `x` (`isNormalDomain_ball_of_lt_injectivityRadiusAt`), so `exp_x` is injective on `ball 0 ε`.
  - From `continuous_scalarCurvature` and `exists_bound_abs_ricciTensor_unit_of_isCompact` on compact `univ : Set M`, obtain `Λ > 0` bounding both `|scalarCurvature x / 2| ≤ Λ` (hence `sectionalCurvature ≤ Λ` via `hasSectionalCurvatureAt_scalarCurvature_div_two`) and `ricciTensor x v v ≥ -Λ * ‖v‖²`.
  - For every `x : M` and `0 < ε < ε₀ := min r_inj (min (π / √Λ) (1 / √Λ))`:
    - Lower bound (`guenther_of_sectionalCurvature_le` with `κ = Λ`, `n = 2`, `EuclideanSpace.volume_ball`):
      `2 * ((1 - cos (√Λ * ε)) / Λ) * π ≤ A₀.real (Metric.ball x ε)`.
    - Upper bound (`riemannianVolume_ball_le_model_of_ricci` with `κ = -Λ`, `n = 2`, `EuclideanSpace.volume_ball`):
      `A₀.real (Metric.ball x ε) ≤ 2 * ((cosh (√Λ * ε) - 1) / Λ) * π`.
  - Elementary real bounds on `u = √Λ * ε ∈ (0, 1]`:
    - `u ^ 2 / 2 - u ^ 4 / 24 ≤ 1 - cos u` (from `Real.cos_le_one_sub_mul_cos_sq` / Taylor remainder of `cos`), giving `1 - (Λ / 12) * ε ^ 2 ≤ A₀.real (Metric.ball x ε) / (π * ε ^ 2)`.
    - `cosh u - 1 ≤ u ^ 2 / 2 + u ^ 4 / 12` for `|u| ≤ 1` (from series/Taylor bound of `cosh`), giving `A₀.real (Metric.ball x ε) / (π * ε ^ 2) ≤ 1 + (Λ / 6) * ε ^ 2`.
  - Conclude `|(∫ y, ball ε x y ∂A₀) - 1| ≤ (Λ / 6) * ε ^ 2` uniformly in `x` for all `ε ∈ Ioo 0 ε₀`.

- **Step F3 (Finite smooth orthonormal frame cover, partition of unity, and collar `K_i`)**:
  - For each `x₀ : M`, `TauCeti.exists_isLocalFrameOn_orthonormal` (with `n = ∞`, `F = B`, `V = TangentSpace 𝓘(ℝ, B)`) gives an open neighborhood `U_x₀ ∋ x₀` and a smooth orthonormal frame `u : Fin (finrank ℝ B) → Π x, TangentSpace 𝓘(ℝ, B) x` on `U_x₀`. Reindex `Fin (finrank ℝ B)` to `Fin 2` via `finCongr Fact.out`.
  - By `CompactSpace M`, extract a finite open subcover indexed by `Fin n`: `(U i, u i)_{i : Fin n}`.
  - Package `e i x, f i x : S`: for `x ∈ U i`, take `⟨TotalSpace.mk' B x (u i 0 x), ...⟩` and `⟨TotalSpace.mk' B x (u i 1 x), ...⟩` (unit norm from `Orthonormal.norm_eq_one`); for `x ∉ U i`, pick an arbitrary unit vector at `x` (by `Classical.choice`; only `ContMDiffOn ... (U i)` is required).
  - Apply `SmoothPartitionOfUnity.exists_isSubordinate` to `isClosed_univ` and `U : Fin n → Set M`, obtaining `φ : Fin n → M → ℝ` with `∑ i, φ i x = 1`, `0 ≤ φ i x`, `ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ (φ i)`, `tsupport (φ i) ⊆ U i`, and `IsCompact (tsupport (φ i))` (closed subset of compact `M`).
  - For each `i : Fin n`, since `tsupport (φ i)` is compact and `⊆ U i` open in compact Hausdorff `M`, choose compact `K i` with `tsupport (φ i) ⊆ interior (K i) ⊆ K i ⊆ U i` and `r_i > 0` such that `∀ x ∈ tsupport (φ i), Metric.ball x r_i ⊆ K i`. Let `r_cov := min_i r_i > 0`, and `r := min r_cov r_T > 0` (where `r_T > 0` is from `Transport T`).

- **Step F4 (Uniform `O(d(p z, p w))` angle error along short geodesics — elementary frame-ODE route)**:
  Fix `i : Fin n`, `z, w : S` with `p z ∈ tsupport (φ i)` and `L := d (p z) (p w) < r`.
  - **Case `p z = p w` (`L = 0`)**: `Transport T` gives `T (p z) w = w`. Since `(e i (p z), f i (p z))` is an orthonormal basis of `T_{p z} M`, Lagrange's 2D identity `(z_e w_e + z_f w_f)^2 + (z_e w_f - z_f w_e)^2 = (z_e^2 + z_f^2)(w_e^2 + w_f^2) = 1` gives `angular i z w = √(1 - dot z w ^ 2) = sine z (T (p z) w)`, so the error is `0 ≤ C * 0`.
  - **Case `p z ≠ p w` (`0 < L < r`)**:
    1. By symmetry of `d`, `d (p w) (p z) = L < r_T`, so `Transport T` provides `z₀ : S` and continuous `v : ℝ → S` with `p z₀ = p w`, `p (Φ L z₀) = p z`, `v 0 = w`, `v L = T (p z) w`, `∀ t, p (v t) = p (Φ t z₀) ∧ dot (v t) (Φ t z₀) = dot w z₀`.
    2. **Stay inside `K i`**: for every `t ∈ Icc 0 L`, `Φ (L - t) (Φ t z₀) = Φ L z₀` has basepoint `p z` and `0 ≤ L - t ≤ L < r_cov`, so `d (p z) (p (Φ t z₀)) = d (p (Φ t z₀)) (p z) ≤ L - t < r_cov`, hence `γ t := p (Φ t z₀) ∈ K i ⊆ U i`.
    3. **Geodesic velocity rotation bound**: define `a t := ⟪(Φ t z₀).val.snd, (e i (γ t)).val.snd⟫` and `b t := ⟪(Φ t z₀).val.snd, (f i (γ t)).val.snd⟫` on `[0, L]`. By `IsMetricCompatible.hasDerivAt_inner_alongCurve`, the geodesic equation `alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) γ (curveVelocity 𝓘(ℝ, B) γ) t = 0`, and `Surface.covariant_frame`:
       `a' t = ω_i(γ' t) * b t` and `b' t = -ω_i(γ' t) * a t`, where `ω_i(γ' t) = a t * spin_i 0 (γ t) + b t * spin_i 1 (γ t)`.
       Hence `‖(a' t, b' t)‖ ≤ |ω_i(γ' t)| ≤ |spin_i 0 (γ t)| + |spin_i 1 (γ t)| ≤ M_i` for all `t ∈ Icc 0 L` (where `M_i := sup_{K i} (|spin_i 0| + |spin_i 1|)`). By the mean value theorem (`Convex.norm_image_sub_le_of_norm_deriv_le` on `Icc 0 L`), `√((a L - a 0)^2 + (b L - b 0)^2) ≤ M_i * L`.
    4. **Normal-component constancy of `v` via connectedness (no differentiability of `v` needed!)**:
       Define the continuous unit normal field `n t := (-b t) • (e i (γ t)).val.snd + (a t) • (f i (γ t)).val.snd ∈ T_{γ t} M` and scalar `s t := ⟪(v t).val.snd, n t⟫`.
       For every `t ∈ Icc 0 L`, `(γ' t, n t)` is an orthonormal basis of `T_{γ t} M`, so `c^2 + (s t)^2 = 1` where `c := dot w z₀` is constant.
       Thus `s : Icc 0 L → ℝ` is continuous and takes values in `{+√(1 - c^2), -√(1 - c^2)}`. Since `Icc 0 L` is connected (`isPreconnected_Icc`), `s` is constant on `Icc 0 L`, so `s L = s 0`.
    5. **Transfer to frame coordinates of `v` and determinant error**:
       Expanding `v t = c • γ' t + s 0 • n t` in `(e i (γ t), f i (γ t))` gives frame coordinates `(u_e t, u_f t) = (c * a t - s 0 * b t, c * b t + s 0 * a t)`.
       Since `(c, s 0)` is a unit vector, the Euclidean norm of `(u_e L - u_e 0, u_f L - u_f 0)` equals `√((a L - a 0)^2 + (b L - b 0)^2) ≤ M_i * L`.
       At `x = p z`, `sine z (T x w) = |z_e u_f L - z_f u_e L|` while `angular i z w = |z_e u_f 0 - z_f u_e 0|`. By reverse triangle inequality and Cauchy-Schwarz:
       `|angular i z w - sine z (T x w)| ≤ ‖(z_e, z_f)‖ * ‖(u_e 0 - u_e L, u_f 0 - u_f L)‖ = 1 * ‖(u_e 0 - u_e L, u_f 0 - u_f L)‖ ≤ M_i * L ≤ C * d (p z) (p w)`.

- **Step F5 (Uniform integrated error over all `ρ` with `ρ.map p = A₀`)**:
  - For `0 < ε < min r ε₀`, whenever `d (p z) (p w) < ε`, summing Step F4 weighted by `φ i (p z) ≥ 0` (with `∑ i, φ i (p z) = 1` and `φ i (p z) > 0 → p z ∈ tsupport (φ i)`) yields `|F z w - sine z (T (p z) w)| ≤ C * ε`.
  - Both `kernel T ε` and `ball ε (p z) (p w) * F z w` are bounded and measurable on `S × S` (hence integrable on finite `ρ × ρ`; note `F z w` is measurable because for `ε < r`, on `ball ε (p z) (p w) ≠ 0`, `φ i (p z) ≠ 0` forces `p z, p w ∈ U i`, so we may mask `angular i` by `p ⁻¹' U i` inside `F` or prove measurability directly on the open set `{(z, w) | p z ∈ U i ∧ p w ∈ U i}`).
  - Integrating in `w` then `z` and using `ρ.map p = A₀` (`integral_map`) twice:
    `|total ρ T ε - ∫ z, ∫ w, ball ε (p z) (p w) * F z w ∂ρ ∂ρ| ≤ C * ε * ∫ z, ∫ w, ball ε (p z) (p w) ∂ρ ∂ρ = C * ε * ∫ x, (∫ y, ball ε x y ∂A₀) ∂A₀`.
  - For `ε` small enough that `C₀ * ε ^ 2 ≤ 1`, Step F2 gives `∫ y, ball ε x y ∂A₀ ≤ 2` uniformly in `x`, so the RHS is `≤ 2 * C * A₀.real univ * ε < δ` uniformly over all `ρ` with `ρ.map p = A₀`.

---

## 5. Step-by-Step Proof Expansion Route: `GE-S4-diff` (`angularDifferentiation`)

### Constant Dependency Graph
1. Obtain `(C₀, n, U, φ, e, f, C, r)` from `angularFrameError g χ hg T hT`.
2. Choose `ε₁ ∈ (0, r)` such that for all `ε ∈ (0, ε₁)` and all `x : M`, `|(∫ y, ball ε x y ∂A₀) - 1| ≤ 1/2` (so `1/2 ≤ A₀.real (Metric.ball x ε) / (π * ε²) ≤ 3/2`).
3. Doubling constant `C_double : ℝ≥0 := 27` on `(M, dist_g, A₀)`: for `0 < 3 * ε < ε₁`, `A₀ (closedBall x (3*ε)) = A₀ (ball x (3*ε)) ≤ (3/2) π (3ε)² = (27/2) π ε² ≤ 27 * ((1/2) π ε²) ≤ 27 * A₀ (closedBall x ε)`.
4. Uniform summable majorant `b : ℕ → ℝ` (`Summable b`) from `sineSeries` (`GE-S4-sine`).
5. Uniform `tsum` bound for `ε ∈ (0, ε₁)`: `‖term i m ε‖ ≤ 2 * A₀.real univ * b m` (independent of `ε`, summable in `m`).

### Step-by-Step Expansion

- **Step D1 (Reduce `total ν T` to `F` via `GE-S4-frame`)**:
  Apply `angularFrameError g χ hg T hT` to obtain the uniform ball mass bound and the finite smooth frame partition `(n, U, φ, e, f, C, r)` with `F z w = ∑ i : Fin n, φ i (p z) * angular i z w`. Since `IsFiniteMeasure ν` and `ν.map p = A₀`, the final conjunct of `angularFrameError` gives `Tendsto (fun ε ↦ total ν T ε - ∫ z, ∫ w, ball ε (p z) (p w) * F z w ∂ν ∂ν) (𝓝[>] 0) (𝓝 0)`. Thus it suffices to show `Tendsto (fun ε ↦ ∫ z, ∫ w, ball ε (p z) (p w) * F z w ∂ν ∂ν) (𝓝[>] 0) (𝓝 (energy κ))`.

- **Step D2 (Split by `i : Fin n` and mask `e i, f i` to `U i`)**:
  - Define for each `i : Fin n` the globally Borel-measurable complex unit-circle coordinate:
    `ζ i (z : S) : ℂ := if p z ∈ U i then ⟨dot z (e i (p z)), dot z (f i (p z))⟩ else 0`.
    Since `U i` is open and `e i, f i` are smooth on `U i`, `ζ i` is Borel measurable on `S` and `‖ζ i z‖ ≤ 1` everywhere, with `‖ζ i z‖ = 1` whenever `p z ∈ U i`.
  - Define the masked angular determinant `ang i z w := |(ζ i z * star (ζ i w)).im|`.
    - Whenever `p z ∈ U i` and `p w ∈ U i`, `ang i z w = angular i z w`.
    - For `0 < ε < r`, if `ball ε (p z) (p w) * φ i (p z) ≠ 0`, then `p z ∈ tsupport (φ i) ⊆ U i` and `d (p z) (p w) < ε < r`, hence `p w ∈ U i`, so `φ i (p z) * angular i z w = φ i (p z) * ang i z w`.
  - Similarly, on the limit side, for `A₀`-a.e. `x` and `κ x`-a.e. `z, w` (where `p z = x`, `p w = x`): whenever `φ i x ≠ 0`, `x ∈ U i`, so `ang i z w = angular i z w = sine z w`, and summing over `i : Fin n` gives `energy κ = ∑ i : Fin n, ∫ x, φ i x * (∫ z, ∫ w, ang i z w ∂κ x ∂κ x) ∂A₀`.
  - By `integral_finset_sum` and `tendsto_finset_sum`, it suffices to prove convergence for each fixed `i : Fin n`:
    `Tendsto (fun ε ↦ ∫ z, ∫ w, ball ε (p z) (p w) * φ i (p z) * ang i z w ∂ν ∂ν) (𝓝[>] 0) (𝓝 (∫ x, φ i x * (∫ z, ∫ w, ang i z w ∂κ x ∂κ x) ∂A₀))`.

- **Step D3 (Disintegrate via `A₀.bind κ = ν` and expand via `GE-S4-sine`)**:
  - Define the bounded measurable angular Fourier moments `c i (m : ℕ) (x : M) : ℂ := ∫ z, (ζ i z) ^ (2 * (m + 1)) ∂(κ x)`.
    - `StronglyMeasurable (c i m)` by `StronglyMeasurable.integral_kernel`.
    - `‖c i m x‖ ≤ 1` for all `x : M` since `IsMarkovKernel κ` and `‖ζ i z‖ ≤ 1`.
  - For any `z, w : S` with `p z ∈ U i` and `p w ∈ U i`, writing `ζ i z = exp (θ * I)` and `ζ i w = exp (φ * I)` (with `θ := Complex.arg (ζ i z)`, `φ := Complex.arg (ζ i w)`):
    - `ang i z w = |Real.sin (θ - φ)|`.
    - `Real.cos (2 * (m + 1) * (θ - φ)) = ((ζ i z) ^ (2 * (m + 1)) * star ((ζ i w) ^ (2 * (m + 1)))).re`.
    - Therefore `sineSeries` (`GE-S4-sine`) gives:
      `HasSum (fun m ↦ coeff m * ((ζ i z) ^ (2 * (m + 1)) * star ((ζ i w) ^ (2 * (m + 1)))).re) (2 / π - ang i z w)`
      with `coeff m := (4 / π) / (4 * (m + 1 : ℝ) ^ 2 - 1)` and uniform summable majorant `b m`.
  - Apply `Measure.integral_bind` twice (using `A₀.bind κ = ν` and `∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x`) to rewrite the `ε`-integral (for `0 < ε < r`) as:
    `∫ x, ∫ y, ball ε x y * φ i x * (∫ z, ∫ w, ang i z w ∂κ y ∂κ x) ∂A₀ ∂A₀`.
  - Apply `hasSum_integral_of_dominated_convergence` in `w` (`∂κ y`), then in `z` (`∂κ x`) for each `x ∈ tsupport (φ i)` and `y ∈ Metric.ball x ε` (where `x, y ∈ U i`):
    `HasSum (fun m ↦ coeff m * (c i m x * star (c i m y)).re) (2 / π - ∫ z, ∫ w, ang i z w ∂κ y ∂κ x)`.
  - Apply `hasSum_integral_of_dominated_convergence` in `(x, y)` (or iterated `y` then `x`, using the uniform bound `ball ε x y * φ i x * b m` whose double integral is `≤ 2 * A₀.real univ * b m`, summable in `m`):
    `∫ z, ∫ w, ball ε (p z) (p w) * φ i (p z) * ang i z w ∂ν ∂ν`
    `= (2 / π) * (∫ x, φ i x * (∫ y, ball ε x y ∂A₀) ∂A₀) - ∑' m : ℕ, coeff m * ∫ x, φ i x * (c i m x * star (∫ y, ball ε x y • c i m y ∂A₀)).re ∂A₀`.
  - By the same fibrewise `hasSum_integral_of_dominated_convergence` at `y = x` and then in `x`:
    `∫ x, φ i x * (∫ z, ∫ w, ang i z w ∂κ x ∂κ x) ∂A₀ = (2 / π) * (∫ x, φ i x ∂A₀) - ∑' m : ℕ, coeff m * ∫ x, φ i x * (c i m x * star (c i m x)).re ∂A₀`.

- **Step D4 (Lebesgue differentiation on `(M, dist_g, A₀)` via `Vitali.vitaliFamily`)**:
  - Using `MetricSpace.ofRiemannianMetric` on `M` (same topology, compact hence complete, second-countable, BorelSpace), `riemannianVolume_sphere_eq_zero_of_completeSpace` gives `A₀ (Metric.sphere x ε) = 0` for all `ε > 0`, hence `A₀ (Metric.closedBall x ε) = A₀ (Metric.ball x ε)` and `∫ y in closedBall x ε, f y ∂A₀ = ∫ y in ball x ε, f y ∂A₀`.
  - From Step F2's uniform ball mass bound (`1/2 ≤ A₀.real (ball x ε) / (π ε²) ≤ 3/2` for `0 < ε < ε₁`), `A₀` satisfies `∀ x, ∀ᶠ r in 𝓝[>] 0, A₀ (closedBall x (3 * r)) ≤ 27 * A₀ (closedBall x r)`.
  - Construct `v := Vitali.vitaliFamily A₀ 27 h_double`.
  - Verify `Tendsto (fun ε ↦ Metric.closedBall x ε) (𝓝[>] 0) (v.filterAt x)` for every `x : M` via `VitaliFamily.tendsto_filterAt_iff`.
  - For each fixed `i : Fin n` and `m : ℕ`, `c i m : M → ℂ` is bounded and `StronglyMeasurable`, hence `LocallyIntegrable (c i m) A₀`.
  - `v.ae_tendsto_average` composed with `tendsto_filterAt` gives:
    `∀ᵐ x ∂A₀, Tendsto (fun ε ↦ ⨍ y in closedBall x ε, c i m y ∂A₀) (𝓝[>] 0) (𝓝 (c i m x))`.
  - Since `∫ y, ball ε x y • c i m y ∂A₀ = (A₀.real (ball x ε) / (π * ε ^ 2)) • (⨍ y in closedBall x ε, c i m y ∂A₀)` and `A₀.real (ball x ε) / (π * ε ^ 2) → 1`, we get:
    `∀ᵐ x ∂A₀, Tendsto (fun ε ↦ ∫ y, ball ε x y • c i m y ∂A₀) (𝓝[>] 0) (𝓝 (c i m x))`.

- **Step D5 (Dominated convergence in `x` and `tendsto_tsum_of_dominated_convergence`)**:
  - **Constant term**: `∫ y, ball ε x y ∂A₀ → 1` uniformly in `x`, so `∫ x, φ i x * (∫ y, ball ε x y ∂A₀) ∂A₀ → ∫ x, φ i x ∂A₀`.
  - **Each mode `m : ℕ`**: for `A₀`-a.e. `x`, `φ i x * (c i m x * star (∫ y, ball ε x y • c i m y ∂A₀)).re → φ i x * (c i m x * star (c i m x)).re`. For `ε ∈ (0, ε₁)`, the integrand is bounded by `2` (since `0 ≤ φ i x ≤ 1`, `‖c i m‖ ≤ 1`, `∫ y, ball ε x y ∂A₀ ≤ 2`), which is integrable on finite `A₀`. By `tendsto_integral_filter_of_dominated_convergence` (note `(𝓝[>] (0 : ℝ)).IsCountablyGenerated`), the `x`-integral converges for every `m : ℕ`.
  - **Series limit**: for `ε ∈ (0, ε₁)` and every `m : ℕ`, `|coeff m * ∫ x, ... ∂A₀| ≤ 2 * A₀.real univ * b m`, which is `Summable` in `m`. Apply `tendsto_tsum_of_dominated_convergence` to swap `Tendsto _ (𝓝[>] 0)` with `∑' m : ℕ`.
  - Subtracting from the constant term and summing over `i : Fin n` concludes `Tendsto (total ν T) (𝓝[>] 0) (𝓝 (energy κ))`.

---

## 6. Expected Obstacles, Subtleties, and Suggested Helpers / Child Contracts

1. **Instance discipline for `MetricSpace M` and `RiemannianBundle`**:
   - Both frozen statements carry `[TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]` without a `MetricSpace M` or `RiemannianBundle` instance.
   - Inside proofs, install `letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩` and `letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M` (which is `@[expose, reducible]` and keeps the topology defeq to the manifold topology, avoiding `ChartedSpace`/`BorelSpace` diamond issues).
   - **Recommended shared private helper** (reusable by both `GE-S4-frame` and `GE-S4-diff`):
     `dist_eq_geodesic_sInf` identifying `d x y = dist x y` under `MetricSpace.ofRiemannianMetric`.

2. **Measurability of `e i, f i` outside `U i`**:
   - In `GE-S4-frame`, `e i, f i : M → S` are only required to be `ContMDiffOn ... (U i)`; their values outside `U i` are unconstrained.
   - In `GE-S4-diff`, defining `ζ i z := if p z ∈ U i then ⟨dot z (e i (p z)), dot z (f i (p z))⟩ else 0` guarantees global Borel measurability of `ζ i` on `S` (since `U i` is open and `e i, f i` are continuous on `U i`), while agreeing with the unmasked frame coordinates on `{z | p z ∈ U i}` (which covers the entire support of `ball ε (p z) (p w) * φ i (p z)` for `0 < ε < r`).
   - Similarly, in Step F5 of `GE-S4-frame`, when integrating `ball ε (p z) (p w) * F z w` against `ρ × ρ` for `0 < ε < r`, prove `AEStronglyMeasurable` by rewriting `ball ε (p z) (p w) * φ i (p z) * angular i z w` to its `U i`-masked version (equal pointwise for `0 < ε < r`).

3. **`Continuous v` without differentiability in `Transport T`**:
   - `Transport T` only assumes `Continuous v`, not `ContMDiff` or `alongCurve cov γ v = 0`.
   - Do **not** try to differentiate `v` or identify `v` with TauCeti's `radialParallelLinearMap` directly; instead use the connected-interval sign-constancy trick (Step F4.4): differentiate only the smooth geodesic velocity `Φ t z₀` in the smooth frame `(e i, f i)` (which IS smooth and satisfies `alongCurve = 0`), and deduce `s L = s 0` purely from `Continuous v` + `c^2 + (s t)^2 = 1` + `isPreconnected_Icc`.

4. **Elementary `cos` and `cosh` quadratic error bounds**:
   - Step F2 needs `u ^ 2 / 2 - u ^ 4 / 24 ≤ 1 - Real.cos u` (for all `u`) and `Real.cosh u - 1 ≤ u ^ 2 / 2 + u ^ 4 / 12` (for `|u| ≤ 1`). Both are short 5–10 line lemmas via `HasDerivAt` monotonicity or `Real.cos`/`Real.cosh` series bounds; worth isolating as two small private helper lemmas.

5. **Lebesgue differentiation: `Vitali.vitaliFamily` vs. chart pullback**:
   - Do **not** pull back `A₀` to `B ≃ ℝ²` or try to prove `HasBesicovitchCovering M` on the curved manifold.
   - Because `GE-S4-frame` already supplies the uniform ball mass `1 + O(ε²)`, `A₀` is immediately uniformly locally doubling (`C = 27`), so Mathlib's `Vitali.vitaliFamily` + `VitaliFamily.ae_tendsto_average` + TauCeti's `riemannianVolume_sphere_eq_zero_of_completeSpace` give Lebesgue differentiation directly on `(M, dist_g, A₀)` in ~30 lines.

6. **Relationship with `GE-S2-disint` and downstream consumer `GE-S4-first`**:
   - `GE-S4-diff` takes `Disintegration ν κ` as a hypothesis; downstream `GE-S4-first` will supply `κ` (and `Disintegration ν κ`) by invoking `GE-S2-disint` (`disintegrationAdmissible`, rescaled from `areaProbability g` to `area g`) or `SmoothMetric.angularEnergy_bound` (`formalization/.../Paper/Section04/Proposition_4_3/AreaBound.lean:86`).
   - All local definitions (`dot`, `sine`, `d`, `Transport`, `ball`, `kernel`, `total`) in `AngularFrameError.lean` and `AngularDifferentiation.lean` match verbatim, so `GE-S4-frame` plugs into `GE-S4-diff` with zero adapter glue.

7. **Suggested real helper/child decomposition (if splitting `GE-S4-frame` during proof expansion)**:
   - `GE-S4-frame` is cleanly separable into two independent sub-obligations if desired:
     1. **Uniform ball mass** (`d = dist` + Günther/Bishop-Ricci `1 + O(ε²)`).
     2. **Smooth frame partition + geodesic-velocity frame-rotation bound + uniform integrated error**.
   - `GE-S4-diff` is self-contained once `GE-S4-frame` and `GE-S4-sine` are available; its only notable internal lemma is the `Vitali.vitaliFamily` Lebesgue differentiation lemma for `ball ε` averages against `A₀`.

## 7. Remaining Blockers

None for preparation. Both targets (`GE-S4-frame`, `GE-S4-diff`) are `statement-frozen` and `GE-S4-sine` is `statement-frozen`; all required `TauCeti`, `Mathlib`, and `GrassmannianEquidistribution` APIs are present in the pinned environment and verified above. Ready for expansion review / next named `angular` obligation.
