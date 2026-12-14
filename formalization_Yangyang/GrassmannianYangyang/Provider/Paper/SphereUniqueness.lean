module

public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Frozen.Paper.LoweringInjective
import GrassmannianYangyang.Frozen.Paper.TransportModes
import GrassmannianYangyang.Frozen.Paper.LowModes
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianYangyang.Frozen.Paper.OrientationDoubleCover
import GrassmannianPorted.Geometry.Manifold.Riemannian.Surface.FlowEquation
import GrassmannianPorted.Paper.Definitions.Fourier.Bump
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Covering
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.OrientedSurface
import TauCeti.Geometry.Manifold.ModelTransport.Diffeomorph
import TauCeti.Geometry.Manifold.Orientation.Pullback

/-!
# Provider for `GE-S6-sphere`: Uniqueness on sphere and projective plane

Proves `GrassmannianYangyang.Provider.sphereUniqueness` natively from `GE-S6-inject`,
`GE-S2-Fourier`, `GE-S2-low`, `GE-S2-liouville`, and `GE-L2.2`:
- **Step 1**: Reduces positive Euler characteristic on a closed connected oriented surface to
  `surfaceEuler B M = 2` via `TauCeti.Manifold.Orientation.eulerChar_eq_two_sub_two_mul_genus`
  (transporting to `Type 0` via `Shrink` and `stdOrthonormalBasis`), and forms the difference
  distribution `u = pairing μ - pairing (liouville g)` with `u_0 = u_1 = 0`.
- **Step 2**: Proves `SmoothTest o` is preserved by `flowDerivative`, `verticalDerivative`, and
  `horizontalDerivative`, verifies `IsDistribution o u_k` and `HasMode o u_k k u_k`, and proves
  `u_k = 0` for all `k ≥ 0` by two-step induction combining `transportModes` (`GE-S2-Fourier`)
  with `loweringInjective` (`GE-S6-inject`).
- **Step 3**: Deduces vanishing of negative modes by reality/conjugation, recovers `u f = 0` on
  every `SmoothTest o f` via uniform Fejér kernel approximation on `AddCircle (2 * π)`, extends
  to `C(UnitSphere g, ℝ)` via a smooth partition of unity from `exists_direction_bump` to get
  `μ = liouville g`, and descends from the connected orientation cover via `orientationDoubleCover`
  (`GE-L2.2`) in the nonorientable case.
-/

@[expose] public noncomputable section

open Bundle Complex Filter Finset MeasureTheory Module Set TauCeti TauCeti.Manifold
open GrassmannianEquidistribution GrassmannianEquidistribution.Surface
  GrassmannianEquidistribution.Microlocal
open scoped ComplexConjugate ContDiff Manifold Real TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

/-! ### Section 1: Euler characteristic on oriented surfaces and orientation covers -/

section EulerHelpers

private lemma small_of_compact_manifold {B : Type*} [NormedAddCommGroup B]
    [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [CompactSpace M] :
    Small.{0} M := by
  let E := EuclideanSpace ℝ (Fin (finrank ℝ B))
  let eB : B ≃ₗᵢ[ℝ] E := (stdOrthonormalBasis ℝ B).repr
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover
    (fun x : M ↦ (chartAt B x).source) (fun x ↦ (chartAt B x).open_source)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_chart_source B x⟩)
  have hmem : ∀ x : M, ∃ i : F, x ∈ (chartAt B i.val).source := fun x ↦ by
    obtain ⟨i, hiF, hix⟩ := mem_iUnion₂.mp (hF (mem_univ x))
    exact ⟨⟨i, hiF⟩, hix⟩
  choose idx hidx using hmem
  let ι : M → Fin F.card × E := fun x ↦
    ((F.equivFin ⟨(idx x).val, (idx x).property⟩), eB (chartAt B (idx x).val x))
  refine small_of_injective (f := ι) fun x y hxy ↦ ?_
  have h1 : F.equivFin ⟨(idx x).val, (idx x).property⟩ =
      F.equivFin ⟨(idx y).val, (idx y).property⟩ := congrArg Prod.fst hxy
  have hidx_eq : idx x = idx y := Subtype.ext (congrArg Subtype.val (F.equivFin.injective h1))
  have h2 : eB (chartAt B (idx x).val x) = eB (chartAt B (idx y).val y) := congrArg Prod.snd hxy
  rw [← hidx_eq] at h2
  have hch : chartAt B (idx x).val x = chartAt B (idx x).val y := eB.injective h2
  have hy_src : y ∈ (chartAt B (idx x).val).source := hidx_eq ▸ hidx y
  calc x = (chartAt B (idx x).val).symm (chartAt B (idx x).val x) :=
        ((chartAt B (idx x).val).left_inv (hidx x)).symm
    _ = (chartAt B (idx x).val).symm (chartAt B (idx x).val y) := congrArg _ hch
    _ = y := (chartAt B (idx x).val).left_inv hy_src

private lemma euler_eq_two_of_oriented_pos
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
    (hpos : 0 < surfaceEuler B M) : surfaceEuler B M = 2 := by
  have _ : Small.{0} M := small_of_compact_manifold (B := B)
  let M₀ : Type := Shrink.{0} M
  let _ : TopologicalSpace M₀ := TopologicalSpace.induced (equivShrink M).symm ‹_›
  let φ : M₀ ≃ₜ M :=
    { toEquiv := (equivShrink M).symm
      continuous_toFun := continuous_induced_dom
      continuous_invFun := continuous_induced_rng.mpr (by
        change Continuous ((equivShrink M).symm ∘ equivShrink M)
        have h : (equivShrink M).symm ∘ equivShrink M = id :=
          funext (equivShrink M).symm_apply_apply
        rw [h]; exact continuous_id) }
  have _ : T2Space M₀ := T2Space.of_injective_continuous φ.injective φ.continuous
  have _ : CompactSpace M₀ := φ.symm.compactSpace
  have _ : ConnectedSpace M₀ := φ.symm.surjective.connectedSpace φ.symm.continuous
  let csB : ChartedSpace B M₀ :=
    { atlas := {φ.toOpenPartialHomeomorph.trans c | c ∈ atlas B M}
      chartAt := fun x ↦ φ.toOpenPartialHomeomorph.trans (chartAt B (φ x))
      mem_chart_source := fun x ↦ by simp [mem_chart_source]
      chart_mem_atlas := fun x ↦ ⟨chartAt B (φ x), chart_mem_atlas B (φ x), rfl⟩ }
  let _ : ChartedSpace B M₀ := csB
  have _ : HasGroupoid M₀ (contDiffGroupoid ∞ 𝓘(ℝ, B)) := ⟨fun {e₁ e₂} he₁ he₂ ↦ by
    rcases he₁ with ⟨c₁, hc₁, rfl⟩
    rcases he₂ with ⟨c₂, hc₂, rfl⟩
    have hmem := HasGroupoid.compatible (G := contDiffGroupoid ∞ 𝓘(ℝ, B)) hc₁ hc₂
    refine (contDiffGroupoid ∞ 𝓘(ℝ, B)).mem_of_eqOnSource hmem ⟨?_, ?_⟩
    · ext y
      simp [Homeomorph.toOpenPartialHomeomorph_source, Homeomorph.toOpenPartialHomeomorph_target,
        Homeomorph.toOpenPartialHomeomorph_apply, Homeomorph.toOpenPartialHomeomorph_symm_apply]
    · intro y _
      change c₂ (φ (φ.symm (c₁.symm y))) = c₂ (c₁.symm y)
      simp⟩
  have _ : IsManifold 𝓘(ℝ, B) ∞ M₀ := ⟨⟩
  let E : Type := EuclideanSpace ℝ (Fin (finrank ℝ B))
  let eB : B ≃L[ℝ] E := (stdOrthonormalBasis ℝ B).repr.toContinuousLinearEquiv
  let ΦE : B ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, E)⟯ E := eB.toDiffeomorph
  let _ : ChartedSpace E M₀ := ΦE.toHomeomorph.chartedSpaceComp M₀
  have _ : IsManifold 𝓘(ℝ, E) ∞ M₀ := ΦE.isManifold_chartedSpaceComp M₀
  let Ψ₁ := ΦE.chartedSpaceCompDiffeomorph M₀
  let Ψ₂ : M₀ ≃ₘ^∞⟮𝓘(ℝ, B), 𝓘(ℝ, B)⟯ M :=
    { toEquiv := φ.toEquiv
      contMDiff_toFun := fun x ↦ by
        rw [contMDiffAt_iff]; refine ⟨φ.continuous.continuousAt, ?_⟩
        simp only [extChartAt, modelWithCornersSelf_coe, Set.range_id,
          OpenPartialHomeomorph.extend_coe, OpenPartialHomeomorph.extend_coe_symm, Function.id_comp]
        refine (contDiffWithinAt_id (𝕜 := ℝ) (n := ∞)).congr_of_eventuallyEq ?_ (by
          change (chartAt B (φ x)) (φ (φ.symm ((chartAt B (φ x)).symm ((chartAt B (φ x)) (φ x)))))
            = (chartAt B (φ x)) (φ x); simp)
        filter_upwards [mem_nhdsWithin_of_mem_nhds
          ((chartAt B (φ x)).open_target.mem_nhds (mem_chart_target B (φ x)))] with y hy
        change (chartAt B (φ x)) (φ (φ.symm ((chartAt B (φ x)).symm y))) = y
        simp [(chartAt B (φ x)).right_inv hy]
      contMDiff_invFun := fun x ↦ by
        rw [contMDiffAt_iff]; refine ⟨φ.symm.continuous.continuousAt, ?_⟩
        simp only [extChartAt, modelWithCornersSelf_coe, Set.range_id,
          OpenPartialHomeomorph.extend_coe, OpenPartialHomeomorph.extend_coe_symm, Function.id_comp]
        have hch : (chartAt B (φ.symm x)) (φ.symm x) = (chartAt B x) x := by
          change (chartAt B (φ (φ.symm x))) (φ (φ.symm x)) = (chartAt B x) x; simp
        refine (contDiffWithinAt_id (𝕜 := ℝ) (n := ∞)).congr_of_eventuallyEq ?_ (by simp [hch])
        filter_upwards [mem_nhdsWithin_of_mem_nhds
          ((chartAt B x).open_target.mem_nhds (mem_chart_target B x))] with y hy
        change (chartAt B (φ (φ.symm x))) (φ (φ.symm ((chartAt B x).symm y))) = y
        simp [(chartAt B x).right_inv hy] }
  let Ψ := Ψ₁.trans Ψ₂
  have hdimE : finrank ℝ E = 2 := by
    rw [finrank_euclideanSpace_fin, Fact.out (p := finrank ℝ B = 2)]
  have h1le : (1 : WithTop ℕ∞) ≤ (∞ : WithTop ℕ∞) := WithTop.coe_le_coe.mpr le_top
  have hcardE : Fintype.card (Fin 2) = finrank ℝ E := by rw [Fintype.card_fin, hdimE]
  let o₀ : TauCeti.Manifold.Orientation 𝓘(ℝ, E) M₀ (Fin 2) :=
    o.pullback (Ψ.contMDiff.of_le h1le)
      (fun x ↦ (Ψ.isLocalDiffeomorph x).isInvertible_mfderiv (by simp)) hcardE
  have _ : FiniteCWType M₀ := FiniteCWType.of_isManifold (I := 𝓘(ℝ, E)) M₀
  have hχ₀ : eulerChar M₀ = 2 - 2 * RiemannSurface.genus M₀ :=
    TauCeti.Manifold.Orientation.eulerChar_eq_two_sub_two_mul_genus (M := M₀) (E := E) o₀ hdimE
  have hχ_eq : surfaceEuler B M = eulerChar M₀ := by
    have _ : FiniteCWType M := FiniteCWType.of_isManifold (I := 𝓘(ℝ, B)) M
    let eU : ULift M₀ ≃ₜ M := Homeomorph.ulift.trans φ
    change eulerChar M = eulerChar M₀
    rw [← eU.eulerChar_eq, eulerChar_ulift]
  rw [hχ_eq, hχ₀] at hpos ⊢; omega

