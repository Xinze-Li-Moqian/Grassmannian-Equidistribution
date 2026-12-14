module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
import GrassmannianYangyang.Frozen.Paper.HalfTurn
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.AngularCoordinates
import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Disk and angle continuity sets (`GE-S1-disk`)

Proves `GrassmannianYangyang.Provider.diskLimit`: over the interior of a framed continuity
domain `D`, the angle-line map descends to a homeomorphism `interior D × AddCircle π ≃ₜ
π_Y ⁻¹' interior D`. Combining `GE-S1-frame` (`halfTurn`) with the mixture disintegration of
`lineProbability g` shows that `W = H '' (D ×ˢ J)` is a `Λ`-continuity set of real mass
`A.real D * (r - l) / (π * A.real univ)`, and the portmanteau theorem yields the limit of the
projected cumulative weighted orbital probabilities.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology LinearAlgebra.Projectivization
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real TauCeti.Manifold
variable (g : SmoothMetric B M) (a : ℕ → MarkedOrbit g)
local notation "IB" => 𝓘(ℝ,B)
open GrassmannianEquidistribution (UnitTangent)
local notation "S" => UnitSphere g
local notation "Y" => TangentLines g
local notation "Λ" => (lineProbability g : Measure (TangentLines g))
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "A" => (area g : Measure M)

/-- The half-turn circle period `π` is positive. -/
private instance fact_pi_pos : Fact (0 < π) := ⟨Real.pi_pos⟩

/-- The full-turn circle period `2 * π` is positive. -/
private instance fact_two_pi_pos : Fact (0 < 2 * π) := ⟨by positivity⟩

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- The bundle of unoriented tangent lines is compact Hausdorff and second countable,
hence metrizable. -/
private lemma lines_metrizable : MetrizableSpace Y := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  let _ : CompactSpace Y := g.lines_compact
  infer_instance

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- The footpoint projection on the unoriented tangent-line bundle is continuous. -/
private lemma continuous_lines_proj : Continuous (TotalSpace.proj : Y → M) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  exact FiberBundle.continuous_proj (ℙ ℝ B)
    (ProjectiveBundle ℝ B (fun x : M ↦ TangentSpace IB x) B)

/-- Singletons in `AddCircle π` have zero normalized Haar measure. -/
private lemma haarAddCircle_singleton (α : AddCircle π) :
    (AddCircle.haarAddCircle : Measure (AddCircle π)) {α} = 0 := by
  have hvol : (volume : Measure (AddCircle π)) {α} = 0 := by
    rw [← Metric.closedBall_zero (x := α), AddCircle.volume_closedBall]
    simp
  rw [AddCircle.volume_eq_smul_haarAddCircle, smul_apply, smul_eq_mul, mul_eq_zero] at hvol
  exact hvol.resolve_left (by simp [Real.pi_pos])

