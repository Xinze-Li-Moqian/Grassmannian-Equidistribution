module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Basic

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

open Bundle CovariantDerivative TauCeti TauCeti.Manifold ContMDiffRiemannianMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)

local notation "Plane" => ℝ × ℝ
local notation "End₂" => (ℝ × ℝ) →L[ℝ] (ℝ × ℝ)

/-- Local openness of the full marked return in a fixed normal Jacobi frame.
The slice derivative specifies horizontal and covariant vertical components
at the initial point, so a one-sided traversal retains its terminal sign. -/
theorem smoothReturn (γ : MarkedOrbit g) (hp : γ.period = g.flow.minimalPeriod γ.point)
    (X Y : Plane →ₗ[ℝ] TangentSpace IB γ.point.val.proj)
    (hn : ∀ u : Plane, g.inner _ γ.point.val.snd (X u) = 0 ∧ g.inner _ γ.point.val.snd (Y u) = 0)
    (hs : ∀ u v : Plane, g.inner _ (Y u) (X v) - g.inner _ (X u) (Y v) =
      u.2 * v.1 - u.1 * v.2) :
    let framed := fun (h : SmoothMetric B M) (β : MarkedOrbit h) (A : End₂) ↦
      letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩
      ∃ e : GrassmannianEquidistribution.FlowCoordinates h.flow β.point (ℝ × ℝ),
        h.ReturnChart β.period e ∧ fderiv ℝ (e.poincare β.period) 0 = A ∧
        (∃ hx : (e.slice 0).val.proj = γ.point.val.proj, ∀ u : Plane,
          hx ▸ (mfderiv 𝓘(ℝ, ℝ × ℝ) IB (fun w ↦ (e.slice w).val.proj) 0 u) = X u) ∧
        ∀ u : Plane, ∃ hx : (e.slice ((0 : ℝ) • u)).val.proj = γ.point.val.proj,
          hx ▸ (alongCurve (leviCivitaConnection IB M)
            (fun t : ℝ ↦ (e.slice (t • u)).val.proj)
            (fun t : ℝ ↦ (e.slice (t • u)).val.snd) 0) = Y u
    ∃ A : End₂, framed g γ A ∧ A.toLinearMap.det = 1 ∧
      ∀ U : Set (SmoothMetric B M), U ∈ 𝓝 g → ∀ᶠ D : End₂ in 𝓝 A, D.toLinearMap.det = 1 →
        ∃ h : SmoothMetric B M, h ∈ U ∧ ∃ β : MarkedOrbit h, β.period = γ.period ∧
          (∀ t : ℝ, (h.flow t β.point).val = (g.flow t γ.point).val) ∧
          (∀ t : ℝ, let x := (g.flow t γ.point).val.proj
                    let G := fun k : SmoothMetric B M ↦ k.toNondegenerateMetric.chartMetric x
                    G h (chartAt B x x) = G g (chartAt B x x) ∧
                    fderiv ℝ (G h) (chartAt B x x) = fderiv ℝ (G g) (chartAt B x x)) ∧
          framed h β D := by sorry

end GrassmannianYangyang
