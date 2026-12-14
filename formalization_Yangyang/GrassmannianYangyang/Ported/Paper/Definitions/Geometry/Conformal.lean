-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean (last changed 7f9e95840, sha256 66950fa56d0ea29fedb3c8d9bc18946de760929682a900ec86894f2206d2e9f2).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.SmoothMetric
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Conformal
public import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Pullback.Parameter
import TauCeti.Geometry.Manifold.VectorBundle.Scalar

/-! # The conformal changes in `eq:conformal-family` -/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

namespace SmoothMetric

variable (g : SmoothMetric B M)

/-- The argument is the logarithmic change in length, so the change
in the inner product has exponent twice as large. -/
def conformal (u : Tests) : SmoothMetric B M :=
  g.rescale (fun x ↦ Real.exp (2 * u x))
    (Real.contDiff_exp.comp_contMDiff (contMDiff_const.mul u.contMDiff))
    (fun _ ↦ Real.exp_pos _)

theorem conformal_inner (u : Tests) (x : M) (v w : TangentSpace IB x) :
    (g.conformal u).inner x v w = Real.exp (2 * u x) * g.inner x v w := by
  rw [conformal,ContMDiffRiemannianMetric.rescale_inner]

@[simp]
theorem conformal_zero : g.conformal 0 = g := by
  ext x v w
  simp [conformal_inner]

theorem conformal_add (u v : Tests) :
    (g.conformal u).conformal v = g.conformal (u+v) := by
  ext x a b
  simp only [conformal_inner,ContMDiffMap.coe_add,Pi.add_apply,mul_add,Real.exp_add]
  ring

variable [FiniteDimensional ℝ B]

/-- Joint smoothness implies continuity into the actual smooth metric topology. -/
theorem continuous_conformal {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]
    {f : P → Tests} (hf : ContMDiff (𝓘(ℝ, P).prod IB) 𝓘(ℝ) ∞
      (fun p : P × M ↦ f p.1 p.2)) :
    Continuous (fun t ↦ g.conformal (f t)) := by
  apply continuous_metric_family
  have ha : ContMDiff (𝓘(ℝ, P).prod IB) 𝓘(ℝ) ∞
      (fun p : P × M ↦ Real.exp (2 * f p.1 p.2)) :=
    Real.contDiff_exp.comp_contMDiff (contMDiff_const.mul hf)
  have he (p : P × M) : (g.conformal (f p.1)).inner p.2 =
      Real.exp (2 * f p.1 p.2) • g.inner p.2 := by
    ext v w
    simp [conformal_inner]
  simp_rw [he]
  exact ha.smul_totalSpace (g.contMDiff.comp contMDiff_snd)

theorem continuous_conformal_ray (f : Tests) :
    Continuous (fun t : ℝ ↦ g.conformal (t • f)) :=
  g.continuous_conformal (f := fun t : ℝ ↦ t • f)
    (contMDiff_fst.mul (f.contMDiff.comp contMDiff_snd))

end SmoothMetric
end GrassmannianEquidistribution
