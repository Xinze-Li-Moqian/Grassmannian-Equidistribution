module

public import Grassmannian.Paper.Closing.ConformalGeodesic
public import Grassmannian.Paper.Closing.ForcedVariation
public import Grassmannian.Geometry.Jacobi.ParallelNormal
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import Grassmannian.Geometry.GeodesicFlow.Geodesic
import TauCeti.Geometry.Manifold.MFDeriv.Parametric.Basic
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Smoothness
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Polarization
import TauCeti.Geometry.Manifold.VectorBundle.Scalar
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongCurve.Basic

/-! Normal and tangential components of the conformal first variation. -/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric CovariantDerivative Module Set TauCeti TauCeti.Manifold
open scoped ContDiff InnerProductSpace Manifold

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IBm" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)
local notation "Tests" => C^∞⟮IBm, M; IR, ℝ⟯

omit [CompactSpace M] [T2Space M] in
theorem conformalForcing_eq_normal (g : SmoothMetric B M) (u : Tests) {x : M}
    (P : Fin 2 → TangentSpace IBm x)
    (hP : letI : RiemannianBundle (fun y : M ↦ TangentSpace IBm y) := ⟨g.toRiemannianMetric⟩
      Orthonormal ℝ P)
    {ρ : ℝ} (h₀ : mvfderiv IBm u x (P 0) = 0) (h₁ : mvfderiv IBm u x (P 1) = ρ) :
    conformalForcing g u (P 0) = ρ • P 1 := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace IBm y) := ⟨g.toRiemannianMetric⟩
  have hd : Fintype.card (Fin 2) = finrank ℝ (TangentSpace IBm x) := by
    rw [TauCeti.finrank_tangentSpace, Fact.out (p := finrank ℝ B = 2), Fintype.card_fin]
  let e := OrthonormalBasis.mk hP (hP.linearIndependent.span_eq_top_of_card_eq_finrank hd).ge
  have he (i : Fin 2) : e i = P i := by simp [e]
  have hinner := orthonormal_iff_ite.mp hP
  have hgrad : mgradient IBm u x = ρ • P 1 := by
    apply e.repr.injective
    ext i
    rw [OrthonormalBasis.repr_apply_apply, OrthonormalBasis.repr_apply_apply, he]
    calc
      ⟪P i, mgradient IBm u x⟫_ℝ = mvfderiv IBm u x (P i) := inner_mgradient_right (P i)
      _ = _ := by
        rw [real_inner_smul_right]
        fin_cases i
        · simp [hinner, h₀]
        · simp [h₁, hP.norm_eq_one]
  change ⟪P 0, P 0⟫_ℝ • mgradient IBm u x -
    (2 * ⟪mgradient IBm u x, P 0⟫_ℝ) • P 0 = _
  rw [inner_mgradient, h₀, hgrad]
  simp [hP.norm_eq_one]

