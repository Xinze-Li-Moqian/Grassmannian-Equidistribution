# GE-X-liouville Preparation Report: Tangent-Bundle Liouville Measure Bridge

## Provenance
- **Target**: `GE-X-liouville` (`blueprint/nodes/GE-X-liouville.md`, sha256 `a34c60e4bb364309...` at main HEAD `bce6e11a8c7da4d26f2c747cd6a2fd05c499fc69`)
- **Task / Dispatch**: `task_eee2654a1ccb` / `ctx_a537a8e98740` (Lead 9, source `task_1f967a5e6855` / `ctx_1e7e60d0373b`)
- **Worker Configuration**: `antigravity`, Gemini 4 Neon (Low), effort `default`, role `worker_routine`, stage `prepare`, pool index 1
- **Toolchain**: `leanprover/lean4:v4.37.0-rc2` (`formalization_Yangyang/lean-toolchain`)
- **Scope**: Report-only API and bridge survey (route, exact declaration names/signatures, step order, expected obstacles; no Lean edits or compiler experiments).
- **Named Next Obligation**: Measure-bridge adjudication on `GE-X-liouville`.

---

## 1. Surveyed Project, TauCeti, and Mathlib APIs

### 1.1 Target Statement and Measures (`GrassmannianPorted`)
1. `formalization_Yangyang/GrassmannianPorted/Paper/External/Liouville.lean`:
   - `GrassmannianEquidistribution.External.liouvilleIntegral (g : SmoothMetric B M) (F : C(g.Sphere, ℝ)) : ℝ`
     Defined as:
     `∫ x, (∫ θ in (0 : ℝ)..2 * π, F (UnitTangent.framedDirection (I := IB) (M := M) ⟨x, UnitTangent.frameAtPoint x⟩ θ)) ∂(g.area : Measure M)`
   - `GrassmannianEquidistribution.External.Liouville (B M) : Prop`
     `Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) → ∀ (g : SmoothMetric B M) (t : ℝ) (F : C(g.Sphere, ℝ)), liouvilleIntegral g (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) = liouvilleIntegral g F`
   - `SmoothMetric.integral_liouville_normalized`, `SmoothMetric.liouville_admissible_oriented`: downstream consumers already proved from `External.Liouville`.

2. `formalization_Yangyang/GrassmannianPorted/Paper/Definitions/Measures/Borel.lean`:
   - `SmoothMetric.sphereMeasurable : MeasurableSpace g.Sphere` (`borel g.Sphere`), `SmoothMetric.sphereBorel : BorelSpace g.Sphere`
   - `SmoothMetric.area : FiniteMeasure M` (`⟨riemannianVolume I M, inferInstance⟩`), `SmoothMetric.area_open_pos`, `SmoothMetric.area_ne_zero`, `SmoothMetric.areaProbability`.

3. `formalization_Yangyang/GrassmannianPorted/Paper/Definitions/Measures/Liouville.lean`:
   - `SmoothMetric.angular : C(M, ProbabilityMeasure g.Sphere)`
   - `SmoothMetric.liouville : ProbabilityMeasure g.Sphere := mixture g.areaProbability g.angular`
   - `SmoothMetric.integral_liouville`.

4. `formalization_Yangyang/GrassmannianPorted/Paper/Definitions/Geometry/SmoothMetric.lean`:
   - `SmoothMetric B M := ContMDiffRiemannianMetric 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)`
   - `g.Sphere := UnitTangent I M`, `g.flow : Flow ℝ g.Sphere := UnitTangent.flow I M`, `g.sphere_compact : CompactSpace g.Sphere`, `g.continuous_metric`.