private lemma euler_orientationCover_eq_two_mul
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] :
    surfaceEuler B (OrientationCover 𝓘(ℝ, B) M) = 2 * surfaceEuler B M := by
  let Mc := OrientationCover 𝓘(ℝ, B) M
  have _ : CompactSpace Mc := (OrientationCover.isProperMap_proj 𝓘(ℝ, B) M).compactSpace
  have _ : FiniteCWType M := FiniteCWType.of_isManifold (I := 𝓘(ℝ, B)) M
  have _ : FiniteCWType Mc := FiniteCWType.of_isManifold (I := 𝓘(ℝ, B)) Mc
  let p_lift : Mc → ULift M := fun x ↦
    ⟨GrassmannianEquidistribution.OrientationLift.projection B M x⟩
  have hq := GrassmannianEquidistribution.OrientationLift.quotient B M
  have hcov : IsCoveringMap p_lift :=
    Homeomorph.ulift.symm.isCoveringMap.comp hq.isCoveringMap fun y ↦
      (Set.finite_singleton y.down).subset fun x hx ↦ by
        simpa [Homeomorph.ulift] using congrArg ULift.down hx
  have hfin : ∀ y : ULift M, Finite (p_lift ⁻¹' {y}) := fun y ↦ by
    have heq : p_lift ⁻¹' {y} =
        GrassmannianEquidistribution.OrientationLift.projection B M ⁻¹' {y.down} := by
      ext x; simp [p_lift, ULift.ext_iff]
    rw [heq]; exact hq.finite_fiber y.down
  have hcard : ∀ y : ULift M, Nat.card (p_lift ⁻¹' {y}) = 2 := fun y ↦ by
    have heq : p_lift ⁻¹' {y} =
        GrassmannianEquidistribution.OrientationLift.projection B M ⁻¹' {y.down} := by
      ext x; simp [p_lift, ULift.ext_iff]
    rw [heq, hq.natCard_fiber y.down, Nat.card_eq_fintype_card]
    decide
  have hmul := eulerChar_eq_mul_of_isCoveringMap hcov hfin hcard
  rw [eulerChar_ulift] at hmul
  simpa [surfaceEuler] using hmul

end EulerHelpers

/-! ### Section 2: Smoothness of vertical, flow, and horizontal derivatives -/

section SmoothDerivatives

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

omit [CompactSpace M] [T2Space M] in
private lemma contDiffAt_chart_X {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {w : ℰ} (hw : w ∈ c.target ι) :
    ContDiffAt ℝ ∞ (c.X ι) w := by
  let f := (chartAt B c.center).symm
  have hs := c.smooth_frame_of_le le_rfl
  have hbase : ContDiffAt ℝ ∞ (baseCoord ι) w := (baseCoord ι).contDiff.contDiffAt
  have hang : ContDiffAt ℝ ∞ (angleCoord ι) w := (angleCoord ι).contDiff.contDiffAt
  have hfm : ContMDiffAt IB IB ∞ f (baseCoord ι w) := c.regular_base ι hw
  have hf_inv := c.invertible_base ι hw
  have hmp : ∀ i : Fin 2, ContDiffAt ℝ ∞ (VectorField.mpullback IB IB f (c.s i))
      (baseCoord ι w) := fun i ↦
    contMDiffAt_vectorSpace_iff_contDiffAt.mp
      ((hs.contMDiffAt c.isOpen hw.2.1 i).mpullback_vectorField_preimage hfm hf_inv le_rfl)
  have hsp : ∀ i : Fin 2, ContDiffAt ℝ ∞ (spin c.s i ∘ f) (baseCoord ι w) := fun i ↦
    (((contMDiffOn_spin hs c.isOpen i).contMDiffAt (c.isOpen.mem_nhds hw.2.1)).comp _ hfm)
      |>.contDiffAt
  have hlift : ∀ i : Fin 2,
      ContDiffAt ℝ ∞ (liftField ι (VectorField.mpullback IB IB f (c.s i)) (spin c.s i ∘ f)) w :=
    fun i ↦
      (ι).contDiff.contDiffAt.comp w (((hmp i).comp w hbase).prodMk ((hsp i).comp w hbase).neg)
  unfold AngularFrame.X geodesicField rotateFrame
  exact ((Real.contDiff_cos.contDiffAt.comp w hang).smul (hlift 0)).add
    ((Real.contDiff_sin.contDiffAt.comp w hang).smul (hlift 1))

omit [CompactSpace M] [T2Space M] in
private lemma smoothTest_verticalDerivative {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {f : SM → ℂ} (hf : SmoothTest o f) : SmoothTest o (verticalDerivative o f) := by
  intro z c hz
  let w := c.chart ι z
  have hw : w ∈ c.target ι := c.read_mem ι hz
  have hfc : ContDiffAt ℝ ∞ (f ∘ (c.chart ι).symm) w := hf z c hz
  have hev : verticalDerivative o f ∘ (c.chart ι).symm =ᶠ[𝓝 w]
      fun y ↦ fderiv ℝ (f ∘ (c.chart ι).symm) y (ι (0, 1)) := by
    filter_upwards [(c.open_target ι).eventually_mem hw] with y hy
    let u := (c.chart ι).symm y
    have hu : u ∈ c.source := (c.chart ι).map_target hy
    have huy : c.chart ι u = y := (c.chart ι).right_inv hy
    have hrot := c.hasDerivAt_rotate ι hu
    have hf_diff : DifferentiableAt ℝ (f ∘ (c.chart ι).symm) (c.chart ι u) :=
      (hf u c hu).differentiableAt (by simp)
    have hcomp : HasDerivAt (fun t ↦ (f ∘ (c.chart ι).symm) (c.chart ι (rotate o t u)))
        (fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι u) (ι (0, 1))) 0 := by
      have hf0 : HasFDerivAt (f ∘ (c.chart ι).symm)
          (fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι u)) (c.chart ι (rotate o 0 u)) := by
        simpa [rotate_zero] using hf_diff.hasFDerivAt
      exact hf0.comp_hasDerivAt (0 : ℝ) hrot
    have heq_t : (fun t ↦ f (rotate o t u)) =ᶠ[𝓝 0]
        fun t ↦ (f ∘ (c.chart ι).symm) (c.chart ι (rotate o t u)) :=
      (c.eventually_rotate ι hu).mono fun t ht ↦ by
        simp only [Function.comp_apply, (c.chart ι).left_inv ht.1]
    change deriv (fun t ↦ f (rotate o t u)) 0 = _
    rw [heq_t.deriv_eq, hcomp.deriv, huy]
  have hfd : ContDiffAt ℝ ∞ (fun y ↦ fderiv ℝ (f ∘ (c.chart ι).symm) y (ι (0, 1))) w :=
    (hfc.fderiv_right (by simp)).clm_apply contDiffAt_const
  exact hfd.congr_of_eventuallyEq hev

private lemma smoothTest_flowDerivative {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {f : SM → ℂ} (hf : SmoothTest o f) : SmoothTest o (flowDerivative f) := by
  intro z c hz
  let w := c.chart ι z
  have hw : w ∈ c.target ι := c.read_mem ι hz
  have hfc : ContDiffAt ℝ ∞ (f ∘ (c.chart ι).symm) w := hf z c hz
  have hev : flowDerivative f ∘ (c.chart ι).symm =ᶠ[𝓝 w]
      fun y ↦ fderiv ℝ (f ∘ (c.chart ι).symm) y (c.X ι y) := by
    filter_upwards [(c.open_target ι).eventually_mem hw] with y hy
    let u := (c.chart ι).symm y
    have hu : u ∈ c.source := (c.chart ι).map_target hy
    have huy : c.chart ι u = y := (c.chart ι).right_inv hy
    have h0 : UnitTangent.flow IB M 0 u = u := congrFun (Flow.map_zero (UnitTangent.flow IB M)) u
    have hu0 : UnitTangent.flow IB M 0 u ∈ c.source := h0.symm ▸ hu
    have horb := c.hasDerivAt_orbit_of_le ι le_rfl hu0
    have hf_diff : DifferentiableAt ℝ (f ∘ (c.chart ι).symm) (c.chart ι u) :=
      (hf u c hu).differentiableAt (by simp)
    have hcomp : HasDerivAt
        (fun t ↦ (f ∘ (c.chart ι).symm) (c.chart ι (UnitTangent.flow IB M t u)))
        (fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι u) (c.X ι (c.chart ι u))) 0 := by
      have hf0 : HasFDerivAt (f ∘ (c.chart ι).symm)
          (fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι u))
          (c.chart ι (UnitTangent.flow IB M 0 u)) := by
        simpa [h0] using hf_diff.hasFDerivAt
      have horb0 : HasDerivAt (fun r ↦ c.chart ι (UnitTangent.flow IB M r u))
          (c.X ι (c.chart ι u)) 0 := by simpa [h0] using horb
      exact hf0.comp_hasDerivAt (0 : ℝ) horb0
    have hev_src : ∀ᶠ t : ℝ in 𝓝 0, UnitTangent.flow IB M t u ∈ c.source :=
      ((UnitTangent.flow IB M).continuous continuous_id continuous_const).continuousAt.eventually
        (c.open_source.mem_nhds hu0)
    have heq_t : (fun t ↦ f (UnitTangent.flow IB M t u)) =ᶠ[𝓝 0]
        fun t ↦ (f ∘ (c.chart ι).symm) (c.chart ι (UnitTangent.flow IB M t u)) :=
      hev_src.mono fun t ht ↦ by simp only [Function.comp_apply, (c.chart ι).left_inv ht]
    change deriv (fun t ↦ f (UnitTangent.flow IB M t u)) 0 = _
    rw [heq_t.deriv_eq, hcomp.deriv, huy]
  have hfd : ContDiffAt ℝ ∞ (fun y ↦ fderiv ℝ (f ∘ (c.chart ι).symm) y (c.X ι y)) w :=
    (hfc.fderiv_right (by simp)).clm_apply (contDiffAt_chart_X c hw)
  exact hfd.congr_of_eventuallyEq hev

private lemma smoothTest_horizontalDerivative {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {f : SM → ℂ} (hf : SmoothTest o f) : SmoothTest o (horizontalDerivative o f) := by
  have h1 := smoothTest_verticalDerivative (smoothTest_flowDerivative hf)
  have h2 := smoothTest_flowDerivative (smoothTest_verticalDerivative hf)
  have hsum := h1.add ((smoothTest_const (-1)).mul h2)
  convert hsum using 1
  ext z; simp [horizontalDerivative, sub_eq_add_neg]

private lemma smoothTest_ladder {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    {f : SM → ℂ} (hf : SmoothTest o f) (s : ℤ) :
    SmoothTest o (fun z ↦ (flowDerivative f z - s * Complex.I * horizontalDerivative o f z) / 2) :=
  by
  have h1 := smoothTest_flowDerivative hf
  have h2 := (smoothTest_const (-(s * Complex.I))).mul (smoothTest_horizontalDerivative hf)
  have h3 := (h1.add h2).mul (smoothTest_const ((2 : ℂ)⁻¹))
  convert h3 using 1
  ext z; ring

end SmoothDerivatives

/-! ### Section 3: Fejér kernel and uniform approximation on `UnitSphere g` -/

section FejerKernel

local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) ⟨by positivity⟩

private def fejerKernel (N : ℕ) (θ : Θ) : ℂ :=
  ∑ k ∈ Icc (-(N : ℤ)) (N : ℤ),
    ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) * AddCircle.fourier k θ

private lemma card_sub_eq_natAbs (N : ℕ) {k : ℤ} (hk : k ∈ Finset.Icc (-(N : ℤ)) (N : ℤ)) :
    ({p ∈ range (N + 1) ×ˢ range (N + 1) | (p.1 : ℤ) - (p.2 : ℤ) = k}).card =
      N + 1 - k.natAbs := by
  simp only [Finset.mem_Icc] at hk
  by_cases hk0 : 0 ≤ k
  · have hbij : Finset.card {p ∈ range (N + 1) ×ˢ range (N + 1) | (p.1 : ℤ) - (p.2 : ℤ) = k} =
        (range (N + 1 - k.natAbs)).card := by
      refine Finset.card_bij (fun p _ ↦ p.2) ?_ ?_ ?_
      · intro p hp; simp only [mem_filter, mem_product, Finset.mem_range] at hp ⊢; omega
      · intro p₁ hp₁ p₂ hp₂ h2; simp only [mem_filter] at hp₁ hp₂
        exact Prod.ext (by omega) h2
      · intro b hb; simp only [Finset.mem_range] at hb
        refine ⟨(b + k.natAbs, b), ?_, rfl⟩
        simp only [mem_filter, mem_product, Finset.mem_range]; omega
    rw [hbij, card_range]
  · have hbij : Finset.card {p ∈ range (N + 1) ×ˢ range (N + 1) | (p.1 : ℤ) - (p.2 : ℤ) = k} =
        (range (N + 1 - k.natAbs)).card := by
      refine Finset.card_bij (fun p _ ↦ p.1) ?_ ?_ ?_
      · intro p hp; simp only [mem_filter, mem_product, Finset.mem_range] at hp ⊢; omega
      · intro p₁ hp₁ p₂ hp₂ h1; simp only [mem_filter] at hp₁ hp₂
        exact Prod.ext h1 (by omega)
      · intro a ha; simp only [Finset.mem_range] at ha
        refine ⟨(a, a + k.natAbs), ?_, rfl⟩
        simp only [mem_filter, mem_product, Finset.mem_range]; omega
    rw [hbij, card_range]

private lemma fejerKernel_eq_sq_norm (N : ℕ) (θ : Θ) :
    fejerKernel N θ =
      (((1 / ((N : ℝ) + 1)) * ‖∑ j ∈ range (N + 1), AddCircle.fourier (j : ℤ) θ‖ ^ 2 : ℝ) : ℂ) :=
  by
  have hnorm : (‖∑ j ∈ range (N + 1), AddCircle.fourier (j : ℤ) θ‖ ^ 2 : ℂ) =
      (∑ j ∈ range (N + 1), AddCircle.fourier (j : ℤ) θ) *
        (∑ l ∈ range (N + 1), AddCircle.fourier (-(l : ℤ)) θ) := by
    rw [← Complex.mul_conj', map_sum]
    congr 1; refine Finset.sum_congr rfl fun l _ ↦ by rw [AddCircle.fourier_neg]
  have hprod : (∑ j ∈ range (N + 1), AddCircle.fourier (j : ℤ) θ) *
        (∑ l ∈ range (N + 1), AddCircle.fourier (-(l : ℤ)) θ) =
      ∑ k ∈ Finset.Icc (-(N : ℤ)) (N : ℤ),
        (((N : ℝ) + 1 - (|k| : ℝ) : ℝ) : ℂ) * AddCircle.fourier k θ := by
    rw [Finset.sum_mul_sum, ← Finset.sum_product']
    have hmul : ∀ p ∈ range (N + 1) ×ˢ range (N + 1),
        AddCircle.fourier (p.1 : ℤ) θ * AddCircle.fourier (-(p.2 : ℤ)) θ =
          AddCircle.fourier ((p.1 : ℤ) - (p.2 : ℤ)) θ := fun p _ ↦ by
      rw [← AddCircle.fourier_add, sub_eq_add_neg]
    rw [Finset.sum_congr rfl hmul]
    rw [← Finset.sum_fiberwise_of_maps_to (t := Finset.Icc (-(N : ℤ)) (N : ℤ))
      (g := fun p : ℕ × ℕ ↦ (p.1 : ℤ) - (p.2 : ℤ)) fun p hp ↦ by
        simp only [mem_product, Finset.mem_range, Finset.mem_Icc] at hp ⊢; omega]
    refine Finset.sum_congr rfl fun k hk ↦ ?_
    rw [Finset.sum_congr rfl fun p hp ↦ by rw [(Finset.mem_filter.mp hp).2],
      Finset.sum_const, nsmul_eq_mul, card_sub_eq_natAbs N hk]
    congr 1
    simp only [Finset.mem_Icc] at hk
    have hle : k.natAbs ≤ N + 1 := by omega
    have hcast : ((N + 1 - k.natAbs : ℕ) : ℝ) = (N : ℝ) + 1 - (|k| : ℝ) := by
      rw [Nat.cast_sub hle, Nat.cast_add, Nat.cast_one]
      have hka : (k.natAbs : ℝ) = |(k : ℝ)| := by
        rw [← Int.cast_abs, ← Int.natCast_natAbs k]; simp
      rw [hka]
    exact_mod_cast hcast
  push_cast
  rw [hnorm, hprod, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ ↦ ?_
  have hpos : ((N : ℝ) + 1 : ℂ) ≠ 0 := by exact_mod_cast (by positivity : (N : ℝ) + 1 ≠ 0)
  rw [← mul_assoc]
  congr 1
  push_cast
  field_simp [hpos]

private lemma integrable_finset_sum_aux {ι α E : Type*} [MeasurableSpace α] {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (s : Finset ι) {f : ι → α → E} (hf : ∀ i ∈ s, Integrable (f i) μ) :
    Integrable (fun x ↦ ∑ i ∈ s, f i x) μ := by
  classical
  induction s using Finset.induction with
  | empty => simp
  | insert a s ha ih =>
    simp_rw [Finset.sum_insert ha]
    exact (hf a (by simp)).add (ih fun i hi ↦ hf i (by simp [hi]))

private lemma integral_finset_sum_aux {ι α E : Type*} [MeasurableSpace α] {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (s : Finset ι) {f : ι → α → E} (hf : ∀ i ∈ s, Integrable (f i) μ) :
    (∫ x, ∑ i ∈ s, f i x ∂μ) = ∑ i ∈ s, ∫ x, f i x ∂μ := by
  classical
  induction s using Finset.induction with
  | empty => simp
  | insert a s ha ih =>
    simp_rw [Finset.sum_insert ha]
    rw [integral_add (hf a (by simp))
      (integrable_finset_sum_aux s fun i hi ↦ hf i (by simp [hi])),
      ih fun i hi ↦ hf i (by simp [hi])]

private lemma fejerKernel_nonneg (N : ℕ) (θ : Θ) : 0 ≤ (fejerKernel N θ).re := by
  rw [fejerKernel_eq_sq_norm, Complex.ofReal_re]; positivity

private lemma fejerKernel_im (N : ℕ) (θ : Θ) : (fejerKernel N θ).im = 0 := by
  rw [fejerKernel_eq_sq_norm, Complex.ofReal_im]

private lemma continuous_fejerKernel (N : ℕ) : Continuous (fejerKernel N) := by
  unfold fejerKernel
  fun_prop

private lemma integral_fejerKernel (N : ℕ) : (∫ θ : Θ, fejerKernel N θ ∂𝕙) = 1 := by
  have _ : Fact (0 < 2 * π) := ⟨by positivity⟩
  unfold fejerKernel
  rw [integral_finset_sum_aux (f := fun (k : ℤ) (θ : Θ) ↦
      ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) * AddCircle.fourier k θ) _ fun k _ ↦
    (continuous_const.mul (AddCircle.fourier k).continuous).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)]
  have hterm : ∀ k ∈ Finset.Icc (-(N : ℤ)) (N : ℤ),
      (∫ θ : Θ, ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) * AddCircle.fourier k θ ∂𝕙) =
        if k = 0 then 1 else 0 := fun k _ ↦ by
    rw [integral_const_mul]
    split_ifs with hk
    · subst hk; simp
    · have h0 := angularMoment_haar (-k) (by omega)
      rw [angularMoment, neg_neg] at h0
      rw [h0, mul_zero]
  rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq']
  have h0mem : (0 : ℤ) ∈ Finset.Icc (-(N : ℤ)) (N : ℤ) := by simp
  simp [h0mem]

private lemma fejerKernel_bound_off_zero (N : ℕ) {θ : Θ} (hθ : θ ≠ 0) :
    (fejerKernel N θ).re ≤ 4 / (((N : ℝ) + 1) * ‖AddCircle.fourier (1 : ℤ) θ - 1‖ ^ 2) := by
  rw [fejerKernel_eq_sq_norm, Complex.ofReal_re]
  set w : ℂ := AddCircle.fourier (1 : ℤ) θ
  have hw_ne : w ≠ 1 := by
    intro hw
    apply hθ
    exact angularVector_injective (by
      simpa [w, angularVector, AddCircle.fourier_apply, angularVector_zero] using hw)
  have hw_norm : ‖w‖ = 1 := by simp [w, AddCircle.fourier_apply]
  have hpow : ∀ j : ℕ, AddCircle.fourier (j : ℤ) θ = w ^ j := fun j ↦ by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Nat.cast_succ, AddCircle.fourier_add, ih, pow_succ]
  have hgeom : (∑ j ∈ range (N + 1), AddCircle.fourier (j : ℤ) θ) =
      (w ^ (N + 1) - 1) / (w - 1) := by
    simp_rw [hpow]; exact geom_sum_eq hw_ne (N + 1)
  have hsum_le : ‖∑ j ∈ range (N + 1), AddCircle.fourier (j : ℤ) θ‖ ≤ 2 / ‖w - 1‖ := by
    rw [hgeom, norm_div]
    gcongr
    calc ‖w ^ (N + 1) - 1‖ ≤ ‖w ^ (N + 1)‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = ‖w‖ ^ (N + 1) + 1 := by rw [norm_pow, norm_one]
      _ = 2 := by rw [hw_norm, one_pow]; norm_num
  have hden_pos : 0 < ‖w - 1‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hw_ne)
  have hN_pos : 0 < (N : ℝ) + 1 := by positivity
  calc 1 / ((N : ℝ) + 1) * ‖∑ j ∈ range (N + 1), AddCircle.fourier (j : ℤ) θ‖ ^ 2
      ≤ 1 / ((N : ℝ) + 1) * (2 / ‖w - 1‖) ^ 2 := by gcongr
    _ = 4 / (((N : ℝ) + 1) * ‖w - 1‖ ^ 2) := by field_simp; ring

end FejerKernel

section OrientedUniqueness

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) ⟨by positivity⟩

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private lemma fejer_nhds_uniform (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) {f : UnitSphere g → ℂ} (hf : Continuous f)
    {ε : ℝ} (hε : 0 < ε) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∃ (U : Set Θ) (δ : ℝ), IsOpen U ∧ (0 : Θ) ∈ U ∧ 0 < δ ∧
      (∀ θ ∈ U, ∀ z : UnitSphere g, dist (f (turn o θ z)) (f z) < ε / 2) ∧
      (∀ θ ∈ Uᶜ, δ ≤ ‖AddCircle.fourier (1 : ℤ) θ - 1‖) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  have _ : Fact (0 < 2 * π) := ⟨by positivity⟩
  have hcomp_cont : Continuous (fun p : Θ × UnitSphere g ↦ f (turn o p.1 p.2)) :=
    hf.comp (continuous_turn o)
  have h0 : ∀ z : UnitSphere g, f (turn o 0 z) = f z := fun z ↦ by simp [turn_zero]
  have hopen : IsOpen {p : Θ × UnitSphere g | dist (f (turn o p.1 p.2)) (f p.2) < ε / 2} :=
    isOpen_lt (hcomp_cont.dist (hf.comp continuous_snd)) continuous_const
  have hslice : ({(0 : Θ)} ×ˢ (univ : Set (UnitSphere g))) ⊆
      {p : Θ × UnitSphere g | dist (f (turn o p.1 p.2)) (f p.2) < ε / 2} := by
    rintro ⟨θ, z⟩ ⟨hθ, _⟩; rw [Set.mem_singleton_iff] at hθ; subst hθ; simp [half_pos hε]
  obtain ⟨U, V, hUo, _, h0U, hV, hUV⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hopen hslice
  have h0_mem : (0 : Θ) ∈ U := h0U rfl
  have hUc_comp : IsCompact Uᶜ := hUo.isClosed_compl.isCompact
  obtain ⟨δ, hδ_pos, hδ⟩ : ∃ δ : ℝ, 0 < δ ∧
      ∀ θ ∈ Uᶜ, δ ≤ ‖AddCircle.fourier (1 : ℤ) θ - 1‖ := by
    by_cases hne : Uᶜ.Nonempty
    · have hc : ContinuousOn (fun θ : Θ ↦ ‖AddCircle.fourier (1 : ℤ) θ - 1‖) Uᶜ :=
        ((AddCircle.fourier (1 : ℤ)).continuous.sub continuous_const).norm.continuousOn
      obtain ⟨θ₀, hθ₀, hmin⟩ := hUc_comp.exists_isMinOn hne hc
      have hθ₀_ne : θ₀ ≠ 0 := fun h ↦ hθ₀ (h ▸ h0_mem)
      have hpos : 0 < ‖AddCircle.fourier (1 : ℤ) θ₀ - 1‖ :=
        norm_pos_iff.mpr (sub_ne_zero.mpr fun hw ↦ hθ₀_ne (angularVector_injective (by
          simpa [angularVector, AddCircle.fourier_apply, angularVector_zero] using hw)))
      exact ⟨_, hpos, fun θ hθ ↦ hmin hθ⟩
    · exact ⟨1, one_pos, fun θ hθ ↦ False.elim (hne ⟨θ, hθ⟩)⟩
  exact ⟨U, δ, hUo, h0_mem, hδ_pos,
    fun θ hθ z ↦ hUV (show (θ, z) ∈ U ×ˢ V from ⟨hθ, hV (mem_univ z)⟩), hδ⟩

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma fejer_sum_eq_integral (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) {f : UnitSphere g → ℂ} (hf : Continuous f)
    (N : ℕ) (z : UnitSphere g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    (∑ k ∈ Icc (-(N : ℤ)) (N : ℤ),
      ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) * dualMode o k f z) =
    ∫ θ : Θ, fejerKernel N θ * f (turn o θ z) ∂𝕙 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have _ : Fact (0 < 2 * π) := ⟨by positivity⟩
  unfold fejerKernel dualMode
  simp_rw [Finset.sum_mul, mul_assoc]
  rw [integral_finset_sum_aux _ fun k _ ↦ by
    have hc : Continuous (fun θ : Θ ↦ ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) *
        (AddCircle.fourier k θ * f (turn o θ z))) :=
      continuous_const.mul ((AddCircle.fourier k).continuous.mul
        (hf.comp ((continuous_turn o).comp (continuous_id.prodMk continuous_const))))
    exact hc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)]
  exact Finset.sum_congr rfl fun k _ ↦ by rw [integral_const_mul]

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private lemma fejer_tendstoUniformly (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) {f : UnitSphere g → ℂ} (hf : Continuous f) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    TendstoUniformly (fun (N : ℕ) (z : UnitSphere g) ↦
      ∑ k ∈ Icc (-(N : ℤ)) (N : ℤ),
        ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) * dualMode o k f z) f atTop := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  have _ : Fact (0 < 2 * π) := ⟨by positivity⟩
  rw [Metric.tendstoUniformly_iff]; intro ε hε
  obtain ⟨U, δ, hUo, h0U, hδ_pos, hU_dist, hδ⟩ := fejer_nhds_uniform g o hf hε
  obtain ⟨M_f, hMf_pos, hMf⟩ : ∃ M_f : ℝ, 0 < M_f ∧ ∀ z : UnitSphere g, ‖f z‖ ≤ M_f := by
    obtain ⟨C, hC⟩ := isCompact_univ.exists_bound_of_continuousOn hf.continuousOn
    exact ⟨max C 1, by positivity, fun z ↦ (hC z (mem_univ z)).trans (le_max_left _ _)⟩
  obtain ⟨N₀, hN₀⟩ := exists_nat_gt (16 * M_f / (ε * δ ^ 2))
  refine Filter.eventually_atTop.mpr ⟨N₀, fun N hN z ↦ ?_⟩
  let tail : ℝ := 2 * M_f * (4 / (((N : ℝ) + 1) * δ ^ 2))
  have hint1 : Integrable (fun θ : Θ ↦ fejerKernel N θ * f z) 𝕙 :=
    ((continuous_fejerKernel N).mul continuous_const).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hint2 : Integrable (fun θ : Θ ↦ fejerKernel N θ * f (turn o θ z)) 𝕙 :=
    ((continuous_fejerKernel N).mul
      (hf.comp ((continuous_turn o).comp (continuous_id.prodMk continuous_const))))
      |>.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hpt : ∀ θ : Θ, ‖fejerKernel N θ * f z - fejerKernel N θ * f (turn o θ z)‖ ≤
      (fejerKernel N θ).re * (ε / 2) + Uᶜ.indicator (fun _ ↦ tail) θ := fun θ ↦ by
    have hK_norm : ‖fejerKernel N θ‖ = (fejerKernel N θ).re := by
      conv_lhs => rw [← Complex.re_add_im (fejerKernel N θ), fejerKernel_im,
        Complex.ofReal_zero, zero_mul, add_zero, Complex.norm_real,
        Real.norm_of_nonneg (fejerKernel_nonneg N θ)]
    rw [← mul_sub, norm_mul, hK_norm]
    by_cases hθU : θ ∈ U
    · rw [indicator_of_notMem (by simp [hθU]), add_zero]
      have hlt := hU_dist θ hθU z; rw [dist_comm, dist_eq_norm] at hlt
      exact mul_le_mul_of_nonneg_left hlt.le (fejerKernel_nonneg N θ)
    · rw [indicator_of_mem hθU]
      have hθ0 : θ ≠ 0 := fun h ↦ hθU (h ▸ h0U)
      have hK_le : (fejerKernel N θ).re ≤ 4 / (((N : ℝ) + 1) * δ ^ 2) :=
        (fejerKernel_bound_off_zero N hθ0).trans (by gcongr; exact hδ θ hθU)
      have hf_le : ‖f z - f (turn o θ z)‖ ≤ 2 * M_f := by
        have := norm_sub_le (f z) (f (turn o θ z)); have := hMf z; have := hMf (turn o θ z)
        linarith
      have h1 : 0 ≤ (fejerKernel N θ).re * (ε / 2) :=
        mul_nonneg (fejerKernel_nonneg N θ) (half_pos hε).le
      have h2 : (fejerKernel N θ).re * ‖f z - f (turn o θ z)‖ ≤ tail := by
        calc (fejerKernel N θ).re * ‖f z - f (turn o θ z)‖
            ≤ (4 / (((N : ℝ) + 1) * δ ^ 2)) * (2 * M_f) :=
              mul_le_mul hK_le hf_le (norm_nonneg _) (by positivity)
          _ = tail := by ring
      linarith
  have hint_r1 : Integrable (fun θ : Θ ↦ (fejerKernel N θ).re * (ε / 2)) 𝕙 :=
    ((Complex.continuous_re.comp (continuous_fejerKernel N)).mul continuous_const)
      |>.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hint_r2 : Integrable (Uᶜ.indicator (fun _ : Θ ↦ tail)) 𝕙 :=
    (integrable_const _).indicator hUo.isClosed_compl.measurableSet
  rw [fejer_sum_eq_integral g o hf N z, dist_eq_norm,
    show f z = (∫ θ : Θ, fejerKernel N θ * f z ∂𝕙) by
      rw [integral_mul_const, integral_fejerKernel, one_mul], ← integral_sub hint1 hint2]
  calc ‖∫ θ : Θ, fejerKernel N θ * f z - fejerKernel N θ * f (turn o θ z) ∂𝕙‖
      ≤ ∫ θ : Θ, ‖fejerKernel N θ * f z - fejerKernel N θ * f (turn o θ z)‖ ∂𝕙 :=
        norm_integral_le_integral_norm _
    _ ≤ ∫ θ : Θ, ((fejerKernel N θ).re * (ε / 2) + Uᶜ.indicator (fun _ ↦ tail) θ) ∂𝕙 :=
        integral_mono (hint1.sub hint2).norm (hint_r1.add hint_r2) hpt
    _ = (∫ θ : Θ, (fejerKernel N θ).re * (ε / 2) ∂𝕙) +
          ∫ θ : Θ, Uᶜ.indicator (fun _ ↦ tail) θ ∂𝕙 := integral_add hint_r1 hint_r2
    _ ≤ ε / 2 + tail := by
        have hre : (∫ θ : Θ, (fejerKernel N θ).re ∂𝕙) = (∫ θ : Θ, fejerKernel N θ ∂𝕙).re :=
          Complex.reCLM.integral_comp_comm ((continuous_fejerKernel N)
            |>.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
        have hI1 : (∫ θ : Θ, (fejerKernel N θ).re * (ε / 2) ∂𝕙) = ε / 2 := by
          rw [integral_mul_const, hre, integral_fejerKernel, Complex.one_re, one_mul]
        have hI2 : (∫ θ : Θ, Uᶜ.indicator (fun _ ↦ tail) θ ∂𝕙) ≤ tail := by
          have := integral_mono hint_r2 (integrable_const _) fun θ ↦
            indicator_le_self' (fun _ _ ↦ by positivity) θ
          simpa [integral_const, probReal_univ] using this
        linarith
    _ < ε := by
        have hN_gt : 16 * M_f / (ε * δ ^ 2) < (N : ℝ) + 1 := by
          have : (N₀ : ℝ) ≤ (N : ℝ) := Nat.cast_le.mpr hN; linarith
        have h1 : 8 * M_f / (((N : ℝ) + 1) * δ ^ 2) < ε / 2 := by
          rw [div_lt_iff₀ (by positivity)]
          have h2 : 16 * M_f < ((N : ℝ) + 1) * (ε * δ ^ 2) := (div_lt_iff₀ (by positivity)).mp hN_gt
          linarith
        have hmul_eq : tail = 8 * M_f / (((N : ℝ) + 1) * δ ^ 2) := by dsimp [tail]; ring
        linarith

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private lemma exists_smooth_approx (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (F : C(UnitSphere g, ℝ))
    {ε : ℝ} (hε : 0 < ε) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∃ φ : UnitSphere g → ℝ, SmoothTest o (fun z ↦ (φ z : ℂ)) ∧
      ∀ z : UnitSphere g, |F z - φ z| ≤ ε := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  have hloc : ∀ z : UnitSphere g, ∃ ψ : UnitSphere g → ℝ,
      SmoothTest o (fun y ↦ (ψ y : ℂ)) ∧
      (∀ y, ψ y ≠ 0 → |F y - F z| < ε) ∧ (∀ y, 0 ≤ ψ y) ∧ ψ z = 1 := fun z ↦ by
    have hU : {y : UnitSphere g | |F y - F z| < ε} ∈ 𝓝 z :=
      (isOpen_lt (F.continuous.sub continuous_const).abs continuous_const).mem_nhds
        (by simpa using hε)
    obtain ⟨ψ, hψ_sm, hψ_supp, hψ_nn, hψ_z⟩ := exists_direction_bump o hU
    exact ⟨ψ, hψ_sm, fun y hy ↦ hψ_supp (subset_closure hy), hψ_nn, hψ_z⟩
  choose ψ hψ_sm hψ_osc hψ_nn hψ_z using hloc
  have hopen : ∀ z : UnitSphere g, IsOpen {y : UnitSphere g | 0 < ψ z y} := fun z ↦
    isOpen_lt continuous_const (Complex.continuous_re.comp (hψ_sm z).continuous)
  obtain ⟨S₀, hS₀⟩ := isCompact_univ.elim_finite_subcover
    (fun z : UnitSphere g ↦ {y : UnitSphere g | 0 < ψ z y}) hopen
    (fun z _ ↦ mem_iUnion.mpr ⟨z, by rw [mem_ofPred_eq, hψ_z z]; exact zero_lt_one⟩)
  let denom : UnitSphere g → ℝ := fun y ↦ ∑ z ∈ S₀, ψ z y
  have hdenom_pos : ∀ y : UnitSphere g, 0 < denom y := fun y ↦ by
    obtain ⟨z, hzS, hzy⟩ := mem_iUnion₂.mp (hS₀ (mem_univ y))
    exact Finset.sum_pos' (fun w _ ↦ hψ_nn w y) ⟨z, hzS, hzy⟩
  let φ : UnitSphere g → ℝ := fun y ↦ (∑ z ∈ S₀, F z * ψ z y) / denom y
  have hsum_sm : ∀ c : UnitSphere g → ℝ,
      SmoothTest o (fun y ↦ ((∑ z ∈ S₀, c z * ψ z y : ℝ) : ℂ)) := fun c ↦ by
    have h1 : ∀ (T : Finset (UnitSphere g)),
        SmoothTest o (fun y ↦ ∑ z ∈ T, ((c z : ℂ) * (ψ z y : ℂ))) := fun T ↦ by
      induction T using Finset.cons_induction with
      | empty => simpa using smoothTest_const (o := o) 0
      | cons a s ha ih =>
        simpa [Finset.sum_cons] using ((smoothTest_const (o := o) (c a : ℂ)).mul (hψ_sm a)).add ih
    convert h1 S₀ using 1
    ext y; push_cast; rfl
  have hden_sm : SmoothTest o (fun y ↦ (denom y : ℂ)) := by
    convert hsum_sm (fun _ ↦ 1) using 1; ext y; simp [denom]
  have hnum_sm : SmoothTest o (fun y ↦ ((∑ z ∈ S₀, F z * ψ z y : ℝ) : ℂ)) := hsum_sm F
  have hφ_sm : SmoothTest o (fun y ↦ (φ y : ℂ)) := by
    intro y c hy
    let p := c.chart (ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ))
    have hd_ne : ((denom (p.symm (p y)) : ℝ) : ℂ) ≠ 0 := by
      rw [p.left_inv hy]; exact Complex.ofReal_ne_zero.mpr (hdenom_pos y).ne'
    have hinv : ContDiffAt ℝ ∞ (fun w ↦ (((denom (p.symm w) : ℝ) : ℂ))⁻¹) (p y) :=
      ((contDiffAt_inv (𝕜 := ℂ) (n := ∞) hd_ne).restrict_scalars ℝ).comp (p y) (hden_sm y c hy)
    have hmul := (hnum_sm y c hy).mul hinv
    refine hmul.congr_of_eventuallyEq (Eventually.of_forall fun w ↦ ?_)
    simp [φ, p, div_eq_mul_inv]
  refine ⟨φ, hφ_sm, fun y ↦ ?_⟩
  have hdy : 0 < denom y := hdenom_pos y
  have hdiff : F y - φ y = (∑ z ∈ S₀, (F y - F z) * ψ z y) / denom y := by
    have hmul : F y * denom y = ∑ z ∈ S₀, F y * ψ z y := Finset.mul_sum _ _ _
    conv_lhs =>
      rw [show F y = (F y * denom y) / denom y from (mul_div_cancel_right₀ _ hdy.ne').symm,
        hmul, show φ y = (∑ z ∈ S₀, F z * ψ z y) / denom y from rfl, ← sub_div,
        ← Finset.sum_sub_distrib]
    congr 1; refine Finset.sum_congr rfl fun z _ ↦ by ring
  rw [hdiff, abs_div, abs_of_pos hdy, div_le_iff₀ hdy]
  calc |∑ z ∈ S₀, (F y - F z) * ψ z y|
      ≤ ∑ z ∈ S₀, |(F y - F z) * ψ z y| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ z ∈ S₀, ε * ψ z y := Finset.sum_le_sum fun z _ ↦ by
        rw [abs_mul, abs_of_nonneg (hψ_nn z y)]
        by_cases h0 : ψ z y = 0
        · simp [h0]
        · exact mul_le_mul_of_nonneg_right (hψ_osc z y h0).le (hψ_nn z y)
    _ = ε * denom y := (Finset.mul_sum _ _ _).symm

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma dualMode_continuous (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (k : ℤ) {f : UnitSphere g → ℂ}
    (hf : Continuous f) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    Continuous (dualMode o k f) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  have _ : Fact (0 < 2 * π) := ⟨by positivity⟩
  unfold dualMode
  refine continuous_of_dominated (bound := fun _ ↦ ‖(⟨f, hf⟩ : C(UnitSphere g, ℂ))‖)
    (fun z ↦ ?_) (fun z ↦ Eventually.of_forall fun θ ↦ ?_) (integrable_const _)
    (Eventually.of_forall fun θ ↦ continuous_const.mul
      (hf.comp ((continuous_turn o).comp (continuous_const.prodMk continuous_id))))
  · have hc : Continuous (fun θ : Θ ↦ AddCircle.fourier k θ * f (turn o θ z)) :=
      (AddCircle.fourier k).continuous.mul
        (hf.comp ((continuous_turn o).comp (continuous_id.prodMk continuous_const)))
    exact hc.aestronglyMeasurable
  · rw [norm_mul, show ‖AddCircle.fourier k θ‖ = 1 by simp [AddCircle.fourier_apply], one_mul]
    exact ContinuousMap.norm_coe_le_norm ⟨f, hf⟩ _

private lemma difference_mode_distribution (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (μ : ProbabilityMeasure (UnitSphere g))
    (k : ℤ) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let u : (UnitSphere g → ℂ) → ℂ :=
      fun f ↦ pairing μ.toMeasure f - pairing (liouville g).toMeasure f
    IsDistribution o (fun f ↦ u (dualMode o k f)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  have _ : Fact (0 < 2 * π) := ⟨by positivity⟩
  intro u
  have hu_add : ∀ f₁ f₂ : UnitSphere g → ℂ, Continuous f₁ → Continuous f₂ →
      u (fun z ↦ f₁ z + f₂ z) = u f₁ + u f₂ := fun f₁ f₂ h₁ h₂ ↦ by
    simp only [u, pairing,
      integral_add (h₁.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
        (h₂.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
    ring
  refine ⟨fun f₁ f₂ hf₁ hf₂ ↦ ?_, fun a f _ ↦ ?_, fun ψ hψ ↦ ?_⟩
  · have hdm_add : dualMode o k (fun z ↦ f₁ z + f₂ z) =
        fun z ↦ dualMode o k f₁ z + dualMode o k f₂ z := by
      ext z; unfold dualMode
      simp_rw [mul_add]
      have h1 : Continuous (fun θ : Θ ↦ AddCircle.fourier k θ * f₁ (turn o θ z)) :=
        (AddCircle.fourier k).continuous.mul
          (hf₁.continuous.comp ((continuous_turn o).comp (continuous_id.prodMk continuous_const)))
      have h2 : Continuous (fun θ : Θ ↦ AddCircle.fourier k θ * f₂ (turn o θ z)) :=
        (AddCircle.fourier k).continuous.mul
          (hf₂.continuous.comp ((continuous_turn o).comp (continuous_id.prodMk continuous_const)))
      exact integral_add (h1.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
        (h2.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    change u (dualMode o k (fun z ↦ f₁ z + f₂ z)) = u (dualMode o k f₁) + u (dualMode o k f₂)
    rw [hdm_add, hu_add _ _ (dualMode_continuous g o k hf₁.continuous)
      (dualMode_continuous g o k hf₂.continuous)]
  · have hdm_smul : dualMode o k (fun z ↦ a * f z) = fun z ↦ a * dualMode o k f z := by
      ext z; unfold dualMode; simp_rw [mul_left_comm _ a]; exact integral_const_mul a _
    change u (dualMode o k (fun z ↦ a * f z)) = a * u (dualMode o k f)
    rw [hdm_smul]; simp only [u, pairing, integral_const_mul]; ring
  · have htu : TendstoUniformly (fun n ↦ dualMode o k (ψ n)) 0 atTop := by
      rw [Metric.tendstoUniformly_iff]
      intro ε hε
      filter_upwards [Metric.tendstoUniformly_iff.mp hψ.2.1 (ε / 2) (half_pos hε)] with n hn z
      rw [Pi.zero_apply, dist_zero_left]
      calc ‖dualMode o k (ψ n) z‖
          ≤ ∫ θ : Θ, ‖AddCircle.fourier k θ * ψ n (turn o θ z)‖ ∂𝕙 :=
            norm_integral_le_integral_norm _
        _ ≤ ∫ _ : Θ, ε / 2 ∂𝕙 := integral_mono_of_nonneg
            (Eventually.of_forall fun _ ↦ norm_nonneg _)
            (integrable_const _) (Eventually.of_forall fun θ ↦ by
              dsimp only
              rw [norm_mul, show ‖AddCircle.fourier k θ‖ = 1 by simp [AddCircle.fourier_apply],
                one_mul]
              simpa [dist_zero_left] using (hn (turn o θ z)).le)
        _ = ε / 2 := by simp [integral_const, probReal_univ]
        _ < ε := half_lt_self hε
    have hpair_zero : ∀ ν : ProbabilityMeasure (UnitSphere g),
        Tendsto (fun n ↦ pairing ν.toMeasure (dualMode o k (ψ n))) atTop (𝓝 0) := fun ν ↦ by
      have hs := Metric.tendstoUniformly_iff.mp htu 1 one_pos
      have ht : Tendsto (fun n ↦ ∫ z, dualMode o k (ψ n) z ∂ν.toMeasure) atTop
          (𝓝 (∫ _ : UnitSphere g, (0 : ℂ) ∂ν.toMeasure)) := by
        refine tendsto_integral_filter_of_dominated_convergence (fun _ ↦ 1)
          (Eventually.of_forall fun n ↦
            (dualMode_continuous g o k (hψ.1 n).continuous).aestronglyMeasurable) ?_
          (integrable_const _) (Eventually.of_forall fun z ↦ htu.tendsto_at z)
        filter_upwards [hs] with n hn
        exact Eventually.of_forall fun z ↦ by simpa [dist_comm] using (hn z).le
      simpa [pairing] using ht
    simpa [u] using (hpair_zero μ).sub (hpair_zero (liouville g))

private lemma modes_vanish_of_wfi (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (hχ : surfaceEuler B M = 2)
    (μ : ProbabilityMeasure (UnitSphere g)) (hμ : μ ∈ admissible g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let u : (UnitSphere g → ℂ) → ℂ :=
      fun f ↦ pairing μ.toMeasure f - pairing (liouville g).toMeasure f
    ∀ k : ℤ, ∀ f : UnitSphere g → ℂ, SmoothTest o f → u (dualMode o k f) = 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro u
  have hlow_μ := (lowModes g o μ hμ).1
  have hlow_L := (lowModes g o (liouville g) (liouvilleMemAdmissible g)).1
  have hu_dist : IsDistribution o u := hlow_μ.1.sub hlow_L.1
  have hu_wfi : WeakFirstIntegral o u := fun f hf ↦ by
    simp only [u, hlow_μ.2.2.1 f hf, hlow_L.2.2.1 f hf, sub_self]
  have hu_0 : ∀ f, SmoothTest o f → u (dualMode o 0 f) = 0 := fun f hf ↦ by
    simp only [u, hlow_μ.2.2.2.1 f hf, hlow_L.2.2.2.1 f hf, sub_self]
  have hu_1 : ∀ f, SmoothTest o f → u (dualMode o 1 f) = 0 := fun f hf ↦ by
    simp only [u, hlow_μ.2.2.2.2 f hf, hlow_L.2.2.2.2 f hf, sub_self]
  have htr := (transportModes g o u hu_dist).2.2.mp hu_wfi
  have hnonneg : ∀ n : ℕ, ∀ f : UnitSphere g → ℂ, SmoothTest o f →
      u (dualMode o (n : ℤ) f) = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      rcases n with _ | _ | m
      · exact fun f hf ↦ by simpa using hu_0 f hf
      · exact fun f hf ↦ by simpa using hu_1 f hf
      · intro f hf
        let w : (UnitSphere g → ℂ) → ℂ := fun f' ↦ u (dualMode o ((m + 2 : ℕ) : ℤ) f')
        have hw_dist : (verticalModes g o w).1 := difference_mode_distribution g o μ _
        have hw_mode : HasMode o w ((m + 2 : ℕ) : ℤ) w := fun f' _ ↦ by
          dsimp only [w]; rw [dualMode_dualMode]; simp
        have hstep : ∀ f' : UnitSphere g → ℂ, SmoothTest o f' →
            w (fun z ↦ (flowDerivative f' z + Complex.I * horizontalDerivative o f' z) / 2) = 0 :=
          fun f' hf' ↦ by
            have hrel := htr ((m : ℤ) + 1) f' hf'
            have h1_zero := ih m (by omega) _ (smoothTest_ladder hf' 1)
            have hsub : ((m : ℤ) + 1) - 1 = (m : ℤ) := by omega
            have hadd : ((m : ℤ) + 1) + 1 = ((m + 2 : ℕ) : ℤ) := by omega
            change u (dualMode o (((m : ℤ) + 1) - 1) _) +
              u (dualMode o (((m : ℤ) + 1) + 1) _) = 0 at hrel
            rw [hsub, hadd, h1_zero, zero_add] at hrel
            simpa [w, sub_neg_eq_add] using hrel
        exact loweringInjective g hχ o ((m + 2 : ℕ) : ℤ) (by omega) w hw_dist hw_mode hstep f hf
  intro k f hf
  by_cases hk : 0 ≤ k
  · lift k to ℕ using hk; exact hnonneg k f hf
  · have hpos_neg : 0 ≤ -k := by omega
    lift -k to ℕ using hpos_neg with m hm
    have hk_eq : k = -(m : ℤ) := by omega
    rw [hk_eq]
    have hconj : dualMode o (-(m : ℤ)) f =
        fun z ↦ conj (dualMode o (m : ℤ) (fun w ↦ conj (f w)) z) := by
      simpa using dualMode_conj (o := o) (m : ℤ) (fun w ↦ conj (f w))
    have hu_conj : u (fun z ↦ conj (dualMode o (m : ℤ) (fun w ↦ conj (f w)) z)) =
        conj (u (dualMode o (m : ℤ) (fun w ↦ conj (f w)))) := by
      simp only [u, pairing, integral_conj, map_sub]
    have hzero : u (dualMode o (m : ℤ) (fun w ↦ conj (f w))) = 0 := by
      simpa [Complex.star_def] using hnonneg m _ hf.conj
    rw [hconj, hu_conj, hzero, map_zero]

private lemma pairing_eq_on_smooth (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (μ : ProbabilityMeasure (UnitSphere g))
    (hall_modes :
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ k : ℤ, ∀ f : UnitSphere g → ℂ, SmoothTest o f →
        pairing μ.toMeasure (dualMode o k f) -
          pairing (liouville g).toMeasure (dualMode o k f) = 0) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ f : UnitSphere g → ℂ, SmoothTest o f →
      pairing μ.toMeasure f - pairing (liouville g).toMeasure f = 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro f hf
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  let u : (UnitSphere g → ℂ) → ℂ :=
    fun h ↦ pairing μ.toMeasure h - pairing (liouville g).toMeasure h
  have hu_add : ∀ f₁ f₂ : UnitSphere g → ℂ, Continuous f₁ → Continuous f₂ →
      u (fun z ↦ f₁ z + f₂ z) = u f₁ + u f₂ := fun f₁ f₂ h₁ h₂ ↦ by
    simp only [u, pairing,
      integral_add (h₁.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
        (h₂.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]; ring
  have hfej := fejer_tendstoUniformly g o hf.continuous
  let fN : ℕ → UnitSphere g → ℂ := fun N z ↦ ∑ k ∈ Icc (-(N : ℤ)) (N : ℤ),
    ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) * dualMode o k f z
  have hcont_sum : ∀ (N : ℕ) (T : Finset ℤ), Continuous (fun z : UnitSphere g ↦ ∑ k ∈ T,
      ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) * dualMode o k f z) := fun N T ↦ by
    induction T using Finset.cons_induction with
    | empty => simpa using continuous_const
    | cons a s ha ih =>
      simp_rw [Finset.sum_cons]
      exact (continuous_const.mul (dualMode_continuous g o a hf.continuous)).add ih
  have hfej_zero : ∀ N : ℕ, u (fN N) = 0 := fun N ↦ by
    have hsum : ∀ T : Finset ℤ, u (fun z ↦ ∑ k ∈ T,
        ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) * dualMode o k f z) =
        ∑ k ∈ T, ((1 - (|k| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) * u (dualMode o k f) := fun T ↦ by
      induction T using Finset.cons_induction with
      | empty => simp [u, pairing]
      | cons a s ha ih =>
        simp only [Finset.sum_cons]
        have hc_a : Continuous (fun z ↦ ((1 - (|a| : ℝ) / ((N : ℝ) + 1) : ℝ) : ℂ) *
            dualMode o a f z) := continuous_const.mul (dualMode_continuous g o a hf.continuous)
        rw [hu_add _ _ hc_a (hcont_sum N s),
          show u (fun z ↦ _ * dualMode o a f z) = _ * u (dualMode o a f)
            from by simp only [u, pairing, integral_const_mul]; ring, ih]
    rw [show u (fN N) = _ from hsum _, Finset.sum_eq_zero fun k _ ↦ by
      have h0 : u (dualMode o k f) = 0 := hall_modes k f hf
      rw [h0, mul_zero]]
  have hpair_lim : ∀ ν : ProbabilityMeasure (UnitSphere g),
      Tendsto (fun N : ℕ ↦ pairing ν.toMeasure (fN N)) atTop (𝓝 (pairing ν.toMeasure f)) :=
    fun ν ↦ by
      obtain ⟨C, hC⟩ := isCompact_univ.exists_bound_of_continuousOn hf.continuous.continuousOn
      have hs := Metric.tendstoUniformly_iff.mp hfej 1 one_pos
      refine tendsto_integral_filter_of_dominated_convergence (fun _ ↦ C + 1)
        (Eventually.of_forall fun N ↦ (hcont_sum N _).aestronglyMeasurable) ?_
        (integrable_const _) (Eventually.of_forall fun z ↦ hfej.tendsto_at z)
      filter_upwards [hs] with N hN
      refine Eventually.of_forall fun z ↦ ?_
      have h1 : ‖f z - fN N z‖ ≤ 1 := by simpa [dist_eq_norm, fN] using (hN z).le
      have h2 : ‖fN N z‖ ≤ ‖f z‖ + ‖f z - fN N z‖ := by
        calc ‖fN N z‖ = ‖f z - (f z - fN N z)‖ := by ring_nf
          _ ≤ ‖f z‖ + ‖f z - fN N z‖ := norm_sub_le _ _
      have := hC z (mem_univ z); linarith
  have hlim : Tendsto (fun N : ℕ ↦ u (fN N)) atTop (𝓝 (u f)) :=
    (hpair_lim μ).sub (hpair_lim (liouville g))
  rw [show (fun N : ℕ ↦ u (fN N)) = fun _ ↦ 0 from funext hfej_zero] at hlim
  exact tendsto_nhds_unique hlim tendsto_const_nhds

private lemma pairing_eq_of_modes_vanish (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (μ : ProbabilityMeasure (UnitSphere g))
    (hall_modes :
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ k : ℤ, ∀ f : UnitSphere g → ℂ, SmoothTest o f →
        pairing μ.toMeasure (dualMode o k f) -
          pairing (liouville g).toMeasure (dualMode o k f) = 0) :
    μ = liouville g := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  have hall_C : ∀ F : C(UnitSphere g, ℝ),
      (∫ z, F z ∂μ.toMeasure) = ∫ z, F z ∂(liouville g).toMeasure := fun F ↦ by
    refine eq_of_abs_sub_le_all fun ε hε ↦ ?_
    obtain ⟨φ, hφ_sm, hφ_app⟩ := exists_smooth_approx g o F (half_pos hε)
    have hφ_eq : (∫ z, φ z ∂μ.toMeasure) = ∫ z, φ z ∂(liouville g).toMeasure := by
      have hre := congrArg Complex.re (pairing_eq_on_smooth g o μ hall_modes _ hφ_sm)
      have hr : ∀ ν : ProbabilityMeasure (UnitSphere g),
          (∫ z, (φ z : ℂ) ∂ν.toMeasure).re = ∫ z, φ z ∂ν.toMeasure := fun ν ↦ by
        simpa using (Complex.reCLM.integral_comp_comm
          (hφ_sm.continuous.integrable_of_hasCompactSupport
            (HasCompactSupport.of_compactSpace _))).symm
      simp only [pairing, Complex.sub_re, Complex.zero_re, hr] at hre; linarith
    have hdiff_le : ∀ ν : ProbabilityMeasure (UnitSphere g),
        |∫ z, F z ∂ν.toMeasure - ∫ z, φ z ∂ν.toMeasure| ≤ ε / 2 := fun ν ↦ by
      have hF_int : Integrable F ν.toMeasure :=
        F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
      have hφ_int : Integrable φ ν.toMeasure :=
        (Complex.continuous_re.comp hφ_sm.continuous).integrable_of_hasCompactSupport
          (HasCompactSupport.of_compactSpace _)
      rw [← integral_sub hF_int hφ_int]
      calc |∫ z, (F z - φ z) ∂ν.toMeasure|
          ≤ ∫ z, |F z - φ z| ∂ν.toMeasure := abs_integral_le_integral_abs
        _ ≤ ∫ _ : UnitSphere g, ε / 2 ∂ν.toMeasure :=
            integral_mono (hF_int.sub hφ_int).abs (integrable_const _) hφ_app
        _ = ε / 2 := by simp [integral_const]
    have htri : |∫ z, F z ∂μ.toMeasure - ∫ z, F z ∂(liouville g).toMeasure| ≤
        |∫ z, F z ∂μ.toMeasure - ∫ z, φ z ∂μ.toMeasure| +
        |∫ z, F z ∂(liouville g).toMeasure - ∫ z, φ z ∂(liouville g).toMeasure| := by
      have : ∫ z, F z ∂μ.toMeasure - ∫ z, F z ∂(liouville g).toMeasure =
          (∫ z, F z ∂μ.toMeasure - ∫ z, φ z ∂μ.toMeasure) -
          (∫ z, F z ∂(liouville g).toMeasure - ∫ z, φ z ∂(liouville g).toMeasure) := by
        rw [hφ_eq]; ring
      rw [this]; exact abs_sub _ _
    linarith [hdiff_le μ, hdiff_le (liouville g)]
  exact ProbabilityMeasure.toMeasure_injective
    (ext_of_forall_integral_eq_of_IsFiniteMeasure fun F ↦ hall_C F.toContinuousMap)

private lemma sphereUniqueness_oriented (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (hχ : surfaceEuler B M = 2) :
    admissible g = {liouville g} := by
  ext μ
  simp only [mem_singleton_iff]
  exact ⟨fun hμ ↦ pairing_eq_of_modes_vanish g o μ (modes_vanish_of_wfi g o hχ μ hμ),
    fun h ↦ h ▸ liouvilleMemAdmissible g⟩

end OrientedUniqueness

/-! ### Section 4: Main provider theorem for `GE-S6-sphere` -/

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g

/-- GE-S6-sphere. Positive Euler characteristic. -/
theorem sphereUniqueness
    (h : 0 < surfaceEuler B M) : admissible g = {liouville g} := by
  by_cases ho : Orientable IB M
  · rcases ho with ⟨⟨o'⟩⟩
    have hdim : finrank ℝ B = 2 := Fact.out
    let o : TauCeti.Manifold.Orientation IB M (Fin 2) := hdim ▸ o'
    exact sphereUniqueness_oriented g o (euler_eq_two_of_oriented_pos o h)
  · let Mc := OrientationCover IB M
    have _ : ConnectedSpace Mc := GrassmannianEquidistribution.OrientationLift.connected ho
    have _ : CompactSpace Mc := (OrientationCover.isProperMap_proj IB M).compactSpace
    have _ : SecondCountableTopology Mc :=
      GrassmannianEquidistribution.OrientationLift.secondCountable B M
    let _ : MeasurableSpace Mc := borel Mc
    have _ : BorelSpace Mc := ⟨rfl⟩
    let o_cov : TauCeti.Manifold.Orientation IB Mc (Fin 2) :=
      GrassmannianEquidistribution.OrientationLift.canonical B M
    have hχ_cov_pos : 0 < surfaceEuler B Mc := by
      rw [euler_orientationCover_eq_two_mul]; omega
    have hχ_cov : surfaceEuler B Mc = 2 := euler_eq_two_of_oriented_pos o_cov hχ_cov_pos
    have hcov_uniq : admissible (orientationCover g).2.2.1 =
        {liouville (orientationCover g).2.2.1} :=
      sphereUniqueness_oriented (orientationCover g).2.2.1 o_cov hχ_cov
    exact (orientationDoubleCover g).2.2.2.2 hcov_uniq

end GrassmannianYangyang.Provider
