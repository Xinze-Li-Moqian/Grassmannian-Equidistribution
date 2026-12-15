# GE-X-liouville — Flow Invariance API & Route Survey

## Provenance

- **Target node:** `GE-X-liouville` (`blueprint/nodes/GE-X-liouville.md`, status `statement-frozen`, v1, `external: true`, `GrassmannianYangyang.externalLiouville`)
- **Stage / Role:** `prepare` / `worker_hard` (pool index 1 of 2), report-only API and route survey
- **Agent / Model / Effort:** `antigravity` / `Gemini 4 Neon (Medium)` / `default`
- **Orca Task / Dispatch:** `task_daa0a730386d` / `ctx_d90667d42a70` (Lead 9, source `task_1f967a5e6855` / `ctx_1e7e60d0373b`)
- **Main checkout HEAD:** `bce6e11a8c7da4d26f2c747cd6a2fd05c499fc69`
- **Lean toolchain (`formalization_Yangyang/lean-toolchain`):** `leanprover/lean4:v4.37.0-rc2`
- **TauCeti pin (`formalization_Yangyang/lake-manifest.json`):** `c7c4564a2d2b8569c6b0b754ab2de02515355909`
- **Mathlib pin:** `a7bad5ae42e3`
- **Boundary:** Report-only preparation; no Lean files edited, no proofs written, no compiler experiments run.

### Input File SHA-256 Hashes

| File | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-X-liouville.md` | `a34c60e4bb364309aac89c1a11451fe8160e1e761e83c8564a2bb3d705819fae` |
| `blueprint/nodes/GE-D1-flow.md` | `ffac6321995d4601513974f8da007e387512ee1a5d4a6b4992e322ae44ac7305` |
| `blueprint/nodes/GE-D1-angle.md` | `2058738792f63ab39f9a37f05dc97d6eae8855db6375edde12a40a7b1f9ab224` |
| `blueprint/nodes/GE-D1-area.md` | `850ddb979f61e2dcbf7fa090d20beb613fd831b9607bd2b90fdc68a7f1c368aa` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiouville.lean` | `dece5dcdc381cbd80610fc8e07c79f040972f4651e3c6e0e1abc7eb0bd986a63` |
| `formalization/GrassmannianEquidistribution/Paper/External/Liouville.lean` | `ade325dfa65d6d699563a20300b8d9e1f97c5ae4c53987e01b3248b55851063d` |
| `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean` | `6d26457af2044e4e…` |

---

## Executive Summary & Recommended Route

**Recommended shortest route: Route 1 — Symplectic Cartan-Form Liouville Measure on `TM` + Annulus Polar Disintegration / FTC to `SM` (~260–360 LOC total).**

The decisive finding of this survey is that **TauCeti (`c7c4564a2d2b`) already proves full Liouville invariance of `UnitTangent.sprayFlow` on `TangentBundle IB M` as a ~10-line composition of existing theorems**:

1. `TauCeti.Manifold.ContMDiffNondegenerateMetric.isHyperregularLagrangian_mechanicalLagrangian` + `TauCeti.IsRegularLagrangian.isSymplectic_cartanTwoForm` prove that the Cartan two-form `ω_L := cartanTwoForm L hL` of the kinetic Lagrangian `L(v) = ½ ‖v‖²` is **symplectic** on `TM`.
2. `TauCeti.hamiltonianVectorField_lagrangianEnergy_eq_geodesicSpray` proves that the Hamiltonian vector field of `lagrangianEnergy L` for `ω_L` is literally `geodesicSpray I M`.
3. `GrassmannianEquidistribution.UnitTangent.complete_spray` already proves `IsCompleteVectorField (geodesicSpray I M)`.
4. `TauCeti.SmoothTwoForm.IsSymplectic.measurePreserving_globalFlowDiffeomorph_liouvilleMeasure` immediately yields `MeasurePreserving (UnitTangent.sprayFlow I M t) (ω_L.liouvilleMeasure 2) (ω_L.liouvilleMeasure 2)` — with **zero** ODE cutoff, **zero** chart-gluing, **zero** divergence-theorem work, and **zero** orientation hypothesis needed.

Only two compact bridges remain to close `External.Liouville B M`:
- **Bridge 1 (~120–160 LOC):** Identify `ω_L.liouvilleMeasure 2` in each tangent-bundle chart `extChartAt I.tangent (TotalSpace.mk' B x₀ 0)` as having density `det G(x) = (chartVolumeDensity α x)^2` with respect to `(Module.finBasis ℝ B).addHaar.prod (Module.finBasis ℝ B).addHaar` (from `mpullback_legendreMap_symplecticForm`, `CotangentBundle.inChartAt_symplecticForm_apply`, and the block-triangular derivative of `(q, v) ↦ (q, G(q) v)`).
- **Bridge 2 (~120–160 LOC):** Pass from `MeasurePreserving (sprayFlow t)` on `TM` to `External.liouvilleIntegral g (F ∘ g.flow t) = External.liouvilleIntegral g F` on `SM` by integrating `z ↦ F (unit z)` on the `sprayFlow`-invariant open annulus `{z : TM | 1 < ‖z.snd‖ ∧ ‖z.snd‖ < b}`, disintegrating fiberwise via `Complex.integral_comp_polarCoord_symm` and geodesic speed rescaling (`maximalGeodesic_smul`) to obtain `∫ r in (1 : ℝ)..b, r * I(r * t) = ∫ r in (1 : ℝ)..b, r * I(0)` for all `b > 1`, and differentiating at `b = 1` within `Ici 1` by FTC (`intervalIntegral.integral_hasDerivAt_right`).

