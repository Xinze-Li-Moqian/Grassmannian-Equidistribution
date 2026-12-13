module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.ConstantTransport
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SmoothInclusion
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Smooth.LineMeasure
import TauCeti.Analysis.Calculus.ContDiff.Bounds
import TauCeti.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# The analytic wave front set of a subspace measure

The smooth conormal lower bound comes from Tau Ceti. The upper bound uses
the analytic constant-transport estimate in *every* tangential direction.
-/

public section

open Filter Set MeasureTheory TopologicalSpace
open scoped Distributions Topology RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] {Ω : Opens E}

/-- The zero germ satisfies the analytic Fourier test in every direction. -/
theorem chartAnalyticWaveFrontSet_subset_dsupport (u : 𝓓'(Ω, ℂ)) :
    chartAnalyticWaveFrontSet u ⊆ Distribution.dsupport u ×ˢ univ := by
  rintro ⟨p, ξ⟩ hw
  refine ⟨by_contra fun hn ↦ hw.2.2 ?_, trivial⟩
  obtain ⟨φ, W, ho, hp, hφ, hs⟩ := TestFunction.exists_eqOn_one_tsupport_subset
    (n := ⊤) (𝕜 := ℂ) (Distribution.isClosed_dsupport.isOpen_compl.mem_nhds hn) hw.1
  have hb (m : ℕ) : ∃ A : ℝ, 0 ≤ A ∧ ∀ _n : ℕ, ∀ i ≤ m, ∀ z,
      ‖iteratedFDeriv ℝ i (φ : E → ℂ) z‖ ≤ A := by
    obtain ⟨A, hA, h⟩ := φ.hasCompactSupport.exists_bound_iteratedFDeriv_of_contDiff
      (φ.contDiff.of_le (m := m) (by simp))
    exact ⟨A, hA, fun _ ↦ h⟩
  let s : CutoffSequence Ω p := ⟨⟨tsupport φ, φ.hasCompactSupport⟩, φ.tsupport_subset,
    fun _ ↦ φ, fun _ ↦ subset_rfl, (ho.eventually_mem hp).mono fun _ hx _ ↦ hφ hx, hb⟩
  apply HasAnalyticCutoffs.isAnalyticDirection _ hw.1
  refine ⟨s, univ, isOpen_univ, trivial, (by simp), 1, one_pos, fun N _ η _ ↦ ?_⟩
  have hd : Disjoint (tsupport φ) (Distribution.dsupport u) := disjoint_left.mpr fun _ h ↦ hs h
  change (1 + ‖η‖) ^ N * ‖cutoffFourier u φ η‖ ≤ _
  rw [cutoffFourier, Distribution.localFourier_eq_zero_of_disjoint_dsupport hd]
  simp

variable [MeasurableSpace E] [BorelSpace E]

private theorem support_subspace (V : Submodule ℝ E) :
    Distribution.dsupport (subspaceMeasure Ω V) ⊆ (V : Set E) := by
  have he : Topology.IsClosedEmbedding ((↑) : V → E) :=
    V.isClosedEmbedding_subtype V.isClosed_of_finiteDimensional
  have := Measure.isFiniteMeasureOnCompacts_map_of_isProperMap volume he.isProperMap
  have h1 : LocallyIntegrableOn (1 : E → ℂ) Ω (volume.map ((↑) : V → E)) :=
    locallyIntegrableOn_const (1 : ℂ)
  intro x hx
  refine (Distribution.mem_dsupport_iff x).mp hx V ?_ V.isClosed_of_finiteDimensional
  intro φ hφ
  rw [subspaceMeasure, Distribution.ofFun_apply h1, he.measurableEmbedding.integral_map]
  have hz (y : V) : φ y = 0 :=
    image_eq_zero_of_notMem_tsupport fun h ↦ hφ h y.property
  simp [hz]

/-- In every dimension the analytic and smooth wave front sets of the
induced length or volume measure coincide. This is special to this example. -/
theorem chartAnalyticWaveFrontSet_subspaceMeasure (V : Submodule ℝ E) :
    chartAnalyticWaveFrontSet (subspaceMeasure Ω V) = (subspaceMeasure Ω V).waveFrontSet := by
  refine Subset.antisymm ?_ (waveFrontSet_subset_chartAnalyticWaveFrontSet _)
  rintro ⟨x, ξ⟩ h
  have hx := support_subspace V (chartAnalyticWaveFrontSet_subset_dsupport _ h).1
  rw [subspaceMeasure, Distribution.waveFrontSet_ofFun_one_map_subtype]
  exact ⟨⟨h.1, hx⟩, fun _ hV ↦ inner_eq_zero_of_analytic_transport
    (lineDeriv_subspaceMeasure hV) h, h.2.1⟩

/-- Both vertical directions occur at every point of the axis and no
analytic singularities occur off it. -/
theorem mem_chartAnalyticWaveFrontSet_horizontalLength {x ξ : EuclideanSpace ℝ (Fin 2)} :
    (x, ξ) ∈ chartAnalyticWaveFrontSet horizontalLength ↔
      x 1 = 0 ∧ ξ 0 = 0 ∧ ξ 1 ≠ 0 := by
  rw [horizontalLength, chartAnalyticWaveFrontSet_subspaceMeasure]
  exact mem_waveFrontSet_horizontalLength

end GrassmannianEquidistribution.Microlocal
