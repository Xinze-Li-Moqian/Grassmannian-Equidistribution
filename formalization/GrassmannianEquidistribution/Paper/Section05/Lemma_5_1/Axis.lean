module

public import GrassmannianEquidistribution.Topology.Covering.Loop
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MinimizeLift
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Exponential

/-! # Translation lengths of axes in `lem:minimizing` -/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold Topology ENNReal

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

variable {G : Type*} [Group G] {X : Type*} [MetricSpace X] [ChartedSpace H X]
  [IsManifold I ∞ X] [RiemannianBundle (fun x : X ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : X ↦ TangentSpace I x)]
  [IsRiemannianManifold I X] [SimplyConnectedSpace X]
  [MulAction G X] {q : X → M} {δ : G}

theorem displacement_le_of_axis {Y : Type*} [MetricSpace Y] [MulAction G Y]
    (d : G) (hi : ∀ a : G, Isometry (fun y : Y ↦ a • y)) {x : Y} {T : ℝ}
    (h : ∀ n : ℕ, dist x ((d ^ n) • x) = n * T) (y : Y) :
    T ≤ dist y (d • y) := by
  have hy (n : ℕ) : dist y ((d ^ n) • y) ≤ n * dist y (d • y) := by
    induction n with
    | zero => simp
    | succ n ih =>
      apply (dist_triangle y ((d ^ n) • y) _).trans
      rw [pow_succ,mul_smul,(hi _).dist_eq,Nat.cast_succ,add_mul,one_mul]
      exact add_le_add_left ih _
  by_contra! hh
  obtain ⟨n,hn⟩ := exists_nat_gt (2 * dist x y / (T - dist y (d • y)))
  rw [div_lt_iff₀ (sub_pos.mpr hh)] at hn
  have h' := dist_triangle4 x y ((d ^ n) • y) ((d ^ n) • x)
  rw [h n,(hi _).dist_eq,dist_comm y x] at h'
  linarith [hy n]

omit [IsRiemannianManifold I X] [SimplyConnectedSpace X] in
/-- Lifting the given parametrization at the sheet selected by its
monodromy produces an axis, also for powers of a one-sided class. -/
theorem axis_of_periodic
    (hq : IsQuotientCoveringMap q G) (hi : IsLocalRiemannianIsometry I I q)
    (hc : ∀ p : M, IsGeodesicallyCompleteAt I M p)
    {p : M} {v : TangentSpace I p} {T : ℝ}
    (ht : Function.Periodic (maximalGeodesic I M p v) T)
    (hm : HasMonodromy q δ (fun t ↦ maximalGeodesic I M p v (t.val * T))) :
    ∃ (x : X) (u : TangentSpace I x), ‖u‖ = ‖v‖ ∧
      q ∘ maximalGeodesic I X x u = maximalGeodesic I M p v ∧
      ∀ t : ℝ, maximalGeodesic I X x u (t + T) = δ • maximalGeodesic I X x u t := by
  obtain ⟨l,hl,he⟩ := hm
  have h0 : q (l 0) = p := by simpa using congrFun hl 0
  subst p
  obtain ⟨u,hu⟩ := hi.mfderiv_surjective (l 0) v
  subst v
  have hx := hi.isGeodesicallyCompleteAt_of_isCoveringMap hq.isCoveringMap (hc (q (l 0)))
  let σ := maximalGeodesic I X (l 0) u
  have hσ : Continuous σ := by
    apply continuousOn_univ.mp
    rw [← hx.geodesicInterval_eq_univ u]
    exact (isGeodesicCurveOnFrom_maximalGeodesic _ _).isGeodesicCurveOn.continuousOn
  have hp : q ∘ σ = maximalGeodesic I M (q (l 0)) (mfderiv I I q (l 0) u) := by
    funext t
    simp only [Function.comp_apply,σ,← riemannianExp_smul,← map_smul,
      hi.riemannianExp_mfderiv hx]
  have hlift : (fun t : unitInterval ↦ σ (t.val * T)) = l := by
    refine hq.isCoveringMap.eq_of_comp_eq
      (hσ.comp (continuous_subtypeVal.mul continuous_const)) l.continuous ?_ 0 ?_
    · exact funext fun t ↦ (congrFun hp _).trans (congrFun hl t).symm
    · simp [σ]
  have hT : σ T = δ • σ 0 := by simpa [σ] using (congrFun hlift 1).trans he
  have := hq.toContinuousConstSMul
  refine ⟨l 0,u,(hi.norm_mfderiv _ _).symm,hp,?_⟩
  apply congrFun (f := fun t ↦ σ (t + T)) (g := fun t ↦ δ • σ t)
  refine hq.isCoveringMap.eq_of_comp_eq (hσ.comp (continuous_id.add continuous_const))
    (hσ.const_smul δ) ?_ 0 (by simpa using hT)
  funext t
  change q (σ (t + T)) = q (δ • σ t)
  rw [hq.map_smul]
  exact (congrFun hp _).trans ((ht t).trans (congrFun hp t).symm)

/-- The period of a unit orbit is a lower bound for *every* displacement
of its deck element, without a fundamental domain or orientability assumption. -/
theorem period_le_displacement
    (hq : IsQuotientCoveringMap q G) (hi : IsLocalRiemannianIsometry I I q)
    (hc : ∀ p : M, IsGeodesicallyCompleteAt I M p)
    (he : ∀ p : M, IsCoveringMap (riemannianExp I M p))
    {p : M} {v : TangentSpace I p} (hv : ‖v‖ = 1) {T : ℝ} (hT : 0 < T)
    (ht : Function.Periodic (maximalGeodesic I M p v) T)
    (hm : HasMonodromy q δ (fun t ↦ maximalGeodesic I M p v (t.val * T))) (y : X) :
    T ≤ dist y (δ • y) := by
  obtain ⟨x,u,hu,-,h⟩ := axis_of_periodic hq hi hc ht hm
  have hx := hi.isGeodesicallyCompleteAt_of_isCoveringMap hq.isCoveringMap (hc (q x))
  have hn (n : ℕ) : (δ ^ n) • x = maximalGeodesic I X x u (n * T) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ',mul_smul,ih,Nat.cast_succ,add_mul,one_mul,h]
  refine displacement_le_of_axis (x := x) δ
    (fun a ↦ by simpa only [IsQuotientCoveringMap.coe_deckIsometry] using
      IsometryClass.isometry (hq.deckIsometry hi a)) ?_ y
  intro n
  rw [hn,← riemannianExp_smul,dist_exp_of_injective hx
    (bijective_exp_on_cover hq.isCoveringMap hi x hx (he _)).injective,
    norm_smul,Real.norm_of_nonneg (by positivity),hu,hv,mul_one]

end GrassmannianEquidistribution
