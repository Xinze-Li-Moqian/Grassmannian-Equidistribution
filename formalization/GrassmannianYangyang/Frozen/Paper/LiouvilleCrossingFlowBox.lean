module

public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import GrassmannianYangyang.Provider.Paper.LiouvilleCrossingFlowBox

public noncomputable section

open Bundle MeasureTheory Module Set
open scoped ContDiff Manifold Topology GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- The lifted Liouville measure of an oriented transverse flow-box strip is the
time length times the arclength-angle integral with density `|sin θ| / (2π)`. -/
theorem liouvilleCrossingFlowBox
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [ConnectedSpace M] [Nonempty M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p) :
    let disk : Set ℂ := Metric.ball 0 1
    let P := {z : disk × UnitSphere g // p z.1 = baseProjection g z.2}
    ∀ (Φ : Flow ℝ P) (ν : Measure P),
      (∀ (t : ℝ) (z : P), (Φ t z).val.2 = geodesicFlow g t z.val.2) →
      (∀ t : ℝ, ν.map (Φ t) = ν) →
      (endpointCurrent g p hp).1 (unnormalizedLiouville g) (ν.map Subtype.val) →
      ∀ (a b : ℝ) (arc : C(ℝ, disk)) (tangent normal : ℝ → UnitSphere g),
        a < b →
        ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) (Ioo a b) →
        ContinuousOn tangent (Ioo a b) → ContinuousOn normal (Ioo a b) →
        (∀ s ∈ Ioo a b,
          (tangent s).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨s, 1⟩ ∧
          ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
            (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
              g.inner (p (arc s)) u n = 0) →
        let Q : Set (ℝ × ℝ) := Ioo a b ×ˢ (Ioo 0 (2 * Real.pi) \ {Real.pi})
        ∃ σ : (ℝ × ℝ) → P,
          (∀ q ∈ Q, (σ q).val.1 = arc q.1 ∧
            ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc q.1)),
              (tangent q.1).val = ⟨p (arc q.1), u⟩ ∧
              (normal q.1).val = ⟨p (arc q.1), n⟩ ∧
              (σ q).val.2.val = ⟨p (arc q.1), Real.cos q.2 • u + Real.sin q.2 • n⟩) ∧
          ∀ q₀ ∈ Q, ∃ (V : Set (ℝ × ℝ)) (ε : ℝ),
            IsOpen V ∧ q₀ ∈ V ∧ V ⊆ Q ∧ 0 < ε ∧
            let Ψ : (ℝ × ℝ) × ℝ → P := fun z ↦ Φ z.2 (σ z.1)
            ContinuousOn Ψ (V ×ˢ Ioo (-ε) ε) ∧ InjOn Ψ (V ×ˢ Ioo (-ε) ε) ∧
            ∀ (A : Set (ℝ × ℝ)) (J : Set ℝ),
              MeasurableSet A → A ⊆ V → MeasurableSet J → J ⊆ Ioo (-ε) ε →
              MeasurableSet (Ψ '' (A ×ˢ J)) ∧
              ν (Ψ '' (A ×ˢ J)) = (volume : Measure ℝ) J *
                ∫⁻ z in A, ENNReal.ofReal (|Real.sin z.2| / (2 * Real.pi))
                  ∂(volume : Measure (ℝ × ℝ)) :=
  Provider.liouvilleCrossingFlowBox g p hp

end GrassmannianYangyang
