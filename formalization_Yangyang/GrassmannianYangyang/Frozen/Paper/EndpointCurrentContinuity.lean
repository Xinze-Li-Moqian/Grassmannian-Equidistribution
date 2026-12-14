module

public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.EndpointCurrentContinuity

public noncomputable section

open Bundle Filter MeasureTheory Module TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v w

/-- Lemma 4.1. A weakly convergent sequence of flow- and reversal-invariant finite measures,
transported radially to the limit sphere bundle, gives vaguely convergent endpoint currents
in one auxiliary disk model. The unnormalized Liouville currents converge as well. -/
theorem endpointCurrentContinuity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [ConnectedSpace M] [Nonempty M] {Γ : Type w} [Group Γ]
    (g h : SmoothMetric B M) (o : M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ j : ℕ, NoConjugatePoints (gSeq j))
    (hconv : Tendsto gSeq atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ action : Γ →* (E ≃ₜ E),
        letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
        (∀ (μ : ∀ j : ℕ, FiniteMeasure (UnitSphere (gSeq j))) (ν : FiniteMeasure (UnitSphere g)),
          (∀ j : ℕ, (μ j).map (reversal (gSeq j)) = μ j) →
          (∀ (j : ℕ) (t : ℝ), (μ j).map (geodesicFlow (gSeq j) t) = μ j) →
          Tendsto (fun j : ℕ ↦ (μ j).map (radial (gSeq j) g)) atTop (𝓝 ν) →
          ν.map (reversal g) = ν ∧ (∀ t : ℝ, ν.map (geodesicFlow g t) = ν) ∧
            ∀ (α : ℕ → Measure E) (β : Measure E),
              (∀ j : ℕ, (endpointCurrent (gSeq j) p hp).2.2 (μ j) (α j)) →
              (endpointCurrent g p hp).2.2 ν β →
              Tendsto α atTop (𝓝 β)) ∧
        (∀ (C : ℕ → Measure E) (K : Measure E),
          (∀ j : ℕ, liouvilleCurrent (gSeq j) p hp (C j)) →
          liouvilleCurrent g p hp K → Tendsto C atTop (𝓝 K)) :=
  Provider.endpointCurrentContinuity g h o gSeq hg hgSeq hconv

end GrassmannianYangyang
