# Preparation Report: `GE-S6-Hopf` (Hopf Inequality and Equality Case)

## Provenance and Configuration

- **Target node**: `GE-S6-Hopf` (`package: conclusion`, `kind: step`, `status: statement-specified`, `interface_version: 1`, `difficulty: research`, `variant: project`)
- **Stage**: `prepare` (author preparation only; no Lean files written, no proofs or tactic blocks, no compiler experiments, no canonical mutations)
- **Worker configuration**: `antigravity` / Gemini 4 Neon (Medium) / `default` (`role: worker_hard`, `pool index: 1 of 2`)
- **Orca provenance**:
  - Worker Task: `task_bfc435de019e`, Dispatch: `ctx_a761265e06d1`
  - Source lead Task: `task_fe941e125b86`, Dispatch: `ctx_58bf1285d338`, Run: `run_cef001381d97`
- **Repository state**:
  - Brief base HEAD: `18487cd3a92e4e7521d0b62fd89d0d4c93f86bf2`
  - Current checkout HEAD: `b8b227e31bb290c0e86a58f7c8157ea243b000ff`
  - Campaign Lake project: `formalization_Yangyang`
  - Lean toolchain (`formalization_Yangyang/lean-toolchain`): `leanprover/lean4:v4.37.0-rc2`
  - Pinned dependencies (`formalization_Yangyang/lake-manifest.json`):
    - `GrassmannianEquidistribution`: path `../formalization`
    - `TauCeti`: rev `c7c4564a2d2b8569c6b0b754ab2de02515355909`
    - `mathlib`: rev `a7bad5ae42e320dcf36ebf887120108d5239c727`

### Input File SHA-256 Hashes

