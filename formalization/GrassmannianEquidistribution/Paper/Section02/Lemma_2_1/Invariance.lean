module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Proof
public import GrassmannianEquidistribution.Paper.External.Liouville

/-! # Membership of normalized Liouville probability (`lem:closed-graph`) -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric
local notation "IB" => 𝓘(ℝ, B)
open OrientationLift
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M

namespace SmoothMetric

variable (g : SmoothMetric B M)

omit [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem orientation_of_orientable (h : TauCeti.Orientable IB M) :
    Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
  rw [← Fact.out (p := finrank ℝ B = 2)]
  exact h.nonempty_orientation

theorem liouville_admissible (hl : External.Liouville B M)
    (hu : ∀ [ConnectedSpace Mc], External.Liouville B Mc) :
    g.liouville ∈ g.admissible := by
  by_cases ho : TauCeti.Orientable IB M
  · obtain ⟨o⟩ := orientation_of_orientable ho
    exact g.liouville_admissible_oriented hl o
  · have : ConnectedSpace Mc := connected ho
    rw [← map_liouville]
    exact map_admissible g ((metric g).liouville_admissible_oriented hu (canonical B M))

end SmoothMetric
end GrassmannianEquidistribution
