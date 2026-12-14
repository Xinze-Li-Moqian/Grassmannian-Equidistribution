-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Pullback/Parameter.lean (last changed 7f9e95840c, sha256 d08b7c16a600f8a81e1bad3be0c95eafa2db6a7be0f72e57bf202fd83bbad449).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Geometry.Manifold.Riemannian.Pullback.Topology
import TauCeti.Geometry.Manifold.VectorBundle.NondegenerateMetric.Family
import TauCeti.Geometry.Manifold.Diffeomorph.Basic
import TauCeti.Analysis.Calculus.IteratedFDeriv.Prod

/-!
# Smooth families of pullbacks in the smooth metric topology

At every order the derivative in the chart variable is the restriction of
the joint derivative to vectors with zero parameter component.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold ContMDiffRiemannianMetric
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {E P F : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem continuous_iteratedFDeriv_slices {s : Set E} {f : P × E → F}
    (hf : ∀ p : P, ∀ y ∈ s, ContDiffAt ℝ ∞ f (p, y)) (m : ℕ) :
    Continuous (fun q : P × s ↦ iteratedFDeriv ℝ m (fun y ↦ f (q.1, y)) q.2) := by
  have hj : Continuous (fun q : P × s ↦ iteratedFDeriv ℝ m f (q.1, q.2.val)) := by
    refine continuous_iff_continuousAt.mpr fun q ↦ ?_
    exact ((hf q.1 _ q.2.property).continuousAt_iteratedFDeriv (k := m) (by simp)).comp'
      (f := fun z : P × s ↦ (z.1, z.2.val)) (x := q)
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)).continuousAt
  have he (q : P × s) := (hf q.1 _ q.2.property).iteratedFDeriv_prod_right m (by simp)
  simp_rw [he]
  exact (ContinuousMultilinearMap.compContinuousLinearMapL
    (fun _ : Fin m ↦ ContinuousLinearMap.inr ℝ P E)).continuous.comp hj

variable [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]

local notation "IE" => 𝓘(ℝ, E)
local notation "IP" => 𝓘(ℝ, P)

set_option maxHeartbeats 800000 in
theorem continuous_metric_family
    (g : P → ContMDiffRiemannianMetric IE ∞ E (fun x : M ↦ TangentSpace IE x))
    (hg : ContMDiff ((IP).prod IE) ((IE).prod 𝓘(ℝ, E →L[ℝ] E →L[ℝ] ℝ)) ∞
      (fun q : P × M ↦ TotalSpace.mk' (E →L[ℝ] E →L[ℝ] ℝ)
        (E := fun x : M ↦ TangentSpace IE x →L[ℝ] TangentSpace IE x →L[ℝ] ℝ) q.2
        ((g q.1).inner q.2))) : Continuous g := by
  obtain ⟨G, hG⟩ :=
    ContMDiffNondegenerateMetricFamily.exists_metric_eq_toNondegenerateMetric g hg
  refine (continuous_chartCk_iff ⊤ (g := g)).2 ?_
  intro x m _
  apply continuous_iteratedFDeriv_slices
    (f := fun q : P × E ↦ ((g q.1).toNondegenerateMetric.chartMetric x) q.2)
  intro p y hy
  have h := G.contMDiffAt_chartMetric x (q := (p, y)) hy (by simp)
  rw [← modelWithCornersSelf_prod, chartedSpaceSelf_prod] at h
  simpa only [hG] using h.contDiffAt

theorem continuous_pullback_family
    (g : ContMDiffRiemannianMetric IE ∞ E (fun x : M ↦ TangentSpace IE x))
    (Φ : P → M ≃ₘ^∞⟮IE, IE⟯ M)
    (hs : ContMDiff ((IP).prod IE) IE ∞ (fun q : P × M ↦ Φ q.1 q.2)) :
    Continuous (fun p ↦ (Φ p).pullbackMetricHomeomorph ⊤ g) := by
  apply continuous_metric_family
  have he (p : P) := Diffeomorph.pullbackMetricHomeomorph_apply ⊤ (Φ p) g
    ((Φ p).contMDiff.of_le (by simp))
    (fun x ↦ Function.LeftInverse.injective
      ((Φ p).mfderiv_symm_apply_mfderiv_apply (by simp) x))
  simp_rw [he]
  intro q
  exact g.contMDiffAt_uncurry_pullback (Φ := fun p ↦ Φ p) (hs.of_le (by simp))
    (fun p x ↦ Function.LeftInverse.injective
      ((Φ p).mfderiv_symm_apply_mfderiv_apply (by simp) x)) q

end GrassmannianEquidistribution

