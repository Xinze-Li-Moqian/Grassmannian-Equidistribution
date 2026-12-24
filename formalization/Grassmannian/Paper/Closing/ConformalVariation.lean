module

public import Grassmannian.Paper.Closing.ConformalAcceleration
import Grassmannian.Paper.Preliminaries.RadialFamily
import TauCeti.Geometry.Manifold.MFDeriv.Parametric.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Surface
import TauCeti.Geometry.Manifold.VectorBundle.Scalar
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Regularity

/-! First variation of geodesics under a conformal perturbation. -/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric CovariantDerivative Set TauCeti TauCeti.Manifold
open scoped ContDiff InnerProductSpace Manifold

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [T2Space M]

local notation "IBm" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "P" => ℝ × ℝ
local notation "IP" => 𝓘(ℝ, P)
local notation "Tests" => C^∞⟮IBm, M; IR, ℝ⟯

/-- The first-order acceleration of conformally perturbed geodesics as
measured by the central metric. -/
def conformalForcing (g : SmoothMetric B M) (u : Tests)
    {x : M} (v : TangentSpace IBm x) : TangentSpace IBm x :=
  letI : RiemannianBundle (fun y : M ↦ TangentSpace IBm y) := ⟨g.toRiemannianMetric⟩
  ⟪v, v⟫_ℝ • mgradient IBm u x - (2 * ⟪mgradient IBm u x, v⟫_ℝ) • v

omit [T2Space M] in
theorem acceleration_eq_smul_conformalForcing (g : SmoothMetric B M) (u : Tests)
    (s : ℝ) (γ : ℝ → M) (t : ℝ) (hγ : MDifferentiableAt IR IBm γ t)
    (hacc : acceleration (g.conformal (s • u)).leviCivita γ t = 0) :
    acceleration g.leviCivita γ t = s • conformalForcing g u (curveVelocity IBm γ t) := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace IBm y) := ⟨g.toRiemannianMetric⟩
  let v := curveVelocity IBm γ t
  have he := acceleration_conformal g (s • u) γ t hγ
  have hu : ((s • u : Tests) : M → ℝ) = s • (u : M → ℝ) := rfl
  rw [hacc] at he
  simp only [← inner_mgradient, hu, mgradient_smul, Pi.smul_apply, real_inner_smul_left] at he
  change 0 = acceleration g.leviCivita γ t + (2 * (s * ⟪mgradient IBm u (γ t), v⟫_ℝ)) • v -
    ⟪v, v⟫_ℝ • s • mgradient IBm u (γ t) at he
  change acceleration g.leviCivita γ t =
    s • (⟪v, v⟫_ℝ • mgradient IBm u (γ t) - (2 * ⟪mgradient IBm u (γ t), v⟫_ℝ) • v)
  rw [smul_sub, smul_smul, smul_smul]
  rw [show s * (2 * ⟪mgradient IBm u (γ t), v⟫_ℝ) =
    2 * (s * ⟪mgradient IBm u (γ t), v⟫_ℝ) by ring, mul_comm s ⟪v, v⟫_ℝ, ← smul_smul]
  exact eq_sub_of_add_eq (sub_eq_zero.mp he.symm)

set_option maxHeartbeats 850000 in
/-- The variation field of a smooth family of conformal geodesics satisfies
the Jacobi equation with the conformal acceleration as forcing. -/
theorem conformal_variation_eq_forcing (g : SmoothMetric B M) (u : Tests)
    (F : ℝ → ℝ → M) (hF : ContMDiff IP IBm ∞ (fun q : P ↦ F q.1 q.2))
    (t : ℝ)
    (hacc : ∀ s, acceleration (g.conformal (s • u)).leviCivita (F s) t = 0) :
    let γ := F 0
    let V := fun r ↦ curveVelocity IBm (fun q ↦ F q r) 0
    alongCurve g.leviCivita γ (alongCurve g.leviCivita γ V) t +
      g.leviCivita.curvatureTensor (γ t) (V t) (curveVelocity IBm γ t) (curveVelocity IBm γ t) =
      conformalForcing g u (curveVelocity IBm γ t) := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace IBm y) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle IBm ∞ B (fun y : M ↦ TangentSpace IBm y) :=
    instIsContMDiffRiemannianBundle g
  let v := fun s ↦ curveVelocity IBm (F s) t
  let A := fun s ↦ conformalForcing g u (v s)
  have hFt (s : ℝ) : ContMDiffAt IR IBm ∞ (fun r ↦ F s r) t :=
    hF.contMDiffAt.comp t (contDiff_const.prodMk contDiff_id).contMDiff.contMDiffAt
  have hV : ContMDiffAt IR (IBm).tangent ∞ (fun s ↦ TotalSpace.mk' B (F s t) (v s)) 0 :=
    (hF.contMDiffAt (x := (0, t))).contMDiffAt_curveVelocity_snd (by simp) |>.comp 0
      (contDiff_id.prodMk contDiff_const).contMDiff.contMDiffAt
  have hW : ContMDiffAt IR (IBm).tangent ∞
      (fun s ↦ TotalSpace.mk' B (F s t) (mgradient IBm u (F s t))) 0 :=
    (contMDiff_mgradient_infty u.contMDiff).contMDiffAt.comp 0
      (hF.contMDiffAt.comp 0 (contDiff_id.prodMk contDiff_const).contMDiff.contMDiffAt)
  have hinner {X Y : ∀ s, TangentSpace IBm (F s t)}
      (hX : ContMDiffAt IR (IBm).tangent ∞ (fun s ↦ TotalSpace.mk' B (F s t) (X s)) 0)
      (hY : ContMDiffAt IR (IBm).tangent ∞ (fun s ↦ TotalSpace.mk' B (F s t) (Y s)) 0) :
      ContMDiffAt IR IR ∞ (fun s ↦ g.inner (F s t) (X s) (Y s)) 0 :=
    (isSmoothMetricFamilyOn_const g univ).contMDiffAt_inner_comp le_rfl
      (contMDiffAt_const (c := (0 : ℝ))) (Filter.Eventually.of_forall (fun _ ↦ mem_univ _)) hX hY
  have hA : ContMDiffAt IR (IBm).tangent ∞ (fun s ↦ TotalSpace.mk' B (F s t) (A s)) 0 := by
    change ContMDiffAt IR (IBm).tangent ∞ (fun s ↦ TotalSpace.mk' B (F s t)
      (g.inner (F s t) (v s) (v s) • mgradient IBm u (F s t) -
        (2 * g.inner (F s t) (mgradient IBm u (F s t)) (v s)) • v s)) 0
    exact ((hinner hV hV).smul_totalSpace hW).sub_sectionAlong
      ((contMDiffAt_const.mul (hinner hW hV)).smul_totalSpace hV)
  have hAc := differentiableAt_sectionCoord (fun s ↦ F s t) A
    (hA.mdifferentiableAt (by simp)) (mem_baseSet_trivializationAt B (TangentSpace IBm) (F 0 t))
  refine acceleration_variation_eq_linear_forcing F (hF.of_le (by simp)) t A hAc ?_
  exact Filter.Eventually.of_forall (fun s ↦
    acceleration_eq_smul_conformalForcing g u s (F s) t
      ((hFt s).mdifferentiableAt (by simp)) (hacc s))

end Grassmannian
