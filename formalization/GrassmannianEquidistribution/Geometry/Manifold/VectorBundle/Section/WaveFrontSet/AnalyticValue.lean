module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.WaveFrontSet.Representative
public import GrassmannianEquidistribution.Analysis.Distribution.AnalyticValue

/-! # Pointwise analytic representative on the regular locus -/

@[expose] public noncomputable section

open Filter Bundle Set TauCeti Distribution MeasureTheory
open scoped Manifold ContDiff Distributions Topology

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N]
  [MeasurableSpace E] [BorelSpace E] [SigmaCompactSpace N]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

namespace ScalarDistribution

variable (u : ScalarDistribution E N) {z : N}

/-- The value of the distribution on its analytic locus. -/
def analyticValue (z : N) : ℂ :=
  Microlocal.analyticValue (u.read z) (chartAt E z z)

theorem value_eq {U : Set N} (ho : IsOpen U) (hz : z ∈ U)
    {f : N → ℂ} (hf : Continuous f) (ha : ContMDiffOn IE 𝓘(ℝ, ℂ) ω f U)
    (he : ∀ ρ : Dens, closure {x | ρ x ≠ 0} ⊆ U → u ρ = densityIntegral E f ρ) :
    u.analyticValue z = f z := by
  let c := chartAt E z
  have hcz := mem_chart_source E z
  have h := (u.representative_iff_chart hcz).mp ⟨U,ho,hz,f,hf,ha,he⟩
  have hv := c.continuousOn_symm.isOpen_inter_preimage c.open_target ho
  have hm : c z ∈ c.target ∩ c.symm ⁻¹' U :=
    ⟨c.map_source hcz,by simpa [c.left_inv hcz] using hz⟩
  refine (h.value_eq hv hm ((hf.comp_continuousOn c.continuousOn_symm).mono inter_subset_left)
    ?_).trans (congrArg f (c.left_inv hcz))
  intro φ hs
  rw [read_apply, he, densityIntegral_coordinateDensity E hf]
  · rfl
  · rw [support_coordinateDensity]
    rintro _ ⟨w,hw,rfl⟩
    exact (hs hw).2

theorem contMDiffAt_analyticValue (h : u.HasAnalyticRepresentative z) :
    ContMDiffAt IE 𝓘(ℝ, ℂ) ω u.analyticValue z := by
  obtain ⟨U,ho,hz,f,hf,ha,he⟩ := h
  exact (ha.contMDiffAt (ho.mem_nhds hz)).congr_of_eventuallyEq
    ((ho.eventually_mem hz).mono fun _ hy ↦ u.value_eq ho hy hf ha he)

theorem constant_patch (h : u.HasAnalyticRepresentative z)
    {c : ℂ} (hc : ∀ᶠ w in 𝓝 z, u.analyticValue w = c) :
    ∃ U : Set N, IsOpen U ∧ z ∈ U ∧
      ∀ ρ : Dens, closure {x | ρ x ≠ 0} ⊆ U → u ρ = densityIntegral E (fun _ ↦ c) ρ := by
  obtain ⟨V,ho,hz,f,hf,ha,he⟩ := h
  obtain ⟨U,hs,hu,hm⟩ := mem_nhds_iff.mp
    (inter_mem (ho.mem_nhds hz) (inter_mem ((chartAt E z).open_source.mem_nhds
      (mem_chart_source E z)) hc))
  refine ⟨U,hu,hm,fun ρ hρ ↦ ?_⟩
  rw [he ρ (fun _ hx ↦ (hs (hρ hx)).1)]
  obtain ⟨φ,rfl,_⟩ := existsUnique_test E z ρ (fun _ hx ↦ (hs (hρ hx)).2.1)
  rw [support_coordinateDensity] at hρ
  rw [densityIntegral_coordinateDensity E hf,
    densityIntegral_coordinateDensity E continuous_const]
  refine integral_congr_ae (ae_of_all _ fun y ↦ ?_)
  by_cases hy : y ∈ tsupport φ
  · have hy' := hs (hρ ⟨y,hy,rfl⟩)
    exact congrArg (φ y • ·) ((u.value_eq ho hy'.1 hf ha he).symm.trans hy'.2.2)
  · simp [image_eq_zero_of_notMem_tsupport hy]

end ScalarDistribution
end GrassmannianEquidistribution