---

## 1. Exact API Inventory (Pinned TauCeti `c7c4564a2d2b` & Project)

### 1.1 Target & Project Flow Definitions

- `GrassmannianYangyang.externalLiouville` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiouville.lean:21`)
  - Target type: `GrassmannianEquidistribution.External.Liouville B M`, defined at `formalization/GrassmannianEquidistribution/Paper/External/Liouville.lean:41`:
    - `Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) → ∀ (g : SmoothMetric B M) (t : ℝ) (F : C(g.Sphere, ℝ)), liouvilleIntegral g (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) = liouvilleIntegral g F`
  - `External.liouvilleIntegral` (`Liouville.lean:35`):
    - `∫ x, (∫ θ in (0 : ℝ)..2 * π, F (UnitTangent.framedDirection (I := IB) (M := M) ⟨x, UnitTangent.frameAtPoint x⟩ θ)) ∂(g.area : Measure M)`
  - Note: The orientation hypothesis `Nonempty (Orientation IB M (Fin 2))` is **not needed** by Route 1 (or Routes 3–4); it is simply ignored.
- `UnitTangent.complete_spray` (`UnitTangent.lean:36`): `IsCompleteVectorField (geodesicSpray I M)` (for compact `M`).
- `UnitTangent.sprayFlow` (`UnitTangent.lean:44`): `def sprayFlow : Flow ℝ (TangentBundle I M) := globalFlow (geodesicSpray I M) contMDiff_one_geodesicSpray complete_spray`.
- `UnitTangent.flow` (`UnitTangent.lean:75`): `def flow : Flow ℝ (UnitTangent I M) := (sprayFlow I M).restrict invariant`, with `UnitTangent.flow_val` (`(flow I M t z).val = sprayFlow I M t z.val`) and `UnitTangent.sprayFlow_eq` (`sprayFlow I M t z = TotalSpace.mk' B (maximalGeodesic I M z.proj z.snd t) (curveVelocity I (maximalGeodesic I M z.proj z.snd) t)`).

### 1.2 Decisive Symplectic / Lagrangian / Liouville-Measure APIs in TauCeti

These are the exact declarations that make Route 1 dramatically shorter than all alternatives:

1. **`TauCeti/Geometry/Symplectic/Cotangent/Bundle/Liouville.lean`**
   - `TauCeti.CotangentBundle.liouvilleForm` — tautological 1-form `λ = p dq` on `CotangentBundle I M`.
   - `TauCeti.CotangentBundle.symplecticForm` (`:310`) — `SmoothTwoForm (I.prod 𝓘(ℝ, E →L[ℝ] ℝ)) (CotangentBundle I M)`, defined as `-mextDerivₗ ... (liouvilleForm I M)`.
   - `TauCeti.CotangentBundle.inChartAt_symplecticForm_apply` (`:332`) — in every preferred chart of `T*M`, `RoughForm.inChartAt (symplecticForm I M).val z₀ w v = strongDualCotangentSymplecticForm (v 0) (v 1)` (constant linear canonical form!).
   - `TauCeti.CotangentBundle.isSymplectic_symplecticForm` (`:370`) — `(symplecticForm I M).IsSymplectic`.

2. **`TauCeti/Geometry/Symplectic/Cotangent/Bundle/Legendre/Basic.lean`**
   - `TauCeti.lagrangianEnergy` (`:229`) — `lagrangianEnergy L v : 𝕜`.
   - `TauCeti.cartanTwoForm` (`:613`) — `cartanTwoForm (L : TangentBundle I M → ℝ) (hL : ContMDiff I.tangent 𝓘(ℝ, ℝ) ∞ L) : SmoothTwoForm I.tangent (TangentBundle I M)`.
   - `TauCeti.mpullback_legendreMap_symplecticForm` (`:635`) — `SmoothForm.mpullback (legendreMap L) (contMDiff_legendreMap hL le_rfl) (CotangentBundle.symplecticForm I M) = cartanTwoForm L hL`.
   - `TauCeti.IsRegularLagrangian.isSymplectic_cartanTwoForm` (`:645`) — `(cartanTwoForm L hL).IsSymplectic` (requires `[CompleteSpace E] [BoundarylessManifold I.tangent (TangentBundle I M)]`).
   - `TauCeti.mechanicalLagrangian` (`:665`) — `mechanicalLagrangian g V v = 2⁻¹ * g v.proj v.snd v.snd - V v.proj`.