set_option maxHeartbeats 1500000 in
/-- A normal forcing along the orbit has no tangential first variation.
Its normal value and derivative are given by the scalar forced equation. -/
theorem conformal_geodesic_variation_normal_jet (g : SmoothMetric B M) (u : Tests) (z : TangentBundle IBm M)
    {T : ℝ} (hT : 0 < T) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
    let γ := g.geodesic z
    let F := fun s : ℝ ↦ (g.conformal (s • u)).geodesic z
    let V := fun t ↦ curveVelocity IBm (fun s ↦ F s t) 0
    ∀ (P : Fin 2 → ∀ t, TangentSpace IBm (γ t)) (ρ j : ℝ → ℝ),
      (∀ t, P 0 t = curveVelocity IBm γ t) →
      (∀ i t, ContMDiffAt IR (IBm).tangent ∞ (fun r ↦ TotalSpace.mk' B (γ r) (P i r)) t ∧
        alongCurve g.leviCivita γ (P i) t = 0) →
      (∀ t, Orthonormal ℝ (fun i ↦ P i t)) →
      (∀ t, u (γ t) = 0) →
      (∀ t ∈ Icc 0 T, mvfderiv IBm u (γ t) (P 1 t) = ρ t) →
      ContDiff ℝ ∞ j → j 0 = 0 → deriv j 0 = 0 →
      (∀ t, deriv (deriv j) t + (g.scalarCurvature (γ t) / 2) * j t = ρ t) →
      ∀ t ∈ Icc 0 T,
        (V t : B) = j t • (P 1 t : B) ∧
        alongCurve g.leviCivita γ (fun r ↦ (V r : B)) t = deriv j t • P 1 t := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle IBm ∞ B (fun x : M ↦ TangentSpace IBm x) :=
    instIsContMDiffRiemannianBundle g
  let γ := g.geodesic z
  let F := fun s : ℝ ↦ (g.conformal (s • u)).geodesic z
  have hcentral : F 0 = γ := by simp [F, γ]
  dsimp only
  intro P ρ j hTan hP hOrtho hzero hnormal hj hj₀ hj₁ hODE
  let V : ∀ t, TangentSpace IBm (γ t) := fun t ↦ (curveVelocity IBm (fun s ↦ F s t) 0 : B)
  let J : ∀ t, TangentSpace IBm (γ t) := fun t ↦ j t • P 1 t
  have hγ : IsGeodesicCurve IBm γ :=
    isGeodesicCurveOn_univ.mp
      (isGeodesicCurveOnFrom_maximalGeodesic_univ_of_compactSpace z.proj z.snd).isGeodesicCurveOn
  have hV : ContMDiff IR (IBm).tangent 2 (fun t ↦ TotalSpace.mk' B (γ t) (V t)) := by
    rw [← hcentral]
    intro t
    apply ((smooth_conformalGeodesic g u z).contMDiffAt (x := (0, t))).contMDiffAt_curveVelocity_fst
      (by simp) |>.comp t
    exact (contDiff_const.prodMk contDiff_id).contMDiff.contMDiffAt
  have hJ : ContMDiff IR (IBm).tangent 2 (fun t ↦ TotalSpace.mk' B (γ t) (J t)) := by
    intro t
    exact (hj.contMDiff.contMDiffAt.smul_totalSpace (hP 1 t).1).of_le (by simp)
  have hcoord (t : ℝ) : DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ (P 1) (γ t)) t :=
    differentiableAt_sectionCoord γ (P 1) ((hP 1 t).1.mdifferentiableAt (by simp))
      (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IBm) (γ t))
  have hderiv (t : ℝ) : alongCurve g.leviCivita γ J t = deriv j t • P 1 t := by
    change alongCurve g.leviCivita γ (fun r ↦ j r • P 1 r) t = _
    rw [alongCurve_smul _ _ _ _ (hj.differentiable (by simp) t) (hcoord t), (hP 1 t).2,
      smul_zero, add_zero]
  have hJ_eq (t : ℝ) :
      alongCurve g.leviCivita γ (alongCurve g.leviCivita γ J) t +
        g.leviCivita.curvatureTensor (γ t) (J t) (curveVelocity IBm γ t)
          (curveVelocity IBm γ t) = ρ t • P 1 t := by
    have hdj : Differentiable ℝ (deriv j) :=
      ((contDiff_succ_iff_deriv (n := 1)).mp (hj.of_le (by norm_num))).2.2.differentiable one_ne_zero
    rw [funext hderiv, alongCurve_smul _ _ _ _ (hdj t) (hcoord t), (hP 1 t).2, smul_zero, add_zero]
    have hdim : finrank ℝ (TangentSpace IBm (γ t)) = 2 :=
      (TauCeti.finrank_tangentSpace (γ t)).trans Fact.out
    have hR := (leviCivitaConnection IBm M).curvatureTensor_eq_scalarCurvature_div_two_smul
      (isMetricCompatible_leviCivitaConnection IBm) hdim
    change _ + (leviCivitaConnection IBm M).curvatureTensor (γ t) (j t • P 1 t)
      (curveVelocity IBm γ t) (curveVelocity IBm γ t) = _
    rw [← hTan t, hR]
    have hinner := orthonormal_iff_ite.mp (hOrtho t)
    simp only [real_inner_smul_left, hinner, ite_true, ite_eq_right (by decide : (1 : Fin 2) ≠ 0),
      mul_zero, zero_smul, one_mul, sub_zero, smul_smul,
      ← ContMDiffRiemannianMetric.scalarCurvature_def (g := g), ← add_smul]
    exact congrArg (fun a : ℝ ↦ a • P 1 t) (hODE t)
  have hV_eq (t : ℝ) (ht : t ∈ Icc 0 T) :
      alongCurve g.leviCivita γ (alongCurve g.leviCivita γ V) t +
        g.leviCivita.curvatureTensor (γ t) (V t) (curveVelocity IBm γ t)
          (curveVelocity IBm γ t) = ρ t • P 1 t := by
    have hF : alongCurve g.leviCivita γ (alongCurve g.leviCivita γ V) t +
        g.leviCivita.curvatureTensor (γ t) (V t) (curveVelocity IBm γ t)
          (curveVelocity IBm γ t) = conformalForcing g u (curveVelocity IBm γ t) := by
      have hf := conformal_geodesic_variation_eq_forcing g u z t
      dsimp only at hf
      have he : (g.conformal ((0 : ℝ) • u)).geodesic z = γ := hcentral
      rw [he] at hf
      exact hf
    have hdu : mvfderiv IBm u (γ t) (P 0 t) = 0 := by
      rw [hTan]
      have hd := hasDerivAt_comp_curve (u.contMDiff.mdifferentiable (by simp) (γ t))
        (hasMFDerivAt_curveVelocity (hγ.contMDiff_infty.mdifferentiable (by simp) t))
      have hz : (u : M → ℝ) ∘ γ = fun _ ↦ (0 : ℝ) := funext hzero
      rw [hz] at hd
      exact hd.unique (hasDerivAt_const t 0)
    have hf : conformalForcing g u (curveVelocity IBm γ t) = ρ t • P 1 t :=
      (hTan t) ▸ conformalForcing_eq_normal g u _ (hOrtho t) hdu (hnormal t ht)
    exact hF.trans hf
  have hdata := conformal_geodesic_variation_initial g u z
  dsimp only at hdata
  change _ ∧ alongCurve g.leviCivita (F 0) (fun r ↦ (V r : B)) 0 = 0 at hdata
  rw [hcentral] at hdata
  have h0 : V 0 = J 0 := by
    change V 0 = j 0 • P 1 0
    rw [hj₀, zero_smul]
    exact hdata.1
  have h1 : alongCurve g.leviCivita γ V 0 = alongCurve g.leviCivita γ J 0 := by
    rw [hderiv, hj₁, zero_smul]
    exact hdata.2
  intro t ht
  have h := eq_jet_of_eq_jacobi_forcing hγ hT V J hV hJ h0 h1
    (fun r hr ↦ (hV_eq r hr).trans (hJ_eq r).symm) t ht
  exact ⟨h.1, h.2.trans (hderiv t)⟩

end Grassmannian
