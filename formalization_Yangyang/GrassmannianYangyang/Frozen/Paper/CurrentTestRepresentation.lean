module

public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.CurrentTestRepresentation

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped CompactlySupported ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- A compact endpoint test has a common cutoff formula for local lifts along a
smoothly convergent sequence. Its radially transported integrands converge
uniformly on a common compact support. -/
theorem currentTestRepresentation
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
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
    let X := disk × UnitSphere g
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ ψ : E →C_c ℝ,
        let hasEnds : C(ℝ, disk) → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        ∃ (χ : ℂ → ℝ) (r δ : ℝ) (K : Set X) (FSeq : ℕ → X → ℝ) (F : X → ℝ),
          ContDiff ℝ ∞ χ ∧ HasCompactSupport χ ∧ tsupport χ ⊆ disk ∧
          (∀ z : ℂ, 0 ≤ χ z) ∧ 0 < r ∧ r < 1 ∧ EqOn χ 1 (Metric.closedBall 0 r) ∧
          0 < δ ∧ IsCompact K ∧
          let Formula : SmoothMetric B M → (X → ℝ) → Prop := fun k f ↦
            Continuous f ∧ tsupport f ⊆ K ∧
            (∀ (c : C(ℝ, disk)) (v : UnitSphere k) (x : E),
              (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
              hasEnds c x →
              Integrable (fun t : ℝ ↦ χ (c t).val) ∧
                (ψ x ≠ 0 → δ ≤ ∫ t : ℝ, χ (c t).val) ∧
                f (c 0, radial k g v) =
                  χ (c 0).val * ψ x / (∫ t : ℝ, χ (c t).val)) ∧
            ∀ (ν : FiniteMeasure (UnitSphere k))
              (lift : Measure (disk × UnitSphere k)) (α : Measure E),
              (endpointCurrent k p hp).1 ν lift →
              (endpointCurrent k p hp).2.2 ν α →
              (∫ x, ψ x ∂α) = ∫ z, f (z.1, radial k g z.2) ∂lift
          (∀ j : ℕ, Formula (gSeq j) (FSeq j)) ∧ Formula g F ∧
            TendstoUniformly FSeq F atTop :=
  Provider.currentTestRepresentation g h o gSeq hg hgSeq hconv

end GrassmannianYangyang