3. **`TauCeti/Geometry/Symplectic/Cotangent/Bundle/Legendre/Metric.lean`**
   - `TauCeti.Manifold.ContMDiffNondegenerateMetric.ofRiemannianBundle` — packages the ambient smooth `RiemannianBundle` as a `ContMDiffNondegenerateMetric`.
   - `TauCeti.Manifold.ContMDiffNondegenerateMetric.contMDiff_mechanicalLagrangian_zero` (`:72`) — `ContMDiff I.tangent 𝓘(ℝ) ∞ (mechanicalLagrangian g 0)`.
   - `TauCeti.Manifold.ContMDiffNondegenerateMetric.isHyperregularLagrangian_mechanicalLagrangian` (`:78`) — `IsHyperregularLagrangian (mechanicalLagrangian g V)`.

4. **`TauCeti/Geometry/Symplectic/Cotangent/Bundle/Hyperregular.lean`**
   - `TauCeti.IsHyperregularLagrangian.legendreDiffeomorph` (`:164`) — `TangentBundle I M ≃ₘ⟮I.tangent, I.prod 𝓘(𝕜, E →L[𝕜] 𝕜)⟯ CotangentBundle I M` with `coe_legendreDiffeomorph : ⇑(h.legendreDiffeomorph hL) = legendreMap L`.

5. **`TauCeti/Geometry/Symplectic/Cotangent/Bundle/GeodesicSpray.lean`**
   - `TauCeti.hamiltonianVectorField_lagrangianEnergy_eq_geodesicSpray` (`:363`) — `SmoothTwoForm.hamiltonianVectorField (cartanTwoForm _ (ContMDiffNondegenerateMetric.ofRiemannianBundle I M).contMDiff_mechanicalLagrangian_zero) (lagrangianEnergy (mechanicalLagrangian (ContMDiffNondegenerateMetric.ofRiemannianBundle I M) 0)) = geodesicSpray I M`.
   - `TauCeti.legendreMap_flowOf_geodesicSpray` (`:486`) — Legendre conjugacy between `flowOf (geodesicSpray I M)` and the kinetic Hamiltonian flow on `T*M`.
   - Also note private helper pattern at `:128–208` showing that in `extChartAt I.tangent z₀`, `legendreMap (mechanicalLagrangian g 0)` reads as `(q, u) ↦ (q, g.chartMetric z₀.proj q u)` with derivative `(a, b) ↦ (a, G b + DG(a) u)`.

6. **`TauCeti/Geometry/Symplectic/Manifold/LiouvilleMeasure.lean` & `Volume.lean` & `DifferentialForm/Integration/Measure.lean`**
   - `TauCeti.SmoothTwoForm.volumeForm` (`Volume.lean:90`) — `σ.volumeForm n = ((n.factorial : ℝ)⁻¹) • SmoothForm.wedgePow σ n`.
   - `TauCeti.SmoothTwoForm.IsNondegenerate.volumeForm_apply_reindex` (`Volume.lean:131`) — evaluates to `1` on any Darboux basis `(q₁, p₁, …, qₙ, pₙ)`.
   - `TauCeti.SmoothTwoForm.liouvilleMeasure` (`LiouvilleMeasure.lean:130`) — `RoughForm.measure (σ.volumeForm n).val : Measure M` (needs `[IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M] [LindelofSpace M] [Fact (finrank ℝ E = 2 * n)]`).
   - `TauCeti.SmoothTwoForm.liouvilleMeasure_apply_of_subset` (`LiouvilleMeasure.lean:146`) — coordinate integral formula over `(extChartAt I α) '' s` with density `|RoughForm.inChartAt (σ.volumeForm n).val α y (finBasisOfFinrankEq ℝ E hn.out)|` against `(finBasisOfFinrankEq ℝ E hn.out).addHaar`.
   - `TauCeti.SmoothTwoForm.IsSymplectic.measurePreserving_globalFlowDiffeomorph_liouvilleMeasure` (`LiouvilleMeasure.lean:288`):
     - Signature: `(hσ : σ.IsSymplectic) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (hc : IsCompleteVectorField (σ.hamiltonianVectorField f)) (t : ℝ) : MeasurePreserving (globalFlowDiffeomorph hc le_top (hσ.isNondegenerate.contMDiff_hamiltonianVectorField le_rfl (by simpa using hf)) t) (σ.liouvilleMeasure n) (σ.liouvilleMeasure n)`.
   - `Homeomorph.measurePreserving_liouvilleMeasure` (`LiouvilleMeasure.lean:192`) — a differentiable homeomorphism `Φ` with `mpullback I J Φ τ.val = σ.val` satisfies `MeasurePreserving Φ (σ.liouvilleMeasure n) (τ.liouvilleMeasure n)`.
   - `TauCeti.RoughForm.setIntegral_measure_of_subset` (`Measure.lean:269`) — Bochner integral over a measurable subset of a chart source in coordinates.
   - `TauCeti.RoughForm.isLocallyFiniteMeasure_measure` (`Measure.lean:237`) — local finiteness of `|φ|` for continuous `φ`.