| File | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-S6-Hopf.md` | `8b8ea229d9e925a463d2cc7f08f343ec72226fdddf570a69f57ce670e8ca0b15` |
| `blueprint/nodes/GE-D1-area.md` | `33238d2c4b68aa3f3314b05a30749c02e8d1734fc9eb018314b9f00fa821bd5b` |
| `blueprint/nodes/GE-D1-region.md` | `2f12858e40cf3b5e0f6cc2330ea0be575cd93c70e9ed700b8322b9163f3b5178` |
| `blueprint/nodes/GE-D2-cover.md` | `49956d428b13d9cef92021d1e0b7f8f107fac318811b46cd55dd0c3413fa6b34` |
| `blueprint/nodes/GE-S2-liouville.md` | `51196bf30fc6d89d8a64122ed4ac72d2e2d1ed50b964154d8da1bcf15bb2fc40` |
| `blueprint/nodes/GE-S2-segment.md` | `69f68227a63d2cc00aa173bbe49210e4c869afff71a2da3c3c7691eef7f31d3f` |
| `blueprint/nodes/GE-S6-empty.md` | `c9c0939b2e8ebd9c365a5357556c4b485dff752d289657cd958e3b495c04c06f` |
| `blueprint/nodes/GE-S6-GB.md` | `b677f33d2f4e97017178ce4837e27dbc149bee5d9b213b3bfdc15dcc8c1022e8` |
| `blueprint/nodes/GE-S6-flat.md` | `5ebb64989551b57625c258b2f55c902b4a2bd17044c22bbe245203058cc0b843` |
| `paper/sections/06-conclusion.tex` | `97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75` |
| `audit/CLOSING_LEMMA.md` | `22987bfe93dd212328b52fa019f3668b70ae9af97af9f407e1b706564add4734` |

---

## 1. Source Audit and Mathematical Scope

- **Primary source locations**:
  - `overleaf/sections/01-introduction.tex:113-120` (`thm:individual`)
  - `paper/sections/06-conclusion.tex:3-7` (invokes Hopf's theorem `\cite[p.~47]{Hopf}` for nonpositive total Gaussian curvature and flatness at equality, noting the nonorientable case follows on the orientation cover)
  - `audit/CLOSING_LEMMA.md:234-238` (independent proof replacing the citation to Hopf p. 47: integrates the nonnegative normal index `I(b, b) ≥ 0` on `b(t) = ρ(t/T) f(φ_t z)` against Liouville probability `m_g`, divides by `T ∫ ρ^2` and lets `T → ∞` to obtain `∫ ((Xf)^2 - K f^2) dm_g ≥ 0`; takes `f = 1` for the sign, and `f = 1 + s K` for both signs of `s` at equality to get `∫ K^2 dm_g = 0`, hence `K ≡ 0` by full support)
- **Sole consumer**: `GE-S6-empty` (`GrassmannianYangyang.emptyInteriorOfNonnegativeEuler`, `status: statement-frozen`, fingerprint `n1:00000000cbb814b0`, `Frozen/Paper/EmptyInteriorOfNonnegativeEuler.lean:17-24`), which combines `GE-S6-Hopf`, `GE-S6-GB`, and `GE-S6-flat`.
- **Surface curvature convention**: Matches `NormalIndex.lean:24` and `GE-S6-GB`: Gaussian curvature is `K_g(x) = g.scalarCurvature x / 2` (from `TauCeti`'s `Bundle.ContMDiffRiemannianMetric.scalarCurvature`), and total Gaussian curvature is `∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)`.

---

## 2. Exact Frozen and Pinned Lean APIs

### 2.1 Campaign Frozen Interfaces (`formalization_Yangyang/GrassmannianYangyang/Frozen/`)

| Node | Status in working tree | Declaration & Module | Exact Role in `GE-S6-Hopf` |
| --- | --- | --- | --- |
| `GE-D1-metric` | `accepted` (`n1:000000001000e036:00000000174edb8f`) | `GrassmannianYangyang.SmoothMetric` (`Frozen.Geometry.SmoothMetric`) | Ambient smooth Riemannian metric `g : SmoothMetric B M` |
| `GE-D1-area` | `accepted` (`n1:000000007acc4aa7:000000006a21289c`) | `GrassmannianYangyang.area` (`Frozen.Geometry.Area`) | Unnormalized Riemannian area `area g : FiniteMeasure M` in the statement |
| `GE-D1-region` | `accepted` (`n1:0000000046e56692:000000008132fef0`) | `GrassmannianYangyang.NoConjugatePoints` (`Frozen.Geometry.NoConjugatePoints`) | Hypothesis `NoConjugatePoints g : Prop` (unfolds to `∀ z : UnitSphere g, ¬ HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))`) |
| `GE-D1-liouville` | `accepted` (`n1:0000000013f36306:0000000002d0df2a`) | `GrassmannianYangyang.liouville` (`Frozen.Geometry.Liouville`) | Liouville probability `liouville g : ProbabilityMeasure (UnitSphere g)` used as the integrating measure |
| `GE-D1-admissible` | `accepted` (`n1:00000000e7affd7a:0000000073c0c23f`) | `GrassmannianYangyang.admissible` (`Frozen.Geometry.Admissible`) | Target set of `GE-S2-liouville`; provides `flowInvariant` (`(liouville g).map (geodesicFlow g t) = liouville g`) and `areaProjection` (`(liouville g).map (baseProjection g) = areaProbability g`) |
| `GE-D2-index` | `statement-frozen` (`n1:0000000042ea1da4:000000004f1d4f49`) | `GrassmannianYangyang.normalIndex` (`Frozen.Paper.NormalIndex:20-24`) | `normalIndex g z b = ∫ t : ℝ, (deriv b t) ^ 2 - g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * b t ^ 2` |
| `GE-S2-segment` | `statement-frozen` (`n1:000000006b48771d`) | `GrassmannianYangyang.conjugateDirection_iff_negativeIndex` (`Frozen.Paper.ConjugateDirectionIffNegativeIndex:16-23`) | Converts `NoConjugatePoints g` into `∀ z b, ContDiff ℝ ∞ b → HasCompactSupport b → 0 ≤ normalIndex g z b` (conditional on `GE-X-morseIndex`) |
| `GE-S2-liouville` | **`statement-specified`** (candidate file exists, not yet frozen) | `GrassmannianYangyang.liouvilleMemAdmissible` (`Frozen.Paper.LiouvilleAdmissible:20-28`) | Supplies `liouville g ∈ admissible g` on any closed connected surface without orientability (conditional on `GE-X-liouville`) |
| `GE-D2-cover` | **`statement-specified`** (candidate file exists, not yet frozen) | `GrassmannianYangyang.orientationCover` (`Frozen.Paper.OrientationCover:24-42`) | Currently listed in `GE-S6-Hopf`'s `statement_inputs` — **not directly needed** by the statement or the audit proof route (see Section 3) |

### 2.2 Pinned `TauCeti` and `GrassmannianEquidistribution` APIs

1. **Scalar / Gaussian curvature (`TauCeti` rev `c7c4564a...`)**:
   - `Bundle.ContMDiffRiemannianMetric.scalarCurvature` (`TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Scalar/Basic.lean:253`)
   - `Bundle.ContMDiffRiemannianMetric.contMDiff_scalarCurvature : ContMDiff I 𝓘(ℝ) ∞ g.scalarCurvature` (`Scalar/Basic.lean:310`)
   - `Bundle.ContMDiffRiemannianMetric.continuous_scalarCurvature : Continuous g.scalarCurvature` (`Scalar/Basic.lean:315`)
2. **Geodesic flow smoothness and velocity (`GrassmannianEquidistribution` + `TauCeti`)**:
   - `GrassmannianEquidistribution.UnitTangent.sprayFlow` & `smooth_sprayFlow : ContMDiff (𝓘(ℝ).prod I.tangent) I.tangent ∞ (fun p ↦ sprayFlow I M p.1 p.2)` (`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:44-50`)
   - `GrassmannianEquidistribution.UnitTangent.flow_val` & `velocity_lift` (`UnitTangent.lean:78-85`)
   - `TauCeti.Manifold.curveVelocity_maximalGeodesic_zero` (`TauCeti/Geometry/Manifold/Riemannian/Geodesic/Trajectory.lean:189`)
   - `GrassmannianEquidistribution.SmoothMetric.sphere_compact` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:92`)
