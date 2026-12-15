---
id: GE-X-liouville
kind: theorem
status: audited
source: "PSU §3.6 pp. 85–87 before Lemma 3.6.4 · paper/sections/02-preliminaries.tex:11-13 · paper/sections/02-preliminaries.tex:113-115"
package: literature
statement_inputs: [GE-D1-flow, GE-D1-angle, GE-D1-area]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.externalLiouville
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalLiouville
lean_fingerprint: n1:0000000087dae9ec
provider_target: GrassmannianYangyang.Provider.externalLiouville
provider_module: GrassmannianYangyang.Provider.Paper.ExternalLiouville
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-liouville: PSU §3.6 pp. 85–87 before Lemma 3.6.4

## Statement

[Paternain–Salo–Uhlmann, 2022 author edition, §3.6, pp. 85–87 before Lemma 3.6.4](https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf#page=102)

> “Liouville’s theorem in classical mechanics asserts that the geodesic flow preserves $d\Sigma_{2n-1}$.”

Project specialization. On every closed oriented Riemannian surface the unnormalized measure dA_g dθ is invariant under every time map of the unit geodesic flow.

## Conventions

**Normalization.** Use the oriented closed case and real continuous tests. Integrate with Riemannian area and fibre arclength. Dividing by the total mass 2π times area gives the probability used later.

Checked PDF SHA-256 `58a266e9668ef2268ff14044c30f1975a029a76c8ca3e7479ef59ebebffd80e6`.

Project substitute. The manuscript uses this standard fact without citing PSU. The author PDF supplies the independent reference.

The quotation uses the cited edition with mathematical typography normalized. The specialization in the registered predicate is the external obligation.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-angle](GE-D1-angle.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Fix a closed connected smooth Riemannian surface `(M, g)` modelled on a two-dimensional real inner product space `B` (the orientation hypothesis in `GrassmannianEquidistribution.External.Liouville` is not needed and is discharged unused). Let `IB = 𝓘(ℝ, B)`, let `L(v) = ½ ‖v‖_g²` be the kinetic mechanical Lagrangian on `TM = TangentBundle IB M`, and let `ω_L = cartanTwoForm L` be its Cartan two-form. By TauCeti's symplectic mechanics library, `ω_L` is symplectic, the Hamiltonian vector field of `lagrangianEnergy L` for `ω_L` is `geodesicSpray IB M`, and its complete global flow `UnitTangent.sprayFlow IB M t` preserves the symplectic Liouville measure `μ_L = ω_L.liouvilleMeasure 2` on `TM`. Pushing `μ_L` forward along the Legendre diffeomorphism `FL : TM ≃ T*M` to the canonical symplectic Liouville measure on `T*M`, applying TauCeti's Darboux-chart volume theorem on each preferred cotangent chart, and changing variables linearly in each fibre shows that `μ_L` disintegrates into `dA_g(x)` on `M` and Lebesgue measure on `ℂ ≃ₗᵢ[ℝ] T_x M`. Finally, splitting `F : C(g.Sphere, ℝ)` into its continuous nonnegative parts `Fpos = max F 0` and `Fneg = max (-F) 0`, integrating the radial-invariant lift of each part on the open annulus `{1 < ‖v‖_g < b}` against `μ_L`, applying polar coordinates in `ℂ` together with geodesic speed rescaling `maximalGeodesic_smul`, and differentiating at `b = 1` via the fundamental theorem of calculus yields `External.liouvilleIntegral g (F ∘ g.flow t) = External.liouvilleIntegral g F`.

### Step 1: Symplectic Liouville invariance of the geodesic spray flow on `TM`

Equip `TM = TangentBundle IB M` with its Borel `σ`-algebra. Let `g_nd := ContMDiffNondegenerateMetric.ofRiemannianBundle IB M`, `L := mechanicalLagrangian g_nd 0`, `ω_L := cartanTwoForm L`, and `μ_L := ω_L.liouvilleMeasure 2`. Then for every `t : ℝ`, the time-`t` geodesic spray flow `UnitTangent.sprayFlow IB M t` is measure-preserving for `μ_L`:
`MeasurePreserving (UnitTangent.sprayFlow IB M t) μ_L μ_L`.

Justification: Since `M` is compact, Hausdorff, second-countable, and modelled on `B` with `finrank ℝ B = 2`, `TM` is a smooth boundaryless Hausdorff Lindelöf manifold modelled on `B × B` with `finrank ℝ (B × B) = 4 = 2 * 2`. By `ContMDiffNondegenerateMetric.isHyperregularLagrangian_mechanicalLagrangian` and `IsRegularLagrangian.isSymplectic_cartanTwoForm`, `ω_L` is symplectic. By `hamiltonianVectorField_lagrangianEnergy_eq_geodesicSpray`, the Hamiltonian vector field of the smooth function `lagrangianEnergy L` for `ω_L` equals `geodesicSpray IB M`, which is complete by `UnitTangent.complete_spray`. Applying `SmoothTwoForm.IsSymplectic.measurePreserving_globalFlowDiffeomorph_liouvilleMeasure` and identifying `globalFlowDiffeomorph` with `UnitTangent.sprayFlow IB M t` (via `globalFlowDiffeomorph_apply` and `flowOf_eq_globalFlow`) gives the claim.

### Step 2: Darboux-chart formula for the canonical Liouville measure on `T*M`

Fix a basis `b : Basis (Fin 2) ℝ B` obtained by reindexing `Module.finBasis ℝ B` via `finrank ℝ B = 2`, and let `ψ_B : B ≃L[ℝ] EuclideanSpace ℝ (Fin 2)` and `ψ_dual : (B →L[ℝ] ℝ) ≃L[ℝ] EuclideanSpace ℝ (Fin 2)` be the coordinate equivalences sending `b` and its dual basis to `EuclideanSpace.basisFun (Fin 2) ℝ`. For every `α : M`, let `e_α` be the cotangent chart `chartAt _ ⟨α, 0⟩` post-composed with `ψ_B.prodCongr ψ_dual`. Then
`((CotangentBundle.symplecticForm IB M).liouvilleMeasure 2).restrict e_α.source = (volume.restrict e_α.target).map e_α.symm`.

Justification: By `CotangentBundle.inChartAt_symplecticForm_apply`, in `chartAt _ ⟨α, 0⟩` the canonical symplectic form `CotangentBundle.symplecticForm IB M` reads as `strongDualCotangentSymplecticForm`, which `ψ_B.prodCongr ψ_dual` pulls back from `stdSymplecticForm` on `EuclideanSpace ℝ (Fin 2) × EuclideanSpace ℝ (Fin 2)`. Since `e_α.symm` is smooth on `e_α.target`, `OpenPartialHomeomorph.map_symm_volume_restrict_target` directly identifies the restricted canonical Liouville measure with `(volume.restrict e_α.target).map e_α.symm`.

### Step 3: Fibrewise Lebesgue disintegration of `μ_L` over Riemannian area

For every measurable function `h : TangentBundle IB M → ℝ≥0∞`,
`∫⁻ z, h z ∂μ_L = ∫⁻ x, (∫⁻ w : ℂ, h ⟨x, UnitTangent.frameAtPoint x w⟩ ∂volume) ∂(g.area : Measure M)`.

Justification: Let `FL : TM ≃ₘ T*M` be the Legendre diffeomorphism `IsHyperregularLagrangian.legendreDiffeomorph` of `L`. By `mpullback_legendreMap_symplecticForm` and `MeasurableEmbedding.map_liouvilleMeasure`, `FL` pushes `μ_L` forward to `(CotangentBundle.symplecticForm IB M).liouvilleMeasure 2`. On any measurable subset `s ⊆ (chartAt B α).source`, Step 2 and Tonelli's theorem rewrite `∫⁻ z in proj ⁻¹' s, h z ∂μ_L` as an iterated integral over `q ∈ ψ_B '' (extChartAt IB α '' s)` and `p ∈ EuclideanSpace ℝ (Fin 2)`. For each fixed `x = (extChartAt IB α).symm (ψ_B.symm q)`, the fibre map `T_x : ℂ ≃L[ℝ] EuclideanSpace ℝ (Fin 2)` sending `w ↦ ψ_dual ((chartAt _ ⟨α, 0⟩ (FL ⟨x, frameAtPoint x w⟩)).2)` satisfies `(T_x w) i = ⟪w, (frameAtPoint x).symm (chartLocalFrame α i x)⟫_ℝ`. Hence its Gram determinant equals `(chartGramMatrix α x).det`, so `|det T_x| = chartVolumeDensity α x`. Changing variables by `p = T_x w` introduces the factor `ENNReal.ofReal (chartVolumeDensity α x)`, and since `ψ_B` maps `(Module.finBasis ℝ B).addHaar` to `volume`, `setLIntegral_riemannianVolume_of_subset` identifies the outer `q`-integral with `∫⁻ x in s, (∫⁻ w : ℂ, h ⟨x, frameAtPoint x w⟩ ∂volume) ∂(riemannianVolume IB M)`. Finally, compactness of `M` yields a finite cover by chart sources `(chartAt B α_i).source`; disjointifying it into finitely many measurable pieces `s_i` and summing gives the global identity.

### Step 4: Geodesic speed rescaling on `UnitTangent.sprayFlow`

For every `t : ℝ`, `r : ℝ`, and `u : UnitTangent IB M`,
`UnitTangent.sprayFlow IB M t ⟨u.val.proj, r • u.val.snd⟩ = ⟨(g.flow (r * t) u).val.proj, r • (g.flow (r * t) u).val.snd⟩`.
In particular, for `r > 0`, `‖(sprayFlow IB M t ⟨u.val.proj, r • u.val.snd⟩).snd‖ = r` and normalizing the velocity gives `g.flow (r * t) u`.

Justification: Compactness of `M` makes every `geodesicInterval` equal to `univ` (`isGeodesicallyCompleteAt_of_compactSpace`). Unfolding `UnitTangent.sprayFlow_eq` and `UnitTangent.flow_val`, the basepoint identity is `TauCeti.Manifold.maximalGeodesic_smul`, and the fibre velocity identity follows by differentiating `s ↦ maximalGeodesic IB M u.val.proj u.val.snd (r * s)` with `curveVelocity_comp` and `hasDerivAt_const_mul r`. For `r > 0`, taking norms uses `‖r • v‖ = |r| * ‖v‖ = r` and `‖(g.flow (r * t) u).val.snd‖ = 1`.

### Step 5: Annulus polar disintegration and FTC at `b = 1`

For every `t : ℝ` and `F : C(g.Sphere, ℝ)`,
`External.liouvilleIntegral g (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) = External.liouvilleIntegral g F`.

Justification: First split `F = Fpos - Fneg` into its continuous nonnegative parts `Fpos z := max (F z) 0` and `Fneg z := max (-F z) 0`, using linearity of `External.liouvilleIntegral` on compact `M` to reduce to `∀ z, 0 ≤ F z`. For nonnegative `F`, define `I(s) := External.liouvilleIntegral g (F.comp ⟨g.flow s, g.flow.continuous_toFun s⟩)`; by joint continuity of `g.flow`, compactness of `g.Sphere`, and finiteness of `g.area`, `I : ℝ → ℝ` is continuous. For each `b > 1`, let `A_b := {z : TangentBundle IB M | 1 < ‖z.snd‖ ∧ ‖z.snd‖ < b}` and `h_b(z) := A_b.indicator (fun z ↦ ENNReal.ofReal (F ⟨⟨z.proj, ‖z.snd‖⁻¹ • z.snd⟩, ...⟩)) z`. By Step 1 (`MeasurePreserving.lintegral_comp_emb`), `∫⁻ z, h_b (sprayFlow t z) ∂μ_L = ∫⁻ z, h_b z ∂μ_L`. Applying Step 3, rewriting the inner `ℂ`-integral by `Complex.lintegral_comp_polarCoord_symm`, using Step 4 (`r > 0`) and `2π`-periodicity of `angularVector` to shift `(-π, π)` to `(0, 2π)`, and swapping the `M` and `(1, b)` integrals by Tonelli's theorem (`lintegral_lintegral_swap`) yields
`∫⁻ r in Ioo (1 : ℝ) b, ENNReal.ofReal (r * I (r * t)) = ∫⁻ r in Ioo (1 : ℝ) b, ENNReal.ofReal (r * I 0)`.
Since both integrands are continuous and nonnegative on `[1, b]`, converting to Bochner interval integrals gives `∀ b ≥ 1, (∫ r in (1 : ℝ)..b, r * I (r * t)) = ∫ r in (1 : ℝ)..b, r * I 0`. Differentiating both sides at `b = 1` within `Ici 1` via `intervalIntegral.integral_hasDerivAt_right` and `uniqueDiffWithinAt_Ici 1` yields `1 * I (1 * t) = 1 * I 0`, hence `I t = I 0`.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its proof is linked to `GrassmannianYangyang.Provider.externalLiouville`.

Registered signature, with proof omitted.

```lean
open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] [Fact (finrank ℝ B = 2)]
variable (B M) in
theorem liouville : External.Liouville B M
```

Predicate body in its original local context.

```lean
def Liouville : Prop :=
  Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) →
    ∀ (g : SmoothMetric B M) (t : ℝ) (F : C(g.Sphere, ℝ)),
      liouvilleIntegral g (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) = liouvilleIntegral g F