### 1.3 Surveyed TauCeti ODE / Manifold Flow / Geodesic / VolumeDensity / Contact APIs

1. **`TauCeti/Dynamics/Flow/Volume.lean` & `Analysis/ODE/Propagator/Liouville.lean`**
   - `TauCeti.det_propagator` (`Propagator/Liouville.lean:92`): `LinearMap.det (propagator P t s) = NormedSpace.exp (∫ u in s..t, LinearMap.trace 𝕜 E (P u))`.
   - `ODE.det_fderiv_nonautonomousSolution` (`Dynamics/Flow/Volume.lean:83`) & `ODE.measurePreserving_nonautonomousSolution` (`:96`): Liouville's formula and volume preservation for globally Lipschitz fields on a full Banach space `E`.
   - `TauCeti.IsFlowOn.det_fderiv` (`:125`), `TauCeti.IsFlowOn.measurePreserving` (`:149`), `TauCeti.IsFlowOn.map_withDensity` (`:163`):
     - **Critical limitation:** all require `hLip : ∀ s ∈ Icc a b, LipschitzWith K (v s)` and `hd : ∀ s ∈ Icc a b, Differentiable ℝ (v s)` on the **entire** vector space `E`. They do **not** apply directly to local manifold charts or quadratic sprays without cutoff extensions.

2. **`TauCeti/Geometry/Manifold/Flow/*` & `Geometry/Manifold/IntegralCurve/*`**
   - `TauCeti.flowOf`, `TauCeti.flowDomain` (`Manifold/Flow/Basic.lean:123,128`): maximal flow adapter for `maximalIntegralCurve`.
   - `TauCeti.globalFlow` (`IntegralCurve/GlobalFlow.lean:75`), `TauCeti.flowOf_eq_globalFlow` (`:100`), `TauCeti.contMDiff_globalFlow_uncurry` (`:216`), `TauCeti.globalFlowDiffeomorph` (`:244`, with `globalFlowDiffeomorph_apply` `:253` and `coe_globalFlowDiffeomorph` `:261`).
   - `TauCeti.contMDiffOn_maximalIntegralCurve` (`IntegralCurve/Flow.lean:391`), `TauCeti.exists_contMDiffAt_localFlow` (`IntegralCurve/SmoothFlow.lean:61`).
   - `TauCeti.Manifold/Flow/{Transport,Integral,Eulerian,NormedSpace}.lean`: transport equation `Z h = g` along transverse hypersurfaces, trajectory integrals, Eulerian velocity of isotopies, and model-space flows. **No manifold Liouville/Jacobian volume-transport theorem exists in `Geometry/Manifold/Flow/*`.**

3. **`TauCeti/Geometry/Manifold/Riemannian/Geodesic/*`**
   - `TauCeti.Manifold.geodesicSpray` (`Spray.lean:102`), `geodesicSpray_apply` (`:109`), `tangentCoordChange_geodesicSpray` (`:157`).
   - `TauCeti.Manifold.contMDiffOn_maximalIntegralCurve_geodesicSpray` (`Geodesic/Flow/Basic.lean:115`), `contMDiffOn_maximalGeodesic` (`:126`).
   - `TauCeti.Manifold.maximalGeodesic_smul` (`Trajectory.lean:255`): `maximalGeodesic I M p (a • v) t = maximalGeodesic I M p v (a * t)` — **essential for Bridge 2**!
   - `TauCeti.Manifold.norm_curveVelocity_maximalGeodesic` (`ConstantSpeed.lean:255`): `‖curveVelocity I (maximalGeodesic I M p v) t‖ = ‖v‖` — **essential for Bridge 2**!
   - `TauCeti.Manifold.IsGeodesicCurveOnFrom.comp_mul_left` (`Reparametrization.lean:125`).
   - `Bundle.ContMDiffRiemannianMetric.geodesicSpray_rescale_const` (`Geodesic/Rescale.lean:151`): constant metric scaling `g ↦ c g` leaves geodesics/spray invariant (not needed for Liouville invariance).

