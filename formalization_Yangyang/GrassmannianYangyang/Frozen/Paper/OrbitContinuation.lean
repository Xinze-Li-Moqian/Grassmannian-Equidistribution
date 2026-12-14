module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Provider.Paper.OrbitContinuation

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Section 5 (`prop:selection`, `paper/sections/05-selection.tex:97-104`),
local continuation of a marked closed geodesic in a nontrivial free homotopy class
near its prescribed period (including powers), continuously in the smooth metric
topology and smoothly along finite-dimensional smooth metric families. -/
theorem orbitContinuation
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    {x : M} (δ : FundamentalGroup M x) (hd : δ ≠ 1)
    (a : MarkedOrbit g) (ha : Represents g δ a) :
    ∃ U : Set (SmoothMetric B M),
      IsOpen U ∧ g ∈ U ∧ U ⊆ interior {k : SmoothMetric B M | NoConjugatePoints k} ∧
      ∃ b : ∀ k : U, MarkedOrbit k.val,
        (∀ k : U, Represents k.val δ (b k)) ∧
        (∀ k : U, ∀ e : k.val = g, (e ▸ b k : MarkedOrbit g) = a) ∧
        (∀ k : U, geodesicFlow k.val (b k).period (b k).point = (b k).point) ∧
        Continuous (fun k : U ↦ (b k).period) ∧
        Continuous (fun k : U ↦ radial k.val g (b k).point) ∧
        ∀ (d : ℕ) (h : (Fin d → ℝ) → U),
          ContMDiff ((𝓘(ℝ, Fin d → ℝ)).prod 𝓘(ℝ, B))
            ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
            (fun q : (Fin d → ℝ) × M ↦
              TotalSpace.mk'
                (E := fun y : M ↦ TangentSpace 𝓘(ℝ, B) y →L[ℝ] TangentSpace 𝓘(ℝ, B) y →L[ℝ] ℝ)
                (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).val.inner q.2)) →
          ContDiff ℝ ∞ (fun t : Fin d → ℝ ↦ (b (h t)).period) ∧
          ContMDiff 𝓘(ℝ, Fin d → ℝ) (𝓘(ℝ, B)).tangent ∞
            (fun t : Fin d → ℝ ↦ (b (h t)).point.val) :=
  Provider.orbitContinuation g hg δ hd a ha

end GrassmannianYangyang
