module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport
import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.CommonCutoffs
import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SmoothInclusion
import TauCeti.Analysis.Distribution.WaveFrontSet.SingularSupport
import TauCeti.Analysis.Fourier.Decay

/-!
# Local analytic wavefront criterion and analytic regularity

Provider for `GE-S2-WF-local` (`GrassmannianYangyang.analyticLocal`),
proving the chart-level analytic direction equivalence and existence of a local
real-analytic representative when the analytic wavefront fiber over a point is empty.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Distribution MeasureTheory TestFunction
open scoped Distributions ContDiff Topology InnerProduct RealInnerProductSpace
open GrassmannianEquidistribution.Microlocal

namespace GrassmannianYangyang.Provider

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E} (u : 𝓓'(Ω, ℂ))

/-- GE-S2-WF-local provider: chart-level analytic direction characterization and
existence of a local real-analytic representative where the analytic wavefront fiber vanishes. -/
theorem analyticLocal [MeasurableSpace E] [BorelSpace E] :
    (∀ p ξ : E, p ∈ Ω → ξ ≠ 0 →
      ((p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ)) ∧
    ∀ p : E, p ∈ Ω → (∀ ξ : E, (p, ξ) ∉ analyticWaveFront u) →
      HasAnalyticRepresentative u p := by
  have hcrit : ∀ p ξ : E, p ∈ Ω → ξ ≠ 0 →
      ((p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ) := by
    intro p ξ hp hξ
    change ¬(p ∈ Ω ∧ ξ ≠ 0 ∧ ¬IsAnalyticDirection u p ξ) ↔ IsAnalyticDirection u p ξ
    tauto
  refine ⟨hcrit, ?_⟩
  intro p hp hno
  have hsmooth : ∀ ξ : E, ξ ≠ 0 → u.IsMicrolocallySmoothAt p ξ := fun ξ hξ ↦
    IsAnalyticDirection.isMicrolocallySmoothAt ((hcrit p ξ hp hξ).mp (hno ξ))
  obtain ⟨U, hU, hdecay⟩ := exists_nhds_forall_decay_of_forall_isMicrolocallySmoothAt hsmooth
  obtain ⟨χ, W, hW, hpW, hχ, hχU⟩ :=
    exists_eqOn_one_tsupport_subset (n := ⊤) (𝕜 := ℂ) hU hp
  obtain ⟨f, hf, hrep⟩ := exists_contDiff_apply_eq_integral_of_forall_decay (hdecay χ hχU)
  have huW : ∀ φ : 𝓓(Ω, ℝ), tsupport φ ⊆ W → u φ = ∫ x, φ x • f x := fun φ hφ ↦
    hrep φ (hχ.mono ((subset_tsupport _).trans hφ))
  have hno_chart : ∀ ξ : E, (p, ξ) ∉ chartAnalyticWaveFrontSet u := hno
  obtain ⟨s, hsW, D, hD, hbound⟩ := exists_common_cutoffs hp hno_chart (hW.mem_nhds hpW)
  have han : AnalyticAt ℝ f p := by
    refine analyticAt_of_fourier_sequence hf (fun n x ↦ s.φ n x * f x)
      (fun n ↦ (s.φ n).contDiff.mul hf)
      (fun n ↦ (s.φ n).hasCompactSupport.mul_right)
      (s.plateau.mono fun x hx n ↦ by rw [hx n, one_mul]) hD ?_
    intro N hN η
    rw [← localFourier_eq_fourier (hf.continuous.locallyIntegrable.locallyIntegrableOn W)
      huW ((s.support N).trans hsW)]
    exact hbound N hN η
  obtain ⟨V, hVsub, hVopen, hpV⟩ := mem_nhds_iff.mp
    (inter_mem (Ω.isOpen.mem_nhds hp)
      (inter_mem (hW.mem_nhds hpW) han.eventually_analyticAt))
  exact ⟨V, hVopen, hpV, fun _ hx ↦ (hVsub hx).1, f, fun _ hx ↦ (hVsub hx).2.2,
    fun φ hφ ↦ huW φ (fun _ hx ↦ (hVsub (hφ hx)).2.1)⟩

end GrassmannianYangyang.Provider
