# Lead 6 Preparation Report: `GE-S4-densityAngle` Steps 1–2 (Crossing Density Flow Box)

## Provenance and Versions

- **Worker:** `antigravity` / Gemini 4 Neon (Medium) / `default`, role `worker_hard`, stage `prepare`, pool index 1 of 2
- **Orca IDs:** Task `task_b36f59635926`, Dispatch `ctx_14a4059bdde7`, session `orca_session_id:6f1f3060-cb94-449c-8535-73ebde487625`
- **Assigning lead:** Lead 6 (`task_0ea9d6c105ee` / `ctx_e7f43c5d0ffd`, package `currents`)
- **Target:** `GE-S4-densityAngle` (`GrassmannianYangyang.liouvilleCrossingDensity`, `GrassmannianYangyang.Frozen.Paper.LiouvilleCrossingDensity`, fingerprint `n1:00000000cd4d6c6b`, status `statement-frozen`, expansion review PASS)
- **Scope:** Report-only preparation for Steps 1–2 (geometric flow box, Liouville local area/angle coordinates, 2D arc flow-box determinant, signed flow time and invariant volume, and slice-to-transverse comparison). No Lean files edited, no builds or compiler experiments run.
- **Pinned toolchain & packages** (`formalization_Yangyang/lean-toolchain`, `formalization_Yangyang/lake-manifest.json`):
  - Lean: `leanprover/lean4:v4.37.0-rc2`
  - `GrassmannianEquidistribution`: local path `../formalization`
  - `TauCeti`: git rev `c7c4564a2d2b8569c6b0b754ab2de02515355909`
  - `mathlib`: git rev `a7bad5ae42e320dcf36ebf887120108d5239c727`
- **Inspected file receipt hashes (SHA-256):**
  - `d68a91a645dd0ea634a1fef22fa1c073ff8d29dec30c350a051f486d6d43ed61` `blueprint/nodes/GE-S4-densityAngle.md`
  - `73281f0874ac80e392fa9e020bd97fbcdfb501a63d5328ae6692269a4e75b412` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean`
  - `55a618735ee158d2117a3dce81f78f0ab1e206684361077ebcfc213470df91e8` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UnnormalizedLiouville.lean`
  - `e7bebe65d631c0795c641af18e5f539b927539916eb2c05d21c6dc670990e321` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean`
  - `f477db97732cd66b1548dc0b2c0dc9dfa0ced2880e1467b0b2cf06598e5bd6a3` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean`
  - `1fd7af2ab40dbed6f8c47101a2f29c016a0f51954264f8eaced6818060932a5c` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean`
  - `28c88c371c1f2f6dc0680e0234871c0422f6256af366c2a6ef2ab6c6b1b7789c` `campaign/reviews/currents-tracking-and-comparison-expansion.md`
  - `d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8` `paper/sections/04-currents.tex` (lines 130–143)

---

## 1. Frozen Statement Context (Steps 1–2)

In `GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean` (lines 22–88):
- Ambient hypotheses: `{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]`, `{M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [Nonempty M]`. **No `Orientable` and no `IsManifold ω` hypothesis.**
- Covering & measure hypotheses: `e : UniversalCover o ≃ₜ disk`, `p : C(disk, M)`, `hp : IsCoveringMap p`, `liouvilleCurrent g p hp C`, `(endpointCurrent g p hp).2.1 (unnormalizedLiouville g) τ`, `Measurable initial`, `∀ᵐ c ∂τ, isLift c (initial c)`, and directly:
  `(endpointCurrent g p hp).1 (unnormalizedLiouville g) ((τ.prod (volume : Measure ℝ)).map (fun q ↦ (q.1 q.2, geodesicFlow g q.2 (initial q.1))))`.
- Arc hypotheses (lines 59–66): `ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) (Ioo a b)`, `ContinuousOn tangent (Ioo a b)`, `ContinuousOn normal (Ioo a b)`, with `(tangent s).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨s, 1⟩`, `(tangent s).val = ⟨p (arc s), u⟩`, `(normal s).val = ⟨p (arc s), n⟩`, and `g.inner (p (arc s)) u n = 0`. Note `normal` is only assumed `ContinuousOn`, not `ContMDiffOn`.

---

## 2. Exact Pinned Lean APIs

### 2.1 Liouville Local Area/Angle Coordinates

1. **Unnormalized Liouville and mixture definition:**
   - `GrassmannianYangyang.unnormalizedLiouville` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UnnormalizedLiouville.lean:17-24`):
     `def unnormalizedLiouville (g : SmoothMetric B M) : FiniteMeasure (UnitSphere g) := (area g).mass • (liouville g).toFiniteMeasure`
   - `GrassmannianEquidistribution.SmoothMetric.liouville` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40`):
     `def liouville : ProbabilityMeasure g.Sphere := mixture g.areaProbability g.angular`
   - `GrassmannianEquidistribution.mixture` (`formalization/GrassmannianEquidistribution/MeasureTheory/Measure/Mixture.lean:30-33`):
     `def mixture (a : ProbabilityMeasure X) (K : C(X, ProbabilityMeasure Y)) : ProbabilityMeasure Y := ⟨(a : Measure X).bind (fun x ↦ (K x : Measure Y)), ...⟩`
   - `GrassmannianEquidistribution.SmoothMetric.area` & `areaProbability` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:68-71, 86`):
     `area g = ⟨riemannianVolume 𝓘(ℝ, B) M, inferInstance⟩`, `areaProbability g = g.area.normalize`.
     Multiplying by `(area g).mass` cancels `g.area.normalize` (via `FiniteMeasure.toMeasure_normalize_eq_of_ne_zero` and `g.area_ne_zero`, `Borel.lean:80`), yielding:
     `(unnormalizedLiouville g : Measure (UnitSphere g)) = (g.area : Measure M).bind (fun x ↦ (g.angular x : Measure (UnitSphere g)))`.