4. **`TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/*` & `DivergenceTheorem/Basic.lean`**
   - `TauCeti.chartVolumeDensity` (`VolumeDensity/Basic.lean:59`): `Real.sqrt (chartGramMatrix (I := I) α x).det`, with `chartVolumeDensity_sq` (`:86`): `chartVolumeDensity α x ^ 2 = (chartGramMatrix α x).det`.
   - `TauCeti.mvfderiv_chartVolumeDensity_chartLocalFrame` (`VolumeDensity/Divergence.lean:98`): `∂ⱼ ρ = ρ ∑ₖ Γᵏₖⱼ` (torsion-free Levi-Civita identity).
   - `TauCeti.chartVolumeDensity_mul_divergence` (`:121`): `ρ div X = ∑ₖ ∂ₖ (ρ Xᵏ)`.
   - `TauCeti.chartRiemannianVolume` (`VolumeDensity/Measure.lean:164`), `setIntegral_chartRiemannianVolume` (`:240`).
   - `TauCeti.riemannianVolume` (`VolumeDensity/Volume.lean:111`), `riemannianVolume_restrict_source` (`:128`), `setIntegral_riemannianVolume_of_subset` (`:176`), `integral_riemannianVolume_eq_setIntegral_of_support_subset` (`:201`).
   - `TauCeti.Manifold.integral_divergence_eq_zero` (`DivergenceTheorem/Basic.lean:146`): `∫ x, divergence I X x ∂riemannianVolume I M = 0` for compactly supported `C¹` `X` on a boundaryless manifold. **Only applies to `riemannianVolume` of a Riemannian metric on the manifold.**

5. **`TauCeti/Geometry/Symplectic/Cotangent/Bundle/{ContactType,Cogeodesic}.lean` & `Geometry/Contact/{Volume,Reeb,Flow}.lean`**
   - `TauCeti.CotangentBundle.isContactForm_mpullback_liouvilleForm_cosphereBundle` (`ContactType.lean:122`): `α_g = λ|S*M` is a contact form on `cosphereBundle I M` (modeled on `Fin (finrank ℝ (E × (E →L[ℝ] ℝ)) - 1) → ℝ`).
   - `TauCeti.CotangentBundle.coe_flowOf_reebVectorField_cosphereBundle` (`Cogeodesic.lean:235`): Reeb flow of `α_g` is the cogeodesic flow.
   - `TauCeti.SmoothForm.IsContactForm.mpullback_reebFlow_apply` & `mextDeriv_mfderiv_reebFlow` (`Contact/Flow.lean`): Reeb flow preserves `α_g` and `dα_g`, hence preserves `RoughForm.measure (α_g ∧ dα_g)`.

6. **Mathlib Polar Coordinates**
   - `Complex.integral_comp_polarCoord_symm` (`Mathlib/Analysis/SpecialFunctions/PolarCoord.lean:210`): `(∫ p in polarCoord.target, p.1 • f (Complex.polarCoord.symm p)) = ∫ p, f p` where `Complex.polarCoord.target = Ioi 0 ×ˢ Ioo (-π) π` and `Complex.polarCoord.symm (r, θ) = r * (cos θ + sin θ * I)`.

---

## 2. Route Comparison (4 Candidate Routes)

| Route | Mechanism | Flow-invariance step | Measure-identification / `SM` bridge | Est. LOC | Verdict |
| --- | --- | --- | --- | --- | --- |
| **Route 1 (Recommended)** | Symplectic `ω_L := cartanTwoForm` on `TM` → `ω_L.liouvilleMeasure 2` | **~15 LOC** (already proved in TauCeti via `measurePreserving_globalFlowDiffeomorph_liouvilleMeasure` + `hamiltonianVectorField_lagrangianEnergy_eq_geodesicSpray`) | Bridge 1: chart density `|ω_L²/2!| = det G = ρ²` via Legendre pullback (~120–160 LOC). Bridge 2: annulus `{1 < ‖v‖ < b}` polar disintegration + `maximalGeodesic_smul` + FTC at `b = 1` (~120–160 LOC). | **260–360 LOC** | **WINNER** — shortest, cleanest, zero ODE cutoffs, zero submanifold chart wrangling. |
| **Route 2 (PSU §3.6 contact 3-form on `S*M`)** | Contact form `α_g = λ\|S*M` on `cosphereBundle I M`; Reeb flow preserves `α_g ∧ dα_g` | **~30 LOC** (`coe_flowOf_reebVectorField_cosphereBundle` + `mpullback_reebFlow_apply` + `Homeomorph.measurePreserving_measure_mpullback`) | Must identify `RoughForm.measure (α_g ∧ dα_g)` on `cosphereBundle I M` (modeled on `Fin 3 → ℝ` via implicit `IsRegularValue` submanifold charts!) with `dA_g dθ` on `UnitTangent IB M` via Legendre map. Computing `α_g ∧ dα_g` in implicit submanifold charts is high-friction. | **450–700 LOC** | Worse than Route 1: saves ~100 LOC on polar FTC, loses 300–450 LOC on implicit submanifold charts of `cosphereBundle`. |
| **Route 3 (Chart-local ODE Liouville on `TM`)** | `TauCeti.IsFlowOn.map_withDensity` on chart cutoffs + `div_{x,v}(ρ² S) = 0` | **~500–750 LOC**: build smooth cutoff extension of quadratic spray to globally Lipschitz field on `B × B`, prove `div(ρ² S) = 0` via `mvfderiv_chartVolumeDensity_chartLocalFrame` + torsion-freeness, prove local invariance for small `ε` on compactly supported sets, cover compact annulus by finitely many charts, iterate `sprayFlow (k * ε)`. | Same Bridge 2 (~120–160 LOC). | **650–950 LOC** | Much longer and more brittle than Route 1; reinvents what TauCeti's symplectic Liouville theorem already gives for free. |
| **Route 4 (Differentiate `∫ F ∘ Φ_t` via Divergence Theorem)** | `d/dt ∫_{TM} (F̃ ∘ Φ_t) dμ_{TM} = ∫_{TM} (S F̃) ∘ Φ_t dμ_{TM} = 0` via IBP | **~500–750 LOC**: `integral_divergence_eq_zero` only applies to `riemannianVolume` of a metric on `TM` (would need Sasaki metric or manual partition-of-unity + chart-flux IBP for density `ρ²`), plus differentiation under the integral sign for smooth `F̃`, plus `C^∞`-to-`C^0` approximation of `F`. | Same Bridge 2 (~120–160 LOC). | **650–900 LOC** | Much longer than Route 1; adds smooth approximation and differentiation under the integral sign on top of manual divergence theorem. |

