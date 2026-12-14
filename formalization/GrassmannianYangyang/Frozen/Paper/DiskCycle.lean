module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.DiskCycle

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
open GrassmannianEquidistribution (FlowCoordinates)
local notation "Plane" => ℝ × ℝ

/-- GE-S3-disk. All closing iterates represent the marked transverse flow. -/
theorem diskCycle
    (hj : GenericJets g) (a : MarkedOrbit g) (hp : a.period = (geodesicFlow g).minimalPeriod a.point)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane) (F : ℂ → ℂ) (τ : ℂ → ℝ)
    (hd : g.SymplecticDiskReturn a e F τ) :
    ∃ D : Set ℂ, D ∈ 𝓝 (0 : ℂ) ∧ ∀ (n : ℕ) (x : ℂ),
      0 < n → F^[n] x = x → (∀ j : ℕ, j < n → F^[j] x ∈ D) →
      let z := e.slice (Complex.equivRealProdCLM x)
      let T := ∑ j ∈ Finset.range n, τ (F^[j] x)
      0 < T ∧ geodesicFlow g T z = z ∧ g.NondegenerateReturn z T ∧
      (∀ w : ℂ, HasMultiplier g z T w ↔ Module.End.HasEigenvalue
        ((fderiv ℝ (F^[n]) x).toLinearMap.baseChange ℂ) w) ∧
      (2 < |LinearMap.trace ℝ ℂ (fderiv ℝ (F^[n]) x).toLinearMap| → g.HyperbolicReturn z T) :=
  Provider.diskCycle g hj a hp e F τ hd

end GrassmannianYangyang