2. **Fiber angular measure in any local orthonormal frame (orientation-free):**
   - `GrassmannianEquidistribution.UnitTangent.framedDirection` (`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:31-32`):
     `def framedDirection (p : OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace I x) ℂ) (θ : AddCircle (2 * π)) : UnitTangent I M`
   - `GrassmannianEquidistribution.UnitTangent.framedLaw` (`AngularLaw.lean:44-45`):
     `def framedLaw (p : Frames) : ProbabilityMeasure SM := (@AddCircle.haarAddCircle (2 * π) _).toProbabilityMeasure.map (framedDirection p)`
   - `GrassmannianEquidistribution.UnitTangent.angularLaw_eq` (`AngularLaw.lean:82-83`):
     `theorem angularLaw_eq (p : Frames) : angularLaw p.proj = framedLaw p`
     (Invariance under all of `O(2)` is already proved in `framedLaw_eq`, `AngularLaw.lean:53`, so orientation of the local frame does not matter.)
   - `GrassmannianYangyang.Library.Measures.angular_frame_on_reference` (`formalization_Yangyang/GrassmannianYangyang/Library/Measures/AngularFrame.lean:35-42`) shows the exact 10-line pattern constructing `p : OrthonormalFrameBundle ... ℂ` from any orthonormal pair `u, v : TangentSpace 𝓘(ℝ, B) x` using `OrthonormalBasis.mk` and `Complex.isometryOfOrthonormal`.
   - **Haar measure on `AddCircle (2 * π)` vs. Lebesgue measure on `ℝ`:**
     - `AddCircle.volume_eq_smul_haarAddCircle` (`mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:92-94`):
       `theorem volume_eq_smul_haarAddCircle : (volume : Measure (AddCircle T)) = ENNReal.ofReal T • (@haarAddCircle T _)`
     - `AddCircle.measurePreserving_mk` (`mathlib/Mathlib/MeasureTheory/Integral/IntervalIntegral/Periodic.lean:92-96`):
       `protected theorem measurePreserving_mk (T : ℝ) [Fact (0 < T)] (t : ℝ) : MeasurePreserving (β := AddCircle T) ((↑) : ℝ → AddCircle T) (volume.restrict (Ioc t (t + T)))`
     - Together these identify `AddCircle.haarAddCircle` on any open interval `Ioo (δ - π/2) (δ + π/2) ⊆ Ioc (δ - π) (δ + π)` as `ENNReal.ofReal (2 * π)⁻¹ • (volume.restrict _).map (↑)`.
     - `GrassmannianEquidistribution.angularVector_coe` (`formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/CircleMeasure.lean:43-44`):
       `theorem angularVector_coe (t : ℝ) : angularVector (t : AddCircle (2 * π)) = Complex.exp (t * Complex.I)`

