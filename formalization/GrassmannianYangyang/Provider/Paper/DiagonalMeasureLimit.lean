module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.GeodesicCurrent
public import GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.Lemma21
import GrassmannianYangyang.Frozen.Paper.EndpointCurrentContinuity
import GrassmannianYangyang.Frozen.Paper.AngularRigidity
import GrassmannianYangyang.Frozen.Paper.EmptyInteriorOfNonnegativeEuler
import GrassmannianYangyang.Frozen.Paper.PoincareDiskBoundary
import GrassmannianYangyang.Frozen.Paper.IntersectionFundamentalDomain
import GrassmannianYangyang.Frozen.Paper.EndpointCurrentRadon
import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.NNReal
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.MeasureTheory.Measure.Prokhorov
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

/-!
# Provider for `GE-S5-limit`: Every cluster equals unnormalized Liouville

Proves `GrassmannianYangyang.Provider.diagonalMeasureLimit` from `GE-L2.1`, `GE-L4.1`, `GE-P4.3`,
`GE-S6-empty`, `GE-S4-diskBoundary`, `GE-S4-domain`, and `GE-S4-radon`.
-/

@[expose] public noncomputable section

open Bundle Filter Manifold MeasureTheory Module Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped CompactlySupported ContDiff ENNReal Manifold NNReal TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v w