5. `formalization_Yangyang/GrassmannianPorted/Geometry/Manifold/Riemannian/UnitTangent.lean`:
   - `UnitTangent I M := {z : TangentBundle I M // ‖z.snd‖ = 1}`
   - `UnitTangent.complete_spray : IsCompleteVectorField (geodesicSpray I M)`
   - `UnitTangent.sprayFlow (I M) : Flow ℝ (TangentBundle I M)`
   - `UnitTangent.smooth_sprayFlow : ContMDiff (𝓘(ℝ).prod I.tangent) I.tangent ∞ (fun p : ℝ × TangentBundle I M ↦ sprayFlow I M p.1 p.2)`
   - `UnitTangent.sprayFlow_eq (t : ℝ) (z : TangentBundle I M) : sprayFlow I M t z = TotalSpace.mk' B (maximalGeodesic I M z.proj z.snd t) (curveVelocity I (maximalGeodesic I M z.proj z.snd) t)`
   - `UnitTangent.invariant : IsInvariant (sprayFlow I M) {z : TangentBundle I M | ‖z.snd‖ = 1}`
   - `UnitTangent.flow (I M) : Flow ℝ (UnitTangent I M) := (sprayFlow I M).restrict invariant`
   - `UnitTangent.flow_val (t : ℝ) (z : UnitTangent I M) : (flow I M t z).val = sprayFlow I M t z.val`

6. `formalization_Yangyang/GrassmannianPorted/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean`, `Circle.lean`, and `Analysis/Fourier/Angular/CircleMeasure.lean`:
   - `UnitTangent.frameAtPoint (x : M) : ℂ ≃ₗᵢ[ℝ] TangentSpace I x`
   - `UnitTangent.framedDirection (p : Frames) (θ : AddCircle (2 * π)) : UnitTangent I M`
     Defined as `⟨⟨p.proj, p.frame (angularVector θ)⟩, ...⟩`
   - `angularVector : C(AddCircle (2 * π), ℂ)`, `angularVector_norm`, `angularVector_coe (t : ℝ) : angularVector (t : AddCircle (2 * π)) = Complex.exp (t * Complex.I)`
   - `UnitTangent.framedLaw`, `UnitTangent.framedLaw_eq` (O(2)-invariance), `UnitTangent.integral_framedLaw`.

### 1.2 TauCeti Geodesic & Volume APIs
1. `TauCeti/Geometry/Manifold/Riemannian/Geodesic/Rescale.lean`:
   - **Important finding**: `Geodesic/Rescale.lean` is about **constant metric rescaling** (`g ↦ c g`: `geodesicSpray_rescale_const`, `maximalGeodesic_rescale_const`, etc.), **not** geodesic speed rescaling.
   - **Geodesic speed rescaling** is in `TauCeti/Geometry/Manifold/Riemannian/Geodesic/Trajectory.lean:255`:
     `@[simp] theorem maximalGeodesic_smul {p : M} {v : TangentSpace I p} {a t : ℝ} (ht : t ∈ geodesicInterval I M p (a • v)) : maximalGeodesic I M p (a • v) t = maximalGeodesic I M p v (a * t)`
   - For compact `M`, `geodesicInterval I M p v = univ` via `(isGeodesicallyCompleteAt_of_compactSpace (I := I) p).geodesicInterval_eq_univ v` (already used in `UnitTangent.lean:42, 58`).
   - Velocity chain rule: `curveVelocity_comp` (used in `Geodesic/MetricSegment.lean:260` and `Geodesic/Exponential.lean:288`).

2. `TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean` & `Basic.lean`:
   - `TauCeti.riemannianVolume I M : Measure M`
   - `TauCeti.setIntegral_riemannianVolume_of_subset`, `TauCeti.integral_riemannianVolume_eq_setIntegral_of_support_subset`: expresses `∫ x, φ x ∂riemannianVolume I M` in a chart `chartAt H α` as `∫ z in (extChartAt I α).target, chartVolumeDensity α ((extChartAt I α).symm z) • φ ((extChartAt I α).symm z) ∂(Module.finBasis ℝ E).addHaar`.
   - `TauCeti.chartVolumeDensity_sq (α x : M)` and `chartVolumeDensity_eq_sqrt_det (α x : M)` (`VolumeDensity/Basic.lean:69, 86`): connects `chartVolumeDensity α x ^ 2` to `det G(x)` in charts.
   - `TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Integration.lean`: provides `integrable_divergence` and `integral_mul_divergence_eq_integral_divergence_smul_sub` (relevant to the upstream tangent-bundle divergence/invariance proof, not directly needed for the measure bridge once tangent-bundle invariance is available).