/-- The image of `(l, r)` in `AddCircle π` has normalized Haar measure `(r - l) / π` whenever
`l ≤ r` and `r - l ≤ π`. -/
private lemma haarAddCircle_mk_Ioo {l r : ℝ} (hl : l ≤ r) (hr : r - l ≤ π) :
    (AddCircle.haarAddCircle : Measure (AddCircle π))
        (((↑) : ℝ → AddCircle π) '' Ioo l r) = ENNReal.ofReal ((r - l) / π) := by
  have hopen : IsOpen (((↑) : ℝ → AddCircle π) '' Ioo l r) :=
    QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples π) _ isOpen_Ioo
  have hpre : ((↑) : ℝ → AddCircle π) ⁻¹' (((↑) : ℝ → AddCircle π) '' Ioo l r) ∩
      Ioc l (l + π) = Ioo l r := by
    ext x
    constructor
    · rintro ⟨⟨y, hy, hyx⟩, hx⟩
      obtain ⟨k, hk⟩ := QuotientAddGroup.eq.mp hyx
      change k • π = -y + x at hk
      rw [zsmul_eq_mul] at hk
      have hlt1 : -(π) < -y + x := by linarith [hx.1, hy.2, hr]
      have hlt2 : -y + x < π := by linarith [hx.2, hy.1]
      have hk_zero : k = 0 := by
        by_contra hne
        rcases lt_or_gt_of_ne hne with hneg | hpos
        · have : (k : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hneg
          nlinarith [Real.pi_pos]
        · have : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hpos
          nlinarith [Real.pi_pos]
      have hxy : x = y := by
        rw [hk_zero, Int.cast_zero, zero_mul] at hk
        linarith
      exact hxy ▸ hy
    · intro hx
      exact ⟨⟨x, hx, rfl⟩, ⟨hx.1, by linarith [hx.2, hr]⟩⟩
  have hvol : (volume : Measure (AddCircle π)) (((↑) : ℝ → AddCircle π) '' Ioo l r) =
      ENNReal.ofReal (r - l) := by
    rw [AddCircle.add_projection_respects_measure (T := π) l hopen.measurableSet, hpre,
      Real.volume_Ioo]
  rw [AddCircle.volume_eq_smul_haarAddCircle, smul_apply, smul_eq_mul] at hvol
  have hpi_ne : ENNReal.ofReal π ≠ 0 := by simp [Real.pi_pos]
  have hpi_top : ENNReal.ofReal π ≠ ⊤ := ENNReal.ofReal_ne_top
  calc (AddCircle.haarAddCircle : Measure (AddCircle π)) (((↑) : ℝ → AddCircle π) '' Ioo l r)
      = (ENNReal.ofReal π)⁻¹ * (ENNReal.ofReal π *
          (AddCircle.haarAddCircle : Measure (AddCircle π))
            (((↑) : ℝ → AddCircle π) '' Ioo l r)) := by
        rw [← mul_assoc, ENNReal.inv_mul_cancel hpi_ne hpi_top, one_mul]
    _ = (ENNReal.ofReal π)⁻¹ * ENNReal.ofReal (r - l) := by rw [hvol]
    _ = ENNReal.ofReal ((r - l) / π) := by
        rw [div_eq_inv_mul, ENNReal.ofReal_mul (by positivity),
          ENNReal.ofReal_inv_of_pos Real.pi_pos]

/-- For any set `J` sandwiched between `(l, r)` and `[l, r]`, the frontier of its image in
`AddCircle π` is contained in the two endpoint classes. -/
private lemma frontier_mk_subset {l r : ℝ} {J : Set ℝ} (hj : Ioo l r ⊆ J) (hk : J ⊆ Icc l r) :
    frontier (((↑) : ℝ → AddCircle π) '' J) ⊆ {(l : AddCircle π), (r : AddCircle π)} := by
  have hopen : IsOpen (((↑) : ℝ → AddCircle π) '' Ioo l r) :=
    QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples π) _ isOpen_Ioo
  have hclosed : IsClosed (((↑) : ℝ → AddCircle π) '' Icc l r) :=
    (isCompact_Icc.image (AddCircle.continuous_mk' π)).isClosed
  have hint : ((↑) : ℝ → AddCircle π) '' Ioo l r ⊆ interior (((↑) : ℝ → AddCircle π) '' J) :=
    interior_maximal (image_mono hj) hopen
  have hcl : closure (((↑) : ℝ → AddCircle π) '' J) ⊆ ((↑) : ℝ → AddCircle π) '' Icc l r :=
    closure_minimal (image_mono hk) hclosed
  rintro α ⟨hα_cl, hα_nint⟩
  obtain ⟨t, ht, rfl⟩ := hcl hα_cl
  by_cases htl : t = l
  · exact Or.inl (congrArg _ htl)
  · by_cases htr : t = r
    · exact Or.inr (congrArg _ htr)
    · exfalso
      apply hα_nint
      exact hint ⟨t, ⟨lt_of_le_of_ne ht.1 (Ne.symm htl), lt_of_le_of_ne ht.2 htr⟩, rfl⟩

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Two real angles in the same orthonormal frame yield the same unoriented tangent line if and
only if they agree modulo `π`. -/
private lemma framedLine_eq_iff (x : M) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (e : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x) (t₁ t₂ : ℝ),
      lineProjection g (UnitTangent.framedDirection (I := IB) (M := M) ⟨x, e⟩ t₁) =
        lineProjection g (UnitTangent.framedDirection (I := IB) (M := M) ⟨x, e⟩ t₂) ↔
      (t₁ : AddCircle π) = (t₂ : AddCircle π) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro e t₁ t₂
  let p : OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace IB x) ℂ := ⟨x, e⟩
  constructor
  · intro heq
    rcases (g.line_eq_iff _ _).mp heq with hsame | hrev
    · have h2 : (t₂ : AddCircle (2 * π)) = (t₁ : AddCircle (2 * π)) :=
        UnitTangent.framedDirection_injective p hsame
      obtain ⟨k, hk⟩ := QuotientAddGroup.eq.mp h2
      rw [QuotientAddGroup.eq]
      refine ⟨-(2 * k), ?_⟩
      simp only [zsmul_eq_mul, Int.cast_neg, Int.cast_mul, Int.cast_ofNat] at hk ⊢
      linarith
    · have hrev' : UnitTangent.framedDirection p (t₂ : AddCircle (2 * π)) =
          UnitTangent.framedDirection p ((t₁ + π : ℝ) : AddCircle (2 * π)) := by
        rw [AddCircle.coe_add, UnitTangent.framedDirection_add_pi]
        exact hrev
      have h2 : (t₂ : AddCircle (2 * π)) = ((t₁ + π : ℝ) : AddCircle (2 * π)) :=
        UnitTangent.framedDirection_injective p hrev'
      obtain ⟨k, hk⟩ := QuotientAddGroup.eq.mp h2
      rw [QuotientAddGroup.eq]
      refine ⟨1 - 2 * k, ?_⟩
      simp only [zsmul_eq_mul, Int.cast_sub, Int.cast_one, Int.cast_mul, Int.cast_ofNat] at hk ⊢
      linarith
  · intro hpi
    obtain ⟨k, hk⟩ := QuotientAddGroup.eq.mp hpi
    simp only [zsmul_eq_mul] at hk
    rcases Int.even_or_odd k with ⟨m, hm⟩ | ⟨m, hm⟩
    · have h2 : (t₁ : AddCircle (2 * π)) = (t₂ : AddCircle (2 * π)) := by
        rw [QuotientAddGroup.eq]
        refine ⟨m, ?_⟩
        simp only [zsmul_eq_mul]
        have hm' : (k : ℝ) = (m : ℝ) + (m : ℝ) := by exact_mod_cast hm
        rw [hm'] at hk
        linarith
      exact congrArg (fun θ ↦ lineProjection g (UnitTangent.framedDirection p θ)) h2
    · have h2 : (t₂ : AddCircle (2 * π)) = ((t₁ + π : ℝ) : AddCircle (2 * π)) := by
        rw [QuotientAddGroup.eq]
        refine ⟨-m, ?_⟩
        simp only [zsmul_eq_mul, Int.cast_neg]
        have hm' : (k : ℝ) = 2 * (m : ℝ) + 1 := by exact_mod_cast hm
        rw [hm'] at hk
        linarith
      rw [h2, AddCircle.coe_add, UnitTangent.framedDirection_add_pi]
      exact (g.line_reverse _).symm

/-- Descend the framed line map `H (x, t)` to `M × AddCircle π → Y`. -/
private def framedLineDescend
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x) :
    M × AddCircle π → Y :=
  let _ : R := ⟨g.toRiemannianMetric⟩
  fun q ↦ Quotient.liftOn' q.2
    (fun t : ℝ ↦ lineProjection g
      (UnitTangent.framedDirection (I := IB) (M := M) ⟨q.1, e q.1⟩ t))
    (fun t₁ t₂ hrel ↦ (framedLine_eq_iff g q.1 (e q.1) t₁ t₂).mpr (Quotient.sound' hrel))

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Evaluating `framedLineDescend` on a lifted real angle recovers `H`. -/
private lemma framedLineDescend_mk
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x)
    (x : M) (t : ℝ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    framedLineDescend g e (x, (t : AddCircle π)) =
      lineProjection g (UnitTangent.framedDirection (I := IB) (M := M) ⟨x, e x⟩ t) := rfl

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- The footpoint of `framedLineDescend g e (x, α)` is `x`. -/
private lemma framedLineDescend_proj
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x)
    (q : M × AddCircle π) :
    (framedLineDescend g e q).proj = q.1 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  rcases q with ⟨x, α⟩
  induction α using QuotientAddGroup.induction_on with
  | H t => rfl

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- `framedLineDescend g e` is a global bijection `M × AddCircle π → Y`. -/
private lemma framedLineDescend_bijective
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x) :
    Function.Bijective (framedLineDescend g e) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  constructor
  · rintro ⟨x₁, α₁⟩ ⟨x₂, α₂⟩ heq
    have hx : x₁ = x₂ := by
      simpa only [framedLineDescend_proj] using congrArg TotalSpace.proj heq
    subst hx
    induction α₁ using QuotientAddGroup.induction_on with
    | H t₁ =>
      induction α₂ using QuotientAddGroup.induction_on with
      | H t₂ =>
        exact Prod.ext rfl ((framedLine_eq_iff g x₁ (e x₁) t₁ t₂).mp heq)
  · intro y
    obtain ⟨z, rfl⟩ := g.line_surjective y
    let x : M := z.val.proj
    obtain ⟨θ, hθ⟩ := UnitTangent.framedDirection_range (I := IB) (M := M) ⟨x, e x⟩ z rfl
    induction θ using QuotientAddGroup.induction_on with
    | H t =>
      refine ⟨(x, (t : AddCircle π)), ?_⟩
      rw [framedLineDescend_mk, hθ]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- For every point `x : M`, the fibre map `α ↦ framedLineDescend g e (x, α)` is continuous. -/
private lemma framedLineDescend_continuous_fiber
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x) (x : M) :
    Continuous (fun α : AddCircle π ↦ framedLineDescend g e (x, α)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  have hq : Topology.IsQuotientMap ((↑) : ℝ → AddCircle π) :=
    (QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples π)).isQuotientMap
      (AddCircle.continuous_mk' π) QuotientAddGroup.mk_surjective
  exact hq.continuous_iff.mpr <| ((lineProjection g).continuous.comp
    (UnitTangent.continuous_framedDirection_at ⟨x, e x⟩)).comp
    (AddCircle.continuous_mk' (2 * π))

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Restricting the bijection `framedLineDescend g e` over any subset `U ⊆ M`. -/
private def framedLineDescendEquivOver (U : Set M)
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x) :
    (U × AddCircle π) ≃ ((TotalSpace.proj : Y → M) ⁻¹' U) :=
  let ebij := Equiv.ofBijective (framedLineDescend g e) (framedLineDescend_bijective g e)
  { toFun := fun p ↦ ⟨framedLineDescend g e (p.1.1, p.2), by
      change (framedLineDescend g e (p.1.1, p.2)).proj ∈ U
      rw [framedLineDescend_proj]; exact p.1.2⟩
    invFun := fun y ↦ ⟨⟨(ebij.symm y.1).1, by
      have hp : (ebij.symm y.1).1 = y.1.proj := by
        rw [← framedLineDescend_proj g e (ebij.symm y.1)]
        exact congrArg TotalSpace.proj (ebij.apply_symm_apply y.1)
      rw [hp]; exact y.2⟩, (ebij.symm y.1).2⟩
    left_inv := fun ⟨⟨x, _⟩, α⟩ ↦ by
      have h : ebij.symm (framedLineDescend g e (x, α)) = (x, α) :=
        ebij.symm_apply_apply (x, α)
      refine Prod.ext (Subtype.ext ?_) ?_
      · exact congrArg (Prod.fst : M × AddCircle π → M) h
      · exact congrArg (Prod.snd : M × AddCircle π → AddCircle π) h
    right_inv := fun ⟨y, _⟩ ↦ Subtype.ext (ebij.apply_symm_apply y) }

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 1: over `interior D`, `framedLineDescend g e` is a homeomorphism from
`interior D × AddCircle π` onto `TotalSpace.proj ⁻¹' interior D`. -/
private def interiorTrivialization (D : Set M)
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x)
    (hH : letI : R := ⟨g.toRiemannianMetric⟩
      ContinuousOn (fun q : M × ℝ ↦ lineProjection g
        (UnitTangent.framedDirection (I := IB) (M := M) ⟨q.1, e q.1⟩ q.2)) (D ×ˢ univ)) :
    (interior D × AddCircle π) ≃ₜ ((TotalSpace.proj : Y → M) ⁻¹' interior D) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  let eqv := framedLineDescendEquivOver g (interior D) e
  have hcont_to : Continuous eqv := by
    refine Continuous.subtype_mk ?_ _
    have hq : Topology.IsQuotientMap (Prod.map (id : interior D → interior D)
        ((↑) : ℝ → AddCircle π)) :=
      (IsOpenMap.id.prodMap
        (QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples π))).isQuotientMap
        (continuous_id.prodMap (AddCircle.continuous_mk' π))
        (Function.surjective_id.prodMap QuotientAddGroup.mk_surjective)
    exact hq.continuous_iff.mpr <|
      (hH.mono (prod_mono interior_subset Subset.rfl)).comp_continuous
        (continuous_subtypeVal.prodMap continuous_id) (fun p ↦ ⟨p.1.2, trivial⟩)
  have hcont_inv : Continuous eqv.symm := by
    rw [continuous_iff_continuousAt]
    intro y
    obtain ⟨K, hK_comp, hK_int, hK_sub⟩ := exists_compact_subset isOpen_interior y.2
    let eqvK := framedLineDescendEquivOver g K e
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK_comp
    let embK : (K × AddCircle π) → (interior D × AddCircle π) :=
      Prod.map (fun x : K ↦ (⟨x.1, hK_sub x.2⟩ : interior D)) id
    have hembK : Continuous embK :=
      (continuous_subtypeVal.subtype_mk _).prodMap continuous_id
    have hcontK : Continuous eqvK :=
      (continuous_subtypeVal.comp (hcont_to.comp hembK)).subtype_mk _
    let homeoK := hcontK.homeoOfEquivCompactToT2 (f := eqvK)
    have hK_nhds : K ∈ 𝓝 y.1.proj :=
      mem_nhds_iff.mpr ⟨interior K, interior_subset, isOpen_interior, hK_int⟩
    have hK_mem : {z : ((TotalSpace.proj : Y → M) ⁻¹' interior D) | z.1.proj ∈ K} ∈ 𝓝 y :=
      ((continuous_lines_proj g).comp continuous_subtypeVal).continuousAt.preimage_mem_nhds
        hK_nhds
    have hcont_on : ContinuousOn eqv.symm
        {z : ((TotalSpace.proj : Y → M) ⁻¹' interior D) | z.1.proj ∈ K} := by
      rw [continuousOn_iff_continuous_domRestrict]
      let liftK : {z : ((TotalSpace.proj : Y → M) ⁻¹' interior D) | z.1.proj ∈ K} →
          ((TotalSpace.proj : Y → M) ⁻¹' K) := fun z ↦ ⟨z.1.1, z.2⟩
      have hliftK : Continuous liftK :=
        (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      exact hembK.comp (homeoK.symm.continuous.comp hliftK)
    exact hcont_on.continuousAt hK_mem
  exact ⟨eqv, hcont_to, hcont_inv⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Image of `interior D × U` under `framedLineDescend` is open whenever `U` is open. -/
private lemma isOpen_framedLineDescend_image (D : Set M)
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x)
    (hH : letI : R := ⟨g.toRiemannianMetric⟩
      ContinuousOn (fun q : M × ℝ ↦ lineProjection g
        (UnitTangent.framedDirection (I := IB) (M := M) ⟨q.1, e q.1⟩ q.2)) (D ×ˢ univ))
    {U : Set (AddCircle π)} (hU : IsOpen U) :
    IsOpen (framedLineDescend g e '' (interior D ×ˢ U)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let φ := interiorTrivialization g D e hH
  have hopen_base : IsOpen ((TotalSpace.proj : Y → M) ⁻¹' interior D) :=
    isOpen_interior.preimage (continuous_lines_proj g)
  have hopen_sub : IsOpen (φ '' (univ ×ˢ U)) :=
    φ.isOpenMap _ (isOpen_univ.prod hU)
  have hopen_Y : IsOpen ((Subtype.val : ((TotalSpace.proj : Y → M) ⁻¹' interior D) → Y) ''
      (φ '' (univ ×ˢ U))) :=
    hopen_base.isOpenMap_subtypeVal _ hopen_sub
  convert hopen_Y using 1
  ext y
  constructor
  · rintro ⟨⟨x, α⟩, ⟨hx, hα⟩, rfl⟩
    exact ⟨φ (⟨x, hx⟩, α), ⟨(⟨x, hx⟩, α), ⟨trivial, hα⟩, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨⟨⟨x, hx⟩, α⟩, ⟨_, hα⟩, rfl⟩, rfl⟩
    exact ⟨(x, α), ⟨hx, hα⟩, rfl⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Image of `interior D × S` under `framedLineDescend` is measurable whenever `S` is closed. -/
private lemma measurableSet_framedLineDescend_closed (D : Set M)
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x)
    (hH : letI : R := ⟨g.toRiemannianMetric⟩
      ContinuousOn (fun q : M × ℝ ↦ lineProjection g
        (UnitTangent.framedDirection (I := IB) (M := M) ⟨q.1, e q.1⟩ q.2)) (D ×ˢ univ))
    {S₀ : Set (AddCircle π)} (hS₀ : IsClosed S₀) :
    MeasurableSet (framedLineDescend g e '' (interior D ×ˢ S₀)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  have hopen_base : IsOpen ((TotalSpace.proj : Y → M) ⁻¹' interior D) :=
    isOpen_interior.preimage (continuous_lines_proj g)
  have hopen_compl : IsOpen (framedLineDescend g e '' (interior D ×ˢ S₀ᶜ)) :=
    isOpen_framedLineDescend_image g D e hH hS₀.isOpen_compl
  have heq : framedLineDescend g e '' (interior D ×ˢ S₀) =
      ((TotalSpace.proj : Y → M) ⁻¹' interior D) \
        (framedLineDescend g e '' (interior D ×ˢ S₀ᶜ)) := by
    ext y
    constructor
    · rintro ⟨⟨x, α⟩, ⟨hx, hα⟩, rfl⟩
      refine ⟨by simpa [framedLineDescend_proj] using hx, ?_⟩
      rintro ⟨⟨x', α'⟩, ⟨_, hα'⟩, hEq⟩
      have hαeq : α = α' := congrArg Prod.snd ((framedLineDescend_bijective g e).1 hEq).symm
      rw [hαeq] at hα
      exact hα' hα
    · rintro ⟨hy_int, hy_not⟩
      obtain ⟨⟨x, α⟩, rfl⟩ := (framedLineDescend_bijective g e).2 y
      have hx : x ∈ interior D := by simpa [framedLineDescend_proj] using hy_int
      refine ⟨(x, α), ⟨hx, ?_⟩, rfl⟩
      by_contra hα
      exact hy_not ⟨(x, α), ⟨hx, hα⟩, rfl⟩
  rw [heq]
  exact hopen_base.measurableSet.diff hopen_compl.measurableSet

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Topological boundary inclusion and sandwiching for `W = H '' (D ×ˢ J)`. -/
private lemma frontier_and_sandwich_W (D : Set M)
    (l r : ℝ) (J : Set ℝ) (hj : Ioo l r ⊆ J) (hk : J ⊆ Icc l r)
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x)
    (hH : letI : R := ⟨g.toRiemannianMetric⟩
      ContinuousOn (fun q : M × ℝ ↦ lineProjection g
        (UnitTangent.framedDirection (I := IB) (M := M) ⟨q.1, e q.1⟩ q.2)) (D ×ˢ univ)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let W := (fun q : M × ℝ ↦ lineProjection g
      (UnitTangent.framedDirection (I := IB) (M := M) ⟨q.1, e q.1⟩ q.2)) '' (D ×ˢ J)
    let E₀ := framedLineDescend g e '' (interior D ×ˢ (((↑) : ℝ → AddCircle π) '' Ioo l r))
    let N := ((TotalSpace.proj : Y → M) ⁻¹' frontier D) ∪
      (framedLineDescend g e '' (interior D ×ˢ {(l : AddCircle π), (r : AddCircle π)}))
    frontier W ⊆ N ∧ E₀ ⊆ W ∧ W ⊆ E₀ ∪ N := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro W E₀ N
  have hW_eq : W = framedLineDescend g e '' (D ×ˢ (((↑) : ℝ → AddCircle π) '' J)) := by
    ext y
    constructor
    · rintro ⟨⟨x, t⟩, ⟨hx, ht⟩, rfl⟩
      exact ⟨(x, (t : AddCircle π)), ⟨hx, ⟨t, ht, rfl⟩⟩, rfl⟩
    · rintro ⟨⟨x, α⟩, ⟨hx, ⟨t, ht, rfl⟩⟩, rfl⟩
      exact ⟨(x, t), ⟨hx, ht⟩, rfl⟩
  have hE₀_sub : E₀ ⊆ W := by
    rw [hW_eq]
    exact image_mono (prod_mono interior_subset (image_mono hj))
  have hW_sub_clD : closure W ⊆ (TotalSpace.proj : Y → M) ⁻¹' closure D := by
    refine closure_minimal ?_ (isClosed_closure.preimage (continuous_lines_proj g))
    rw [hW_eq]
    rintro y ⟨⟨x, α⟩, ⟨hx, _⟩, rfl⟩
    simpa [framedLineDescend_proj] using subset_closure hx
  have hfr_sub : frontier W ⊆ N := by
    rintro y ⟨hy_cl, hy_nint⟩
    by_cases hy_intD : y.proj ∈ interior D
    · right
      obtain ⟨⟨x, α⟩, rfl⟩ := (framedLineDescend_bijective g e).2 y
      have hx_int : x ∈ interior D := by simpa [framedLineDescend_proj] using hy_intD
      refine ⟨(x, α), ⟨hx_int, frontier_mk_subset hj hk ⟨?_, ?_⟩⟩, rfl⟩
      · by_contra hα_ncl
        have hopen_out : IsOpen (framedLineDescend g e ''
            (interior D ×ˢ (closure (((↑) : ℝ → AddCircle π) '' J))ᶜ)) :=
          isOpen_framedLineDescend_image g D e hH isClosed_closure.isOpen_compl
        obtain ⟨z, hz_out, hz_W⟩ := mem_closure_iff.mp hy_cl _ hopen_out
          ⟨(x, α), ⟨hx_int, hα_ncl⟩, rfl⟩
        rcases hz_out with ⟨⟨x₁, α₁⟩, ⟨_, hα₁⟩, rfl⟩
        rw [hW_eq] at hz_W
        rcases hz_W with ⟨⟨x₂, α₂⟩, ⟨_, hα₂⟩, heq⟩
        have hαeq : α₁ = α₂ := congrArg Prod.snd ((framedLineDescend_bijective g e).1 heq).symm
        exact hα₁ (hαeq ▸ subset_closure hα₂)
      · intro hα_int
        apply hy_nint
        have hopen_in : IsOpen (framedLineDescend g e ''
            (interior D ×ˢ interior (((↑) : ℝ → AddCircle π) '' J))) :=
          isOpen_framedLineDescend_image g D e hH isOpen_interior
        have hsub_in : framedLineDescend g e ''
            (interior D ×ˢ interior (((↑) : ℝ → AddCircle π) '' J)) ⊆ W := by
          rw [hW_eq]
          exact image_mono (prod_mono interior_subset interior_subset)
        exact interior_maximal hsub_in hopen_in ⟨(x, α), ⟨hx_int, hα_int⟩, rfl⟩
    · exact Or.inl ⟨hW_sub_clD hy_cl, hy_intD⟩
  have hW_sand : W ⊆ E₀ ∪ N := by
    rw [hW_eq]
    rintro y ⟨⟨x, α⟩, ⟨hx, ⟨t, ht, rfl⟩⟩, rfl⟩
    by_cases hx_int : x ∈ interior D
    · have ht_Icc : t ∈ Icc l r := hk ht
      by_cases htl : t = l
      · exact Or.inr (Or.inr ⟨(x, (t : AddCircle π)), ⟨hx_int, Or.inl (congrArg _ htl)⟩, rfl⟩)
      · by_cases htr : t = r
        · exact Or.inr (Or.inr ⟨(x, (t : AddCircle π)), ⟨hx_int, Or.inr (congrArg _ htr)⟩, rfl⟩)
        · exact Or.inl ⟨(x, (t : AddCircle π)),
            ⟨hx_int, ⟨t, ⟨lt_of_le_of_ne ht_Icc.1 (Ne.symm htl),
              lt_of_le_of_ne ht_Icc.2 htr⟩, rfl⟩⟩, rfl⟩
    · exact Or.inr (Or.inl ⟨by simpa [framedLineDescend_proj] using subset_closure hx,
        by simpa [framedLineDescend_proj] using hx_int⟩)
  exact ⟨hfr_sub, hE₀_sub, hW_sand⟩

/-- Step 2a: using `GE-S1-frame` (`halfTurn`), the fibre line law at `x` equals the pushforward
of normalized Haar measure on `AddCircle π` along `framedLineDescend g e (x, ·)`. -/
private lemma fiber_line_law_eq
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x) (x : M) :
    ((g.angular x).map (lineProjection g) : Measure Y) =
      Measure.map (fun α : AddCircle π ↦ framedLineDescend g e (x, α))
        (AddCircle.haarAddCircle : Measure (AddCircle π)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MetrizableSpace Y := lines_metrizable g
  let _ : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  let _ : CompactSpace Y := g.lines_compact
  let μ₁ : FiniteMeasure Y := ⟨((g.angular x).map (lineProjection g) : Measure Y), inferInstance⟩
  let μ₂ : FiniteMeasure Y :=
    ⟨Measure.map (fun α : AddCircle π ↦ framedLineDescend g e (x, α))
        (AddCircle.haarAddCircle : Measure (AddCircle π)),
      Measure.isFiniteMeasure_map _ _⟩
  suffices hμ : μ₁ = μ₂ from congrArg (fun ν : FiniteMeasure Y ↦ (ν : Measure Y)) hμ
  apply FiniteMeasure.ext_of_forall_integral_eq
  intro fb
  let f : C(Y, ℝ) := fb.toContinuousMap
  have hht := ((halfTurn g).2 x (e x) f).2
  change (∫ y : Y, f y ∂((g.angular x).map (lineProjection g) : Measure Y)) =
    ∫ y : Y, f y ∂(Measure.map (fun α : AddCircle π ↦ framedLineDescend g e (x, α))
      (AddCircle.haarAddCircle : Measure (AddCircle π)))
  rw [GrassmannianEquidistribution.integral_map_probability, ← hht,
    integral_map (framedLineDescend_continuous_fiber g e x).measurable.aemeasurable
      f.continuous.aestronglyMeasurable,
    AddCircle.integral_haarAddCircle, ← AddCircle.integral_preimage (T := π) 0,
    intervalIntegral.integral_of_le Real.pi_pos.le]
  simp only [zero_add, smul_eq_mul, div_eq_inv_mul, framedLineDescend_mk]

/-- Step 2b: disintegration of `Λ` on measurable sets via `g.areaProbability` and
`AddCircle.haarAddCircle`. -/
private lemma lineProbability_apply_eq_lintegral
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x)
    {E : Set Y} (hE : MeasurableSet E) :
    Λ E = ∫⁻ x : M, (AddCircle.haarAddCircle : Measure (AddCircle π))
      ((fun α : AddCircle π ↦ framedLineDescend g e (x, α)) ⁻¹' E)
      ∂(g.areaProbability : Measure M) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MetrizableSpace Y := lines_metrizable g
  let _ : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  have hbind : Λ = (g.areaProbability : Measure M).bind
      (fun x ↦ ((g.angular x).map (lineProjection g) : Measure Y)) := by
    change ((GrassmannianEquidistribution.mixture g.areaProbability g.angular).map
      (lineProjection g) : Measure Y) = _
    exact GrassmannianEquidistribution.map_mixture g.areaProbability g.angular
      (lineProjection g).continuous.measurable
  have hmeas_ang : Measurable (fun x : M ↦ ((g.angular x).map (lineProjection g) : Measure Y)) := by
    refine Measure.measurable_of_measurable_coe _ fun s hs ↦ ?_
    have hpre : MeasurableSet ((lineProjection g) ⁻¹' s) :=
      (lineProjection g).continuous.measurable hs
    have heq : (fun x : M ↦ ((g.angular x).map (lineProjection g) : Measure Y) s) =
        fun x : M ↦ (g.angular x : Measure S) ((lineProjection g) ⁻¹' s) := by
      funext x
      exact Measure.map_apply (lineProjection g).continuous.measurable hs
    rw [heq]
    exact (Measure.measurable_coe hpre).comp
      (GrassmannianEquidistribution.measurable_conditional_law g.angular)
  rw [hbind, Measure.bind_apply hE hmeas_ang.aemeasurable]
  refine lintegral_congr fun x ↦ ?_
  rw [fiber_line_law_eq g e x,
    Measure.map_apply (framedLineDescend_continuous_fiber g e x).measurable hE]

/-- Step 2c: the base-frontier preimage and interior endpoint-class fibers have zero `Λ`-mass. -/
private lemma lineProbability_null_boundary_pieces
    (D : Set M) (hb : A (frontier D) = 0) (l r : ℝ)
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x)
    (hH : letI : R := ⟨g.toRiemannianMetric⟩
      ContinuousOn (fun q : M × ℝ ↦ lineProjection g
        (UnitTangent.framedDirection (I := IB) (M := M) ⟨q.1, e q.1⟩ q.2)) (D ×ˢ univ)) :
    Λ (((TotalSpace.proj : Y → M) ⁻¹' frontier D) ∪
      (framedLineDescend g e '' (interior D ×ˢ {(l : AddCircle π), (r : AddCircle π)}))) = 0 := by
  classical
  let _ : R := ⟨g.toRiemannianMetric⟩
  set N₁ := (TotalSpace.proj : Y → M) ⁻¹' frontier D
  set N₂ := framedLineDescend g e '' (interior D ×ˢ {(l : AddCircle π), (r : AddCircle π)})
  have hN₁_meas : MeasurableSet N₁ := isClosed_frontier.measurableSet.preimage
    (continuous_lines_proj g).measurable
  have hN₁_zero : Λ N₁ = 0 := by
    rw [lineProbability_apply_eq_lintegral g e hN₁_meas]
    have hterm (x : M) : (AddCircle.haarAddCircle : Measure (AddCircle π))
        ((fun α : AddCircle π ↦ framedLineDescend g e (x, α)) ⁻¹' N₁) =
        (frontier D).indicator (fun _ ↦ 1) x := by
      by_cases hx : x ∈ frontier D
      · have hpre : (fun α : AddCircle π ↦ framedLineDescend g e (x, α)) ⁻¹' N₁ = univ := by
          ext α; simp [N₁, framedLineDescend_proj, hx]
        rw [hpre, measure_univ, indicator_of_mem hx]
      · have hpre : (fun α : AddCircle π ↦ framedLineDescend g e (x, α)) ⁻¹' N₁ = ∅ := by
          ext α; simp [N₁, framedLineDescend_proj, hx]
        rw [hpre, measure_empty, indicator_of_notMem hx]
    simp_rw [hterm]
    rw [lintegral_indicator isClosed_frontier.measurableSet, setLIntegral_one]
    rw [GrassmannianEquidistribution.SmoothMetric.areaProbability,
      FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero]
    simp [hb]
  have hN₂_meas : MeasurableSet N₂ :=
    measurableSet_framedLineDescend_closed g D e hH
      ((isClosed_singleton (x := (l : AddCircle π))).union isClosed_singleton)
  have hN₂_zero : Λ N₂ = 0 := by
    rw [lineProbability_apply_eq_lintegral g e hN₂_meas]
    have hzero (x : M) : (AddCircle.haarAddCircle : Measure (AddCircle π))
        ((fun α : AddCircle π ↦ framedLineDescend g e (x, α)) ⁻¹' N₂) = 0 := by
      refine measure_mono_null (t := {(l : AddCircle π), (r : AddCircle π)}) ?_ ?_
      · rintro α ⟨⟨x', α'⟩, ⟨_, hα'⟩, hEq⟩
        have hαeq : α = α' := congrArg Prod.snd ((framedLineDescend_bijective g e).1 hEq).symm
        rw [hαeq]; exact hα'
      · exact measure_union_null (haarAddCircle_singleton _) (haarAddCircle_singleton _)
    simp [hzero]
  exact measure_union_null hN₁_zero hN₂_zero

/-- Step 2d: `W` is a `Λ`-continuity set with real mass `A.real D * (r - l) / (π * A.real univ)`. -/
private lemma lineProbability_frontier_and_mass
    (D : Set M) (hd : MeasurableSet D) (hb : A (frontier D) = 0)
    (l r : ℝ) (hl : l ≤ r) (hr : r - l ≤ π) (J : Set ℝ) (hj : Ioo l r ⊆ J) (hk : J ⊆ Icc l r)
    (e : letI : R := ⟨g.toRiemannianMetric⟩; ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x)
    (hH : letI : R := ⟨g.toRiemannianMetric⟩
      ContinuousOn (fun q : M × ℝ ↦ lineProjection g
        (UnitTangent.framedDirection (I := IB) (M := M) ⟨q.1, e q.1⟩ q.2)) (D ×ˢ univ)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let W := (fun q : M × ℝ ↦ lineProjection g
      (UnitTangent.framedDirection (I := IB) (M := M) ⟨q.1, e q.1⟩ q.2)) '' (D ×ˢ J)
    Λ (frontier W) = 0 ∧ (Λ).real W = (A).real D * (r - l) / (π * (A).real univ) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := hd
  intro W
  set E₀ := framedLineDescend g e '' (interior D ×ˢ (((↑) : ℝ → AddCircle π) '' Ioo l r))
  set N := ((TotalSpace.proj : Y → M) ⁻¹' frontier D) ∪
    (framedLineDescend g e '' (interior D ×ˢ {(l : AddCircle π), (r : AddCircle π)}))
  obtain ⟨hfr_sub, hE₀_sub, hW_sand⟩ := frontier_and_sandwich_W g D l r J hj hk e hH
  have hN_zero : Λ N = 0 := lineProbability_null_boundary_pieces g D hb l r e hH
  have hfr_zero : Λ (frontier W) = 0 := measure_mono_null hfr_sub hN_zero
  have hE₀_meas : MeasurableSet E₀ :=
    (isOpen_framedLineDescend_image g D e hH
      (QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples π) _ isOpen_Ioo)).measurableSet
  have hW_eq_E₀ : Λ W = Λ E₀ := by
    apply le_antisymm
    · calc Λ W ≤ Λ (E₀ ∪ N) := measure_mono hW_sand
        _ ≤ Λ E₀ + Λ N := measure_union_le _ _
        _ = Λ E₀ := by rw [hN_zero, add_zero]
    · exact measure_mono hE₀_sub
  have hE₀_val : Λ E₀ =
      ENNReal.ofReal ((r - l) / π) * (g.areaProbability : Measure M) (interior D) := by
    rw [lineProbability_apply_eq_lintegral g e hE₀_meas]
    have hpre (x : M) : (AddCircle.haarAddCircle : Measure (AddCircle π))
        ((fun α : AddCircle π ↦ framedLineDescend g e (x, α)) ⁻¹' E₀) =
        (interior D).indicator (fun _ ↦ ENNReal.ofReal ((r - l) / π)) x := by
      by_cases hx : x ∈ interior D
      · have hset : (fun α : AddCircle π ↦ framedLineDescend g e (x, α)) ⁻¹' E₀ =
            ((↑) : ℝ → AddCircle π) '' Ioo l r := by
          ext α
          constructor
          · rintro ⟨⟨x', α'⟩, ⟨_, hα'⟩, hEq⟩
            have hαeq : α = α' := congrArg Prod.snd ((framedLineDescend_bijective g e).1 hEq).symm
            rw [hαeq]; exact hα'
          · intro hα
            exact ⟨(x, α), ⟨hx, hα⟩, rfl⟩
        rw [hset, indicator_of_mem hx, haarAddCircle_mk_Ioo hl hr]
      · have hset : (fun α : AddCircle π ↦ framedLineDescend g e (x, α)) ⁻¹' E₀ = ∅ := by
          ext α
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          rintro ⟨⟨x', α'⟩, ⟨hx', _⟩, hEq⟩
          have hxeq : x = x' := congrArg Prod.fst ((framedLineDescend_bijective g e).1 hEq).symm
          rw [hxeq] at hx; exact hx hx'
        rw [hset, indicator_of_notMem hx, measure_empty]
    simp_rw [hpre]
    rw [lintegral_indicator isOpen_interior.measurableSet, setLIntegral_const]
  have hA_int : A (interior D) = A D := by
    apply le_antisymm (measure_mono interior_subset)
    calc A D ≤ A (interior D ∪ frontier D) := measure_mono fun x hx ↦ by
            by_cases hxi : x ∈ interior D
            · exact Or.inl hxi
            · exact Or.inr ⟨subset_closure hx, hxi⟩
      _ ≤ A (interior D) + A (frontier D) := measure_union_le _ _
      _ = A (interior D) := by rw [hb, add_zero]
  refine ⟨hfr_zero, ?_⟩
  have hmass_eq : (g.area.mass : ℝ) = (A).real univ := by
    rw [Measure.real_def, ← FiniteMeasure.ennreal_mass, ENNReal.coe_toReal]
  rw [Measure.real_def, hW_eq_E₀, hE₀_val,
    GrassmannianEquidistribution.SmoothMetric.areaProbability,
    FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero, smul_apply, hA_int,
    ENNReal.toReal_mul, ENNReal.toReal_ofReal (div_nonneg (sub_nonneg.mpr hl) Real.pi_pos.le),
    ENNReal.smul_def, smul_eq_mul, ENNReal.toReal_mul, ENNReal.coe_toReal, NNReal.coe_inv,
    hmass_eq, ← Measure.real_def]
  ring

/-- Step 3a: `ProjectedEquidistributed` implies weak convergence of the projected cumulative
period-weighted symmetrized orbital probabilities to `lineProbability g`. -/
private lemma tendsto_projected_weightedProbability
    (h : ProjectedEquidistributed a (lineProjection g) (lineProbability g)) :
    Tendsto (fun n : ℕ ↦
      (GrassmannianEquidistribution.weightedProbability (Finset.range (n + 1))
        (fun i ↦ (a i).period) (fun i _ ↦ (a i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (a i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (a i))).map (lineProjection g))
      atTop (𝓝 (lineProbability g)) := by
  let _ : CompactSpace Y := g.lines_compact
  rw [ProbabilityMeasure.tendsto_iff_forall_integral_tendsto]
  intro fb
  let F : C(Y, ℝ) := fb.toContinuousMap
  refine (h F).congr fun n ↦ ?_
  have hmap := GrassmannianEquidistribution.map_weightedProbability
    (Finset.range (n + 1)) (fun i ↦ (a i).period) (fun i _ ↦ (a i).period_pos.le)
    (Finset.sum_pos (fun i _ ↦ (a i).period_pos)
      (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
    (fun i ↦ symmetrizedOrbit (reversal g) (a i)) (lineProjection g).continuous.measurable
  change _ = ∫ y : Y, F y ∂(_ : Measure Y)
  rw [hmap, GrassmannianEquidistribution.integral_weightedProbability]
  congr 1
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  exact (GrassmannianEquidistribution.period_mul_integral_projection (reversal g) (a i)
    (lineProjection g) g.line_reverse F).symm

/-- GE-S1-disk. A framed continuity domain and any endpoint convention. -/
theorem diskLimit
    (h : ProjectedEquidistributed a (lineProjection g) (lineProbability g))
    (D : Set M) (hd : MeasurableSet D) (hb : A (frontier D) = 0)
    (l r : ℝ) (hl : l ≤ r) (hr : r-l ≤ π) (J : Set ℝ) (hj : Ioo l r ⊆ J) (hk : J ⊆ Icc l r) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ e : ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x,
      let H := fun q : M × ℝ ↦ lineProjection g (UnitTangent.framedDirection
        (I := IB) (M := M) ⟨q.1,e q.1⟩ q.2)
      ContinuousOn H (D ×ˢ univ) →
      let W := H '' (D ×ˢ J)
      Λ (frontier W) = 0 ∧ Tendsto (fun n : ℕ ↦
        (((fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n+1)) (fun i ↦ (a i).period)
        (fun i _ ↦ (a i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (a i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (a i))) n).map
          (lineProjection g) : Measure Y).real W)
        atTop (𝓝 ((A).real D * (r-l) / (π * (A).real univ))) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MetrizableSpace Y := lines_metrizable g
  let _ : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  intro e H hH W
  obtain ⟨hfr, hmass⟩ := lineProbability_frontier_and_mass g D hd hb l r hl hr J hj hk e hH
  refine ⟨hfr, ?_⟩
  rw [← hmass]
  have hweak := tendsto_projected_weightedProbability g a h
  have henn := ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto' hweak hfr
  exact (ENNReal.tendsto_toReal (measure_ne_top Λ W)).comp henn

end GrassmannianYangyang.Provider
