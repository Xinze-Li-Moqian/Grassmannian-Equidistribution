module

public import Grassmannian.Paper.Closing.VariationEquation
public import Grassmannian.Geometry.Riemannian.Conformal
public import TauCeti.Geometry.Manifold.Riemannian.Gradient.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Acceleration
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Conformal
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Regularity

/-! Acceleration under a change of the Levi-Civita connection. -/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric CovariantDerivative Filter Set TauCeti TauCeti.Manifold
open scoped ContDiff InnerProductSpace Manifold

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IBm" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "D" => CovariantDerivative IBm B (fun x : M ↦ TangentSpace IBm x)

/-- Adding a tensor to the ambient connection adds its evaluation on the
field and the curve velocity to covariant differentiation along the curve. -/
theorem alongCurve_addOneForm_apply (cov : D)
    (A : ∀ x : M, TangentSpace IBm x →L[ℝ] TangentSpace IBm x →L[ℝ] TangentSpace IBm x)
    (γ : ℝ → M) (V : ∀ t, TangentSpace IBm (γ t)) (t : ℝ)
    (hγ : MDifferentiableAt IR IBm γ t) :
    alongCurve (cov.addOneForm A) γ V t =
      alongCurve cov γ V t + A (γ t) (V t) (curveVelocity IBm γ t) := by
  let x := γ t
  let e := trivializationAt B (TangentSpace IBm) x
  let w := sectionCoord ℝ (F := B) γ V x t
  let v := deriv (extChartAt IBm x ∘ γ) t
  have hx : x ∈ e.baseSet := mem_baseSet_trivializationAt B (TangentSpace IBm) x
  have hv : v = curveVelocity IBm γ t := by
    have he : MDifferentiableAt IBm IBm (extChartAt IBm x) x :=
      mdifferentiableAt_extChartAt (mem_chart_source B x)
    exact (hasDerivAt_comp_curve he (hasMFDerivAt_curveVelocity hγ)).deriv.trans
      (mvfderiv_apply_of_eventuallyEq_extChartAt EventuallyEq.rfl _)
  have hΓ (c : D) :
      e.symmL ℝ x (christoffelMap (Module.finBasis ℝ B)
        (c.isCovariantDerivativeOn (s := e.baseSet)) x w v) =
      c (fun y ↦ e.symm y w) x (e.symm x v) := by
    simpa only [e.symmL_apply hx] using
      (covariantDerivative_symm_apply_symm (Module.finBasis ℝ B)
        (c.isCovariantDerivativeOn (s := e.baseSet)) hx w v).symm
  have hw' : e.symm x w = V t := by
    rw [← show e.symmL ℝ x w = e.symm x w from e.symmL_apply (R := ℝ) hx w]
    exact symmL_sectionCoord_self γ V t
  have hv' : e.symm x v = curveVelocity IBm γ t := by
    rw [← show e.symmL ℝ x v = e.symm x v from e.symmL_apply (R := ℝ) hx v,
      symmL_trivializationAt_self]
    exact hv
  simp only [alongCurve_apply, alongCurveInChartWithin_apply, derivWithin_univ, map_add]
  change e.symmL ℝ x (deriv (sectionCoord ℝ (F := B) γ V x) t) +
      e.symmL ℝ x (christoffelMap (Module.finBasis ℝ B)
        ((cov.addOneForm A).isCovariantDerivativeOn (s := e.baseSet)) x w v) =
    e.symmL ℝ x (deriv (sectionCoord ℝ (F := B) γ V x) t) +
      e.symmL ℝ x (christoffelMap (Module.finBasis ℝ B)
        (cov.isCovariantDerivativeOn (s := e.baseSet)) x w v) +
      A x (V t) (curveVelocity IBm γ t)
  rw [hΓ, hΓ, addOneForm_apply]
  change _ + (_ + A x (e.symm x w) (e.symm x v)) = _
  rw [hw', hv', add_assoc]
  rfl

local notation "Tests" => C^∞⟮IBm, M; IR, ℝ⟯

/-- The Levi-Civita connection of a metric on the fixed tangent bundle. -/
def SmoothMetric.leviCivita (g : SmoothMetric B M) : D :=
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
  letI : IsContMDiffRiemannianBundle IBm ∞ B (fun x : M ↦ TangentSpace IBm x) :=
    instIsContMDiffRiemannianBundle g
  leviCivitaConnection IBm M

instance (g : SmoothMetric B M) : g.leviCivita.ContMDiffCovariantDerivative ∞ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle IBm ∞ B (fun x : M ↦ TangentSpace IBm x) :=
    instIsContMDiffRiemannianBundle g
  change (leviCivitaConnection IBm M).ContMDiffCovariantDerivative ∞
  infer_instance

/-- The change in acceleration from multiplication of the metric by
the exponential of twice the logarithmic scale. -/
theorem acceleration_conformal (g : SmoothMetric B M) (u : Tests)
    (γ : ℝ → M) (t : ℝ) (hγ : MDifferentiableAt IR IBm γ t) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
    let v := curveVelocity IBm γ t
    acceleration (g.conformal u).leviCivita γ t =
      acceleration g.leviCivita γ t +
        (2 * mvfderiv IBm u (γ t) v) • v -
        ⟪v, v⟫_ℝ • mgradient IBm u (γ t) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
  let v := curveVelocity IBm γ t
  let f := fun x : M ↦ Real.exp (2 * u x)
  have hf : ContMDiff IBm IR ∞ f :=
    Real.contDiff_exp.comp_contMDiff (contMDiff_const.mul u.contMDiff)
  let A := conformalConnectionTensor IBm f
  have hcov : acceleration (g.conformal u).leviCivita γ t =
      acceleration (g.leviCivita.addOneForm A) γ t := by
    apply acceleration_congr_covariantDerivative
    intro Y hY
    ext w
    exact leviCivitaConnection_rescale_apply g (by simp) hf (fun _ ↦ Real.exp_pos _) hY w
  rw [hcov]
  simp only [acceleration_def]
  rw [alongCurve_addOneForm_apply _ _ _ _ _ hγ]
  change _ + A (γ t) v v = _
  rw [show A (γ t) v v = mvfderiv IBm u (γ t) v • v + mvfderiv IBm u (γ t) v • v -
    ⟪v, v⟫_ℝ • mgradient IBm u (γ t) from conformalConnectionTensor_exp_two_mul_apply v v]
  rw [two_mul, add_smul]
  abel

end Grassmannian
