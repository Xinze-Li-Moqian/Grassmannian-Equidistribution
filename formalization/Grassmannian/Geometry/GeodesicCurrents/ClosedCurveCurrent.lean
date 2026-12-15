module

public import Grassmannian.Geometry.GeodesicCurrents.GeodesicCurrent
public import Grassmannian.Geometry.GeodesicCurrents.Represents
public import Mathlib.MeasureTheory.Measure.Count

@[expose] public noncomputable section

open MeasureTheory Module Set
open scoped ContDiff ENNReal Manifold

namespace Grassmannian.Surfaces

universe u v

/-- A nontrivial free class supplies a counting measure on the distinct translates
of the primitive axis endpoints, scaled by the marked traversal multiplicity.
The two projections give the graphs on deck representatives and marked orbits. -/
def closedCurveCurrent
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M)
    (boundary : FundamentalGroup M o →*
      ((Metric.sphere (0 : ℂ) 1) ≃ₜ (Metric.sphere (0 : ℂ) 1))) :
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    (FundamentalGroup M o → Measure E → Prop) × (MarkedOrbit g → Measure E → Prop) :=
  let circle : Set ℂ := Metric.sphere 0 1
  let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
    ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
  let Primitive : FundamentalGroup M o → Prop := fun δ ↦
    δ ≠ 1 ∧ ∀ (b : FundamentalGroup M o) (n : ℕ), b ^ n = δ → n = 1
  let axisMeasure : (a b : circle) → a ≠ b → ℕ → Measure E := fun a b hab m ↦
    let translate : FundamentalGroup M o → E := fun δ ↦ by
      let x := boundary δ a
      let y := boundary δ b
      have hx : ‖x.val‖ = 1 := by
        simpa only [Metric.mem_sphere, dist_zero_right] using x.property
      have hy : ‖y.val‖ = 1 := by
        simpa only [Metric.mem_sphere, dist_zero_right] using y.property
      have hxy : x.val ≠ y.val := fun he ↦ hab ((boundary δ).injective (Subtype.ext he))
      exact ⟨(x.val + y.val, x.val * y.val), x.val, y.val, hx, hy, hxy, rfl⟩
    (m : ℝ≥0∞) • Measure.count.restrict (range translate)
  let classCurrent : FundamentalGroup M o → Measure E → Prop := fun δ α ↦
    ∃ (b : FundamentalGroup M o) (m : ℕ) (x y : circle) (hxy : x ≠ y),
      Primitive b ∧ 0 < m ∧ (b ^ m = δ ∨ b ^ m = δ⁻¹) ∧
        boundary b x = x ∧ boundary b y = y ∧ α = axisMeasure x y hxy m
  (classCurrent, fun γ α ↦ ∃ δ : FundamentalGroup M o, Represents g δ γ ∧ classCurrent δ α)

end Grassmannian.Surfaces
