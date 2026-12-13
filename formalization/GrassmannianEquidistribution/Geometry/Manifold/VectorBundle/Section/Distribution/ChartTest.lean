module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Regular
import TauCeti.Topology.OpenPartialHomeomorph.Support

/-! # Writing coordinate densities against a measure of smooth positive density -/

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

variable {a : N} {D : E → ℝ}
  (hd : ContDiffOn ℝ ∞ D (chartAt E a).target)
  (hp : ∀ w ∈ (chartAt E a).target, 0 < D w)

include hd hp

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] [MeasurableSpace N] [BorelSpace N] in
theorem smooth_chart_ratio (φ : 𝓓(chartRegion E a, ℝ)) :
    ContMDiff IE 𝓘(ℝ) ∞ ((chartAt E a).source.indicator
      ((fun w ↦ φ w / D w) ∘ (chartAt E a))) := by
  let c := chartAt E a
  let h (w : E) := φ w / D w
  have ht : tsupport h ⊆ tsupport φ := by
    apply closure_mono
    intro w hw
    by_contra hn
    exact hw (by simp [h, show φ w = 0 from not_not.mp hn])
  have hc : HasCompactSupport h := φ.hasCompactSupport.isCompact.of_isClosed_subset (isClosed_tsupport h) ht
  have hs : tsupport (c.source.indicator (h ∘ c)) ⊆ c.source := by
    have h' : tsupport h ⊆ c.target := ht.trans φ.tsupport_subset
    exact (c.tsupport_indicator_comp_subset_image hc h').trans
      (image_subset_iff.mpr fun _ hw ↦ c.map_target (h' hw))
  intro x
  by_cases hx : x ∈ c.source
  · have hh : ContDiffAt ℝ ∞ h (c x) :=
      φ.contDiff.contDiffAt.div (hd.contDiffAt (c.open_target.mem_nhds (c.map_source hx)))
        (hp _ (c.map_source hx)).ne'
    refine (hh.contMDiffAt.comp x (contMDiffOn_chart.contMDiffAt (c.open_source.mem_nhds hx)))
      |>.congr_of_eventuallyEq ?_
    filter_upwards [c.open_source.mem_nhds hx] with y hy
    exact indicator_of_mem hy _
  · exact (contMDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
      (notMem_tsupport_iff_eventuallyEq.mp fun h ↦ hx (hs h))

variable [SigmaCompactSpace N] {μ : Measure N}
  (hdens : (μ.restrict (chartAt E a).source).map (chartAt E a) =
    (volume.restrict (chartAt E a).target).withDensity (fun w ↦ ENNReal.ofReal (D w)))

include hdens in
theorem ratio_coordinateDensity (φ : 𝓓(chartRegion E a, ℝ)) :
    let ψ := (chartAt E a).source.indicator ((fun w ↦ φ w / D w) ∘ (chartAt E a))
    ContMDiff IE 𝓘(ℝ) ∞ ψ ∧
      ∀ {f : N → ℂ}, Measurable f → ∀ {A : ℝ}, (∀ x, ‖f x‖ ≤ A) →
        regular E f (coordinateDensity E a φ) = ∫ x, ψ x • f x ∂μ := by
  let c := chartAt E a
  let h (w : E) := φ w / D w
  refine ⟨smooth_chart_ratio hd hp φ, ?_⟩
  intro f hf A hb
  let G (w : E) := h w • f (c.symm w)
  have hm : AEStronglyMeasurable G ((μ.restrict c.source).map c) := by
    rw [hdens]
    have hmD := hd.continuousOn.aemeasurable (μ := volume) c.open_target.measurableSet
    have hmF := hf.comp_aemeasurable (c.continuousOn_symm.aemeasurable (μ := volume) c.open_target.measurableSet)
    exact (((φ.continuous.measurable.aemeasurable.div hmD).smul hmF).aestronglyMeasurable).mono_ac
      (withDensity_absolutelyContinuous ..)
  rw [regular_coordinateDensity E hf hb]
  trans ∫ w, G w ∂((μ.restrict c.source).map c)
  · rw [hdens, integral_withDensity_eq_integral_toReal_smul₀
      (hd.continuousOn.aemeasurable (μ := volume) c.open_target.measurableSet).ennreal_ofReal
      (ae_of_all _ fun w ↦ ENNReal.ofReal_lt_top)]
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero (s := c.target)
      (f := fun y ↦ φ y • f (c.symm y))
      (fun y hy ↦ by rw [image_eq_zero_of_notMem_tsupport fun h ↦ hy (φ.tsupport_subset h),
        zero_smul])]
    apply setIntegral_congr_fun c.open_target.measurableSet
    intro w hw
    simp only [G, h, ENNReal.toReal_ofReal (hp w hw).le, smul_smul,
      mul_div_cancel₀ _ (hp w hw).ne']
  · rw [integral_map (c.continuousOn.aemeasurable c.open_source.measurableSet) hm]
    symm
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero (s := c.source)
      (f := fun x ↦ c.source.indicator (h ∘ c) x • f x)
      (fun x hx ↦ by rw [indicator_of_notMem hx,zero_smul])]
    refine setIntegral_congr_fun c.open_source.measurableSet fun x hx ↦ ?_
    simp only [indicator_of_mem hx, Function.comp_apply, G, c.left_inv hx]

include hdens in
theorem realize_coordinateDensity (φ : 𝓓(chartRegion E a, ℝ)) :
    ∃ ψ : N → ℝ, ContMDiff IE 𝓘(ℝ) ∞ ψ ∧
      ∀ {f : N → ℂ}, Measurable f → ∀ {A : ℝ}, (∀ x, ‖f x‖ ≤ A) →
        regular E f (coordinateDensity E a φ) = ∫ x, ψ x • f x ∂μ :=
  ⟨_,ratio_coordinateDensity hd hp hdens φ⟩

omit hd hp

variable (E) in
/-- On a compact manifold it suffices to know the density in the preferred
charts. The representing smooth function works for every bounded Borel test. -/
theorem realize_density [CompactSpace N] [IsFiniteMeasure μ]
    (hμ : ∀ p : N, ∃ D : E → ℝ, ContDiffOn ℝ ∞ D (chartAt E p).target ∧
      (∀ w ∈ (chartAt E p).target, 0 < D w) ∧
      (μ.restrict (chartAt E p).source).map (chartAt E p) =
        (volume.restrict (chartAt E p).target).withDensity (fun w ↦ ENNReal.ofReal (D w)))
    (ρ : Dens) :
    ∃ ψ : N → ℝ, ContMDiff IE 𝓘(ℝ) ∞ ψ ∧
      ∀ {f : N → ℂ}, Measurable f → ∀ {A : ℝ}, (∀ x, ‖f x‖ ≤ A) →
        regular E f ρ = ∫ x, ψ x • f x ∂μ := by
  obtain ⟨n,p,φ,rfl⟩ := decompose_density E ρ
  choose D hD hp hm using hμ
  choose ψ hs hr using fun i ↦
    realize_coordinateDensity (hD (p i)) (hp (p i)) (hm (p i)) (φ i)
  refine ⟨fun x ↦ ∑ i, ψ i x, contMDiff_finsetSum (fun i _ ↦ hs i), ?_⟩
  intro f hf A hb
  simp_rw [map_sum, Finset.sum_smul]
  rw [integral_finsetSum]
  · exact Finset.sum_congr rfl fun i _ ↦ hr i hf hb
  · intro i _
    have hi := (hs i).continuous.integrable_of_hasCompactSupport (μ := μ)
      (HasCompactSupport.of_compactSpace _)
    refine (hi.norm.mul_const A).mono'
      (((hs i).continuous.measurable.smul hf).aestronglyMeasurable) ?_
    exact ae_of_all _ fun x ↦ (norm_smul_le _ _).trans
      (mul_le_mul_of_nonneg_left (hb _) (norm_nonneg _))

end ScalarDistribution
end GrassmannianEquidistribution