3. **Area, Liouville, and full support (`GrassmannianEquidistribution`)**:
   - `GrassmannianEquidistribution.SmoothMetric.area_open_pos` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:73`)
   - `GrassmannianEquidistribution.SmoothMetric.area_ne_zero` (`Borel.lean:80`)
   - `GrassmannianEquidistribution.SmoothMetric.integral_areaProbability : ∫ x, F x ∂(g.areaProbability : Measure M) = ⨍ x, F x ∂(g.area : Measure M)` (`Borel.lean:88`)
   - `GrassmannianEquidistribution.SmoothMetric.areaProbability_open_pos : Measure.IsOpenPosMeasure (g.areaProbability : Measure M)` (`Borel.lean:92`)
   - `GrassmannianEquidistribution.SmoothMetric.liouville_base : g.liouville.map g.base = g.areaProbability` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:47`)
   - `GrassmannianEquidistribution.SmoothMetric.liouville_open_pos : Measure.IsOpenPosMeasure (g.liouville : Measure g.Sphere)` (`Liouville.lean:63`)
   - `GrassmannianEquidistribution.IsAdmissible` (`formalization/GrassmannianEquidistribution/Paper/Admissible.lean:24-32`)
4. **Mathlib (`a7bad5ae...`)**:
   - `ContDiffBump (0 : ℝ)` (e.g., `⟨1, 2, zero_lt_one, one_lt_two⟩`) for a nonzero `C^∞` compactly supported cutoff `ρ : ℝ → ℝ`
   - `MeasureTheory.integral_integral_swap` (Fubini on `ℝ × UnitSphere g`)
   - `intervalIntegral.integral_deriv_eq_sub` (for `∫ u : ℝ, deriv ρ u * ρ u = 0`)
   - `MeasureTheory.integral_eq_zero_iff_of_nonneg` and `MeasureTheory.Measure.eq_of_ae_eq` (as used in `formalization/GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/DensityRatio.lean:61-66`)
   - `ContMDiff.contMDiff_tangentMap` (continuity of `z ↦ mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f z.val.proj z.val.snd` on `UnitSphere g`)

