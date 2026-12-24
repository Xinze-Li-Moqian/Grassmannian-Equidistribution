module

public import Grassmannian.Geometry.Riemannian.Conformal
public import Grassmannian.Geometry.Riemannian.Topology
import Grassmannian.Geometry.UnitTangentBundle.Radial
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Conformal
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Relative.DensityFamily
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Baire.CompleteMetrizable

/-! A conformal class is closed among smooth metrics on a surface.
The relative volume density recovers the positive rescaling factor. -/

@[expose] public noncomputable section

open Bundle Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace Grassmannian.SmoothMetric

open ContMDiffRiemannianMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M

theorem isClosed_conformalClass (g : G) : IsClosed g.conformalClass := by
  let A := {h : G | ∀ x (v w : TangentSpace IB x),
    h.inner x v w = relativeVolumeDensity g h x * g.inner x v w}
  have he : g.conformalClass = A := by
    ext h
    constructor
    · rintro ⟨u, rfl⟩ x v w
      rw [conformal_inner, conformal, relativeVolumeDensity_rescale]
      simp [Fact.out (p := finrank ℝ B = 2)]
    · intro hh
      have hp (x : M) : 0 < relativeVolumeDensity g h x := relativeVolumeDensity_pos g h x
      let _ : IsManifold IB ((∞ : ℕ∞ω) + 1) M := by simpa using (inferInstance : IsManifold IB ∞ M)
      have hd : ContMDiff IB 𝓘(ℝ) ∞ (relativeVolumeDensity g h) :=
        contMDiff_relativeVolumeDensity g h le_rfl le_rfl
      have hs : ContMDiff IB 𝓘(ℝ) ∞ (fun x ↦ Real.log (relativeVolumeDensity g h x)) := by
        intro x
        exact (Real.contDiffAt_log.mpr (hp x).ne').contMDiffAt.comp x (hd x)
      let u : C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯ := ⟨fun x ↦ Real.log (relativeVolumeDensity g h x) / 2,
        hs.div_const _⟩
      refine ⟨u, ?_⟩
      ext x v w
      rw [conformal_inner, hh x v w]
      change Real.exp (2 * (Real.log (relativeVolumeDensity g h x) / 2)) * _ = _
      rw [mul_comm 2, div_mul_cancel₀ _ (by norm_num : (2 : ℝ) ≠ 0), Real.exp_log (hp x)]
  rw [he]
  show IsClosed {h : G | ∀ x (v w : TangentSpace IB x),
    h.inner x v w = relativeVolumeDensity g h x * g.inner x v w}
  simp only [ofPred_forall]
  refine isClosed_iInter fun x ↦ isClosed_iInter fun v ↦ isClosed_iInter fun w ↦ ?_
  have hρ := (continuous_relativeVolumeDensity_family g id (continuous_metricTensor_chartCk ⊤)).comp
    (continuous_id.prodMk (continuous_const (y := x)))
  exact isClosed_eq
    (continuous_metric_pairing ⊤ (x := fun _ : G ↦ x) (u := fun _ ↦ v) (w := fun _ ↦ w)
      (g := id) continuous_const continuous_const continuous_id)
    (hρ.mul continuous_const)

theorem conformalClass_baire [CompactSpace M] (g : G) : BaireSpace g.conformalClass := by
  let _ := Grassmannian.smoothMetric_completelyMetrizable B M
  let _ := g.isClosed_conformalClass.isCompletelyMetrizableSpace
  infer_instance

end Grassmannian.SmoothMetric