3. **Base Riemannian area in local chart coordinates (orientation-free):**
   - `TauCeti.setLIntegral_riemannianVolume_of_subset` (`TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean:153-158`):
     ```lean
     theorem setLIntegral_riemannianVolume_of_subset {α : M} {s : Set M}
         (hs : s ⊆ (chartAt H α).source) (hs' : MeasurableSet s) (φ : M → ℝ≥0∞) :
         ∫⁻ x in s, φ x ∂riemannianVolume I M =
           ∫⁻ y in (extChartAt I α) '' s,
             ENNReal.ofReal (chartVolumeDensity (I := I) α ((extChartAt I α).symm y)) *
               φ ((extChartAt I α).symm y) ∂(Module.finBasis ℝ E).addHaar
     ```
   - `TauCeti.chartVolumeDensity_pos` (`TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Basic.lean:79-82`):
     `0 < chartVolumeDensity (I := I) α x` on `(trivializationAt E (TangentSpace I) α).baseSet`.
   - `TauCeti.contMDiffOn_chartVolumeDensity` (`VolumeDensity/Basic.lean:103-106`):
     `ContMDiffOn I 𝓘(ℝ) n (chartVolumeDensity (I := I) α) (trivializationAt E (TangentSpace I) α).baseSet`.

### 2.2 Local Orthonormal Frame, Smooth Arc Normal, and Flow-Box Map

1. **Orientation-free `C^∞` local orthonormal frame:**
   - `TauCeti.exists_isLocalFrameOn_orthonormal` (`TauCeti/Geometry/Manifold/VectorBundle/GramSchmidt.lean:219-221`):
     ```lean
     theorem TauCeti.exists_isLocalFrameOn_orthonormal (x₀ : M) :
         ∃ U : Set M, IsOpen U ∧ x₀ ∈ U ∧ ∃ u : Fin (Module.finrank ℝ F) → Π x : M, V x,
           IsLocalFrameOn I F n u U ∧ ∀ x ∈ U, Orthonormal ℝ (u · x)
     ```
     (Instantiated with `n = ∞`, `F = B`, `V = fun x ↦ TangentSpace 𝓘(ℝ, B) x`, and `Fact (finrank ℝ B = 2)`; requires no `Orientation`.)

2. **Smoothness of `tangent` and `normal` along `arc`:**
   - `ContMDiffAt.contMDiffAt_tangentMap` (`mathlib/Mathlib/Geometry/Manifold/ContMDiffMFDeriv.lean:306-308`):
     `theorem ContMDiffAt.contMDiffAt_tangentMap {X : TangentBundle I M} (hf : CMDiffAt n f X.proj) (hmn : m + 1 ≤ n) : CMDiffAt m (tangentMap% f) X`
     Applied to `p ∘ arc` at `⟨s₀, 1⟩` gives `ContMDiffAt 𝓘(ℝ) 𝓘(ℝ, B).tangent ∞ (fun s ↦ (tangent s).val) s₀`.
   - In the local `C^∞` orthonormal frame `e = (e 0, e 1)` on `U`, `α(s) := inner ℝ (e 0 (p (arc s))) (tangent s).val.snd` and `β(s) := inner ℝ (e 1 (p (arc s))) (tangent s).val.snd` are `C^∞` near `s₀` (via `ContMDiffAt.inner_bundle`, as used in `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Ambient.lean:41`).
   - The rotated section `rot(s) := (-β(s)) • e 0 (p (arc s)) + α(s) • e 1 (p (arc s))` is `C^∞`, unit, and orthogonal to `tangent s`. Since `finrank ℝ (TangentSpace 𝓘(ℝ, B) _) = 2`, `inner ℝ (rot s) (normal s).val.snd ∈ {-1, 1}` is continuous on a connected open interval `Ioo s₁ s₂ ∋ s₀`, hence constant `±1`, so `s ↦ (normal s).val` is `C^∞` on `Ioo s₁ s₂`.

3. **Orientation-free local angular coordinates (`Surface.Polar`):**
   - `GrassmannianEquidistribution.Surface.direction`, `normal` (`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Intrinsic.lean`)
   - `GrassmannianEquidistribution.Surface.polarAngle`, `polarAngle_mem`, `inner_direction`, `polarAngle_direction`, `exists_direction`, `direction_polarAngle` (`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Polar.lean:32-96`): **all orientation-free**.
   - Local coordinate pair `read : TM → B × ℝ` and `decode : B × ℝ → TM` defined on `U ⊆ (chartAt B x₀).source` as in `Surface/AngularFrame.lean:61-67`, with smoothness proved identically to `Surface/Ambient.lean:53-84` (which uses no orientation field `pos`).

