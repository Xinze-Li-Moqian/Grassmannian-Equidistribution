module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Pairing
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Deck

@[expose] public noncomputable section
open Bundle Filter MeasureTheory Module Set TopologicalSpace TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth
open Grassmannian.Surfaces.Dynamics

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  {g : SmoothMetric B M}

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "P" => Plane

variable [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- A recurrent regular point of the locally invariant function on the disk,
in a periodic-point-free neighbourhood, gives a constant-speed action-angle
band. Injectivity is only local, and all returns are treated by disk germs. -/
theorem band_of_seed (s : Seed g) : Nonempty (Band g) := by
  obtain ⟨D⟩ := strip_of_seed s
  exact ⟨⟨D.F,D.δ,D.params.pos,D.speed,D.A,D.C,D.inK,D.move,D.chart,D.pairing,D.deck⟩⟩

end Grassmannian.NoWidth
