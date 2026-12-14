module

public import TauCeti.Geometry.Manifold.Orientation.Basic
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.SmoothReturnFamily

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)
open GrassmannianEquidistribution (FlowCoordinates)
local notation "Plane" => ℝ × ℝ

/-- GE-S3-family. A fixed radial disk and smoothly varying marked hits. -/
theorem smoothReturnFamily
    (a : MarkedOrbit g) (ha : g.HyperbolicReturn a.point a.period)
    (ho : TauCeti.Orientable IB M) (h : ℝ → G) (h0 : h 0 = g)
    (hs : ContMDiff ((𝓘(ℝ)).prod IB) ((IB).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ∞
      (fun q : ℝ × M ↦ TotalSpace.mk'
        (E := fun x : M ↦ TangentSpace IB x →L[ℝ] TangentSpace IB x →L[ℝ] ℝ)
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).inner q.2))) :
    ∃ (e : FlowCoordinates (geodesicFlow g) a.point Plane)
      (F : ℝ × Plane → Plane) (τ : ℝ × Plane → ℝ) (x : ℝ → Plane),
      g.ReturnChart a.period e ∧ x 0 = 0 ∧ τ (0,0) = a.period ∧ ContDiffAt ℝ ∞ x 0 ∧
      ContDiffAt ℝ ∞ F 0 ∧ ContDiffAt ℝ ∞ τ 0 ∧
      (∃ U : Set Plane, U ∈ 𝓝 0 ∧
        TendstoUniformlyOn (fun t y ↦ F (t,y)) (fun y ↦ F (0,y)) (𝓝 0) U ∧
        TendstoUniformlyOn (fun t ↦ fderiv ℝ (fun y ↦ F (t,y)))
          (fderiv ℝ (fun y ↦ F (0,y))) (𝓝 0) U) ∧
      (∀ᶠ p in 𝓝 (0 : ℝ × Plane), radial g (h p.1) (e.slice (F p)) =
        geodesicFlow (h p.1) (τ p) (radial g (h p.1) (e.slice p.2))) ∧
      ∀ᶠ t in 𝓝 (0:ℝ), F (t,x t) = x t ∧ 0 < τ (t,x t) ∧
        (h t).HyperbolicReturn (radial g (h t) (e.slice (x t))) (τ (t,x t)) :=
  Provider.smoothReturnFamily g a ha ho h h0 hs

end GrassmannianYangyang