---

## 3. Detailed Step Order for Route 1 (Symplectic Cartan-Form Route)

Let `IB := 𝓘(ℝ, B)`, `g_nd := ContMDiffNondegenerateMetric.ofRiemannianBundle IB M`, `L := mechanicalLagrangian g_nd 0`, `hL := g_nd.contMDiff_mechanicalLagrangian_zero`, `ω_L := cartanTwoForm L hL`, `E_L := lagrangianEnergy L`.

### Step 1: Tangent-bundle flow invariance (`~25–40 LOC`)
1. Supply required typeclass instances on `TangentBundle IB M`:
   - `MeasurableSpace (TangentBundle IB M) := borel _` and `BorelSpace (TangentBundle IB M) := ⟨rfl⟩`.
   - `SecondCountableTopology (TangentBundle IB M)` (hence `LindelofSpace (TangentBundle IB M)`) — from `[SecondCountableTopology M]` and finite-dimensional `B`.
   - `BoundarylessManifold IB.tangent (TangentBundle IB M)` — from `[IB.Boundaryless]` (since `IB = 𝓘(ℝ, B)`).
   - `Fact (finrank ℝ (B × B) = 2 * 2)` — from `[Fact (finrank ℝ B = 2)]` and `Module.finrank_prod`.
2. Obtain `hω : ω_L.IsSymplectic` from `((g_nd.isHyperregularLagrangian_mechanicalLagrangian 0).isRegularLagrangian).isSymplectic_cartanTwoForm hL`.
3. Obtain `hE : ContMDiff IB.tangent 𝓘(ℝ) ∞ E_L` from `contMDiff_lagrangianEnergy hL le_rfl`.
4. Rewrite `ω_L.hamiltonianVectorField E_L = geodesicSpray IB M` via `TauCeti.hamiltonianVectorField_lagrangianEnergy_eq_geodesicSpray`, and transport `UnitTangent.complete_spray` across this equality.
5. Apply `TauCeti.SmoothTwoForm.IsSymplectic.measurePreserving_globalFlowDiffeomorph_liouvilleMeasure hω hE hc t` and rewrite `globalFlowDiffeomorph` to `UnitTangent.sprayFlow IB M t` (via `coe_globalFlowDiffeomorph` + `flowOf_eq_globalFlow`) to conclude:
   - `MeasurePreserving (UnitTangent.sprayFlow IB M t) (ω_L.liouvilleMeasure 2) (ω_L.liouvilleMeasure 2)`.

### Step 2: Chart density identification `ω_L.liouvilleMeasure 2` = `det G · d(addHaar × addHaar)` (`~120–160 LOC`)
1. Let `α : M`, `z₀ := TotalSpace.mk' B α 0`, and note `(extChartAt IB.tangent z₀).source = TotalSpace.proj ⁻¹' (extChartAt IB α).source`.
2. Using `mpullback_legendreMap_symplecticForm hL` (`FL^* ω_{T*M} = ω_L`) and `CotangentBundle.inChartAt_symplecticForm_apply`, in the tangent-bundle chart `extChartAt IB.tangent z₀` at `w = (q, v)` (with `x = (extChartAt IB α).symm q`), `RoughForm.inChartAt ω_L.val z₀ w` is the pullback of `strongDualCotangentSymplecticForm` by the block-triangular linear map `D(FL) : (a, b) ↦ (a, G(q) b + DG(q)(a) v)` where `G(q) = g_nd.chartMetric α q`.
3. Evaluate `(RoughForm.inChartAt (ω_L.volumeForm 2).val z₀ w)` on the product basis `b_prod` built from `e := Module.finBasis ℝ B` (interleaved as `(e₀, 0), (0, e₀), (e₁, 0), (0, e₁)`):
   - By `volumeForm_apply_reindex`, `strongDualCotangentSymplecticForm.volumeForm 2` evaluates to `1` on the dual Darboux basis `(e₀, 0), (0, e₀*), (e₁, 0), (0, e₁*)`.
   - The transition matrix of `D(FL)` from `(e₀, 0), (e₁, 0), (0, e₀), (0, e₁)` to `(e₀, 0), (e₁, 0), (0, e₀*), (0, e₁*)` is lower block-triangular `[[I₂, 0], [*, G(q)]]`, with determinant `det G(q) = (chartVolumeDensity α x)^2`.
   - Hence `|RoughForm.inChartAt (ω_L.volumeForm 2).val z₀ w b_prod| = (chartVolumeDensity α x)^2`.
