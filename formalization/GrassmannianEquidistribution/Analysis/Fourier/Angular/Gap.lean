module

public import GrassmannianEquidistribution.Analysis.Fourier.Angular.WeakAbel
import Mathlib.MeasureTheory.Integral.IntegrableOn

/-!
# Boundary values of the positive kernel on a support gap

It suffices that the test vanish near each point over the pole on
a compact carrier. There is no shrinking of the gap with the radius.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory Real Finset
open scoped Topology

namespace GrassmannianEquidistribution
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

variable {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  {ν : Measure Y} [IsFiniteMeasure ν] {τ : Y → Θ} {F : Y → ℂ}

section
omit [MeasurableSpace Y] [BorelSpace Y]

theorem continuousAt_kernel_mul (hτ : Continuous τ) (hF : Continuous F)
    (n : ℕ) {r : ℝ} (hr : 0 ≤ r) {y : Y}
    (hg : τ y = 0 → F =ᶠ[𝓝 y] 0) :
    ContinuousAt (fun p : ℝ × Y ↦ angularHerglotzDerivative n p.1 (τ p.2) * F p.2) (r,y) := by
  by_cases ht : τ y = 0
  · apply (continuousAt_const (y := (0 : ℂ))).congr_of_eventuallyEq
    filter_upwards [continuousAt_snd.eventually (hg ht)] with p hp
    simp [hp]
  · have hd := continuousAt_angularHerglotzDerivative n (radial_off_diagonal hr ht)
    have hp : ContinuousAt (fun p : ℝ × Y ↦ (p.1, τ p.2)) (r,y) :=
      (continuous_fst.prodMk (hτ.comp continuous_snd)).continuousAt
    exact (hd.comp (f := fun p : ℝ × Y ↦ (p.1, τ p.2)) (x := (r,y)) hp).mul (hF.comp continuous_snd).continuousAt

theorem continuousAt_positive_kernel_mul (hτ : Continuous τ) (hF : Continuous F)
    {r : ℝ} (hr : 0 ≤ r) {y : Y} (hg : τ y = 0 → F =ᶠ[𝓝 y] 0) :
    ContinuousAt (fun p : ℝ × Y ↦ (radialHerglotz p.1 (τ p.2) - 1) * F p.2) (r,y) := by
  have hc := (continuousAt_kernel_mul hτ hF 0 hr hg).sub (hF.comp continuous_snd).continuousAt
  simpa only [angularHerglotzDerivative_zero, sub_mul, one_mul, Function.comp_def, Pi.sub_def] using hc

end

variable [T2Space Y] {K : Set Y}

theorem integrable_on_carrier (hK : IsCompact K) (hν : ∀ᵐ y ∂ν, y ∈ K)
    (hc : ContinuousOn F K) : Integrable F ν := by
  have h := hc.integrableOn_compact hK (μ := ν)
  rwa [IntegrableOn, Measure.restrict_eq_self_of_ae_mem hν] at h

theorem limit_integral_on_carrier (hK : IsCompact K) (hν : ∀ᵐ y ∂ν, y ∈ K)
    {G : ℝ × Y → ℂ} (h : ∀ r ∈ Icc (0 : ℝ) 1, ∀ y ∈ K, ContinuousAt G (r,y)) :
    Tendsto (fun r ↦ ∫ y, G (r,y) ∂ν) (𝓝[<] 1) (𝓝 (∫ y, G (1,y) ∂ν)) := by
  have hs : ∀ᶠ r in 𝓝[<] (1 : ℝ), r ∈ Icc (0 : ℝ) 1 := by
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (Ioi_mem_nhds zero_lt_one)] with r hr hr'
    exact ⟨le_of_lt hr',le_of_lt hr⟩
  obtain ⟨C,hC⟩ := (isCompact_Icc.prod hK).exists_bound_of_continuousOn
    (f := G) (fun p hp ↦ (h _ hp.1 _ hp.2).continuousWithinAt)
  refine tendsto_integral_filter_of_dominated_convergence (fun _ ↦ C) ?_ ?_ (integrable_const _) ?_
  · filter_upwards [hs] with r hr
    exact (integrable_on_carrier hK hν (F := fun y ↦ G (r,y)) fun y hy ↦
      ((h r hr y hy).comp (continuousAt_const.prodMk_nhds continuousAt_id)).continuousWithinAt
      ).aestronglyMeasurable
  · exact hs.mono fun r hr ↦ hν.mono fun y hy ↦ hC (r,y) ⟨hr,hy⟩
  · filter_upwards [hν] with y hy
    exact ((h 1 (right_mem_Icc.mpr zero_le_one) y hy).comp
      (f := fun r : ℝ ↦ (r,y)) (x := 1) (continuousAt_id.prodMk_nhds continuousAt_const)).continuousWithinAt

theorem weak_boundary_on_gap [CompactSpace Y] (hK : IsCompact K) (hν : ∀ᵐ y ∂ν, y ∈ K)
    (hτ : Continuous τ) (hF : Continuous F) (hg : ∀ y ∈ K, τ y = 0 → F =ᶠ[𝓝 y] 0)
    {v : ℂ} (h : Tendsto (fun n : ℕ ↦ ∑ k ∈ range n,
        2 * ∫ y, AddCircle.fourier ((k : ℤ)+1) (τ y) * F y ∂ν) atTop (𝓝 v)) :
    v = ∫ y, (radialHerglotz 1 (τ y) - 1) * F y ∂ν :=
  tendsto_nhds_unique (weak_abel_limit hτ hF h)
    (limit_integral_on_carrier hK hν (G := fun p ↦ (radialHerglotz p.1 (τ p.2) - 1) * F p.2)
      fun _ hr y hy ↦ continuousAt_positive_kernel_mul hτ hF hr.1 (hg y hy))

end GrassmannianEquidistribution