4. **Geodesic flow smoothness and velocity at `u = 0`:**
   - `GrassmannianEquidistribution.UnitTangent.sprayFlow` (`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:44-45`):
     `def sprayFlow : Flow ℝ (TangentBundle I M)`
   - `GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow` (`UnitTangent.lean:47-48`):
     `theorem smooth_sprayFlow : ContMDiff (𝓘(ℝ).prod I.tangent) I.tangent ∞ (fun p : ℝ × TangentBundle I M ↦ sprayFlow I M p.1 p.2)`
   - `GrassmannianEquidistribution.UnitTangent.flow_val` (`UnitTangent.lean:78-79`): `(flow I M t z).val = sprayFlow I M t z.val`
   - `GrassmannianEquidistribution.UnitTangent.sprayFlow_eq` (`UnitTangent.lean:52-55`) and `UnitTangent.geodesic` (`UnitTangent.lean:87-89`):
     `IsGeodesicCurveOnFrom I (fun t ↦ (flow I M t z).val.proj) univ z.val.proj z.val.snd`.
   - `TauCeti.Manifold.IsGeodesicCurveOnFrom.hasMFDerivAt_zero` (`TauCeti/Geometry/Manifold/Riemannian/Geodesic/Basic.lean:184-187`):
     ```lean
     theorem IsGeodesicCurveOnFrom.hasMFDerivAt_zero (h : IsGeodesicCurveOnFrom I γ s p v)
         (hs : s ∈ 𝓝 (0 : ℝ)) :
         HasMFDerivAt 𝓘(ℝ, ℝ) I γ 0 ((1 : ℝ →L[ℝ] ℝ).smulRight v)
     ```
     This gives the exact base derivative along `u` at `u = 0`: `mfderiv (extChartAt 𝓘(ℝ, B) x₀) x₀ v₀`.

### 2.3 Dimension-2 Determinant, Inverse Function Theorem, and Change of Variables

1. **Block-triangular determinant reduction (`((s, u), θ) ↦ (base, angle)`):**
   - `LinearMap.det_eq_det_mul_det_of_fst_apply_inr` (`TauCeti/LinearAlgebra/Determinant/Prod.lean:42`): for block lower-triangular `(x, y) ↦ (a x, c x + d y)` on `M₁ × M₂`, `det = det a * det d`.
   - At `u = 0`, the derivative along `θ` has zero base projection (`Prod.fst = 0`) and vertical angular derivative `±1` (sign `+1` if `(u(s₀), n(s₀))` matches the orientation of `(e 0 x₀, e 1 x₀)`, `-1` if opposite; `|±1| = 1` in both cases).
   - Thus `|det (C_prod⁻¹ ∘ DF)| = |det (C_B⁻¹ ∘ A)| * 1`, where `A : ℝ × ℝ →L[ℝ] B` is `mfderiv (extChartAt 𝓘(ℝ, B) x₀) x₀ ∘L D` with `D (ds, du) = ds • u(s₀) + du • v₀` and `v₀ = cos θ₀ • u(s₀) + sin θ₀ • n(s₀)`.

2. **Exact 2D Gram determinant × chart volume density = `|sin θ|`:**
   - `TauCeti.sqrt_det_gram_eq_abs_det_mul_chartVolumeDensity` (`TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Basic.lean:129-136`):
     ```lean
     theorem sqrt_det_gram_eq_abs_det_mul_chartVolumeDensity
         {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
         {C : F ≃L[ℝ] E} {σ : Fin (Module.finrank ℝ E) ≃ Fin (Module.finrank ℝ F)}
         (hC : (Module.finBasis ℝ F).map C.toLinearEquiv = (Module.finBasis ℝ E).reindex σ)
         {α x : M} (hx : x ∈ (chartAt H α).source) (D : F →L[ℝ] TangentSpace I x) :
         Real.sqrt (Matrix.gram ℝ (fun i ↦ D (Module.finBasis ℝ F i))).det =
           |(C.symm.toContinuousLinearMap ∘L mfderiv I 𝓘(ℝ, E) (extChartAt I α) x ∘L D).det| *
             chartVolumeDensity (I := I) α x
     ```
     With `F = ℝ × ℝ`, `D (ds, du) = ds • u(s₀) + du • v₀`, `C : (ℝ × ℝ) ≃L[ℝ] B` matching `Module.Basis.finTwoProd ℝ` to `(Module.finBasis ℝ B).reindex (finCongr Fact.out)`:
     the `2 × 2` Gram matrix of `(u(s₀), v₀)` is `[[1, cos θ₀], [cos θ₀, 1]]` with determinant `1 - cos² θ₀ = sin² θ₀`, so the LHS is `√(sin² θ₀) = |sin θ₀|`.
     Hence `|det (C_prod⁻¹ ∘ DF)| * chartVolumeDensity x₀ x₀ = |sin θ₀|`.

