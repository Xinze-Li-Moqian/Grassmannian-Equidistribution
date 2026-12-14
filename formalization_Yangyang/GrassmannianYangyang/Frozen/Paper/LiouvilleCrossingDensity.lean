module

public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.LiouvilleCrossingDensity

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff Manifold Topology GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- The Liouville transverse law of crossings has density given by the absolute sine
of the angle. On a complete first line its linked crossing marginal is
`2 / π` times arclength. -/
theorem liouvilleCrossingDensity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [ConnectedSpace M] [Nonempty M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    let paths := C(ℝ, disk)
    letI : MeasurableSpace paths := borel paths
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (action : FundamentalGroup M o →* (E ≃ₜ E)) (C : Measure E) (τ : Measure paths)
        (ends : paths → E) (initial : paths → UnitSphere g),
        let hasEnds : paths → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        let isLift : paths → UnitSphere g → Prop := fun c v ↦ ∀ t : ℝ,
          p (c t) = baseProjection g (geodesicFlow g t v)
        liouvilleCurrent g p hp C →
        (endpointCurrent g p hp).2.1 (unnormalizedLiouville g) τ →
        Measurable ends → (∀ᵐ c ∂τ, hasEnds c (ends c)) → τ.map ends = C →
        Measurable initial → (∀ᵐ c ∂τ, isLift c (initial c)) →
        (endpointCurrent g p hp).1 (unnormalizedLiouville g)
          ((τ.prod (volume : Measure ℝ)).map (fun q ↦
            (q.1 q.2, geodesicFlow g q.2 (initial q.1)))) →
        (∀ (a b : ℝ) (arc : paths) (tangent normal : ℝ → UnitSphere g),
          ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) (Ioo a b) →
          ContinuousOn tangent (Ioo a b) → ContinuousOn normal (Ioo a b) →
          (∀ s ∈ Ioo a b,
            (tangent s).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨s, 1⟩ ∧
            ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
              (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
                g.inner (p (arc s)) u n = 0) →
          let law : (ℝ → ℝ) → ℝ → Prop := fun angle upper ↦
            ∀ S : Set (ℝ × ℝ), MeasurableSet S →
              let visits : paths → Set (ℝ × ℝ) := fun line ↦ {q |
                q.1 ∈ Ioo a b ∧ isLift line (initial line) ∧ arc q.1 = line q.2 ∧
                ∃ θ ∈ Ioo (0 : ℝ) (2 * Real.pi), θ ≠ Real.pi ∧ (q.1, angle θ) ∈ S ∧
                  ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc q.1)),
                    (tangent q.1).val = ⟨p (arc q.1), u⟩ ∧
                    (normal q.1).val = ⟨p (arc q.1), n⟩ ∧
                    (geodesicFlow g q.2 (initial line)).val =
                      ⟨p (arc q.1), Real.cos θ • u + Real.sin θ • n⟩}
              Measurable (fun line ↦ Measure.count (visits line)) ∧
                (∫⁻ line, Measure.count (visits line) ∂τ) =
                  ∫⁻ z in S ∩ (Ioo a b ×ˢ Ioo 0 upper),
                    ENNReal.ofReal (|Real.sin z.2| / upper) ∂(volume : Measure (ℝ × ℝ))
          law id (2 * Real.pi) ∧ law (fun θ ↦ if θ < Real.pi then θ else θ - Real.pi) Real.pi) ∧
        (∀ (c : paths) (v : UnitSphere g) (x : E), isLift c v → hasEnds c x →
          ∀ S : Set ℝ, MeasurableSet S →
            τ {line | isLift line (initial line) ∧ hasEnds line (ends line) ∧
              (x, ends line) ∈ (currentIntersection action).1 ∧
              ∃ s ∈ S, ∃ t : ℝ, c s = line t} =
              ENNReal.ofReal (2 / Real.pi) * volume S) :=
  Provider.liouvilleCrossingDensity g h hg o

end GrassmannianYangyang
