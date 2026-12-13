module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Proof
import GrassmannianYangyang.Frozen.Paper.SheetLift

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

universe u v

/-- Provider for Lemma 2.2 (`GE-L2.2`), assembling the orientation double cover
lift, base marginal, area doubling, pushforward of admissible and Liouville
probabilities, and descent of admissible uniqueness from `GE-S2-sheet` and
`GrassmannianEquidistribution.OrientationLift.map_admissible`. -/
theorem orientationDoubleCover
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [Nonempty M] [Nonempty (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (g : SmoothMetric B M) :
    let c := orientationCover g
    (∀ (μ : ProbabilityMeasure (UnitSphere g)),
      μ ∈ admissible g →
      c.2.2.2.2.2 μ ∈ admissible c.2.2.1 ∧
      (c.2.2.2.2.2 μ).map (baseProjection c.2.2.1) = areaProbability c.2.2.1 ∧
      (c.2.2.2.2.2 μ).map c.2.2.2.1 = μ) ∧
    ((area c.2.2.1).mass = 2 * (area g).mass) ∧
    (∀ (ν : ProbabilityMeasure (UnitSphere c.2.2.1)),
      ν ∈ admissible c.2.2.1 → ν.map c.2.2.2.1 ∈ admissible g) ∧
    ((liouville c.2.2.1).map c.2.2.2.1 = liouville g) ∧
    (admissible c.2.2.1 = {liouville c.2.2.1} → admissible g = {liouville g}) := by
  have hs := orientationSheetLift g
  have hmap_adm : ∀ (ν : ProbabilityMeasure (UnitSphere (orientationCover g).2.2.1)),
      ν ∈ admissible (orientationCover g).2.2.1 →
      ν.map (orientationCover g).2.2.2.1 ∈ admissible g :=
    fun _ hν ↦ GrassmannianEquidistribution.OrientationLift.map_admissible g hν
  refine ⟨fun μ hμ ↦ ⟨hs.2.2.2.2.2.2.1 μ hμ, hs.2.2.2.1 μ hμ.areaProjection, hs.2.1 μ⟩,
    hs.2.2.1,
    hmap_adm,
    hs.2.2.2.2.2.2.2,
    fun hu ↦ ?_⟩
  ext μ
  rw [Set.mem_singleton_iff]
  constructor
  · intro hμ
    have hlift : (orientationCover g).2.2.2.2.2 μ ∈ admissible (orientationCover g).2.2.1 :=
      hs.2.2.2.2.2.2.1 μ hμ
    rw [hu, Set.mem_singleton_iff] at hlift
    rw [← hs.2.1 μ, hlift, hs.2.2.2.2.2.2.2]
  · rintro rfl
    rw [← hs.2.2.2.2.2.2.2]
    apply hmap_adm
    rw [hu]
    exact Set.mem_singleton _

end GrassmannianYangyang.Provider