3. **Inverse Function Theorem and Change of Variables:**
   - `ContDiffAt.toOpenPartialHomeomorph` & `ContDiffAt.to_localInverse` (`mathlib/Mathlib/Analysis/Calculus/InverseFunctionTheorem/ContDiff.lean:34-36, 69-71`):
     since `sin θ₀ ≠ 0` and `chartVolumeDensity x₀ x₀ > 0`, `DF` is invertible, yielding an `OpenPartialHomeomorph ((ℝ × ℝ) × ℝ) (B × ℝ)` with `C^∞` inverse on an open box `W ×ˢ I ∋ ((s₀, θ₀), 0)`.
   - `Module.Basis.addHaar_finTwoProd` & `Module.Basis.measurePreserving_equiv` (`TauCeti/MeasureTheory/Measure/Haar/OfBasis.lean:91, 217-218`):
     `C_prod := C.prodCongr (ContinuousLinearEquiv.refl ℝ ℝ)` is measure-preserving from `volume : Measure ((ℝ × ℝ) × ℝ)` to `(Module.finBasis ℝ B).addHaar.prod (volume : Measure ℝ)`.
   - `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul` (`mathlib/Mathlib/MeasureTheory/Function/Jacobian.lean:1181-1183`):
     ```lean
     theorem lintegral_image_eq_lintegral_abs_det_fderiv_mul (hs : MeasurableSet s)
         (hf' : ∀ x ∈ s, HasFDerivWithinAt f (f' x) s x) (hf : InjOn f s) (g : E → ℝ≥0∞) :
         ∫⁻ x in f '' s, g x ∂μ = ∫⁻ x in s, ENNReal.ofReal |(f' x).det| * g (f x) ∂μ
     ```
     Applied to `F ∘ C_prod.symm : B × ℝ → B × ℝ` with `μ = (Module.finBasis ℝ B).addHaar.prod volume` gives the pullback of `unnormalizedLiouville g` on `W ×ˢ I` as `volume.withDensity (fun q ↦ ENNReal.ofReal (J q))`, where `J` is **continuous** on `W ×ˢ I` and `J (s, θ, 0) = |Real.sin θ| / (2 * Real.pi)`.

### 2.4 Signed Flow Time, Invariant Volume, and Step 2 Transverse Comparison

1. **Lifted flow, phase lift, and flow invariance (`GrassmannianYangyang/Library/Measures/CoveringFlowDisintegration.lean`):**
   - `Internal.CoveringFlow.Phase p b := {z : X × V // p z.1 = b z.2}` (line 148)
   - `Internal.CoveringFlow.existsLiftedFlow` (lines 154–158): constructs `Φ : Flow ℝ (Phase p b)` with `(Φ t z).val.2 = φ t z.val.2`.
   - `Internal.CoveringFlow.existsUniqueSheetLift` (line 445): uniqueness of `μ : Measure (disk × UnitSphere g)` satisfying `SheetLift p (baseProjection g) ν μ` (which is definitionally `(endpointCurrent g p hp).1 ν μ`).
   - `Internal.CoveringFlow.existsPhaseLift` (lines 521–524): produces `ρ : Measure (Phase p b)` with `SheetLift p b ν (ρ.map Subtype.val)` and `ρ S = ν (phaseVector p b '' S)` for measurable `S` with `InjOn (phaseVector p b) S`.
   - `Internal.CoveringFlow.phaseLift_invariant` (lines 550–558): lifts `geodesicFlow g t`-invariance of `unnormalizedLiouville g` (from `GE-S2-liouville`, `GrassmannianYangyang.liouvilleMemAdmissible`) to `ρ.map (Φ t) = ρ`.
   - `Internal.CoveringFlow.measurable_first_minimum` (lines 75–81), `centeredCoordinates` (lines 617–621), `coords_flow` (lines 640–646): gives the `MeasurableEquiv` `coords : Phase p b ≃ᵐ Section center × ℝ` intertwining `Φ t` with `(a, r) ↦ (a, t + r)`.

2. **Transporting `J(s, θ, 0)` to `u ≠ 0` (Step 1 completion):**
   - Because `Ψ(s, θ, u + u₀) = Φ u₀ (Ψ(s, θ, u))` and `ρ.map (Φ u₀) = ρ`, for every small open box `A ×ˢ J_u` with `J_u + u₀ ⊆ I`, `∫⁻ q in A ×ˢ J_u, ENNReal.ofReal (J (q.1, q.2 + u₀)) = ∫⁻ q in A ×ˢ J_u, ENNReal.ofReal (J q)`.
   - Since `J` is **continuous** on the open box `W ×ˢ I`, equality of integrals over all small open subboxes directly yields pointwise `J (s, θ, u) = J (s, θ, 0) = |Real.sin θ| / (2 * Real.pi)` everywhere on `W ×ˢ I` (by contradiction on an open neighborhood if `J (w₀, u₀) ≠ J (w₀, 0)` — no Lebesgue differentiation theorem or Jacobi-field computation needed).