### 1.3 Mathlib Polar-Coordinate, Integral, and Haar APIs
- `Mathlib/Analysis/SpecialFunctions/PolarCoord.lean`:
  - `Complex.polarCoord : OpenPartialHomeomorph ℂ (ℝ × ℝ)`
  - `Complex.polarCoord_target : Complex.polarCoord.target = Set.Ioi (0 : ℝ) ×ˢ Set.Ioo (-π) π`
  - `Complex.polarCoord_symm_apply (p : ℝ × ℝ) : Complex.polarCoord.symm p = p.1 * (Real.cos p.2 + Real.sin p.2 * Complex.I)`
  - `Complex.integral_comp_polarCoord_symm {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (f : ℂ → E) : (∫ p in polarCoord.target, p.1 • f (Complex.polarCoord.symm p)) = ∫ p, f p`
  - `Complex.lintegral_comp_polarCoord_symm`
- Fubini & interval integrals (`Mathlib.MeasureTheory.Integral.Prod`, `Mathlib.MeasureTheory.Integral.IntervalIntegral`):
  - `MeasureTheory.setIntegral_prod` (splits `∫ p in Ioi 0 ×ˢ Ioo (-π) π` into `∫ r in Ioi 0, ∫ θ in Ioo (-π) π`)
  - `intervalIntegral.integral_of_le`, `MeasureTheory.integral_Ioc_eq_integral_Ioo`
  - Periodicity shift `∫ θ in (-π)..π, h θ = ∫ θ in (0 : ℝ)..(2 * π), h θ` via `Function.Periodic.intervalIntegral_add_eq` (since `θ ↦ angularVector (θ : AddCircle (2 * π))` is `2 * π`-periodic).

---

## 2. Bridge Route: From Tangent-Bundle Liouville Invariance to `External.Liouville B M`

### 2.1 Upstream Interface Contract (Tangent-Bundle Liouville Integral)
Define the tangent-bundle Liouville integral for continuous compactly supported functions `H : TangentBundle IB M → ℝ` (with `HasCompactSupport H`):
- **Fiber-integrated form** (cleanest for the bridge):
  ```
  def tangentLiouvilleIntegral (g : SmoothMetric B M) (H : TangentBundle IB M → ℝ) : ℝ :=
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∫ x, (∫ z : ℂ, H ⟨x, UnitTangent.frameAtPoint x z⟩ ∂volume) ∂(g.area : Measure M)
  ```
- **Chart equivalence** (to connect with `det G(x) dx dv` in tangent-bundle charts):
  In a chart `chartAt B α`, `frameAtPoint x : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x` pushes forward `volume` on `ℂ` to the canonical Riemannian fiber measure on `TangentSpace IB x`. Pulling back to `B` via the chart trivialization multiplies `(Module.finBasis ℝ B).addHaar` by `chartVolumeDensity α x`. Together with `integral_riemannianVolume_eq_setIntegral_of_support_subset` (another factor of `chartVolumeDensity α x`), a function `H` supported in `π⁻¹((chartAt B α).source)` integrates against `chartVolumeDensity α x ^ 2 = det G(x)` times `dx dv`.
- **Upstream invariance hypothesis**:
  ```
  ∀ (t : ℝ) (H : TangentBundle IB M → ℝ), Continuous H → HasCompactSupport H →
    tangentLiouvilleIntegral g (H ∘ UnitTangent.sprayFlow IB M t) = tangentLiouvilleIntegral g H
  ```
  *(Note: Orientation `Nonempty (Orientation IB M (Fin 2))` is not needed by the bridge itself; it is simply passed through or unused in `External.Liouville`.)*

### 2.2 Step Order

1. **Step 1: Geodesic spray speed-rescaling identity**
   - *Target declaration*:
     `sprayFlow_smul (t r : ℝ) (z : UnitTangent IB M) : UnitTangent.sprayFlow IB M t ⟨z.val.proj, r • z.val.snd⟩ = ⟨(UnitTangent.flow IB M (r * t) z).val.proj, r • (UnitTangent.flow IB M (r * t) z).val.snd⟩`
   - *Route*: Unfold `UnitTangent.sprayFlow_eq` and `UnitTangent.flow_val`. Apply `maximalGeodesic_smul` (using compactness to get `geodesicInterval = univ`) for the basepoint, and `curveVelocity_comp` on `s ↦ maximalGeodesic IB M z.val.proj z.val.snd (r * s)` for the fiber velocity.
   - *Consequence for `r > 0`*: `‖(sprayFlow IB M t ⟨x, r • u⟩).snd‖ = r` and its unit-normalized direction is `UnitTangent.flow IB M (r * t) ⟨⟨x, u⟩, hu⟩`.