---

## 3. Role of the Orientation Cover (`GE-D2-cover`)

- **Statement level**: `GE-D2-cover` (`orientationCover`) does **not** appear in the statement of `GE-S6-Hopf`. All objects in the statement (`SmoothMetric B M`, `NoConjugatePoints g`, `area g`, `g.scalarCurvature x / 2`) are defined intrinsically without an orientation hypothesis.
- **Proof level (audit route)**: The audit route (`GE-S2-segment` + `GE-S2-liouville`) does **not** directly use `GE-D2-cover`. Both proof inputs are already orientation-free:
  - `GE-S2-segment` (`conjugateDirection_iff_negativeIndex`) holds for any closed connected surface `M` without orientability.
  - `GE-S2-liouville` (`liouvilleMemAdmissible`) holds for any closed connected surface `M` without orientability; it **encapsulates** the orientation-cover argument internally (via `GE-L2.2` and `GE-X-liouville`, matching `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean:37-45`).
- **Why `GE-D2-cover` is currently listed**: `paper/sections/06-conclusion.tex:7` cites Hopf's classical theorem and remarks that the nonorientable case follows on the orientation cover; the blueprint node inherited `GE-D2-cover` as a `statement_input`.
- **Actionable implication for the freeze gate**: `GE-D2-cover` is currently the **only** unfrozen `statement_input` blocking `GE-S6-Hopf` from reaching `statement-frozen`. The lead/coordinator has two clean options:
  1. Wait for `measures` to freeze `GE-D2-cover` (its candidate `Frozen/Paper/OrientationCover.lean` is already drafted), keeping the existing DAG edge; or
  2. Drop `GE-D2-cover` from `GE-S6-Hopf`'s `statement_inputs` (since neither the statement nor the audit proof route uses it directly; `GE-D2-cover` remains a transitive dependency through `GE-S2-liouville → GE-L2.2 → GE-D2-cover`).

---

## 4. Proposed Statement and Consumer Contract

Proposed frozen declaration for `GE-S6-Hopf` (matching the exact typeclass context of consumer `GE-S6-empty` in `Frozen/Paper/EmptyInteriorOfNonnegativeEuler.lean:17-24` and curvature convention of `Frozen/Paper/NormalIndex.lean:24` and `GE-S6-GB`):

- **Proposed module**: `GrassmannianYangyang.Frozen.Paper.Hopf` (or `GrassmannianYangyang.Frozen.Paper.HopfCurvature`)
- **Proposed declaration**: `GrassmannianYangyang.hopfCurvature` (name subject to lead/review choice)
- **Exact signature**:
  ```lean
  theorem hopfCurvature
      {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
      [FiniteDimensional ℝ B] [Fact (Module.finrank ℝ B = 2)]
      {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
      [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
      [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
      (g : SmoothMetric B M) (h : NoConjugatePoints g) :
      (∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M) ≤ 0) ∧
      ((∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M) = 0) →
        ∀ x : M, g.scalarCurvature x / 2 = 0)
  ```
- **Consumer fit (`GE-S6-empty`)**:
  - `[ConnectedSpace M]` supplies `[Nonempty M]` automatically, matching `EmptyInteriorOfNonnegativeEuler.lean` with no extra hypotheses.
  - Combined with `GE-S6-GB` (`∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M) = 2 * Real.pi * surfaceEuler B M`), `0 < surfaceEuler B M` immediately contradicts the first conjunct, and `surfaceEuler B M = 0` triggers the second conjunct to yield `∀ x : M, g.scalarCurvature x / 2 = 0` (flatness) for `GE-S6-flat`.
  - Conditional dependency label: conditional on `GE-X-liouville` (via `GE-S2-liouville`) and `GE-X-morseIndex` (via `GE-S2-segment`).

---

## 5. Proof Route (Order of Steps and Expected Obstacles)

No Lean proof or tactic blocks; route only.