3. **Shrinking to an injective crossing slice (Step 2a):**
   - `GE-S4-lift` (`GrassmannianYangyang.transverseDisintegration`, `Frozen/Paper/TransverseDisintegration.lean:20-52`, with `deck` obtained by conjugating the `UniversalCover o` deck action by `e : UniversalCover o ≃ₜ disk`) directly supplies:
     - **Freeness** (line 37): `∀ c, isLine c → ∀ t, c t = c 0 → t = 0`
     - **Properness** (lines 38–39): `∀ K, IsCompact K → ∃ bound, ∀ c, isLine c → c 0 ∈ K → ∀ t, c t ∈ K → |t| ≤ bound`.
   - Contradiction argument: if arbitrarily small boxes `W_n` around `(s₀, θ₀)` admitted distinct `(s_n, θ_n), (s'_n, θ'_n) ∈ W_n` and `t_n ≠ 0` with `Φ t_n (Ψ₀ (s_n, θ_n)) = Ψ₀ (s'_n, θ'_n)`, then properness on a compact subdisk `K` bounds `|t_n| ≤ bound`; passing to a convergent subsequence `t_n → t_*` gives `Φ t_* (Ψ₀ (s₀, θ₀)) = Ψ₀ (s₀, θ₀)`, hence `t_* = 0` by freeness, contradicting local injectivity of the flow-box `OpenPartialHomeomorph` on `W ×ˢ I`.

4. **Comparing flow-box volume with `τ` on an injective slice (Step 2b):**
   - **Recommended route (avoids `PolishSpace C(ℝ, disk)` / Lusin-Suslin completely):**
     - On an open injective slice `W` and short time interval `I = Ioo (-ε) ε`, the lifted flow-box map `Ψ : W ×ˢ I → Phase p (baseProjection g)` is continuous and injective on the σ-compact space `W ×ˢ I`, hence a `MeasurableEmbedding` (same 15-line proof as `continuous_measurableEmbedding_of_sigmaCompact` in `Provider/Paper/TransverseDisintegration.lean:323-349`).
     - Composing with `coords : Phase p b ≃ᵐ Section center × ℝ` and `Prod.map j id : Section center × ℝ → C(ℝ, disk) × ℝ` (where `j : Section center → C(ℝ, disk)` is a `MeasurableEmbedding` as in `Provider/Paper/TransverseDisintegration.lean:722-724`) gives a `MeasurableEmbedding` `M : W ×ˢ I → C(ℝ, disk) × ℝ` of the form `M (w, u) = (j (R w), r w + u)` with `R : W → Section center` injective.
     - For any measurable `A ⊆ W`, `E := M '' (A ×ˢ I)` is automatically measurable (`MeasurableEmbedding.measurableSet_image`).
     - By uniqueness of the sheet lift (`existsUniqueSheetLift`), `(τ.prod volume) E = ρ (Ψ '' (A ×ˢ I)) = ENNReal.ofReal (2 * ε) * ∫⁻ w in A, ENNReal.ofReal (|Real.sin w.2| / (2 * Real.pi)) ∂volume`.
     - On the other hand, by `MeasureTheory.Measure.prod_apply` (`mathlib/Mathlib/MeasureTheory/Measure/Prod.lean:227-228`), `(τ.prod volume) E = ∫⁻ c, volume (Prod.mk c ⁻¹' E) ∂τ`.
     - For every `c : C(ℝ, disk)`, `Prod.mk c ⁻¹' E` is `(r w + ·) '' I` (measure `volume I = ENNReal.ofReal (2 * ε)` by translation invariance of `volume`) if `c ∈ (j ∘ R) '' A`, and `∅` (measure `0`) otherwise.
     - By `MeasureTheory.measurable_measure_prodMk_left` (`Measure/Prod.lean:96-97`), `c ↦ volume (Prod.mk c ⁻¹' E)` is measurable, which simultaneously proves `MeasurableSet ((j ∘ R) '' A)` (as the preimage of `{ENNReal.ofReal (2 * ε)}`) and `(τ.prod volume) E = ENNReal.ofReal (2 * ε) * τ ((j ∘ R) '' A)`.
     - Canceling the finite nonzero factor `ENNReal.ofReal (2 * ε)` yields `τ ((j ∘ R) '' A) = ∫⁻ w in A, ENNReal.ofReal (|Real.sin w.2| / (2 * Real.pi)) ∂volume`.
   - **Alternative Lusin-Suslin API in pinned Mathlib** (if needed elsewhere):
     - `Measurable.measurableEmbedding` (`mathlib/Mathlib/MeasureTheory/Constructions/Polish/Basic.lean:881-884`):
       `theorem Measurable.measurableEmbedding {f : γ → α} [MeasurableSpace.CountablySeparated α] [MeasurableSpace γ] [StandardBorelSpace γ] (f_meas : Measurable f) (f_inj : Injective f) : MeasurableEmbedding f`.
       (Requires proving `MeasurableSpace.CountablySeparated C(ℝ, disk)`, which holds via evaluation at `ℚ`, but is unnecessary under the `Measure.prod_apply` route above.)