private abbrev limitDisk : Set ℂ := Metric.ball 0 1
private abbrev limitClosedDisk : Set ℂ := Metric.closedBall 0 1
private abbrev limitCircle : Set ℂ := Metric.sphere 0 1
private abbrev limitEndpointSpace : Type :=
  {q : ℂ × ℂ // ∃ u w : ℂ, ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = q}

private lemma limit_unordered_pair_eq {u₁ w₁ u₂ w₂ : ℂ}
    (hs : u₁ + w₁ = u₂ + w₂) (hp : u₁ * w₁ = u₂ * w₂) :
    (u₁ = u₂ ∧ w₁ = w₂) ∨ (u₁ = w₂ ∧ w₁ = u₂) := by
  have hprod : (u₁ - u₂) * (u₁ - w₂) = 0 := by
    calc (u₁ - u₂) * (u₁ - w₂)
        = u₁ * u₁ - (u₂ + w₂) * u₁ + u₂ * w₂ := by ring
      _ = u₁ * u₁ - (u₁ + w₁) * u₁ + u₁ * w₁ := by rw [hs, hp]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hprod with h1 | h2
  · left; have hu : u₁ = u₂ := sub_eq_zero.mp h1; exact ⟨hu, by linear_combination hs - hu⟩
  · right; have hu : u₁ = w₂ := sub_eq_zero.mp h2; exact ⟨hu, by linear_combination hs - hu⟩

private lemma limit_locallyCompactSpace_endpoint : LocallyCompactSpace limitEndpointSpace := by
  let S : Set (ℂ × ℂ) :=
    (fun p : limitCircle × limitCircle ↦ (p.1.val + p.2.val, p.1.val * p.2.val)) '' univ
  have hS_comp : IsCompact S := isCompact_univ.image
    (((continuous_subtypeVal.comp continuous_fst).add
      (continuous_subtypeVal.comp continuous_snd)).prodMk
      ((continuous_subtypeVal.comp continuous_fst).mul
        (continuous_subtypeVal.comp continuous_snd)))
  have : CompactSpace S := isCompact_iff_compactSpace.mp hS_comp
  let U : Set S := {x : S | x.val.1 ^ 2 ≠ 4 * x.val.2}
  have hUo : IsOpen U := isOpen_ne_fun
    ((continuous_fst.comp continuous_subtypeVal).pow 2)
    (continuous_const.mul (continuous_snd.comp continuous_subtypeVal))
  have : LocallyCompactSpace U := hUo.locallyCompactSpace
  have hqS : ∀ q : limitEndpointSpace, q.val ∈ S := fun q ↦ by
    obtain ⟨u, w, hu, hw, _, hq⟩ := q.property
    exact ⟨(⟨u, by simpa [limitCircle] using hu⟩, ⟨w, by simpa [limitCircle] using hw⟩),
      mem_univ _, hq⟩
  have hqU : ∀ q : limitEndpointSpace, (⟨q.val, hqS q⟩ : S) ∈ U := fun q heq ↦ by
    obtain ⟨u, w, _, _, hne, hq⟩ := q.property
    have hpair := Prod.mk.inj hq
    have hsq : (u - w) ^ 2 = 0 := by
      have h1 : (u + w) ^ 2 = 4 * (u * w) := by simpa [U, hpair.1, hpair.2] using heq
      linear_combination h1
    exact hne (sub_eq_zero.mp (sq_eq_zero_iff.mp hsq))
  have hxE : ∀ x : U,
      ∃ u w : ℂ, ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = x.val.val := fun x ↦ by
    obtain ⟨⟨u, w⟩, -, hq⟩ := x.val.property
    refine ⟨u.val, w.val, by simp [limitCircle],
      by simp [limitCircle], fun heq ↦ x.property ?_, hq⟩
    have hpair := Prod.mk.inj hq
    simp only [← hpair.1, ← hpair.2, heq]; ring
  let e : limitEndpointSpace ≃ₜ U :=
    { toFun := fun q ↦ ⟨⟨q.val, hqS q⟩, hqU q⟩
      invFun := fun x ↦ ⟨x.val.val, hxE x⟩
      left_inv := fun _ ↦ Subtype.ext rfl
      right_inv := fun _ ↦ Subtype.ext (Subtype.ext rfl)
      continuous_toFun :=
        (continuous_subtypeVal.subtype_mk hqS).subtype_mk hqU
      continuous_invFun :=
        (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk hxE }
  exact e.isClosedEmbedding.locallyCompactSpace

private def limitMapEndpointFun (φ : limitCircle ≃ₜ limitCircle) (q : limitEndpointSpace) :
    limitEndpointSpace :=
  let u : limitCircle := ⟨q.property.choose,
    by simpa [limitCircle] using q.property.choose_spec.choose_spec.1⟩
  let w : limitCircle := ⟨q.property.choose_spec.choose,
    by simpa [limitCircle] using q.property.choose_spec.choose_spec.2.1⟩
  ⟨((φ u).val + (φ w).val, (φ u).val * (φ w).val),
    ⟨(φ u).val, (φ w).val, by simp [limitCircle], by simp [limitCircle],
      fun hne ↦ q.property.choose_spec.choose_spec.2.2.1
        (congrArg Subtype.val (φ.injective (Subtype.ext hne))), rfl⟩⟩

private lemma limitMapEndpoint_apply_eq (φ : limitCircle ≃ₜ limitCircle)
    {u₁ w₁ u₂ w₂ : limitCircle}
    (h : (u₁.val + w₁.val, u₁.val * w₁.val) = (u₂.val + w₂.val, u₂.val * w₂.val)) :
    ((φ u₁).val + (φ w₁).val, (φ u₁).val * (φ w₁).val) =
      ((φ u₂).val + (φ w₂).val, (φ u₂).val * (φ w₂).val) := by
  have hpair := Prod.mk.inj h
  rcases limit_unordered_pair_eq hpair.1 hpair.2 with ⟨hu, hw⟩ | ⟨hu, hw⟩
  · rw [Subtype.ext hu, Subtype.ext hw]
  · rw [Subtype.ext hu, Subtype.ext hw, add_comm, mul_comm]

private lemma limitMapEndpointFun_val (φ : limitCircle ≃ₜ limitCircle) (u w : limitCircle)
    (q : limitEndpointSpace) (hq : q.val = (u.val + w.val, u.val * w.val)) :
    (limitMapEndpointFun φ q).val = ((φ u).val + (φ w).val, (φ u).val * (φ w).val) := by
  dsimp only [limitMapEndpointFun]
  exact limitMapEndpoint_apply_eq φ (q.property.choose_spec.choose_spec.2.2.2.trans hq)

private lemma continuous_limitMapEndpointFun (φ : limitCircle ≃ₜ limitCircle) :
    Continuous (limitMapEndpointFun φ) := by
  refine SeqContinuous.continuous fun x q hx ↦ ?_
  have hpick : ∀ n : ℕ, ∃ p : limitCircle × limitCircle,
      (p.1.val + p.2.val, p.1.val * p.2.val) = (x n).val := fun n ↦ by
    obtain ⟨u, w, hu, hw, _, hq⟩ := (x n).property
    exact ⟨(⟨u, by simpa [limitCircle] using hu⟩, ⟨w, by simpa [limitCircle] using hw⟩), hq⟩
  choose p hp using hpick
  refine tendsto_of_subseq_tendsto fun ns hns ↦ ?_
  obtain ⟨⟨u, w⟩, -, k, hk, hlim⟩ := isCompact_univ.tendsto_subseq (fun n ↦ mem_univ (p (ns n)))
  refine ⟨k, tendsto_subtype_rng.mpr ?_⟩
  have h1 : Tendsto (fun j ↦ (p (ns (k j))).1) atTop (𝓝 u) :=
    continuous_fst.continuousAt.tendsto.comp hlim
  have h2 : Tendsto (fun j ↦ (p (ns (k j))).2) atTop (𝓝 w) :=
    continuous_snd.continuousAt.tendsto.comp hlim
  have hpair_lim : Tendsto (fun j ↦ ((p (ns (k j))).1.val + (p (ns (k j))).2.val,
      (p (ns (k j))).1.val * (p (ns (k j))).2.val)) atTop (𝓝 (u.val + w.val, u.val * w.val)) :=
    ((continuous_subtypeVal.continuousAt.tendsto.comp h1).add
      (continuous_subtypeVal.continuousAt.tendsto.comp h2)).prodMk_nhds
      ((continuous_subtypeVal.continuousAt.tendsto.comp h1).mul
        (continuous_subtypeVal.continuousAt.tendsto.comp h2))
  have hx_sub : Tendsto (fun j ↦ (x (ns (k j))).val) atTop (𝓝 q.val) :=
    (continuous_subtypeVal.continuousAt.tendsto.comp hx).comp (hns.comp hk.tendsto_atTop)
  have hq_eq : q.val = (u.val + w.val, u.val * w.val) :=
    tendsto_nhds_unique hx_sub (by simpa only [hp] using hpair_lim)
  have hφ1 : Tendsto (fun j ↦ (φ (p (ns (k j))).1).val) atTop (𝓝 (φ u).val) :=
    (continuous_subtypeVal.comp φ.continuous).continuousAt.tendsto.comp h1
  have hφ2 : Tendsto (fun j ↦ (φ (p (ns (k j))).2).val) atTop (𝓝 (φ w).val) :=
    (continuous_subtypeVal.comp φ.continuous).continuousAt.tendsto.comp h2
  rw [limitMapEndpointFun_val φ u w q hq_eq]
  have hcongr : ∀ j, (limitMapEndpointFun φ (x (ns (k j)))).val =
      ((φ (p (ns (k j))).1).val + (φ (p (ns (k j))).2).val,
        (φ (p (ns (k j))).1).val * (φ (p (ns (k j))).2).val) := fun j ↦
    limitMapEndpointFun_val φ (p (ns (k j))).1 (p (ns (k j))).2 (x (ns (k j))) (hp (ns (k j))).symm
  simpa only [Function.comp_apply, hcongr] using (hφ1.add hφ2).prodMk_nhds (hφ1.mul hφ2)

private def limitInducedAction {Γ : Type*} [Group Γ]
    (boundary : Γ →* (limitCircle ≃ₜ limitCircle)) :
    Γ →* (limitEndpointSpace ≃ₜ limitEndpointSpace) where
  toFun δ :=
    { toFun := limitMapEndpointFun (boundary δ)
      invFun := limitMapEndpointFun (boundary δ⁻¹)
      left_inv := fun q ↦ Subtype.ext <| by
        obtain ⟨u, w, hu, hw, _, hq⟩ := q.property
        let u' : limitCircle := ⟨u, by simpa [limitCircle] using hu⟩
        let w' : limitCircle := ⟨w, by simpa [limitCircle] using hw⟩
        have h1 := limitMapEndpointFun_val (boundary δ) u' w' q hq.symm
        have h2 := limitMapEndpointFun_val (boundary δ⁻¹) (boundary δ u') (boundary δ w')
          (limitMapEndpointFun (boundary δ) q) h1
        have hcancel : ∀ z : limitCircle, boundary δ⁻¹ (boundary δ z) = z := fun z ↦ by
          have h1' : boundary δ⁻¹ * boundary δ = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
          have := Homeomorph.ext_iff.mp h1' z; simp
        simpa [hcancel, u', w', hq] using h2
      right_inv := fun q ↦ Subtype.ext <| by
        obtain ⟨u, w, hu, hw, _, hq⟩ := q.property
        let u' : limitCircle := ⟨u, by simpa [limitCircle] using hu⟩
        let w' : limitCircle := ⟨w, by simpa [limitCircle] using hw⟩
        have h1 := limitMapEndpointFun_val (boundary δ⁻¹) u' w' q hq.symm
        have h2 := limitMapEndpointFun_val (boundary δ) (boundary δ⁻¹ u') (boundary δ⁻¹ w')
          (limitMapEndpointFun (boundary δ⁻¹) q) h1
        have hcancel : ∀ z : limitCircle, boundary δ (boundary δ⁻¹ z) = z := fun z ↦ by
          have h1' : boundary δ * boundary δ⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
          have := Homeomorph.ext_iff.mp h1' z; simp
        simpa [hcancel, u', w', hq] using h2
      continuous_toFun := continuous_limitMapEndpointFun (boundary δ)
      continuous_invFun := continuous_limitMapEndpointFun (boundary δ⁻¹) }
  map_one' := Homeomorph.ext fun q ↦ Subtype.ext <| by
    obtain ⟨u, w, hu, hw, _, hq⟩ := q.property
    let u' : limitCircle := ⟨u, by simpa [limitCircle] using hu⟩
    let w' : limitCircle := ⟨w, by simpa [limitCircle] using hw⟩
    simpa [u', w', hq] using limitMapEndpointFun_val (boundary 1) u' w' q hq.symm
  map_mul' δ₁ δ₂ := Homeomorph.ext fun q ↦ Subtype.ext <| by
    obtain ⟨u, w, hu, hw, _, hq⟩ := q.property
    let u' : limitCircle := ⟨u, by simpa [limitCircle] using hu⟩
    let w' : limitCircle := ⟨w, by simpa [limitCircle] using hw⟩
    have h1 := limitMapEndpointFun_val (boundary (δ₁ * δ₂)) u' w' q hq.symm
    have h2 := limitMapEndpointFun_val (boundary δ₂) u' w' q hq.symm
    have h3 := limitMapEndpointFun_val (boundary δ₁) (boundary δ₂ u') (boundary δ₂ w')
      (limitMapEndpointFun (boundary δ₂) q) h2
    have hmul : ∀ z : limitCircle, boundary (δ₁ * δ₂) z = boundary δ₁ (boundary δ₂ z) := fun z ↦ by
      rw [map_mul]; rfl
    rw [hmul, hmul] at h1
    exact h1.trans h3.symm

private lemma recover_deck_boundary_domain
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (hAux : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ limitDisk),
      (∀ x y : UniversalCover o, let z : ℂ := (e x).val; let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal
          (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∃ (deck : FundamentalGroup M o →* (limitClosedDisk ≃ₜ limitClosedDisk))
        (boundary : FundamentalGroup M o →* (limitCircle ≃ₜ limitCircle))
        (action₀ : FundamentalGroup M o →* (limitEndpointSpace ≃ₜ limitEndpointSpace)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) ∧
        (∀ (δ : FundamentalGroup M o) (z : limitCircle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) ∧
        (∀ (δ : FundamentalGroup M o) (u w : limitCircle) (q : limitEndpointSpace),
          q.val = (u.val + w.val, u.val * w.val) →
            (action₀ δ q).val = ((boundary δ u).val + (boundary δ w).val,
              (boundary δ u).val * (boundary δ w).val)) ∧
        Nonempty {S : Set (limitEndpointSpace × limitEndpointSpace) //
          MeasurableSet S ∧ S ⊆ (currentIntersection action₀).1 ∧
          ∀ q ∈ (currentIntersection action₀).1, ∃! z, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action₀ δ q.1, action₀ δ q.2)} := by
  intro e hdist
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨hAux.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    Bundle.instIsContMDiffRiemannianBundle hAux
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(hAux.universalCover o).toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B
      (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    Bundle.instIsContMDiffRiemannianBundle (hAux.universalCover o)
  let hpq : IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o) :=
    UniversalCover.isQuotientCoveringMap
  have hlocal : IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) (UniversalCover.proj (x₀ := o)) :=
    hAux.isLocalRiemannianIsometry_universalCoverProj o
  have hdeck_edist : ∀ (a : FundamentalGroup M o) (x y : UniversalCover o),
      riemannianEDist 𝓘(ℝ, B) (a • x) (a • y) = riemannianEDist 𝓘(ℝ, B) x y := fun a x y ↦ by
    simpa using (hpq.deckIsometry hlocal a).riemannianEDist_eq x y
  let conjPerm : FundamentalGroup M o →* Equiv.Perm limitDisk :=
    { toFun := fun a ↦ e.toEquiv.symm.trans ((MulAction.toPerm a).trans e.toEquiv)
      map_one' := by ext z; simp
      map_mul' := fun a b ↦ by ext z; simp [mul_smul] }
  have hpres : ∀ (a : FundamentalGroup M o) (z w : limitDisk),
      2 * Real.arsinh (‖(conjPerm a z).val - (conjPerm a w).val‖ /
        Real.sqrt ((1 - ‖(conjPerm a z).val‖ ^ 2) * (1 - ‖(conjPerm a w).val‖ ^ 2))) =
      2 * Real.arsinh (‖z.val - w.val‖ /
        Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2))) := fun a z w ↦ by
    have hnn : ∀ u v : limitDisk, 0 ≤ 2 * Real.arsinh (‖u.val - v.val‖ /
        Real.sqrt ((1 - ‖u.val‖ ^ 2) * (1 - ‖v.val‖ ^ 2))) := fun u v ↦
      mul_nonneg zero_le_two (Real.arsinh_nonneg_iff.mpr (by positivity))
    have heq := hdeck_edist a (e.symm z) (e.symm w)
    rw [hdist (a • e.symm z) (a • e.symm w), hdist (e.symm z) (e.symm w)] at heq
    simp only [Homeomorph.apply_symm_apply] at heq
    exact (ENNReal.ofReal_eq_ofReal_iff (hnn _ _) (hnn _ _)).mp heq
  obtain ⟨⟨deck, boundary⟩, ⟨hext, hbd⟩, _⟩ :=
    (GrassmannianYangyang.poincareDiskBoundary (Γ := FundamentalGroup M o)).2 conjPerm hpres
  have hdeckE : ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
      (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val = (e (δ • x)).val :=
    fun δ x ↦ by simpa [conjPerm] using (hext δ).1 (e x)
  let action₀ := limitInducedAction boundary
  have hact : ∀ (δ : FundamentalGroup M o) (u w : limitCircle) (q : limitEndpointSpace),
      q.val = (u.val + w.val, u.val * w.val) →
        (action₀ δ q).val = ((boundary δ u).val + (boundary δ w).val,
          (boundary δ u).val * (boundary δ w).val) :=
    fun δ u w q hq ↦ limitMapEndpointFun_val (boundary δ) u w q hq
  obtain ⟨hDom, _⟩ := GrassmannianYangyang.intersectionFundamentalDomain hAux o e hdist
    deck boundary action₀ hdeckE hbd hact
  exact ⟨deck, boundary, action₀, hdeckE, hbd, hact, hDom⟩

private lemma finiteMeasure_map_map {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (ν : FiniteMeasure α) {f : α → β} {g : β → γ} (hg : Measurable g) (hf : Measurable f) :
    (ν.map f).map g = ν.map (g ∘ f) := by
  apply FiniteMeasure.toMeasure_injective
  rw [FiniteMeasure.toMeasure_map, FiniteMeasure.toMeasure_map, FiniteMeasure.toMeasure_map,
    Measure.map_map hg hf]

private lemma radial_trans
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (h₁ h₂ h₃ : SmoothMetric B M) (z : UnitSphere h₁) :
    radial h₂ h₃ (radial h₁ h₂ z) = radial h₁ h₃ z := by
  let a := (Real.sqrt (h₂.inner z.val.proj z.val.snd z.val.snd))⁻¹
  have ha : 0 < a := inv_pos.mpr (Real.sqrt_pos.mpr (h₂.pos _ _ (h₁.unit_ne_zero z)))
  apply Subtype.ext
  apply TotalSpace.mk_inj.mpr
  change (Real.sqrt (h₃.inner z.val.proj (a • z.val.snd) (a • z.val.snd)))⁻¹ • (a • z.val.snd) =
    (Real.sqrt (h₃.inner z.val.proj z.val.snd z.val.snd))⁻¹ • z.val.snd
  rw [h₃.fiber_square_smul, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq ha.le, mul_inv, smul_smul]
  congr 1; field_simp [ha.ne']

private lemma vague_unique_of_regular
    {Γ : Type w} [Group Γ] (action : Γ →* (limitEndpointSpace ≃ₜ limitEndpointSpace))
    {α : ℕ → Measure limitEndpointSpace} {β C : Measure limitEndpointSpace}
    (hβ : β.Regular) (hC : C.Regular)
    (h1 : @Tendsto ℕ (Measure limitEndpointSpace) α atTop
      (@nhds _ (geodesicCurrents action).2 β))
    (h2 : @Tendsto ℕ (Measure limitEndpointSpace) α atTop
      (@nhds _ (geodesicCurrents action).2 C)) :
    β = C := by
  let _ : TopologicalSpace (Measure limitEndpointSpace) := (geodesicCurrents action).2
  have : LocallyCompactSpace limitEndpointSpace := limit_locallyCompactSpace_endpoint
  have : β.Regular := hβ
  have : C.Regular := hC
  refine Measure.ext_of_integral_eq_on_compactlySupported fun f ↦ ?_
  have hev : Continuous (fun μ : Measure limitEndpointSpace ↦ ∫ x, f x ∂μ) :=
    (continuous_apply f).comp
      (continuous_induced_dom (f := fun μ (g : limitEndpointSpace →C_c ℝ) ↦ ∫ x, g x ∂μ))
  exact tendsto_nhds_unique (hev.continuousAt.tendsto.comp h1) (hev.continuousAt.tendsto.comp h2)

private lemma finiteMeasure_subseq_compact
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M]
    (r : SmoothMetric B M) (μ : ℕ → FiniteMeasure (UnitSphere r)) {L : ℝ≥0} (hL : L ≠ 0)
    (hmass : Tendsto (fun n ↦ (μ n).mass) atTop (𝓝 L)) :
    ∀ ns : ℕ → ℕ, Tendsto ns atTop atTop →
      ∃ (k : ℕ → ℕ) (μs : FiniteMeasure (UnitSphere r)),
        StrictMono k ∧ Tendsto (fun j ↦ μ (ns (k j))) atTop (𝓝 μs) := by
  have _ : MetrizableSpace (UnitSphere r) := r.sphereMetrizable
  have _ : Nonempty (UnitSphere r) := by
    obtain ⟨n, hn⟩ := (hmass.eventually (isOpen_ne.mem_nhds hL)).exists
    by_contra hempty
    rw [not_nonempty_iff] at hempty
    have hzero : (μ n : Measure (UnitSphere r)) = 0 := Measure.eq_zero_of_isEmpty _
    exact hn (by
      apply ENNReal.coe_injective
      rw [FiniteMeasure.ennreal_mass, hzero]; rfl)
  intro ns hns
  let p : ℕ → ProbabilityMeasure (UnitSphere r) := fun n ↦ (μ (ns n)).normalize
  obtain ⟨q, -, k, hk, hq⟩ := isCompact_univ.tendsto_subseq (fun n ↦ mem_univ (p n))
  refine ⟨k, L • q.toFiniteMeasure, hk, ?_⟩
  have hsub : Tendsto (ns ∘ k) atTop atTop := hns.comp hk.tendsto_atTop
  have hm : Tendsto (fun j ↦ (μ (ns (k j))).mass) atTop (𝓝 L) := hmass.comp hsub
  have hq_fin : Tendsto (fun j ↦ (p (k j)).toFiniteMeasure) atTop (𝓝 q.toFiniteMeasure) :=
    ((ProbabilityMeasure.toFiniteMeasure_isEmbedding (UnitSphere r)).continuous.tendsto q).comp hq
  have hsmul : Tendsto (fun j ↦ (μ (ns (k j))).mass • (p (k j)).toFiniteMeasure) atTop
      (𝓝 (L • q.toFiniteMeasure)) := hm.smul hq_fin
  refine hsmul.congr' ?_
  have hne : ∀ᶠ j in atTop, (μ (ns (k j))).mass ≠ 0 :=
    hm.eventually (isOpen_ne.mem_nhds hL)
  filter_upwards [hne] with j hj
  have hμne : μ (ns (k j)) ≠ 0 := (FiniteMeasure.mass_ne_zero_iff (μ := μ (ns (k j)))).mp hj
  change (μ (ns (k j))).mass • (μ (ns (k j))).normalize.toFiniteMeasure = μ (ns (k j))
  apply FiniteMeasure.toMeasure_injective
  rw [FiniteMeasure.toMeasure_smul, ProbabilityMeasure.toMeasure_comp_toFiniteMeasure_eq_toMeasure,
    (μ (ns (k j))).toMeasure_normalize_eq_of_ne_zero hμne, smul_smul, mul_inv_cancel₀ hj, one_smul]

private lemma cluster_invariance
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (r g : SmoothMetric B M) (h : ℕ → SmoothMetric B M) (ht : Tendsto h atTop (𝓝 g))
    (ν : ∀ n : ℕ, FiniteMeasure (UnitSphere (h n))) (μs : FiniteMeasure (UnitSphere r))
    (hν_rev : ∀ n, (ν n).map (reversal (h n)) = ν n)
    (hν_flow : ∀ n t, (ν n).map (geodesicFlow (h n) t) = ν n)
    (hArea : Tendsto (fun n : ℕ ↦ (ν n).map (baseProjection (h n))) atTop (𝓝 (area g)))
    (hμ : Tendsto (fun n : ℕ ↦ (ν n).map (radial (h n) r)) atTop (𝓝 μs)) :
    let νs : FiniteMeasure (UnitSphere g) := μs.map (radial r g)
    Tendsto (fun n ↦ (ν n).map (radial (h n) g)) atTop (𝓝 νs) ∧
      (νs : Measure (UnitSphere g)).map (baseProjection g) = (area g : Measure M) ∧
      (νs : Measure (UnitSphere g)).map (reversal g) = (νs : Measure (UnitSphere g)) ∧
      ∀ t, (νs : Measure (UnitSphere g)).map (geodesicFlow g t) =
        (νs : Measure (UnitSphere g)) := by
  have hL21 := (GrassmannianYangyang.lemma21WeakLimitsClosedGraph r).1 g h
    (fun n ↦ (ν n).map (radial (h n) r)) μs ht hμ
  have hbase_eq : ∀ n, ((ν n).map (radial (h n) r)).map (baseProjection r) =
      (ν n).map (baseProjection (h n)) := fun n ↦ by
    rw [finiteMeasure_map_map _ (baseProjection r).continuous.measurable
      (radial (h n) r).continuous.measurable]
    rfl
  have hμ_base : μs.map (baseProjection r) = area g :=
    tendsto_nhds_unique hL21.1 (by simpa only [hbase_eq] using hArea)
  have hμ_rev : μs.map (reversal r) = μs := hL21.2.2 fun n ↦ by
    rw [finiteMeasure_map_map _ (reversal r).continuous.measurable
      (radial (h n) r).continuous.measurable]
    have hcomm : (reversal r : UnitSphere r → UnitSphere r) ∘ radial (h n) r =
        radial (h n) r ∘ reversal (h n) := funext fun z ↦ ((h n).radial_reverse r z).symm
    rw [hcomm, ← finiteMeasure_map_map _ (radial (h n) r).continuous.measurable
      (reversal (h n)).continuous.measurable, hν_rev n]
  have hμ_flow : ∀ t, μs.map ((radial g r).conjFlow (geodesicFlow g) t) = μs :=
    hL21.2.1 fun t n ↦ by
      have hm1 : Measurable (((radial (h n) r).conjFlow (geodesicFlow (h n))).toFun t) :=
        (((radial (h n) r).conjFlow (geodesicFlow (h n))).continuous
          continuous_const continuous_id).measurable
      have hm2 : Measurable ((geodesicFlow (h n)).toFun t) :=
        ((geodesicFlow (h n)).continuous continuous_const continuous_id).measurable
      rw [finiteMeasure_map_map _ hm1 (radial (h n) r).continuous.measurable]
      have hcomm : ((radial (h n) r).conjFlow (geodesicFlow (h n)) t) ∘ radial (h n) r =
          radial (h n) r ∘ geodesicFlow (h n) t := funext fun z ↦ by
        simp only [Function.comp_apply, Homeomorph.conjFlow_apply, Homeomorph.symm_apply_apply]
      rw [hcomm, ← finiteMeasure_map_map _ (radial (h n) r).continuous.measurable hm2, hν_flow n t]
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hcont := (FiniteMeasure.continuous_map (radial r g).continuous).tendsto μs |>.comp hμ
    refine hcont.congr fun n ↦ ?_
    change ((ν n).map (radial (h n) r)).map (radial r g) = _
    rw [finiteMeasure_map_map _ (radial r g).continuous.measurable
      (radial (h n) r).continuous.measurable]
    congr 1; funext z; exact radial_trans (h n) r g z
  · rw [← FiniteMeasure.toMeasure_map (μs.map (radial r g)) (baseProjection g)]
    have h1 : (μs.map (radial r g)).map (baseProjection g) = μs.map (baseProjection r) := by
      rw [finiteMeasure_map_map _ (baseProjection g).continuous.measurable
        (radial r g).continuous.measurable]
      rfl
    rw [h1, hμ_base]
  · rw [← FiniteMeasure.toMeasure_map (μs.map (radial r g)) (reversal g)]
    congr 1
    rw [finiteMeasure_map_map _ (reversal g).continuous.measurable
      (radial r g).continuous.measurable]
    have hcomm : (reversal g : UnitSphere g → UnitSphere g) ∘ radial r g =
        radial r g ∘ reversal r := funext fun z ↦ (r.radial_reverse g z).symm
    rw [hcomm, ← finiteMeasure_map_map _ (radial r g).continuous.measurable
      (reversal r).continuous.measurable, hμ_rev]
  · intro t
    rw [← FiniteMeasure.toMeasure_map (μs.map (radial r g)) (geodesicFlow g t)]
    congr 1
    have hmg : Measurable ((geodesicFlow g).toFun t) :=
      ((geodesicFlow g).continuous continuous_const continuous_id).measurable
    have hmc : Measurable (((radial g r).conjFlow (geodesicFlow g)).toFun t) :=
      (((radial g r).conjFlow (geodesicFlow g)).continuous
        continuous_const continuous_id).measurable
    rw [finiteMeasure_map_map _ hmg (radial r g).continuous.measurable]
    have hcomm : geodesicFlow g t ∘ radial r g =
        radial r g ∘ (radial g r).conjFlow (geodesicFlow g) t := funext fun z ↦ by
      simp only [Function.comp_apply, Homeomorph.conjFlow_apply]
      exact (g.radialMap_inverse r _).symm
    rw [hcomm, ← finiteMeasure_map_map _ (radial r g).continuous.measurable hmc, hμ_flow t]

private lemma cluster_eq_unnormalizedLiouville
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    {Γ : Type w} [Group Γ] (r g hAux : SmoothMetric B M) (o : M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (h : ℕ → SmoothMetric B M) (hh : ∀ n : ℕ, h n ∈ interior {k | NoConjugatePoints k})
    (ht : Tendsto h atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ limitDisk) (p : C(limitDisk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o, let z : ℂ := (e x).val; let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal
          (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (action : Γ →* (limitEndpointSpace ≃ₜ limitEndpointSpace)),
        letI : TopologicalSpace (Measure limitEndpointSpace) := (geodesicCurrents action).2
        ∀ (ν : ∀ n : ℕ, FiniteMeasure (UnitSphere (h n)))
          (α : ℕ → Measure limitEndpointSpace) (C : Measure limitEndpointSpace)
          (μs : FiniteMeasure (UnitSphere r)),
          (∀ n : ℕ, (endpointCurrent (h n) p hp).2.2 (ν n) (α n)) →
          Tendsto (fun n : ℕ ↦ (ν n).map (baseProjection (h n))) atTop (𝓝 (area g)) →
          liouvilleCurrent g p hp C → Tendsto α atTop (𝓝 C) →
          Tendsto (fun n : ℕ ↦ (ν n).map (radial (h n) r)) atTop (𝓝 μs) →
          μs = (unnormalizedLiouville g).map (radial g r) := by
  intro e p hp hpe hdist action ν α C μs hEnd hArea hC hα hμ
  have : Nonempty M := ⟨o⟩
  have hχ : surfaceEuler B M < 0 := by
    by_contra hge; push Not at hge
    have hempty := GrassmannianYangyang.emptyInteriorOfNonnegativeEuler (B := B) (M := M) hge
    rw [hempty] at hg; exact hg
  have hν_rev : ∀ n, (ν n).map (reversal (h n)) = ν n := fun n ↦
    FiniteMeasure.toMeasure_injective (by
      rw [FiniteMeasure.toMeasure_map]; exact (hEnd n).2.1)
  have hν_flow : ∀ n t, (ν n).map (geodesicFlow (h n) t) = ν n := fun n t ↦
    FiniteMeasure.toMeasure_injective (by
      rw [FiniteMeasure.toMeasure_map]; exact (hEnd n).2.2.1 t)
  obtain ⟨hrad_lim, hνs_base, hνs_rev, hνs_flow⟩ :=
    cluster_invariance r g h ht ν μs hν_rev hν_flow hArea hμ
  let νs : FiniteMeasure (UnitSphere g) := μs.map (radial r g)
  obtain ⟨deck, boundary, action₀, hdeckE, hdeckB, hact, ⟨D⟩⟩ :=
    recover_deck_boundary_domain hAux o e hdist
  have hRad := (GrassmannianYangyang.endpointCurrentRadon g hAux (interior_subset hg) o
    e p hp hpe hdist deck boundary action₀ hdeckE hdeckB hact).2
  obtain ⟨⟨β, hβ_end⟩, hβ_mem⟩ := hRad νs hνs_rev hνs_flow
  have hC_mem : C ∈ (geodesicCurrents action₀).1 :=
    (hRad (unnormalizedLiouville g) hC.2.1 hC.2.2.1).2 C hC
  have hL41 := (GrassmannianYangyang.endpointCurrentContinuity g hAux o h (interior_subset hg)
    (fun n ↦ interior_subset (hh n)) ht e p hp hpe hdist action).1 ν νs hν_rev hν_flow hrad_lim
  have hβ_eq_C : β = C :=
    vague_unique_of_regular action (hβ_mem β hβ_end).1 hC_mem.1 (hL41.2.2 α β hEnd hβ_end) hα
  have hνs_eq : νs = unnormalizedLiouville g :=
    (GrassmannianYangyang.angularRigidity g hAux hχ (interior_subset hg) o e p hp hpe hdist
      deck boundary action₀ hdeckE hdeckB hact D νs hνs_rev hνs_flow hνs_base
      ⟨C, hC_mem⟩ (hβ_eq_C ▸ hβ_end)).2 hC
  rw [← hνs_eq]
  dsimp only [νs]
  rw [finiteMeasure_map_map _ (radial g r).continuous.measurable
    (radial r g).continuous.measurable]
  have hid : (radial g r : UnitSphere g → UnitSphere r) ∘ radial r g = id :=
    funext fun z ↦ r.radialMap_inverse g z
  rw [hid]
  exact FiniteMeasure.toMeasure_injective (by rw [FiniteMeasure.toMeasure_map, Measure.map_id])

/-- Provider proof for `GE-S5-limit` (`GrassmannianYangyang.diagonalMeasureLimit`). -/
theorem diagonalMeasureLimit
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    {Γ : Type w} [Group Γ] (r g hAux : SmoothMetric B M) (o : M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (h : ℕ → SmoothMetric B M)
    (hh : ∀ n : ℕ, h n ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (ht : Tendsto h atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ u w : ℂ, ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o, let z : ℂ := (e x).val; let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal
          (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (action : Γ →* (E ≃ₜ E)),
        letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
        ∀ (ν : ∀ n : ℕ, FiniteMeasure (UnitSphere (h n)))
          (α : ℕ → Measure E) (C : Measure E),
          (∀ n : ℕ, (endpointCurrent (h n) p hp).2.2 (ν n) (α n)) →
          Tendsto (fun n : ℕ ↦ (ν n).map (baseProjection (h n))) atTop (𝓝 (area g)) →
          liouvilleCurrent g p hp C → Tendsto α atTop (𝓝 C) →
          Tendsto (fun n : ℕ ↦ (ν n).map (radial (h n) r)) atTop
            (𝓝 ((unnormalizedLiouville g).map (radial g r))) := by
  intro _ _ e p hp hpe hdist action ν α C hEnd hArea hC hα
  have : Nonempty M := ⟨o⟩
  have hmass_eq : ∀ n, ((ν n).map (radial (h n) r)).mass =
      ((ν n).map (baseProjection (h n))).mass := fun n ↦ by
    apply ENNReal.coe_injective
    rw [FiniteMeasure.ennreal_mass, FiniteMeasure.ennreal_mass,
      FiniteMeasure.toMeasure_map, FiniteMeasure.toMeasure_map,
      Measure.map_apply (radial (h n) r).continuous.measurable MeasurableSet.univ,
      Measure.map_apply (baseProjection (h n)).continuous.measurable MeasurableSet.univ]
    rfl
  have hmass : Tendsto (fun n ↦ ((ν n).map (radial (h n) r)).mass) atTop (𝓝 (area g).mass) := by
    have h0 : Tendsto (fun n ↦ ((ν n).map (baseProjection (h n))).mass) atTop
        (𝓝 (area g).mass) := (FiniteMeasure.continuous_mass.tendsto (area g)).comp hArea
    exact h0.congr fun n ↦ (hmass_eq n).symm
  have hLne : (area g).mass ≠ 0 :=
    (FiniteMeasure.mass_ne_zero_iff (μ := area g)).mpr g.area_ne_zero
  refine tendsto_of_subseq_tendsto fun ns hns ↦ ?_
  obtain ⟨k, μs, hk, hlim⟩ := finiteMeasure_subseq_compact r
    (fun n ↦ (ν n).map (radial (h n) r)) hLne hmass ns hns
  have hsub_tend : Tendsto (ns ∘ k) atTop atTop := hns.comp hk.tendsto_atTop
  have heq : μs = (unnormalizedLiouville g).map (radial g r) :=
    cluster_eq_unnormalizedLiouville r g hAux o hg (h ∘ ns ∘ k) (fun j ↦ hh (ns (k j)))
      (ht.comp hsub_tend) e p hp hpe hdist action (fun j ↦ ν (ns (k j))) (α ∘ ns ∘ k) C μs
      (fun j ↦ hEnd (ns (k j))) (hArea.comp hsub_tend) hC (hα.comp hsub_tend) hlim
  exact ⟨k, heq ▸ hlim⟩

end GrassmannianYangyang.Provider
