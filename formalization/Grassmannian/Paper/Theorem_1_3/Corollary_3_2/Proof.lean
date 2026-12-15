module

public import Grassmannian.Paper.Theorem_1_3.Corollary_3_2.LengthFraction

@[expose] public noncomputable section
open MeasureTheory Filter Set Module TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open Grassmannian (cumulative)
namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "K" => Set.ofPred (fun z : S ↦ HasConjugatePoints g (fun t ↦ g.base (g.flow t z)))

/-- Corollary 3.2. Some marked orbit has conjugate points. -/
theorem conjugateMember (γ : ℕ → MarkedOrbit g)
    (hg : ¬ NoConjugatePoints g)
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)) :
    ∃ n : ℕ, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point)) := by
  obtain ⟨ε,hε,h⟩ := conjugate_fraction g hg
  obtain ⟨n,hn⟩ := (h γ he).exists
  by_contra! hnone
  have hz (j : ℕ) : (γ j).point ∉ K := hnone j
  simp only [indicator_of_notMem (hz _), Finset.sum_const_zero, zero_div] at hn
  exact hε.not_ge hn

end Grassmannian.Surfaces