2. **Step 2: Radial-angular lift of `F : C(g.Sphere, ℝ)`**
   - Given `F : C(g.Sphere, ℝ)` and a continuous `φ : ℝ → ℝ` with `tsupport φ ⊆ Ioo (0 : ℝ) R` (for some `R > 0`, e.g. supported in `[1 - ε, 1 + ε]` with `0 < ε < 1`), define:
     `radialLift (φ : ℝ → ℝ) (F : C(g.Sphere, ℝ)) : TangentBundle IB M → ℝ`
     mapping `z ↦ if h : ‖z.snd‖ = 0 then 0 else φ ‖z.snd‖ * F ⟨⟨z.proj, ‖z.snd‖⁻¹ • z.snd⟩, ...⟩`.
   - *Properties to prove*:
     - `Continuous (radialLift φ F)`: on `{z | ‖z.snd‖ > 0}` by continuity of `φ`, `‖·‖`, `F`, and fiber scalar multiplication; on `{z | ‖z.snd‖ < δ}` (where `φ = 0`) it is identically `0`.
     - `HasCompactSupport (radialLift φ F)`: its support is contained in `{z : TangentBundle IB M | ‖z.snd‖ ≤ R}`, which is compact since `M` is compact (same argument as `UnitTangent.compactSpace`).
     - *Flow equivariance*: for `r > 0` and `z : UnitTangent IB M`,
       `radialLift φ F (sprayFlow IB M t ⟨z.val.proj, r • z.val.snd⟩) = φ r * F (UnitTangent.flow IB M (r * t) z)`.

3. **Step 3: Polar-coordinate reduction of `tangentLiouvilleIntegral`**
   - *Target declaration*:
     `tangentLiouvilleIntegral_radialLift_comp_sprayFlow (t : ℝ) (φ : ℝ → ℝ) (hφ_cont : Continuous φ) (hφ_supp : tsupport φ ⊆ Ioi 0) (hφ_cpt : HasCompactSupport φ) (F : C(g.Sphere, ℝ)) : tangentLiouvilleIntegral g (radialLift φ F ∘ UnitTangent.sprayFlow IB M t) = ∫ r in Ioi (0 : ℝ), (r * φ r) * External.liouvilleIntegral g (F.comp ⟨g.flow (r * t), g.flow.continuous_toFun (r * t)⟩)`
   - *Route*:
     1. For each `x : M`, rewrite the inner `ℂ`-integral using `Complex.integral_comp_polarCoord_symm`.
     2. Identify `Complex.polarCoord.symm (r, θ) = r * (cos θ + sin θ * I) = (r : ℂ) * angularVector (θ : AddCircle (2 * π))` via `Complex.polarCoord_symm_apply`, `Complex.exp_mul_I`, and `angularVector_coe`. By ℝ-linearity of `frameAtPoint x`, `frameAtPoint x (polarCoord.symm (r, θ)) = r • (framedDirection ⟨x, frameAtPoint x⟩ θ).val.snd`.
     3. Apply Step 2's flow equivariance for `r > 0`.
     4. Apply `MeasureTheory.setIntegral_prod` on `Ioi 0 ×ˢ Ioo (-π) π` to separate `r` and `θ`.
     5. Rewrite `∫ θ in Ioo (-π) π` to `∫ θ in (0 : ℝ)..(2 * π)` using `MeasureTheory.integral_Ioc_eq_integral_Ioo`, `intervalIntegral.integral_of_le`, and `2 * π`-periodicity of `θ ↦ angularVector (θ : AddCircle (2 * π))`.
     6. Apply Fubini (`MeasureTheory.integral_integral_swap`) to swap `∫ x ∂g.area` and `∫ r in Ioi 0` (integrability holds because `M` is compact, `φ` is compactly supported, and `F` is bounded).
   - Specializing to `t = 0` (using `g.flow 0 = id`) gives:
     `tangentLiouvilleIntegral g (radialLift φ F) = (∫ r in Ioi (0 : ℝ), r * φ r) * External.liouvilleIntegral g F`.

