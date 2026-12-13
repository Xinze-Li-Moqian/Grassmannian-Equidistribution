module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Cotangent.Coordinates
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Atlas
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.ChangeOfVariables

/-!
# The analytic wave front set on a real analytic manifold

Fourier frequencies are coordinates for a single intrinsic covector.
The definition uses the chart centred at each point. We prove the
same criterion in every overlapping chart, including charts of the
maximal analytic atlas, on the local domain of a density reading.
-/

@[expose] public noncomputable section

open Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N]

local notation "IE" => 𝓘(ℝ, E)

namespace ScalarDistribution

open Microlocal IsManifold
open scoped InnerProduct

variable [MeasurableSpace E] [BorelSpace E] (u : ScalarDistribution E N)

/-- The analytic wave front set of a complex distribution on N. -/
def analyticWaveFrontSet : Set (CotangentBundle IE N) :=
  {q | (chartAt E q.proj q.proj, chartFrequency (chartAt E q.proj) q) ∈
    chartAnalyticWaveFrontSet (u.read q.proj)}

variable {q : CotangentBundle 𝓘(ℝ, E) N}

theorem covector_ne_zero (h : q ∈ u.analyticWaveFrontSet) : q.snd ≠ 0 :=
  fun he ↦ h.2.1 ((chartFrequency_eq_zero (chart_mem_maximalAtlas q.proj)
    (mem_chart_source E q.proj)).mpr he)

section Transition

variable {c d : OpenPartialHomeomorph N E}
local notation "κ" => OpenPartialHomeomorph.trans (OpenPartialHomeomorph.symm c) d

omit [MeasurableSpace E] [BorelSpace E] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N] in
theorem change_frequency_iff (hc : c ∈ IsManifold.maximalAtlas IE ω N)
    (hd : d ∈ IsManifold.maximalAtlas IE ω N) (hx : q.proj ∈ c.source)
    (hy : q.proj ∈ d.source) {U Ω Ω' : Opens E}
    {v : 𝓓'(Ω, ℂ)} {w : 𝓓'(Ω', ℂ)}
    {hf : ContDiffOn ℝ ∞ κ (κ).source} {hi : ContDiffOn ℝ ∞ (κ).symm (κ).target}
    {hs : (U : Set E) ⊆ (κ).source} {hm : MapsTo κ U Ω'}
    (hU : U ≤ Ω) (hp : c q.proj ∈ U)
    (h : (restrictCLM v : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph κ hf hi hs hm w) :
    (c q.proj, chartFrequency c q) ∈ chartAnalyticWaveFrontSet v ↔
      (d q.proj, chartFrequency d q) ∈ chartAnalyticWaveFrontSet w := by
  have ha := (contDiffAt_symm_trans_of_mem_maximalAtlas hc hd (hs hp)).analyticAt
  have hb := (contDiffAt_symm_trans_symm_of_mem_maximalAtlas hc hd
    ((κ).map_source (hs hp))).analyticAt
  have e := mem_chartAnalyticWaveFrontSet_iff_of_pullback (ξ := chartFrequency c q)
    hU hp ha hb h
  have he : κ (c q.proj) = d q.proj := congrArg d (c.left_inv hx)
  rw [he, chartFrequency_change (IsManifold.maximalAtlas_subset_of_le le_top hc) hx
    (IsManifold.maximalAtlas_subset_of_le le_top hd) hy] at e
  exact e

end Transition

/-- In any chart of the maximal real analytic atlas the full distribution
on the target detects exactly the same intrinsic covectors. -/
theorem mem_iff_inChart {c : OpenPartialHomeomorph N E}
    (hc : c ∈ IsManifold.maximalAtlas IE ω N) (hx : q.proj ∈ c.source) :
    q ∈ u.analyticWaveFrontSet ↔
      (c q.proj, chartFrequency c q) ∈ chartAnalyticWaveFrontSet
        (u.inChart (IsManifold.maximalAtlas_subset_of_le le_top hc)) := by
  have hy := mem_chart_source E q.proj
  have hp : c q.proj ∈ overlap c q.proj :=
    ⟨c.map_source hx, by
      change c.symm (c q.proj) ∈ (chartAt E q.proj).source
      rwa [c.left_inv hx]⟩
  have hU : overlap c q.proj ≤ (⟨c.target, c.open_target⟩ : Opens E) := fun _ h ↦ h.1
  have h := u.restrict_inChart (IsManifold.maximalAtlas_subset_of_le le_top hc) q.proj
  unfold readIn at h
  exact (change_frequency_iff hc (chart_mem_maximalAtlas q.proj) hx hy hU hp h).symm

theorem mem_iff_chart {b : N} (hb : q.proj ∈ (chartAt E b).source) :
    q ∈ u.analyticWaveFrontSet ↔
      (chartAt E b q.proj, chartFrequency (chartAt E b) q) ∈ chartAnalyticWaveFrontSet (u.read b) := by
  rw [u.mem_iff_inChart (chart_mem_maximalAtlas b) hb, inChart_preferred]

end ScalarDistribution

end GrassmannianEquidistribution
