module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
import GrassmannianYangyang.Frozen.Paper.ConjugateDirectionIffNegativeIndex
import GrassmannianYangyang.Frozen.Paper.NormalIndexPersistence

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang.Provider

universe u v

/-- A negative compact test at one direction persists along its radial
section, making the complement of the no-conjugate-points locus open. -/
theorem closedNoConjugate
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    IsClosed {g : SmoothMetric B M | NoConjugatePoints g} := by
  classical
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro g hg
  change ¬ NoConjugatePoints g at hg
  obtain ⟨z, hz⟩ := not_forall.mp hg
  obtain ⟨b, hb, hs, hn⟩ :=
    (_root_.GrassmannianYangyang.conjugateDirection_iff_negativeIndex g z).mp (not_not.mp hz)
  have htest := (_root_.GrassmannianYangyang.normalIndexPersistence g).1 z b hb hs hn
  have hsection : @Continuous (SmoothMetric B M) (SmoothMetric B M × _)
      chartCInftyTopology (@instTopologicalSpaceProd _ _ chartC2Topology _)
      (fun h ↦ (h, z)) :=
    @Continuous.prodMk _ _ _ chartC2Topology _ chartCInftyTopology id (fun _ ↦ z)
      (continuous_id_of_le chartCInftyTopology_le_chartC2Topology) continuous_const
  have htendsto := @Continuous.tendsto _ _ chartCInftyTopology
    (@instTopologicalSpaceProd _ _ chartC2Topology _) _ hsection g
  filter_upwards [htendsto.eventually htest] with h hh
  change ¬ NoConjugatePoints h
  intro hnone
  exact hnone _
    ((_root_.GrassmannianYangyang.conjugateDirection_iff_negativeIndex h _).mpr ⟨b, hb, hs, hh⟩)

end GrassmannianYangyang.Provider
