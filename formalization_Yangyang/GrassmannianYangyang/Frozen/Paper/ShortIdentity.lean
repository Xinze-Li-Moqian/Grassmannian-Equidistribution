module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.GeodesicCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Real Classical
open scoped ENNReal
variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "p" => baseProjection g
local notation "Φ" => geodesicFlow g
local notation "A₀" => (area g : Measure M)

/-- Ordered interior transverse crossing mass of short segments equals `s²` times the
self-intersection of the endpoint current. -/
theorem shortIdentity {Γ : Type*} [Group Γ] [Countable Γ]
    (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (ν : FiniteMeasure S) (hr : ν.toMeasure.map (reversal g) = ν.toMeasure)
    (hi : ∀ t : ℝ, ν.toMeasure.map (Φ t) = ν.toMeasure)
    (hm : ν.toMeasure.map p = A₀) (s : ℝ) :
    let dot (z w : S) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : S) := √(1 - dot z w ^ 2)
    let Short (s : ℝ) := 0 < s ∧ ∃ r : ℝ, r > 3 * s ∧ ∀ z w : S, p z = p w →
      ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r → p (Φ a z) = p (Φ b w) → z = w ∧ a = b
    let hits (s : ℝ) (z w : S) := {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
      p (Φ t.1 z) = p (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)}
    let crossing := (ν.toMeasure.prod ν.toMeasure) {q : S × S | (hits s q.1 q.2).Nonempty}
    Short s →
      let disk : Set ℂ := Metric.ball 0 1
      let closed : Set ℂ := Metric.closedBall 0 1
      let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
        ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
      let distH := fun z w : ℂ ↦
        2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))
      ∀ (q : C(disk, M)) (hq : IsCoveringMap q)
        (A : Γ →* (disk ≃ₜ disk)) (Bdy : Γ →* (closed ≃ₜ closed))
        (act : Γ →* (E ≃ₜ E)),
        Function.Surjective q →
        (∀ x y : disk, q x = q y ↔ ∃! a : Γ, A a x = y) →
        (∀ (a : Γ) (x y : disk), distH (A a x).val (A a y).val = distH x.val y.val) →
        (∀ (a : Γ) (x : disk),
          (Bdy a ⟨x.val, Metric.ball_subset_closedBall x.property⟩).val = (A a x).val) →
        (∀ (a : Γ) (z : E) (x y : closed), ‖x.val‖ = 1 → ‖y.val‖ = 1 →
          z.val = (x.val + y.val, x.val * y.val) →
          (act a z).val = ((Bdy a x).val + (Bdy a y).val, (Bdy a x).val * (Bdy a y).val)) →
        ∀ (α : (geodesicCurrents act).1), (endpointCurrent g q hq).2.2 ν α.val →
          ∀ D : {U : Set (E × E) // MeasurableSet U ∧ U ⊆ (currentIntersection act).1 ∧
            ∀ z : E × E, z ∈ (currentIntersection act).1 → ∃! w : E × E, w ∈ U ∧
              ∃ a : Γ, w = (act a z.1, act a z.2)},
            crossing = ENNReal.ofReal (s ^ 2) * (currentIntersection act).2 D α α := by sorry

end GrassmannianYangyang
