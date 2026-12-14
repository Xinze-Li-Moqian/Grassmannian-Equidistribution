module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.Represents
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.LengthLift
import TauCeti.Geometry.Manifold.Riemannian.Covering.Complete
import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Corner
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Minimizing
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Exponential
import TauCeti.Geometry.Manifold.Topology

/-!
# Existence in a nontrivial free homotopy class (`GE-S5-exist`)

Native provider for `GrassmannianYangyang.classMinimizer`: realizes every deck displacement on
`UniversalCover o` by a projected unit-speed geodesic loop, minimizes return time over the compact
set of unit tangent vectors and bounded times realizing monodromy `δ`, bounds piecewise-`C¹`
competitors below by `T` via `exists_displacement_le_length`, and rules out a corner at the seam
via `dist_riemannianExp_lt_norm_add_norm`.
-/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open GrassmannianEquidistribution (HasMonodromy)
open scoped ContDiff ENNReal Manifold TauCeti TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

section Helpers

variable {X : Type*} [MetricSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X]
  [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) X]
  {G : Type*} [Group G] [MulAction G X] {q : X → M} {δ : G}

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] [IsRiemannianManifold 𝓘(ℝ, B) X] in
private lemma lift_unit_geodesic (g : SmoothMetric B M)
    (hq : IsCoveringMap q)
    (hi : letI : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
      IsLocalRiemannianIsometry IB IB q)
    (z : g.Sphere) {x : X} (hx : q x = z.val.proj) :
    ∃ u : TangentSpace IB x, ‖u‖ = 1 ∧
      ∀ t : ℝ, q (riemannianExp IB X x (t • u)) = g.base (g.flow t z) := by
  let _ : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
  rcases z with ⟨⟨p, v⟩, hv⟩
  change q x = p at hx
  subst p
  obtain ⟨u, hu⟩ := hi.mfderiv_surjective x v
  have hcomp : IsGeodesicallyCompleteAt IB X x :=
    hi.isGeodesicallyCompleteAt_of_isCoveringMap hq
      (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (q x))
  refine ⟨u, by rw [← hi.norm_mfderiv x u, hu]; exact hv, fun t ↦ ?_⟩
  change q (riemannianExp IB X x (t • u)) = (GrassmannianEquidistribution.UnitTangent.flow IB M t
    ⟨TotalSpace.mk' B (q x) v, hv⟩).val.proj
  rw [← hi.riemannianExp_mfderiv hcomp, map_smul, hu, riemannianExp_smul,
    GrassmannianEquidistribution.UnitTangent.velocity_lift]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private lemma exists_displacement_loop (g : SmoothMetric B M)
    (hq : IsQuotientCoveringMap q G)
    (hi : letI : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
      IsLocalRiemannianIsometry IB IB q)
    (hd : δ ≠ 1) (x : X) :
    ∃ z : g.Sphere,
      HasMonodromy q δ (fun t ↦ g.base (g.flow (t.val * dist x (δ • x)) z)) := by
  let _ : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
  have hcomp : IsGeodesicallyCompleteAt IB X x :=
    hi.isGeodesicallyCompleteAt_of_isCoveringMap hq.isCoveringMap
      (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (q x))
  have hdom : expDomain IB X x = univ := expDomain_eq_univ_iff.mpr hcomp
  have hne : x ≠ δ • x := by
    have _ := hq.isCancelSMul
    exact fun h ↦ hd (IsCancelSMul.right_cancel _ _ x (h.symm.trans (one_smul _ _).symm))
  obtain ⟨v, hv, hdist⟩ := exists_riemannianExp_eq_and_norm_eq_dist hdom (δ • x)
  have hv0 : ‖v‖ ≠ 0 := by rw [hdist]; exact (dist_pos.mpr hne).ne'
  let u : TangentSpace IB x := ‖v‖⁻¹ • v
  have hu : ‖u‖ = 1 := by
    simp only [u, norm_smul, norm_inv, Real.norm_of_nonneg (norm_nonneg v), inv_mul_cancel₀ hv0]
  let z : g.Sphere := ⟨TotalSpace.mk' B (q x) (mfderiv IB IB q x u),
    (hi.norm_mfderiv x u).trans hu⟩
  have hexp : Continuous (riemannianExp IB X x) := by
    rw [← continuousOn_univ, ← hdom]
    exact continuousOn_riemannianExp x
  let l : C(unitInterval, X) :=
    ⟨fun t ↦ riemannianExp IB X x ((t.val * ‖v‖) • u),
      hexp.comp ((continuous_subtypeVal.mul continuous_const).smul continuous_const)⟩
  refine ⟨z, l, funext fun t ↦ ?_, ?_⟩
  · change q (riemannianExp IB X x ((t.val * ‖v‖) • u)) =
      (GrassmannianEquidistribution.UnitTangent.flow IB M (t.val * dist x (δ • x)) z).val.proj
    rw [← hi.riemannianExp_mfderiv hcomp, map_smul, riemannianExp_smul, hdist,
      GrassmannianEquidistribution.UnitTangent.velocity_lift]
  · change riemannianExp IB X x (((1 : unitInterval).val * ‖v‖) • u) =
      δ • riemannianExp IB X x (((0 : unitInterval).val * ‖v‖) • u)
    simp [u, smul_inv_smul₀ hv0, hv]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private lemma exists_min_displacement_loop (g : SmoothMetric B M) [Nonempty X]
    (hq : IsQuotientCoveringMap q G)
    (hi : letI : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
      IsLocalRiemannianIsometry IB IB q)
    (hd : δ ≠ 1) :
    ∃ (z : g.Sphere) (T : ℝ), 0 < T ∧
      HasMonodromy q δ (fun t ↦ g.base (g.flow (t.val * T) z)) ∧
      ∀ x : X, T ≤ dist x (δ • x) := by
  have _ : CompactSpace g.Sphere := g.sphere_compact
  let a : X := Classical.arbitrary X
  let R : ℝ := dist a (δ • a)
  let f : unitInterval → g.Sphere × ℝ → M := fun t p ↦ g.base (g.flow (t.val * p.2) p.1)
  have hf : Continuous (Function.uncurry f) :=
    g.base.continuous.comp (g.flow.continuous
      ((continuous_subtypeVal.comp continuous_fst).mul (continuous_snd.comp continuous_snd))
      (continuous_fst.comp continuous_snd))
  let S : Set (g.Sphere × ℝ) :=
    (univ ×ˢ Icc (0 : ℝ) R) ∩ {p | HasMonodromy q δ (fun t ↦ f t p)}
  have hS : IsCompact S :=
    (isCompact_univ.prod isCompact_Icc).inter_right (HasMonodromy.isClosed hq hf δ)
  obtain ⟨za, hza⟩ := exists_displacement_loop g hq hi hd a
  have hne : S.Nonempty := ⟨(za, R), ⟨mem_univ _, dist_nonneg, le_rfl⟩, hza⟩
  obtain ⟨⟨z, T⟩, ⟨⟨-, ⟨hT0, hTR⟩⟩, hm⟩, hmin⟩ :=
    hS.exists_isMinOn hne continuous_snd.continuousOn
  change 0 ≤ T at hT0
  change T ≤ R at hTR
  change HasMonodromy q δ (fun t ↦ g.base (g.flow (t.val * T) z)) at hm
  refine ⟨z, T, hT0.lt_of_ne ?_, hm, fun x ↦ ?_⟩
  · rintro rfl
    simp only [mul_zero, Flow.map_zero_apply] at hm
    exact HasMonodromy.ne_const hq hd hm
  · rcases le_total (dist x (δ • x)) R with hle | hge
    · obtain ⟨u, hu⟩ := exists_displacement_loop g hq hi hd x
      exact hmin
        (show (u, dist x (δ • x)) ∈ S from ⟨⟨mem_univ _, dist_nonneg, hle⟩, hu⟩)
    · exact hTR.trans hge

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private lemma periodic_of_min_displacement (g : SmoothMetric B M)
    (hq : IsQuotientCoveringMap q G)
    (hi : letI : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
      IsLocalRiemannianIsometry IB IB q)
    {z : g.Sphere} {T : ℝ} (hT : 0 < T)
    (hm : HasMonodromy q δ (fun t ↦ g.base (g.flow (t.val * T) z)))
    (hmin : ∀ x : X, T ≤ dist x (δ • x)) :
    Function.Periodic (g.geodesic z.val) T := by
  let _ : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
  have _ := hq.toContinuousConstSMul
  obtain ⟨l, hl, he⟩ := hm
  let x : X := l 0
  have h0 : q x = z.val.proj := by
    change q (l 0) = g.base z
    simpa [x] using congrFun hl 0
  have h1 : q x = (g.flow T z).val.proj := by
    change q (l 0) = g.base (g.flow T z)
    simpa [he, hq.map_smul, x] using congrFun hl 1
  obtain ⟨v, hv, hα⟩ := lift_unit_geodesic g hq.isCoveringMap hi z h0
  obtain ⟨w, hw, hβ⟩ := lift_unit_geodesic g hq.isCoveringMap hi (g.flow T z) h1
  have hdom : expDomain IB X x = univ := expDomain_eq_univ_iff.mpr <|
    hi.isGeodesicallyCompleteAt_of_isCoveringMap hq.isCoveringMap
      (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (q x))
  have hexp : Continuous (riemannianExp IB X x) := by
    rw [← continuousOn_univ, ← hdom]
    exact continuousOn_riemannianExp x
  let α : ℝ → X := fun t ↦ riemannianExp IB X x (t • v)
  let β : ℝ → X := fun t ↦ riemannianExp IB X x (t • w)
  have hα_cont : Continuous α := hexp.comp (continuous_id.smul continuous_const)
  have hβ_cont : Continuous β := hexp.comp (continuous_id.smul continuous_const)
  have hα_eq_l : (fun t : unitInterval ↦ α (t.val * T)) = l := by
    refine hq.isCoveringMap.eq_of_comp_eq
      (hα_cont.comp (continuous_subtypeVal.mul continuous_const)) l.continuous
      (funext fun t ↦ (hα _).trans (congrFun hl t).symm) 0 ?_
    simp [α, x]
  have hαβ : (fun t ↦ α (t + T)) = (fun t ↦ δ • β t) := by
    refine hq.isCoveringMap.eq_of_comp_eq
      (hα_cont.comp (continuous_id.add continuous_const)) (hβ_cont.const_smul δ) ?_ 0 ?_
    · funext t
      change q (α (t + T)) = q (δ • β t)
      rw [hq.map_smul, hα, hβ, Flow.map_add]
    · simpa [α, β, x] using (congrFun hα_eq_l 1).trans he
  let s : ℝ := T / 2
  have hs : 0 < s := half_pos hT
  have hsv : ‖s • v‖ = s := by rw [norm_smul, hv, mul_one, Real.norm_of_nonneg hs.le]
  have hsw : ‖(-s) • w‖ = s := by
    rw [neg_smul, norm_neg, norm_smul, hw, mul_one, Real.norm_of_nonneg hs.le]
  have hbound : T ≤ dist (α s) (β (-s)) := by
    rw [dist_comm]
    have hshift : α s = δ • β (-s) := by
      simpa only [show -s + T = s by unfold s; ring] using congrFun hαβ (-s)
    rw [hshift]
    exact hmin (β (-s))
  have hray : SameRay ℝ (s • v) (-((-s) • w)) := by
    by_contra hnr
    have hlt := dist_riemannianExp_lt_norm_add_norm (I := IB) (p := x)
      (hdom.symm ▸ mem_univ _) (hdom.symm ▸ mem_univ _) hnr
    rw [hsv, hsw, show s + s = T by unfold s; ring] at hlt
    exact hbound.not_gt hlt
  have hvw_smul : s • v = s • w := by
    have heq := hray.eq_of_norm_eq (by rw [norm_neg, hsv, hsw])
    rwa [neg_smul, neg_neg] at heq
  have hvw : v = w := smul_right_injective (TangentSpace IB x) hs.ne' hvw_smul
  intro t
  rw [g.geodesic_unit, g.geodesic_unit]
  calc g.base (g.flow (t + T) z) = q (α (t + T)) := (hα (t + T)).symm
    _ = q (δ • β t) := congrArg q (congrFun hαβ t)
    _ = q (β t) := hq.map_smul δ
    _ = q (α t) := by simp only [α, β, hvw]
    _ = g.base (g.flow t z) := hα t

end Helpers

/-- Every nontrivial free homotopy class on a compact connected surface has a closed geodesic
representative minimizing piecewise-`C¹` length (`GE-S5-exist`). -/
theorem classMinimizer
    (g : SmoothMetric B M) {o : M} (δ : FundamentalGroup M o)
    (hd : δ ≠ 1) : ∃ γ : MarkedOrbit g, g.represents δ γ ∧
      ∀ c : ℝ → M, IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1 ∧
      HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ c t.val) →
      ENNReal.ofReal γ.period ≤ g.loopLength c := by
  have _ : Fact (finrank ℝ B = 2) ∧ Nonempty (MeasurableSpace M) ∧ BorelSpace M :=
    ⟨inferInstance, ⟨inferInstance⟩, inferInstance⟩
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun m : M ↦ TangentSpace IB m) := ⟨g.toRiemannianMetric⟩
  have _ := g.continuous_metric
  have _ := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover o) IB
  let _ : MetricSpace (UniversalCover o) := MetricSpace.ofRiemannianMetric IB (UniversalCover o)
  have hq : IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o) :=
    UniversalCover.isQuotientCoveringMap
  have hi : IsLocalRiemannianIsometry IB IB (UniversalCover.proj (x₀ := o)) :=
    UniversalCover.isLocalRiemannianIsometry_proj (I := IB) o
  have : Nonempty (UniversalCover o) := let ⟨a, _⟩ := hq.surjective o; ⟨a⟩
  obtain ⟨z, T, hT, hm, hmin⟩ := exists_min_displacement_loop g hq hi hd
  have hper : Function.Periodic (g.geodesic z.val) T :=
    periodic_of_min_displacement g hq hi hT hm hmin
  let γ : MarkedOrbit g := ⟨z, T, hT, (g.periodic_iff_return z T).mp hper, g.exists_flow_ne z⟩
  refine ⟨γ, hm, fun c ⟨hc, hmc⟩ ↦ ?_⟩
  obtain ⟨x, hx⟩ := GrassmannianEquidistribution.exists_displacement_le_length hi hc hmc
  calc ENNReal.ofReal γ.period ≤ ENNReal.ofReal (dist x (δ • x)) :=
        ENNReal.ofReal_le_ofReal (hmin x)
    _ = edist x (δ • x) := (edist_dist x (δ • x)).symm
    _ ≤ g.loopLength c := hx

end GrassmannianYangyang.Provider