---

## 3. Ordered Route for Steps 1–2

1. **Local Liouville chart-angle product lemma:** Prove that on any open `U ⊆ (chartAt B x₀).source` carrying a `C^∞` orthonormal frame `e : Fin 2 → Π x, TangentSpace 𝓘(ℝ, B) x` and any angular branch `Ioo (δ - π/2) (δ + π/2)`, the pullback of `(unnormalizedLiouville g : Measure (UnitSphere g))` along `decode : (extChartAt 𝓘(ℝ, B) x₀ '' U) ×ˢ Ioo (δ - π/2) (δ + π/2) → UnitSphere g` equals `((Module.finBasis ℝ B).addHaar.prod volume).withDensity (fun (y, φ) ↦ ENNReal.ofReal (chartVolumeDensity x₀ ((extChartAt 𝓘(ℝ, B) x₀).symm y) / (2 * π)))`.
2. **Smoothness of `tangent` and `normal` near `s₀`:** Use `ContMDiffAt.contMDiffAt_tangentMap`, `TauCeti.exists_isLocalFrameOn_orthonormal`, and connectedness of a small interval `Ioo s₁ s₂ ∋ s₀` to upgrade `ContinuousOn normal` to `ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B).tangent ∞ (fun s ↦ (normal s).val) (Ioo s₁ s₂)`.
3. **Orientation-free local flow-box diffeomorphism & Jacobian at `u = 0`:** Define `F (s, θ, u) := read (sprayFlow u (arc s, cos θ • u(s) + sin θ • n(s)))`. Show `ContDiffAt ℝ ∞ F (s₀, θ₀, 0)` via `UnitTangent.smooth_sprayFlow`, compute the three partial derivatives at `u = 0` (`IsGeodesicCurveOnFrom.hasMFDerivAt_zero` for `u`; `polarAngle` derivative `±1` for `θ`), apply `LinearMap.det_eq_det_mul_det_of_fst_apply_inr` + `TauCeti.sqrt_det_gram_eq_abs_det_mul_chartVolumeDensity` to get `|det (C_prod⁻¹ ∘ DF)| * chartVolumeDensity x₀ x₀ = |sin θ₀|`, and apply `ContDiffAt.toOpenPartialHomeomorph`.
4. **Pullback volume and flow-invariance transport to `u ≠ 0`:** Combine Step 1's local Liouville product formula with `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul` (via `Module.Basis.measurePreserving_equiv`) to get continuous density `J (s, θ, u)` on `W ×ˢ I` with `J (s, θ, 0) = |sin θ| / (2π)`. Lift to `Phase p (baseProjection g)` on an injective sheet, apply `phaseLift_invariant` + `GE-S2-liouville`, and deduce `J (s, θ, u) = |sin θ| / (2π)` everywhere on `W ×ˢ I` by continuity.
5. **Shrinking to an injective crossing slice:** Apply freeness and properness from `GE-S4-lift` (`transverseDisintegration`) + compactness + local injectivity of the flow box to shrink `W` so any lifted orbit hits `W` at most once.
6. **Transverse measure identification on the injective slice:** Use `centeredCoordinates`, `coords_flow`, `existsUniqueSheetLift`, `Measure.prod_apply`, and `measurable_measure_prodMk_left` on `E = M '' (A ×ˢ I)` to deduce `MeasurableSet ((j ∘ R) '' A)` and `τ ((j ∘ R) '' A) = ∫⁻ w in A, ENNReal.ofReal (|Real.sin w.2| / (2 * Real.pi)) ∂volume`, matching `visits` on `W` (`τ`-a.e.).

---

## 4. Missing or Over-Constrained Interfaces & Expected Obstacles

