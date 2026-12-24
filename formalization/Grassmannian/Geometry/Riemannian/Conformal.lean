module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Conformal
public import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Grassmannian.Geometry.Pullback.Parameter
import TauCeti.Geometry.Manifold.VectorBundle.Scalar

/-! # The conformal changes in `eq:conformal-family` -/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian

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

/-- The conformal class on the fixed surface, with the subspace topology on metrics. -/
def conformalClass : Set (SmoothMetric B M) :=
  Set.range g.conformal

theorem mem_conformalClass_self : g ∈ g.conformalClass :=
  ⟨0, g.conformal_zero⟩

theorem conformalClass_eq {h : SmoothMetric B M} (hh : h ∈ g.conformalClass) :
    h.conformalClass = g.conformalClass := by
  obtain ⟨u, rfl⟩ := hh
  ext k
  constructor
  · rintro ⟨v, rfl⟩
    exact ⟨u + v, (g.conformal_add u v).symm⟩
  · rintro ⟨v, rfl⟩
    refine ⟨v - u, ?_⟩
    rw [conformal_add, add_comm u, sub_add_cancel]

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

/-- The same conformal ray viewed as a path in the subspace topology. -/
theorem continuous_conformalClass_ray (f : Tests) :
    Continuous (fun t : ℝ ↦ (⟨g.conformal (t • f), ⟨t • f, rfl⟩⟩ : g.conformalClass)) :=
  (g.continuous_conformal_ray f).subtype_mk (fun t ↦ ⟨t • f, rfl⟩)

end SmoothMetric
end Grassmannian
