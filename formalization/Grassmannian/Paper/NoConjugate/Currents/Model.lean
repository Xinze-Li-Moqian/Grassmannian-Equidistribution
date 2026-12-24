module

public import Grassmannian.Paper.NoConjugate.Currents.Crofton
public import Grassmannian.Geometry.GaussBonnet.Euler
import Grassmannian.Geometry.GeodesicCurrents.AuxiliaryHyperbolicModel
import Grassmannian.Geometry.GeodesicCurrents.IntersectionFundamentalDomain
import Grassmannian.Geometry.GeodesicCurrents.UnorderedAction

public noncomputable section

open Bundle MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- A closed surface of negative Euler characteristic admits one background
disk model and an intersection fundamental domain for all its currents. -/
theorem exists_currentDiskModel (o : M) (hχ : surfaceEuler B M < 0) :
    ∃ k : SmoothMetric B M, ∃ Q : CurrentDiskModel k o, Nonempty Q.Domain := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  obtain ⟨k, _, e, deck, boundary, hdist, hd, hb, _⟩ := auxiliaryHyperbolicModel o hχ
  let p : C(Metric.ball (0 : ℂ) 1, M) :=
    ⟨UniversalCover.proj ∘ e.symm, (UniversalCover.isCoveringMap o).continuous.comp e.symm.continuous⟩
  have hp : IsCoveringMap p :=
    (UniversalCover.isCoveringMap o).comp_homeomorph e.symm
  have hpe (x : UniversalCover o) : p (e x) = UniversalCover.proj x := by
    change UniversalCover.proj (e.symm (e x)) = _
    rw [e.symm_apply_apply]
  let Q : CurrentDiskModel k o :=
    ⟨e, p, hp, hpe, hdist, deck, boundary, unorderedEndpointAction boundary,
      hd, hb, unorderedEndpointAction_val boundary⟩
  exact ⟨k, Q, (intersectionFundamentalDomain k o Q.e Q.distance_eq Q.deck Q.boundary Q.action
    Q.deck_disk Q.deck_boundary Q.action_eq).1⟩

end Grassmannian.Surfaces