1. **Nonnegative normal index from `NoConjugatePoints g`**:
   - From `h : NoConjugatePoints g` and `conjugateDirection_iff_negativeIndex g z`, deduce `∀ (z : UnitSphere g) (b : ℝ → ℝ), ContDiff ℝ ∞ b → HasCompactSupport b → 0 ≤ normalIndex g z b`.
2. **Smoothness and geodesic-flow derivative for base functions `f : M → ℝ`**:
   - For any `f : M → ℝ` with `ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f` (specifically `f = 1` and `f(x) = 1 + s * (g.scalarCurvature x / 2)`):
     - Define the flow derivative `Xf (z : UnitSphere g) : ℝ := deriv (fun t : ℝ ↦ f (baseProjection g (geodesicFlow g t z))) 0`.
     - Using `UnitTangent.smooth_sprayFlow`, `UnitTangent.flow_val`, and smooth bundle projection, establish `ContDiff ℝ ∞ (fun t ↦ f (baseProjection g (geodesicFlow g t z)))` for each `z`.
     - Using `Flow.map_add`, identify `deriv (fun t ↦ f (baseProjection g (geodesicFlow g t z))) t = Xf (geodesicFlow g t z)`.
     - Using `UnitTangent.velocity_lift`, `curveVelocity_maximalGeodesic_zero`, and `ContMDiff.contMDiff_tangentMap`, identify `Xf z = (tangentMap 𝓘(ℝ, B) 𝓘(ℝ) f z.val).snd` and deduce `Continuous Xf` on the compact space `UnitSphere g`.
3. **Integrated quadratic inequality `0 ≤ ∫ z, (Xf z)^2 - K(base z) * (f (base z))^2 ∂(liouville g)`**:
   - Fix a nonzero cutoff `ρ : ContDiffBump (0 : ℝ)` (e.g. `rIn = 1`, `rOut = 2`), so `ContDiff ℝ ∞ ρ`, `HasCompactSupport ρ`, `0 < ∫ u : ℝ, (ρ u)^2`, and `∫ u : ℝ, deriv ρ u * ρ u = 0` (via `intervalIntegral.integral_deriv_eq_sub` on `u ↦ (ρ u)^2 / 2` over an interval containing `tsupport ρ`).
   - For each `T > 0` and `z : UnitSphere g`, apply Step 1 to `b_{T,z}(t) := ρ (t / T) * f (baseProjection g (geodesicFlow g t z))`, which is `ContDiff ℝ ∞` and has compact support inside `tsupport (fun t ↦ ρ (t / T))`.
   - Integrate `0 ≤ normalIndex g z b_{T,z}` over `z : UnitSphere g` with respect to `(liouville g : Measure (UnitSphere g))`.
   - Swap integrals via `MeasureTheory.integral_integral_swap` (joint integrability holds because the integrand is continuous on `ℝ × UnitSphere g` and supported in a compact product `K_T × univ`).
   - Expand `(deriv b_{T,z} t)^2` into three terms (`(1/T^2)(ρ')^2 f^2`, `(2/T) ρ' ρ f (Xf)`, `ρ^2 (Xf)^2`).
   - Apply flow invariance `(liouville g).map (geodesicFlow g t) = liouville g` (from `liouvilleMemAdmissible g`) to make each `z`-integral independent of `t`.
   - Rescale `u = t / T` in the `t`-integrals: the cross term vanishes by `∫ u, deriv ρ u * ρ u = 0`, yielding for every `T > 0`:
     `0 ≤ T⁻¹ * (∫ u, (deriv ρ u)^2) * (∫ z, (f (base z))^2 ∂m_g) + T * (∫ u, (ρ u)^2) * (∫ z, (Xf z)^2 - K (base z) * (f (base z))^2 ∂m_g)`.
   - Divide by `T * (∫ u, (ρ u)^2) > 0` and let `T → ∞` to obtain `0 ≤ ∫ z, (Xf z)^2 - K (base z) * (f (base z))^2 ∂(liouville g : Measure (UnitSphere g))`.
