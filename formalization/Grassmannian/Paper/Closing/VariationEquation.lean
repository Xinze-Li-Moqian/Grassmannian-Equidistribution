module

public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Variation
import TauCeti.Geometry.Manifold.MFDeriv.Parametric.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Surface
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Surface

/-! Differentiating acceleration in a general variation gives the
inhomogeneous Jacobi operator along the central curve. -/

@[expose] public noncomputable section

open Bundle CovariantDerivative Filter Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
  [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

local notation "D" => leviCivitaConnection I M
local notation "P" => ℝ × ℝ
local notation "IP" => 𝓘(ℝ, P)

/-- The acceleration derivative along the variation parameter is the sum
of the second time derivative and the curvature term. -/
theorem acceleration_variation_eq_jacobi_operator (F : ℝ → ℝ → M) (s : ℝ)
    (hF : ContMDiff IP I 3 (fun p : P ↦ F p.1 p.2)) (t : ℝ) :
    let γ := F s
    let V := fun r ↦ curveVelocity I (fun q ↦ F q r) s
    alongCurve D γ (alongCurve D γ V) t +
      (D).curvatureTensor (γ t) (V t) (curveVelocity I γ t) (curveVelocity I γ t) =
      alongCurve D (fun q ↦ F q t) (fun q ↦ acceleration D (F q) t) s := by
  let γ := F s
  let V := fun r ↦ curveVelocity I (fun q ↦ F q r) s
  let W := fun q r ↦ curveVelocity I (F q) r
  change alongCurve D γ (alongCurve D γ V) t +
      (D).curvatureTensor (γ t) (V t) (curveVelocity I γ t) (curveVelocity I γ t) =
      alongCurve D (fun q ↦ F q t) (fun q ↦ acceleration D (F q) t) s
  have htor : (D).IsTorsionFree :=
    (isTorsionFree_iff_torsion_eq_zero _).2 (torsion_leviCivitaConnection_eq_zero I)
  have : IsManifold I (minSmoothness ℝ 2) M := IsManifold.of_le (n := ∞) (by simp)
  have hFs (r : ℝ) : ContMDiffAt IP I 3 (fun p : P ↦ F p.1 p.2) (s, r) := hF.contMDiffAt
  have hW : ContMDiffAt IP (I).tangent 2
      (fun p : P ↦ TotalSpace.mk' E (F p.1 p.2) (W p.1 p.2)) (s, t) :=
    (hFs t).contMDiffAt_curveVelocity_snd (by norm_num)
  have hinner (r : ℝ) : alongCurve D γ V r =
      alongCurve D (fun q ↦ F q r) (fun q ↦ W q r) s :=
    alongCurve_curveVelocity_comm D htor (f := F) (u := s) (v := r)
      ((hFs r).of_le (by rw [minSmoothness_of_isRCLikeNormedField]; norm_num))
  have hcomm := alongCurve_alongCurve_sub_alongCurve_alongCurve D (W := W) hW
  rw [funext hinner]
  simp only [acceleration_def]
  rw [add_comm]
  exact ((sub_eq_iff_eq_add).mp hcomm).symm

/-- If the acceleration vanishes in the central metric and is a parameter
times a differentiable field, that field supplies the first-order forcing. -/
theorem acceleration_variation_eq_linear_forcing (F : ℝ → ℝ → M)
    (hF : ContMDiff IP I 3 (fun p : P ↦ F p.1 p.2)) (t : ℝ)
    (A : ∀ s, TangentSpace I (F s t))
    (hA : DifferentiableAt ℝ (sectionCoord ℝ (F := E) (fun s ↦ F s t) A (F 0 t)) 0)
    (hacc : ∀ᶠ s in 𝓝 (0 : ℝ), acceleration D (F s) t = s • A s) :
    let γ := F 0
    let V := fun r ↦ curveVelocity I (fun q ↦ F q r) 0
    alongCurve D γ (alongCurve D γ V) t +
      (D).curvatureTensor (γ t) (V t) (curveVelocity I γ t) (curveVelocity I γ t) = A 0 := by
  dsimp only
  rw [acceleration_variation_eq_jacobi_operator F 0 hF t]
  have hD := alongCurve_congr D (fun s ↦ F s t) (fun s ↦ acceleration D (F s) t) hacc
  exact hD.trans ((alongCurve_smul D (fun s ↦ F s t) A id differentiableAt_id hA).trans (by simp))

end Grassmannian