```

- Adapt `ExternalInputs.liouville` from `formalization/ExternalInputs/Liouville.lean:29` at `836d63c`.
- Import `GrassmannianEquidistribution.External.Liouville` from `formalization/GrassmannianEquidistribution/Paper/External/Liouville.lean:41` at `836d63c`.
- Library symplectic disintegration: `GrassmannianYangyang.Library.Dynamics.cartanLiouvilleMeasure`, `GrassmannianYangyang.Library.Dynamics.sprayFlow_measurePreserving_cartanLiouville`, and `GrassmannianYangyang.Library.Dynamics.lintegral_cartanLiouville_eq_riemannianVolume` in `GrassmannianYangyang/Library/Dynamics/CartanLiouvilleMeasure.lean`.
- Library geodesic Liouville theorem: `GrassmannianYangyang.Library.Dynamics.liouvilleIntegral_comp_flow` in `GrassmannianYangyang/Library/Dynamics/GeodesicLiouville.lean`.
- Paper-layer provider: `GrassmannianYangyang.Provider.externalLiouville` in `GrassmannianYangyang/Provider/Paper/ExternalLiouville.lean`.

## Open issues

- [note] The formal proof follows the symplectic Cartan-form Liouville route on `TM` using TauCeti's `SmoothTwoForm.IsSymplectic.measurePreserving_globalFlowDiffeomorph_liouvilleMeasure`, `hamiltonianVectorField_lagrangianEnergy_eq_geodesicSpray`, and `OpenPartialHomeomorph.map_symm_volume_restrict_target`, then passes to `SM` by polar disintegration on an annulus and FTC at `b = 1`. The orientation hypothesis in `External.Liouville` is unused (the theorem holds for all closed connected smooth Riemannian surfaces).

## Review log
- 2026-12-13 | reviewer: ctx_9fbe9b5a20d1 | scope: statement | verdict: pass | campaign/reviews/GE-X-liouville-statement.md
- 2026-12-14 | reviewer: ctx_b57895ad923a | scope: acceptance | verdict: pass | campaign/reviews/GE-X-liouville-acceptance.md