4. **Curvature sign (`f = 1`)**:
   - Specialize Step 3 to `f ≡ 1` (so `Xf ≡ 0`): `∫ z, K (base z) ∂(liouville g) ≤ 0`.
   - Push forward along `baseProjection g` using `liouville_base` (or `areaProjection` from `liouvilleMemAdmissible g`) and `integral_areaProbability` (`Borel.lean:88`) with `g.area_ne_zero` to conclude `∫ x : M, K x ∂(area g : Measure M) ≤ 0`.
5. **Equality case (`f(x) = 1 + s * K(x)`)**:
   - Assume `∫ x : M, K x ∂(area g : Measure M) = 0`, hence `∫ z, K (base z) ∂(liouville g) = 0`.
   - For every `s : ℝ`, apply Step 3 to `f_s(x) := 1 + s * K x` (smooth by `g.contMDiff_scalarCurvature.div_const 2`), noting `X(f_s) = s • XK`.
   - Expanding gives `∀ s : ℝ, 0 ≤ -2 * s * B + s ^ 2 * A` with `B := ∫ z, (K (base z))^2 ∂(liouville g)` and `A := ∫ z, (XK z)^2 - (K (base z))^3 ∂(liouville g)`.
   - Algebraically (testing `s` of both signs, or `s = B / (|A| + 1)`), this forces `B = 0`, i.e., `∫ x : M, (K x)^2 ∂(areaProbability g : Measure M) = 0`.
   - Since `x ↦ (K x)^2` is continuous and nonnegative and `areaProbability g` has full support (`g.areaProbability_open_pos`), `integral_eq_zero_iff_of_nonneg` and `Measure.eq_of_ae_eq` yield `∀ x : M, K x = 0`.

### Expected Technical Obstacles

- **Smoothness/continuity of `Xf` on `UnitSphere g`**: Connecting `UnitTangent.flow` (restricted `sprayFlow`) with `tangentMap` of a base function `f : M → ℝ` requires carefully matching `RiemannianBundle` instances (`letI : RiemannianBundle ... := ⟨g.toRiemannianMetric⟩`) across `SmoothMetric`, `UnitTangent`, and `TauCeti`.
- **Product-measure integrability for Fubini**: `MeasureTheory.integral_integral_swap` requires `Integrable` on `volume.prod (liouville g : Measure (UnitSphere g))`; ensuring `SigmaFinite` / `IsFiniteMeasure` instances on `UnitSphere g` (via `open scoped GrassmannianEquidistribution.SmoothMetric` for `sphereMeasurable` / `sphereBorel` / `sphere_compact`) is routine but instance-sensitive.
- **No missing mathematical upstream interfaces**: All needed `TauCeti`, `GrassmannianEquidistribution`, and `Mathlib` primitives exist at the pinned revisions.

---

## 6. Missing / Unfrozen Upstream Interfaces and Exact Remaining Blockers

1. **Statement-freeze blocker**:
   - `GE-D2-cover` is `statement-specified` (not yet `statement-frozen`) while listed in `GE-S6-Hopf`'s `statement_inputs`. Either freeze `GE-D2-cover` in `measures` first, or remove `GE-D2-cover` from `GE-S6-Hopf`'s `statement_inputs` (see Section 3).
   - Independent statement review is required before freezing `GE-S6-Hopf` (used by `GE-S6-empty` / source-facing).
2. **Expansion / proof-stage blockers**:
   - Independent expansion review is required before sketching/proof dispatch (`difficulty: research`, threshold `hard`).
   - `GE-S2-liouville` (`liouvilleMemAdmissible`) is still `statement-specified` (needs freeze and proof, conditional on `GE-X-liouville`).
   - `GE-S2-segment` (`conjugateDirection_iff_negativeIndex`) is `statement-frozen` (needs proof, conditional on `GE-X-morseIndex`).
   - `GE-X-liouville` is still `statement-specified` (needs freeze as an external stub).
3. **Next obligation**: Await the lead's decision on `GE-D2-cover` in `GE-S6-Hopf`'s `statement_inputs`, followed by the `GE-S6-Hopf` statement freeze, independent statement review, and expansion review gates.
