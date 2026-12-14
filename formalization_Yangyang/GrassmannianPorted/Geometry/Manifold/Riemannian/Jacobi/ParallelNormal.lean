-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ParallelNormal.lean (last changed 7f9e95840c, sha256 241a8b17353802dabf00f1ec8d138ee74e0799952f1c969f76d115b7d788cb86).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.ParallelFrame
import TauCeti.Geometry.Manifold.MFDeriv.Curve.Lift

/-!
# Parallel tangent and normal frame along a complete unit-speed surface geodesic

The frame is chosen at one time, then extended over the parameter line.
In particular we never impose a periodicity condition on its normal.
-/

@[expose] public section

open Bundle CovariantDerivative Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold InnerProductSpace

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
  [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]
  {γ : ℝ → M}

theorem parallel_tangent_frame (hγ : IsGeodesicCurve I γ)
    (h0 : ‖curveVelocity I γ 0‖ = 1) (hd : Module.finrank ℝ B = 2) :
    ∃ P : Fin 2 → ∀ t, TangentSpace I (γ t),
      (∀ t, P 0 t = curveVelocity I γ t) ∧
      (∀ i t, ContMDiffAt 𝓘(ℝ) I.tangent ∞ (fun u ↦ TotalSpace.mk' B (γ u) (P i u)) t ∧
        alongCurve (leviCivitaConnection I M) γ (P i) t = 0) ∧
      ∀ t, Orthonormal ℝ (fun i ↦ P i t) := by
  let v := fun _ : Fin 2 ↦ curveVelocity I γ 0
  have hv : Orthonormal ℝ (({0} : Set (Fin 2)).domRestrict v) := by
    rw [orthonormal_iff_ite]
    intro i j
    rw [ite_eq_left (Subsingleton.elim i j)]
    change ⟪curveVelocity I γ 0, curveVelocity I γ 0⟫_ℝ = 1
    rw [real_inner_self_eq_norm_sq, h0, one_pow]
  have hdim : Module.finrank ℝ (TangentSpace I (γ 0)) = Fintype.card (Fin 2) := by
    rw [TauCeti.finrank_tangentSpace, hd, Fintype.card_fin]
  obtain ⟨e, he⟩ := hv.exists_orthonormalBasis_extension_of_card_eq hdim
  obtain ⟨P, hp, hpar, ho⟩ := hγ.exists_parallel_orthonormalBasis 0 e
  refine ⟨P, fun t ↦ ?_, hpar, fun t ↦ ?_⟩
  · have hc : ContMDiff 𝓘(ℝ) I.tangent ∞
        (fun u ↦ TotalSpace.mk' B (γ u) (curveVelocity I γ u)) := by
      simpa only [show (fun u ↦ TotalSpace.mk' B (γ u) (curveVelocity I γ u)) =
        curveVelocityLift I γ from funext fun u ↦ (curveVelocityLift_apply γ u).symm]
        using hγ.contMDiff_infty.contMDiff_curveVelocityLift (m := ∞) (by simp)
    exact (isMetricCompatible_leviCivitaConnection I).eq_of_alongCurve_eq_zero_of_mdifferentiableAt
      (V := P 0) (W := curveVelocity I γ) isPreconnected_univ
      (fun u _ ↦ (hpar 0 u).1.mdifferentiableAt (by simp))
      (fun u _ ↦ hc.mdifferentiable (by simp) u) (fun u _ ↦ (hpar 0 u).2)
      (fun u _ ↦ by rw [← acceleration_def]; exact hγ.acceleration_eq_zero u)
      (mem_univ 0) (mem_univ t) ((hp 0).trans (he 0 (mem_singleton _)))
  · obtain ⟨b, hb⟩ := ho t
    rw [← show ⇑b = fun i ↦ P i t from funext hb]
    exact b.orthonormal

end GrassmannianEquidistribution
