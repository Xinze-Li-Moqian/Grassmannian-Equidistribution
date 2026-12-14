module

public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Classical
variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g

/-- Contreras–Oliveira, Theorem A. Both closures and every punctured immersed branch. -/
theorem externalHomoclinics
    (hk : KupkaSmale g) (γ : MarkedOrbit g) (hh : g.HyperbolicReturn γ.point γ.period) :
    let p := γ.point
    let W := fun l : Filter ℝ ↦ {q : S | ∃ s : ℝ,
      ∀ U : Set (S × S), IsOpen U → (∀ x : S, (x,x) ∈ U) →
        ∀ᶠ t in l, (Φ t q, Φ (t+s) p) ∈ U}
    let branch := fun (l : Filter ℝ) (x y : S) ↦
      ∃ c : ℝ → S, c 0 = x ∧ c 1 = y ∧ (∀ r : ℝ, r ∈ Icc 0 1 →
        c r ∈ W l ∧ c r ∉ (Φ).orbit p) ∧
        ∀ r : ℝ, r ∈ Icc 0 1 → ∀ U : Set (S × S), IsOpen U → (∀ z : S, (z,z) ∈ U) →
          ∀ᶠ s in 𝓝[Icc 0 1] r, ∀ t : ℝ, (if l = atTop then 0 ≤ t else t ≤ 0) →
            (Φ t (c s), Φ t (c r)) ∈ U
    closure (W atTop) = closure (W atBot) ∧ ∀ l : Filter ℝ, l = atTop ∨ l = atBot →
      ∀ x : S, x ∈ W l \ (Φ).orbit p → ∃ y : S, y ∈ (W atTop ∩ W atBot) \ (Φ).orbit p ∧
        ∀ t : ℝ, branch l x (Φ t y) := by sorry

end GrassmannianYangyang
