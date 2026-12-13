module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.DensityRatio
import TauCeti.Analysis.Calculus.ContDiff.Indicator

/-! # From smooth functions to test densities, with support control -/

@[expose] public noncomputable section

open MeasureTheory Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]
  [MeasurableSpace E] [BorelSpace E] [MeasurableSpace N] [BorelSpace N]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

namespace ScalarDistribution

variable [CompactSpace N] {μ : Measure N}
    (hμ : ∀ p : N, ∃ D : E → ℝ, ContDiffOn ℝ ∞ D (chartAt E p).target ∧
      (∀ w ∈ (chartAt E p).target, 0 < D w) ∧
      (μ.restrict (chartAt E p).source).map (chartAt E p) =
        (volume.restrict (chartAt E p).target).withDensity (fun w ↦ ENNReal.ofReal (D w)))

include hμ

theorem exists_density_local (a : N) {ψ : N → ℝ} (hψ : ContMDiff IE 𝓘(ℝ) ∞ ψ)
    (hs : tsupport ψ ⊆ (chartAt E a).source) :
    ∃ ρ : Dens, DensityRatio μ ρ ψ ∧ closure {x | ρ x ≠ 0} ⊆ tsupport ψ := by
  obtain ⟨D,hd,hp,hm⟩ := hμ a
  let c := chartAt E a
  let F (w : E) := ψ (c.symm w) * D w
  let K := c '' tsupport ψ
  have hc : IsCompact K := (isClosed_tsupport ψ).isCompact.image_of_continuousOn
    (c.continuousOn.mono hs)
  have ht : K ⊆ c.target := image_subset_iff.mpr fun _ hx ↦ c.map_source (hs hx)
  have hF : ContDiffOn ℝ ∞ F c.target :=
    (contMDiffOn_iff_contDiffOn.mp (hψ.comp_contMDiffOn contMDiffOn_chart_symm)).mul hd
  have hk : c.target ∩ Function.support F ⊆ K := by
    rintro w ⟨hw,hne⟩
    exact ⟨c.symm w,subset_tsupport ψ (left_ne_zero_of_mul
      (show ψ (c.symm w) * D w ≠ 0 from hne)),c.right_inv hw⟩
  have hf := hF.contDiff_indicator_of_isClosed c.open_target hc.isClosed ht hk
  have hsub : tsupport (c.target.indicator F) ⊆ K := by
    refine closure_minimal ?_ hc.isClosed
    intro w hw
    by_cases hy : w ∈ c.target
    · exact hk ⟨hy,fun h ↦ hw ((indicator_of_mem hy F).trans h)⟩
    · exact (hw (indicator_of_notMem hy F)).elim
  let φ : 𝓓(chartRegion E a, ℝ) := ⟨c.target.indicator F, hf,
    hc.of_isClosed_subset (isClosed_tsupport _) hsub, hsub.trans ht⟩
  refine ⟨coordinateDensity E a φ,?_,?_⟩
  · have he : c.source.indicator ((fun y ↦ φ y / D y) ∘ c) = ψ := by
      funext x
      by_cases hx : x ∈ c.source
      · rw [indicator_of_mem hx,Function.comp_apply]
        change c.target.indicator F (c x) / D (c x) = ψ x
        rw [indicator_of_mem (c.map_source hx)]
        simp only [F, c.left_inv hx, mul_div_cancel_right₀ _ (hp _ (c.map_source hx)).ne']
      · rw [indicator_of_notMem hx,image_eq_zero_of_notMem_tsupport fun h ↦ hx (hs h)]
    rw [← he]
    exact ratio_coordinateDensity hd hp hm φ
  · rw [support_coordinateDensity]
    rintro _ ⟨w,hw,rfl⟩
    obtain ⟨x,hx,rfl⟩ := hsub hw
    exact (c.left_inv (hs hx)).symm ▸ hx

variable (E) in
/-- Multiplication by a smooth positive measure converts a scalar test
to a test density without enlarging its support. -/
theorem exists_density [IsFiniteMeasure μ] {ψ : N → ℝ} (hψ : ContMDiff IE 𝓘(ℝ) ∞ ψ) :
    ∃ ρ : Dens, DensityRatio μ ρ ψ ∧ closure {x | ρ x ≠ 0} ⊆ tsupport ψ := by
  obtain ⟨n,χ,p,hχ,hs⟩ := isCompact_univ.exists_finite_smooth_sum_eq_one_subordinate
    IE (fun x : N ↦ (chartAt E x).open_source) fun x _ ↦ mem_iUnion.mpr ⟨x, mem_chart_source E x⟩
  let F (i : Fin n) (x : N) := χ i x * ψ x
  have hF (i) : ContMDiff IE 𝓘(ℝ) ∞ (F i) := (χ i).contMDiff.mul hψ
  choose ρ hρ hsup using fun i ↦ exists_density_local hμ (p i) (hF i)
    (tsupport_mul_subset_left.trans (hχ i))
  have he (x : N) : ∑ i, F i x = ψ x := by
    simp only [F, ← Finset.sum_mul, hs _ (mem_univ x),one_mul]
  refine ⟨∑ i, ρ i, ⟨hψ,?_⟩,?_⟩
  · intro f hf A hb
    rw [map_sum]
    simp_rw [← he, Finset.sum_smul]
    rw [integral_finsetSum]
    · exact Finset.sum_congr rfl fun i _ ↦ (hρ i).2 hf hb
    · intro i _
      have hi := (hF i).continuous.integrable_of_hasCompactSupport (μ := μ)
        (HasCompactSupport.of_compactSpace _)
      refine (hi.norm.mul_const A).mono'
        (((hF i).continuous.measurable.smul hf).aestronglyMeasurable) ?_
      exact ae_of_all _ fun x ↦ (norm_smul_le _ _).trans
        (mul_le_mul_of_nonneg_left (hb _) (norm_nonneg _))
  · refine closure_minimal ?_ (isClosed_tsupport ψ)
    intro x hx
    by_contra hn
    apply hx
    rw [BundleTest.sum_apply]
    refine Finset.sum_eq_zero fun i _ ↦ ?_
    by_contra hi
    exact hn (tsupport_mul_subset_right (hsup i (subset_closure hi)))

end ScalarDistribution
end GrassmannianEquidistribution