1. **`Surface.AngularFrame` is over-constrained for `GE-S4-densityAngle` (orientation + `ω`):**
   - `GrassmannianEquidistribution.Surface.AngularFrame` (`Surface/AngularFrame.lean:35`) requires a global `o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)` (and `AngularChart.chartedSpace`, `Jacobian.lean`, `TimeMap.lean` require `IsManifold 𝓘(ℝ, B) ω M`), whereas `LiouvilleCrossingDensity.lean` assumes only `IsManifold 𝓘(ℝ, B) ∞ M` and no `Orientable` hypothesis.
   - **Mitigation:** Do not use `Surface.AngularFrame`. Build a small (~30-line) orientation-free local angular chart directly from `TauCeti.exists_isLocalFrameOn_orthonormal` (`n = ∞`) and `Surface.Polar` (`direction`, `normal`, `polarAngle`, `direction_polarAngle`, `polarAngle_direction`), reusing `UnitTangent.smooth_sprayFlow`.
2. **No pre-packaged local `∫⁻` product formula for `unnormalizedLiouville g`:**
   - Existing `SmoothMetric.integral_liouville_normalized` (`Paper/External/Liouville.lean:55`) is stated for Bochner integrals of global `F : C(g.Sphere, ℝ)`, not `∫⁻` on local chart-angle coordinates.
   - **Mitigation:** Add a focused helper lemma (private or in `GrassmannianYangyang/Library/Measures/`) combining `mixture`, `UnitTangent.angularLaw_eq`, `AddCircle.volume_eq_smul_haarAddCircle`, `AddCircle.measurePreserving_mk`, and `TauCeti.setLIntegral_riemannianVolume_of_subset`.
3. **Orientation sign `±1` in `∂_θ polarAngle`:**
   - Because `(u(s₀), n(s₀))` and the local Gram–Schmidt frame `(e 0 x₀, e 1 x₀)` need not have the same orientation, `θ ↦ polarAngle e x₀ δ (cos θ • u(s₀) + sin θ • n(s₀))` has derivative `±1` (not necessarily `+1`). Track `ε ∈ {-1, 1}` explicitly so `|det|` cleanly absorbs `|ε| = 1`.
4. **No pinned `PolishSpace C(ℝ, disk)` instance in Mathlib:**
   - The passed expansion mentions proving `C(ℝ, disk)` is Polish to invoke the Borel inverse theorem. Pinned Mathlib has `Measurable.measurableEmbedding` (`Polish/Basic.lean:881`, requiring only `CountablySeparated` on the codomain), not a `PolishSpace C(ℝ, disk)` instance.
   - **Mitigation:** The `MeasurableEmbedding` + `Measure.prod_apply` + `measurable_measure_prodMk_left` route in §2.4 avoids `PolishSpace C(ℝ, disk)` and Lusin–Suslin entirely.
5. **Private helpers in `Provider/Paper/TransverseDisintegration.lean`:**
   - `continuous_measurableEmbedding_of_sigmaCompact` (line 323), `phasePaths` (line 191), `phaseCenters` (line 242), `phase_sigmaCompact` (line 376), and `lifted_phasePath_injective` (line 538) are `private` in `Provider/Paper/TransverseDisintegration.lean`, while `CoveringFlowDisintegration.lean` exports `Phase`, `existsLiftedFlow`, `existsUniqueSheetLift`, `existsPhaseLift`, `phaseLift_invariant`, `measurable_first_minimum`, `centeredCoordinates`, and `coords_flow`.
   - **Mitigation:** Either promote those small σ-compactness / `phasePaths` helpers into `Library/Measures/CoveringFlowDisintegration.lean` during implementation, or reprove them locally in the `LiouvilleCrossingDensity` provider (all are short and self-contained).

---

## 5. Suggested Helper Decomposition (for Proof Dispatch)

- **Helper 1 (`localUnnormalizedLiouville_chart`):** Orientation-free `∫⁻` product density `chartVolumeDensity / (2π)` of `unnormalizedLiouville g` on a local chart × angular-branch box.
- **Helper 2 (`arcFlowBox_density`):** Given `s₀ ∈ Ioo a b`, `θ₀ ∈ Ioo 0 (2π) \ {π}`, constructs the open box `W ×ˢ I`, the `C^∞` flow-box `OpenPartialHomeomorph` into `Phase p (baseProjection g)`, and proves `ρ (Ψ '' (A ×ˢ J)) = volume J * ∫⁻ w in A, ENNReal.ofReal (|sin w.2| / (2π))` via `u = 0` determinant + flow invariance + continuity.
- **Helper 3 (`injectiveSlice_transverse_density`):** Shrinks `W` using `GE-S4-lift` properness/freeness and identifies `τ` on the slice image via `Measure.prod_apply` and `measurable_measure_prodMk_left`, feeding directly into Steps 3–4 (countable disjointification, folding, and `GE-S4-linked` marginal).