4. Reconcile `b_prod` with `finBasisOfFinrankEq ℝ (B × B)` in `RoughForm.setIntegral_measure_of_subset`: since the change-of-basis factor `|det A|` cancels between `|φ(b')|` and `b'.addHaar`, for any measurable `s ⊆ TotalSpace.proj ⁻¹' (chartAt B α).source` and Bochner-integrable `h : TM → ℝ`:
   - `∫ z in s, h z ∂(ω_L.liouvilleMeasure 2) = ∫ q in (extChartAt IB α).target, chartVolumeDensity α x * (∫ v : B, chartVolumeDensity α x * indicator ... h((extChartAt IB.tangent z₀).symm (q, v)) ∂(finBasis ℝ B).addHaar) ∂(finBasis ℝ B).addHaar`.
5. For each fixed `x`, the fibre linear isometry `frameAtPoint x : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x` pushes `volume` on `ℂ` to `chartVolumeDensity α x • (finBasis ℝ B).addHaar` on `B` (since `chartVolumeDensity α x = √(det G(x))` is the exact Jacobian of `frameAtPoint x` in `finBasis ℝ B`, matching `TauCeti.map_addHaar_eq_chartVolumeDensity_inv_smul_volume` at `VolumeDensity/Measure.lean:53`).
6. Gluing over a finite (or countable disjointified) cover of `M` by chart sources `(chartAt B α).source` (using `riemannianVolume_restrict_source` and `setIntegral_riemannianVolume_of_subset`) yields the **global Fubini/fibre disintegration formula** for any bounded measurable `h : TM → ℝ` supported on a bounded norm shell `{a < ‖z.snd‖ < b}`:
   - `∫ z, h z ∂(ω_L.liouvilleMeasure 2) = ∫ x, (∫ w : ℂ, h ⟨x, frameAtPoint x w⟩ ∂volume) ∂(g.area : Measure M)`.

### Step 3: Annulus Polar Disintegration + FTC to `SM` (`~100–140 LOC`)
1. Fix `t : ℝ`, `F : C(g.Sphere, ℝ)`, and define `I(s) := External.liouvilleIntegral g (F.comp ⟨g.flow s, g.flow.continuous_toFun s⟩)`.
   - `I : ℝ → ℝ` is continuous (joint continuity of `g.flow`, compactness of `g.Sphere`, finiteness of `g.area`).
2. For `b > 1`, let `A_b := {z : TangentBundle IB M | 1 < ‖z.snd‖ ∧ ‖z.snd‖ < b}` (open, precompact since `M` is compact and `‖z.snd‖ ≤ b`, and `sprayFlow t`-invariant by `norm_curveVelocity_maximalGeodesic`).
3. Define `F̃ : TangentBundle IB M → ℝ` by `F̃ z = A_b.indicator (fun z ↦ F ⟨⟨z.proj, ‖z.snd‖⁻¹ • z.snd⟩, ...⟩) z`.
   - `F̃` is bounded, measurable, and supported on `A_b`, hence integrable against `ω_L.liouvilleMeasure 2` (which is locally finite on `TM`, so finite on the compact closure `{1 ≤ ‖z.snd‖ ≤ b}`).
4. By Step 1 (`MeasurePreserving (sprayFlow t)`):
   - `∫ z, F̃ (sprayFlow t z) ∂(ω_L.liouvilleMeasure 2) = ∫ z, F̃ z ∂(ω_L.liouvilleMeasure 2)`.
5. Check geodesic rescaling on `sprayFlow`: for `r > 0` and `u : UnitTangent IB M`, by `sprayFlow_eq`, `maximalGeodesic_smul`, and `curveVelocity_comp`:
   - `sprayFlow IB M t ⟨u.val.proj, r • u.val.snd⟩ = ⟨(g.flow (r * t) u).val.proj, r • (g.flow (r * t) u).val.snd⟩`, so normalizing the fibre gives `g.flow (r * t) u`.
