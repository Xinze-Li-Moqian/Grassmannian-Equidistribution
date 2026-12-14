module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.GeodesicCurrent
public import GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.DiagonalMeasureLimit

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v w

/-- Section 5 (`prop:selection`, `paper/sections/05-selection.tex:195-200`),
simultaneous base-area and endpoint-current limits force weak convergence on the
radially identified reference unit tangent bundle to the unnormalized Liouville
measure `L_g`. -/
theorem diagonalMeasureLimit
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    {Γ : Type w} [Group Γ]
    (r g hAux : SmoothMetric B M) (o : M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (h : ℕ → SmoothMetric B M)
    (hh : ∀ n : ℕ, h n ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (ht : Tendsto h atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ u w : ℂ,
      ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (action : Γ →* (E ≃ₜ E)),
        letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
        ∀ (ν : ∀ n : ℕ, FiniteMeasure (UnitSphere (h n)))
          (α : ℕ → Measure E) (C : Measure E),
          (∀ n : ℕ, (endpointCurrent (h n) p hp).2.2 (ν n) (α n)) →
          Tendsto (fun n : ℕ ↦ (ν n).map (baseProjection (h n))) atTop (𝓝 (area g)) →
          liouvilleCurrent g p hp C →
          Tendsto α atTop (𝓝 C) →
          Tendsto (fun n : ℕ ↦ (ν n).map (radial (h n) r)) atTop
            (𝓝 ((unnormalizedLiouville g).map (radial g r))) :=
  Provider.diagonalMeasureLimit r g hAux o hg h hh ht

end GrassmannianYangyang
