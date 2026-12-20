module

public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.Riemannian.Conformal
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Conformal
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.WithMetric
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs

/-!
# Area along a conformal ray on a closed surface

Area is the integral of exp(2tf) against the original area. Compactness
permits repeated differentiation. The logarithmic area derivative is twice
the mean of the test for the perturbed metric.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory Bundle ProbabilityTheory TauCeti Module
open scoped Topology ContDiff Manifold Grassmannian.SmoothMetric TauCeti.MetricCInfty

namespace Grassmannian.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
  (g : SmoothMetric B M)

local notation "I" => 𝓘(ℝ,B)
local notation "Tests" => C^∞⟮I, M; 𝓘(ℝ), ℝ⟯

/-- Exact density for a logarithmic length variation on a surface. -/
theorem integral_area_conformal (f : Tests) (h : M → ℝ) :
    (∫ x, h x ∂((g.conformal f).area : Measure M)) =
    ∫ x, Real.exp (2 * f x) * h x ∂(g.area : Measure M) := by
  refine (WithMetric.integral_comp_ofWithMetric (g.conformal f) h).symm.trans ?_
  refine Eq.trans ?_ (WithMetric.integral_comp_ofWithMetric g
    (fun x ↦ Real.exp (2 * f x) * h x))
  unfold conformal
  rw [WithMetric.integral_riemannianVolume_rescale]
  simp [Fact.out (p := finrank ℝ B = 2), smul_eq_mul]

variable (f : C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯)

/-- Total area as a function of the conformal parameter. -/
def rayArea (t : ℝ) : ℝ := (g.conformal (t • f)).area.mass

private theorem rayArea_eq_mgf :
    g.rayArea f = mgf (fun x ↦ 2 * f x) (g.area : Measure M) := by
  funext t
  have he := g.integral_area_conformal (t • f) (fun _ ↦ 1)
  simp only [integral_const, Measure.real, ← FiniteMeasure.ennreal_mass, ENNReal.coe_toReal,
    smul_eq_mul, mul_one, ContMDiffMap.coe_smul, Pi.smul_apply] at he
  rw [rayArea, he]
  unfold mgf
  simp_rw [mul_left_comm 2 t]

omit [Fact (finrank ℝ B = 2)] in
private theorem mem_exp_interior (t : ℝ) :
    t ∈ interior (integrableExpSet (fun x ↦ 2 * f x) (g.area : Measure M)) := by
  apply mem_interior_iff_mem_nhds.mpr
  refine Filter.Eventually.of_forall fun u ↦ ?_
  exact ((continuous_const.mul (continuous_const.mul f.contMDiff.continuous)).rexp).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

theorem contDiff_rayArea : ContDiff ℝ ∞ (g.rayArea f) := by
  rw [rayArea_eq_mgf]
  exact contDiff_of_differentiable_iteratedDeriv fun m _ t ↦
    (hasDerivAt_iteratedDeriv_mgf (g.mem_exp_interior f t) m).differentiableAt

omit [Fact (finrank ℝ B = 2)] in
theorem rayArea_pos [Nonempty M] (t : ℝ) : 0 < g.rayArea f t := by
  unfold rayArea
  exact_mod_cast pos_iff_ne_zero.mpr ((g.conformal (t • f)).area.mass_ne_zero_iff.mpr
    (g.conformal (t • f)).area_ne_zero)

theorem hasDerivAt_rayArea [Nonempty M] (t : ℝ) :
    HasDerivAt (g.rayArea f) (2 * g.rayArea f t *
      ∫ x, f x ∂((g.conformal (t • f)).areaProbability : Measure M)) t := by
  have hd := hasDerivAt_mgf (g.mem_exp_interior f t)
  rw [← rayArea_eq_mgf] at hd
  apply hd.congr_deriv
  rw [mul_assoc, integral_areaProbability]
  have he : g.rayArea f t = ((g.conformal (t • f)).area : Measure M).real univ := by
    simp [rayArea, Measure.real, ← FiniteMeasure.ennreal_mass]
  have hmean := measure_smul_average ((g.conformal (t • f)).area : Measure M) (fun x ↦ f x)
  rw [smul_eq_mul] at hmean
  rw [he, hmean, integral_area_conformal, ← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with x
  simp only [ContMDiffMap.coe_smul, Pi.smul_apply, smul_eq_mul, mul_left_comm t 2]
  ring

end Grassmannian.SmoothMetric