6. Apply Step 2 (global fibre disintegration) + `Complex.integral_comp_polarCoord_symm` (splitting `Ioo (-π) π` into `0..2*π` by `2π`-periodicity of `framedDirection`) + Fubini (`integral_integral_swap` on `(1, b) × M`):
   - RHS = `∫ r in (1 : ℝ)..b, r * I(0)`.
   - LHS = `∫ r in (1 : ℝ)..b, r * I(r * t)`.
   - Hence `∀ b ≥ 1, (∫ r in (1 : ℝ)..b, r * I(r * t)) = (∫ r in (1 : ℝ)..b, r * I(0))`.
7. Differentiate both sides at `b = 1` within `Ici 1` using `intervalIntegral.integral_hasDerivAt_right` (both integrands are continuous) and `UniqueDiffWithinAt.eq` (`uniqueDiffWithinAt_Ici 1`):
   - `1 * I(1 * t) = 1 * I(0)`, i.e. `I(t) = I(0)`.

---

## 4. Expected Obstacles & Risk Notes

1. **Basis mismatch in `RoughForm.measure`:** `RoughForm.measure` uses `finBasisOfFinrankEq ℝ (B × B) hn.out`, whereas tangent-bundle chart computations naturally use `(finBasis ℝ B).prod (finBasis ℝ B)`. Use `RoughForm.measure_eq_smul_addHaar` / `Basis.addHaar_map` (or `RoughForm.setLIntegral_ofReal_abs_inChartAt_mpullback` with `id`) to switch bases cleanly without computing `finBasisOfFinrankEq` explicitly.
2. **Measurable/Borel instance alignment on `TM`:** `TangentBundle IB M` does not carry a global `MeasurableSpace` instance; install `borel (TangentBundle IB M)` locally (matching `g.sphereMeasurable` / `g.sphereBorel` in `SmoothMetric`).
3. **Derivative of `maximalGeodesic_smul`:** `maximalGeodesic_smul` gives the base curve identity `maximalGeodesic I M p (r • v) t = maximalGeodesic I M p v (r * t)`; deriving the velocity identity `curveVelocity I (maximalGeodesic I M p (r • v)) t = r • curveVelocity I (maximalGeodesic I M p v) (r * t)` is a 5-line application of `curveVelocity_comp` (using `hasDerivAt_const_mul r`).
4. **Angle interval `(-π, π)` vs `(0, 2π)`:** `Complex.polarCoord.target` uses `Ioo (-π) π`, while `External.liouvilleIntegral` integrates over `(0 : ℝ)..2 * π`. Since `framedDirection` factors through `AddCircle (2 * π)` (hence is `2π`-periodic), `Function.Periodic.intervalIntegral_add_eq` bridges `(-π)..π` to `0..2*π` in ~5 lines.
5. **Coord-chart `legendreChartDeriv` visibility:** `writtenInExtChartAt_legendreMap_mechanicalLagrangian` and `hasMFDerivAt_legendreMap_mechanicalLagrangian_zero` in `Cotangent/Bundle/GeodesicSpray.lean` are `private`, so Step 2 either uses `mpullback_legendreMap_symplecticForm` + `Homeomorph.measurePreserving_liouvilleMeasure` (transferring `ω_L.liouvilleMeasure 2` to `(CotangentBundle.symplecticForm IB M).liouvilleMeasure 2` first, then changing variables by `(q, v) ↦ (q, G(q) v)` via Mathlib's `lintegral_image_eq_lintegral_abs_det_fderiv_mul`!) — **note: transferring via `legendreDiffeomorph` avoids computing `ω_L` in charts altogether and only needs `det (fderiv (q, v) ↦ (q, G(q) v)) = det G(q)`!** This is even shorter (~80–110 LOC for Bridge 1).

---

## 5. Proposed Child / Consumer Contracts & Stop-Rule Size Estimate

If Lead 9 splits `GE-X-liouville` into detached provider children:
1. **`sprayFlow_measurePreserving_cartanLiouville`** (~30–40 LOC): `MeasurePreserving (UnitTangent.sprayFlow IB M t) (ω_L.liouvilleMeasure 2) (ω_L.liouvilleMeasure 2)`.
2. **`cartanLiouville_integral_eq_fibre_integral`** (~100–150 LOC): fibre disintegration of `ω_L.liouvilleMeasure 2` on bounded norm shells against `g.area` and `volume` on `ℂ` via `frameAtPoint`.
3. **`liouvilleIntegral_comp_flow`** (~100–150 LOC): annulus invariance + `Complex.integral_comp_polarCoord_symm` + `maximalGeodesic_smul` + FTC at `b = 1` closing `GrassmannianEquidistribution.External.Liouville B M`.

- **Total stop-rule size estimate:** **~260–360 LOC** (single-pass proof well under a 500 LOC budget; no external axioms or sorry dependencies).
- **Remaining blocker / next obligation:** None on the API side; ready for Lead 9's flow-invariance route adjudication on `GE-X-liouville`.
