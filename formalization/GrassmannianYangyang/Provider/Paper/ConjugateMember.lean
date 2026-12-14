module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Frozen.Paper.SupportInclusion
import GrassmannianYangyang.Frozen.Paper.AdmissibleClusters
import GrassmannianYangyang.Frozen.Paper.ConjugateHit

/-!
# Native provider for GE-C3.2 (`GrassmannianYangyang.conjugateMember`)

Combines `GE-S3-cluster` (`GrassmannianYangyang.admissibleClusters`), `GE-L3.1`
(`GrassmannianYangyang.supportInclusion`), and `GE-S3-hit` (`GrassmannianYangyang.conjugateHit`)
to conclude that any base-equidistributed sequence of closed geodesics on a surface with conjugate
points contains a member with conjugate points along its complete geodesic.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
variable (γ : ℕ → MarkedOrbit g)

/-- Native provider proof of `GE-C3.2` (`GrassmannianYangyang.conjugateMember`). -/
theorem conjugateMember
    (hg : ¬ NoConjugatePoints g)
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)) :
    ∃ n : ℕ, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point)) := by
  have hz_ex : ∃ z : S,
      HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z)) := by
    by_contra hnone
    exact hg fun z hz ↦ hnone ⟨z, hz⟩
  obtain ⟨z, hz⟩ := hz_ex
  obtain ⟨⟨μ, hcluster⟩, hadm_all⟩ := GrassmannianYangyang.admissibleClusters g γ he
  have hadm : μ ∈ admissible g := hadm_all μ hcluster
  have hsupp : z ∈ (μ : Measure S).support :=
    GrassmannianYangyang.supportInclusion g μ hadm hz
  exact GrassmannianYangyang.conjugateHit g μ γ hcluster ⟨z, hsupp, hz⟩

end GrassmannianYangyang.Provider
