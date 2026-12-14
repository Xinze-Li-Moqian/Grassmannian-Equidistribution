module

public import TauCeti.Geometry.Manifold.Riemannian.Covering.CartanHadamard
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Basic
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Completeness
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Polar.ConstantCurvature

@[expose] public noncomputable section

open Bundle CovariantDerivative TauCeti TauCeti.Manifold
open scoped ContDiff InnerProductSpace Manifold

namespace GrassmannianYangyang.Provider.ParallelLaw

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {N : Type*} [MetricSpace N] [ChartedSpace B N] [IsManifold 𝓘(ℝ, B) ∞ N]
  [RiemannianBundle (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) N] [CompleteSpace N]

local notation "I" => 𝓘(ℝ, B)

omit [FiniteDimensional ℝ B] in
private theorem norm_of_radial_and_normal
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] (L : E →L[ℝ] F) (u : E)
    (hu : u ≠ 0) (hr : ‖L u‖ = ‖u‖)
    (hn : ∀ w : E, ⟪u, w⟫_ℝ = 0 → ‖L w‖ = ‖w‖)
    (ho : ∀ w : E, ⟪u, w⟫_ℝ = 0 → ⟪L u, L w⟫_ℝ = 0) (v : E) : ‖L v‖ = ‖v‖ := by
  let a := ⟪u, v⟫_ℝ / ‖u‖ ^ 2
  let w := v - a • u
  have hden : ‖u‖ ^ 2 ≠ 0 := pow_ne_zero 2 (norm_ne_zero_iff.mpr hu)
  have hw : ⟪u, w⟫_ℝ = 0 := by
    change ⟪u, v - a • u⟫_ℝ = 0
    rw [inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq]
    exact sub_eq_zero.mpr ((div_mul_cancel₀ _ hden).symm)
  have hv : a • u + w = v := by simp [w]
  rw [← hv, ← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)]
  rw [L.map_add, L.map_smul, norm_add_sq_real, norm_add_sq_real,
    real_inner_smul_left, real_inner_smul_left, ho w hw, hw, hn w hw, norm_smul, norm_smul, hr]

private theorem flat_exp_norm (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) 0) (u v : TangentSpace I p) :
    ‖mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I N p) u v‖ = ‖v‖ := by
  let L := mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I N p) u
  have hd : u ∈ expDomain I N p := by simp [expDomain_eq_univ_of_completeSpace]
  have hnormal (w : TangentSpace I p) (hw : ⟪u, w⟫_ℝ = 0) : ‖L w‖ = ‖w‖ := by
    have h := norm_mfderiv_riemannianExp_of_inner_eq_zero_of_hasSectionalCurvatureAt hd
      (fun _ _ ↦ hK.hasSectionalCurvatureAt _) w ((real_inner_comm u w).trans hw)
    simpa only [zero_mul, curvatureSine_zero_left, abs_one, one_mul] using h
  change ‖L v‖ = ‖v‖
  by_cases hu : u = 0
  · exact hnormal v (by simp [hu])
  refine norm_of_radial_and_normal L u hu (norm_mfderiv_riemannianExp_radial hd) hnormal ?_ v
  intro w hw
  have hdu : (1 : ℝ) • u ∈ expDomain I N p := by simpa using hd
  let orthogonalAt (x z : TangentSpace I p) : Prop :=
    let D := mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I N p) x
    ⟪D u, D z⟫_ℝ = 0
  have hang : orthogonalAt ((1 : ℝ) • u) ((1 : ℝ) • w) :=
    inner_mfderiv_riemannianExp_radial_angular hdu hw
  simpa only [one_smul ℝ] using hang

/-- On a complete simply connected flat manifold the exponential map is a Riemannian isometry. -/
def flatExponential [SimplyConnectedSpace N] (p : N)
    (hK : (leviCivitaConnection I N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection I) 0) :
    RiemannianIsometry 𝓘(ℝ, TangentSpace I p) I (TangentSpace I p) N where
  toDiffeomorph := cartanHadamardDiffeomorph
    (fun x u w h ↦ ((hK.hasSectionalCurvatureAt x).sectionalCurvature_eq u w h).le) p
  inner_mfderiv' := by
    intro x u v
    rw [coe_cartanHadamardDiffeomorph]
    have hnorm (w : TangentSpace 𝓘(ℝ, TangentSpace I p) x) :
        ‖mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I N p) x w‖ = ‖w‖ :=
      flat_exp_norm p hK x w
    rw [
      real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two,
      ← map_add, hnorm, hnorm, hnorm,
      real_inner_eq_norm_add_mul_self_sub_norm_mul_self_sub_norm_mul_self_div_two]

end GrassmannianYangyang.Provider.ParallelLaw
