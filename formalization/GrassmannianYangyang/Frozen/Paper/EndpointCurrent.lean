module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Paper.GeodesicCurrent
public import Mathlib.MeasureTheory.Measure.Prod

@[expose] public noncomputable section

open Filter MeasureTheory Set
open scoped ContDiff Manifold Topology GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Local lifts, oriented transverse laws and the endpoint-current graph for a fixed
universal disk covering. A time-shift class uses its earliest closest approach to the
disk center as time zero. Its endpoint map forgets orientation after disintegration
against unit-speed time. Existence of the represented laws is a separate theorem. -/
def endpointCurrent
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (_hp : IsCoveringMap p) :
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    letI : MeasurableSpace C(ℝ, disk) := borel C(ℝ, disk)
    (FiniteMeasure (UnitSphere g) → Measure (disk × UnitSphere g) → Prop) ×
      (FiniteMeasure (UnitSphere g) → Measure C(ℝ, disk) → Prop) ×
      (FiniteMeasure (UnitSphere g) → Measure E → Prop) :=
  let disk : Set ℂ := Metric.ball 0 1
  let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
    ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
  letI : MeasurableSpace C(ℝ, disk) := borel C(ℝ, disk)
  let lifted : FiniteMeasure (UnitSphere g) → Measure (disk × UnitSphere g) → Prop :=
    fun ν μ ↦
      (∀ᵐ y ∂μ, p y.1 = baseProjection g y.2) ∧
      ∀ W : Set disk, IsOpen W → InjOn p W →
        (μ.restrict (W ×ˢ univ)).map Prod.snd =
          (ν : Measure (UnitSphere g)).restrict (baseProjection g ⁻¹' (p '' W))
  let transverse : FiniteMeasure (UnitSphere g) → Measure C(ℝ, disk) → Prop :=
    fun ν τ ↦ SigmaFinite τ ∧
      ∃ initial : C(ℝ, disk) → UnitSphere g, Measurable initial ∧
        (∀ᵐ c ∂τ, ∀ t : ℝ,
          p (c t) = baseProjection g (geodesicFlow g t (initial c)) ∧
          ‖(c 0).val‖ ≤ ‖(c t).val‖ ∧ (‖(c 0).val‖ = ‖(c t).val‖ → 0 ≤ t)) ∧
        lifted ν ((τ.prod (volume : Measure ℝ)).map
          (fun z ↦ (z.1 z.2, geodesicFlow g z.2 (initial z.1))))
  ⟨lifted, transverse, fun ν α ↦
    NoConjugatePoints g ∧ (ν : Measure (UnitSphere g)).map (reversal g) = ν ∧
    (∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν) ∧
    ∃ (τ : Measure C(ℝ, disk)) (ends : C(ℝ, disk) → E),
      transverse ν τ ∧ Measurable ends ∧
      (∀ᵐ c ∂τ, ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
        Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = (ends c).val) ∧
      τ.map ends = α⟩

end GrassmannianYangyang
