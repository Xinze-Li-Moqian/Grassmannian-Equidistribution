module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_1.Proof
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Conformal
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial
import TauCeti.Geometry.Manifold.Riemannian.ArcLength
import TauCeti.Geometry.Manifold.MFDeriv.Curve.Lift
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! # Length with a varying metric and a fixed competitor in `lem:nondegenerate` -/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

namespace SmoothMetric

variable (g : SmoothMetric B M)

omit [CompactSpace M] [T2Space M] [FiniteDimensional ℝ B] in
theorem loopLength_integral {c : ℝ → M} (hc : ContMDiff 𝓘(ℝ) IB 1 c) :
    g.loopLength c = ENNReal.ofReal (∫ t in (0:ℝ)..1,
      Real.sqrt (g.inner (c t) (curveVelocity IB c t) (curveVelocity IB c t))) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  change Manifold.pathELength IB c 0 1 = _
  rw [hc.contMDiffOn.pathELength_eq_ofReal_integral_norm_curveVelocityWithin (subset_univ _)]
  simp only [curveVelocityWithin_univ]
  rfl

omit [CompactSpace M] [T2Space M] in
theorem continuous_loopLength {c : ℝ → M} (hc : ContMDiff 𝓘(ℝ) IB 1 c) :
    Continuous (fun h : SmoothMetric B M ↦ h.loopLength c) := by
  simp_rw [loopLength_integral _ hc]
  apply ENNReal.continuous_ofReal.comp
  apply intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
  have h : Continuous (fun p : SmoothMetric B M × ℝ ↦
      TotalSpace.mk' B (c p.2) (curveVelocity IB c p.2)) :=
    (hc.continuous_curveVelocityLift.comp continuous_snd).congr
      fun p ↦ curveVelocityLift_apply ..
  exact Real.continuous_sqrt.comp (continuous_metric_pairing ⊤
    (x := fun p : SmoothMetric B M × ℝ ↦ c p.2) (g := Prod.fst)
    (u := fun p ↦ curveVelocity IB c p.2) (w := fun p ↦ curveVelocity IB c p.2)
    h h continuous_fst)

theorem traversal_speed (γ : g.flow.PeriodicTrajectory) (t : ℝ) :
    g.inner (g.traversal γ t) (curveVelocity IB (g.traversal γ) t)
      (curveVelocity IB (g.traversal γ) t) = γ.period ^ 2 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let v := γ.period • γ.point.val.snd
  have ht : g.traversal γ = maximalGeodesic IB M γ.point.val.proj v := by
    funext s
    rw [traversal_eq,mul_comm s]
    exact (g.geodesic_smul γ.point.val γ.period s).symm
  have hu := (isGeodesicallyCompleteAt_of_compactSpace (I := IB)
    γ.point.val.proj).geodesicInterval_eq_univ v
  change inner ℝ (curveVelocity IB (g.traversal γ) t) (curveVelocity IB (g.traversal γ) t) = _
  rw [real_inner_self_eq_norm_sq,ht,norm_curveVelocity_maximalGeodesic
    (p := γ.point.val.proj) (v := v) (hu.symm ▸ mem_univ _)]
  simp [v,norm_smul,γ.point.property,Real.norm_of_nonneg γ.period_pos.le]

theorem conformal_traversal_length (u : Tests) (γ : g.flow.PeriodicTrajectory) :
    (g.conformal u).loopLength (g.traversal γ) =
      ENNReal.ofReal (γ.period * ∫ t in (0:ℝ)..1, Real.exp (u (g.traversal γ t))) := by
  rw [loopLength_integral _ ((g.traversal_smooth γ).of_le (by norm_num)),
    ← intervalIntegral.integral_const_mul]
  congr 1
  apply intervalIntegral.integral_congr
  intro t _
  dsimp only
  rw [conformal_inner,traversal_speed,two_mul,Real.exp_add,← sq,
    Real.sqrt_mul (by positivity),Real.sqrt_sq (Real.exp_pos _).le,
    Real.sqrt_sq γ.period_pos.le,mul_comm]

end SmoothMetric
end GrassmannianEquidistribution
