module

public import Grassmannian.Geometry.Jacobi.ThreeTimes
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Jacobi.Index
import Grassmannian.Paper.Preliminaries.NormalSegment
import Grassmannian.Paper.Preliminaries.ClosedGeodesics
import Mathlib.Analysis.Calculus.LocalExtr.Rolle

/-!
# Nonvanishing and conjugacy on a surface
Use the Wronskian and Rolle's theorem on a quotient. The normal of a
complete geodesic need only be parallel along the parameter line.
-/

@[expose] public noncomputable section

open Bundle CovariantDerivative Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold InnerProductSpace

namespace Grassmannian.Optimization

/-- A single everywhere nonzero solution excludes *any* conjugate pair.
No choice of a first or third observation, no sign convention and no
continuity assumption on the coefficient are needed. -/
theorem wronskian_obstruction {q j : ℝ → ℝ} (hj : Jacobi q j) (hn : ∀ r, j r ≠ 0)
    (a : ℝ) : ¬ ScalarConjugate q a := by
  rintro ⟨u, hu, ⟨x, hx⟩, ha, b, hab, hb⟩
  let W := fun r ↦ j r * deriv u r - deriv j r * u r
  have hd (t : ℝ) : HasDerivAt (u / j) (W t / j t ^ 2) t := by
    simpa only [W, mul_comm (deriv u t), mul_comm (u t)] using
      (hu t).1.hasDerivAt.div (hj t).1.hasDerivAt (hn t)
  have hc : Differentiable ℝ (u / j) := fun t ↦ (hd t).differentiableAt
  obtain ⟨r, -, hr⟩ := exists_hasDerivAt_eq_zero (f' := fun t ↦ W t / j t ^ 2)
    hab hc.continuous.continuousOn (by simp [ha, hb]) (fun t _ ↦ hd t)
  have hW : W r = 0 := (div_eq_zero_iff.mp hr).resolve_right (pow_ne_zero _ (hn r))
  have hz (t : ℝ) : deriv (u / j) t = 0 := by
    have : W t = W r := hj.wronskian hu t r
    rw [(hd t).deriv, this, hW, zero_div]
  have h := is_const_of_deriv_eq_zero hc hz x a
  simp [ha, hx, hn x] at h

/-- Resolve a vector with vanishing tangential component in a two-frame. -/
private theorem resolve_normal {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] {P : Fin 2 → E} (ho : Orthonormal ℝ P)
    (hd : Module.finrank ℝ E = 2) (v : E) (h : ⟪v, P 0⟫_ℝ = 0) :
    v = ⟪v, P 1⟫_ℝ • P 1 := by
  have hs := ho.linearIndependent.span_eq_top_of_card_eq_finrank' (by simp [hd])
  have hv := (OrthonormalBasis.mk ho hs.ge).sum_repr' v
  rw [real_inner_comm] at h
  rw [real_inner_comm]
  simpa only [OrthonormalBasis.coe_mk, Fin.sum_univ_two, h,
    zero_smul, zero_add] using hv.symm


open Grassmannian.SmoothMetric
open scoped TauCeti.MetricCInfty

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (Module.finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

/-- A nonvanishing scalar solution along a complete surface geodesic
rules out conjugacy in the intrinsic vector-field definition. -/
theorem no_conjugate_of_nonvanishing (g : SmoothMetric B M) (z : g.Sphere)
    (j : ℝ → ℝ) (hj : Jacobi (fun t ↦ g.scalarCurvature (g.base (g.flow t z)) / 2) j)
    (hn : ∀ r, j r ≠ 0) : ¬g.conjugateDirection z := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let γ : ℝ → M := fun t ↦ g.base (g.flow t z)
  have hγ : IsGeodesicCurve IB γ := isGeodesicCurveOn_univ.mp
    (UnitTangent.geodesic z).isGeodesicCurveOn
  have hvel (t : ℝ) : ‖curveVelocity IB γ t‖ = 1 := by
    have h := (g.flow t z).property
    rw [flow_is_velocity g] at h
    exact h
  obtain hd : Module.finrank ℝ B = 2 := Fact.out
  obtain ⟨P, hp, hpar, ho⟩ := parallel_tangent_frame hγ (hvel 0) hd
  change ¬ ∃ a b, IsConjugateOn IB γ univ a b
  rintro ⟨s, t, hst⟩
  have ordered : ∃ a b, a < b ∧ IsConjugateOn IB γ univ a b :=
    (isConjugateOn_iff.mp hst).2.2.1.lt_or_gt.elim (fun h ↦ ⟨s,t,h,hst⟩)
      (fun h ↦ ⟨t,s,h,isConjugateOn_comm.mp hst⟩)
  obtain ⟨a,b,hab,hconj⟩ := ordered
  obtain ⟨-,-,-,V,hV,ha,hb,x,-,hx⟩ := isConjugateOn_iff.mp hconj
  let u := fun r ↦ ⟪V r, P 1 r⟫_ℝ
  have normal (r : ℝ) : V r = u r • P 1 r := by
    refine resolve_normal (ho r) ((TauCeti.finrank_tangentSpace _).trans hd) (V r) ?_
    have hm := hV.inner_curveVelocityWithin_eq isPreconnected_univ (mem_univ a) (mem_univ b)
    rw [ha, hb, inner_zero_left, inner_zero_left, zero_add] at hm
    have hv := (mul_eq_zero.mp hm.symm).resolve_left (sub_ne_zero.mpr hab.ne')
    rw [hp, ← curveVelocityWithin_univ, hV.inner_curveVelocityWithin_eq
      isPreconnected_univ (mem_univ a) (mem_univ r), hv, ha, inner_zero_left, mul_zero, zero_add]
  refine wronskian_obstruction hj hn a ⟨u, ?_, ⟨x, fun h ↦ hx ?_⟩, by simp [u, ha],
      ⟨b, hab, by simp [u, hb]⟩⟩
  · let LC := leviCivitaConnection IB M
    have hN (r : ℝ) : MDifferentiableWithinAt 𝓘(ℝ) (IB).tangent
        (fun t ↦ TotalSpace.mk' B (γ t) (P 1 t)) univ r :=
      ((hpar 1 r).1.mdifferentiableAt (by simp)).mdifferentiableWithinAt
    have hD (r : ℝ) :
        HasDerivAt u ⟪LC.alongCurveWithin γ V univ r, P 1 r⟫_ℝ r := by
      have H := (isMetricCompatible_leviCivitaConnection IB (M := M)).hasDerivWithinAt_inner_alongCurveWithin
        (hV.isGeodesicCurveOn.mdifferentiableOn r (mem_univ r))
        (hV.differentiableWithinAt_sectionCoord (mem_univ r))
        (TauCeti.Manifold.differentiableWithinAt_sectionCoord γ (P 1) (hN r)
          (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ r)))
      simpa only [alongCurveWithin_univ, (hpar 1 r).2, inner_zero_right, add_zero, LC, u]
        using H.hasDerivAt (Filter.univ_mem)
    intro r
    refine ⟨(hD r).differentiableAt, ?_⟩
    rw [show deriv u = (fun r ↦ ⟪LC.alongCurveWithin γ V univ r, P 1 r⟫_ℝ)
      from funext fun r ↦ (hD r).deriv]
    have H := hV.hasDerivWithinAt_inner_alongCurveWithin (mem_univ r) (hN r)
    have hC : ⟪LC.curvatureTensor (γ r) (P 1 r) (P 0 r) (P 0 r), P 1 r⟫_ℝ =
        g.scalarCurvature (γ r) / 2 :=
      (Surfaces.Jacobi.normal_curvature_matrix hd g (γ r) (fun i ↦ P i r) (ho r) 1 1).symm
    rw [alongCurveWithin_univ _ _ (P 1), (hpar 1 r).2, inner_zero_right, zero_sub,
      curveVelocityWithin_univ, ← hp r, normal r, map_smul, LinearMap.smul_apply,
      LinearMap.smul_apply, real_inner_smul_left, hC, mul_comm, ← neg_mul] at H
    exact H.hasDerivAt Filter.univ_mem
  · rw [normal x, h, zero_smul]

end Grassmannian.Optimization