4. **Step 4: Continuity of `s ↦ liouvilleIntegral g (F.comp ⟨g.flow s, ...⟩)`**
   - Let `I(s) := External.liouvilleIntegral g (F.comp ⟨g.flow s, g.flow.continuous_toFun s⟩)`.
   - Because `g.Sphere` is compact, `F` is continuous, and `(s, z) ↦ g.flow s z` is continuous, `s ↦ F (g.flow s z)` is continuous and uniformly bounded by `‖F‖`. By dominated convergence (or uniform continuity on `[t - 1, t + 1] × g.Sphere`), `Continuous I`.

5. **Step 5: Radial shell averaging around `r = 1`**
   - For each `ε ∈ (0, 1/2)`, choose a continuous nonnegative bump/tent function `φ_ε : ℝ → ℝ` supported in `[1 - ε, 1 + ε] ⊂ Ioi 0` normalized so that `∫ r in Ioi (0 : ℝ), r * φ_ε r = 1` (e.g., `ψ_ε(r) = max 0 (1 - |r - 1| / ε)` divided by `r * ∫ ψ_ε`, or divided by `∫ r * ψ_ε(r)`).
   - Combining tangent-bundle invariance with Step 3 gives, for all `ε ∈ (0, 1/2)`:
     `∫ r in Ioi (0 : ℝ), (r * φ_ε r) * I (r * t) = I 0`.
   - Since `r * φ_ε r ≥ 0`, supported in `[1 - ε, 1 + ε]`, with total integral `1`:
     `|I (t) - I 0| = |∫ r in Ioi (0 : ℝ), (r * φ_ε r) * (I t - I (r * t))| ≤ sup_{r ∈ [1 - ε, 1 + ε]} |I t - I (r * t)|`.
   - By continuity of `r ↦ I (r * t)` at `r = 1` (Step 4), the RHS tends to `0` as `ε → 0⁺`, yielding `I t = I 0`, i.e. `External.Liouville B M`.

---

## 3. Expected Obstacles & Mitigations

1. **Measurability of `x ↦ frameAtPoint x` on `M`**:
   - `UnitTangent.frameAtPoint x` uses `stdOrthonormalBasis` pointwise and is **not** continuous in `x`.
   - *Mitigation*: For any fixed `x`, `∫ z : ℂ, H ⟨x, frameAtPoint x z⟩ ∂volume` is **independent of the choice of orthonormal frame** `e : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x` (by `O(2)`-invariance of `volume` on `ℂ`, just like `UnitTangent.framedLaw_eq`). Therefore, on any chart neighborhood where a continuous local orthonormal frame exists (via Gram–Schmidt / `OrthonormalFrameBundle`), the integrand `x ↦ ∫ z : ℂ, H ⟨x, frameAtPoint x z⟩` is **continuous** in `x`! This gives both `AEStronglyMeasurable` and Fubini integrability without needing a measurable global frame.
2. **Tangent-bundle compactness of `{z | ‖z.snd‖ ≤ R}`**:
   - `UnitTangent.compactSpace` proves compactness for `‖z.snd‖ = 1`. A small lemma for `‖z.snd‖ ≤ R` (e.g. via local trivializations or the continuous map `[0, R] × UnitTangent IB M → TangentBundle IB M`, `(r, z) ↦ ⟨z.val.proj, r • z.val.snd⟩`, whose image is `{z | ‖z.snd‖ ≤ R}`!) avoids redoing any bundle topology.
3. **Shift from `Ioo (-π) π` to `(0 : ℝ)..(2 * π)`**:
   - `Complex.polarCoord.target` uses `Ioo (-π) π`, whereas `External.liouvilleIntegral` uses `∫ θ in (0 : ℝ)..2 * π`.
   - *Mitigation*: Use `Function.Periodic.intervalIntegral_add_eq` on `θ ↦ F (framedDirection ⟨x, frameAtPoint x⟩ (θ : AddCircle (2 * π)))` (which is `2 * π`-periodic by `AddCircle.coe_add_period`), plus `integral_Ioc_eq_integral_Ioo` and `intervalIntegral.integral_of_le`.
4. **Typeclass plumbing for `RiemannianBundle`**:
   - `SmoothMetric` installs `RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩` via `letI` in `External/Liouville.lean` and `SmoothMetric.lean`. Keep the same `letI` pattern in all bridge lemmas to avoid instance diamonds.
