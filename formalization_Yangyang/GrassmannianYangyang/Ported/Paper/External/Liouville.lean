-- Ported from formalization/GrassmannianEquidistribution/Paper/External/Liouville.lean (last changed 7f9e95840c, sha256 ade325dfa65d6d699563a20300b8d9e1f97c5ae4c53987e01b3248b55851063d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Measures.Liouville
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Oriented

/-!
# Liouville invariance with the unit-circle arclength convention

Paternain, Salo and Uhlmann, *Geometric Inverse Problems*, §3.6,
pp. 85–87, Liouville's theorem immediately before Lemma 3.6.4.
We use the oriented closed case. Neither volume is normalized in the input.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric
local notation "IB" => 𝓘(ℝ, B)

namespace External

open Real

/-- Integrate first against arclength on the unit circle, then against area. -/
def liouvilleIntegral (g : SmoothMetric B M) (F : C(g.Sphere, ℝ)) : ℝ :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  ∫ x, (∫ θ in (0 : ℝ)..2 * π, F (UnitTangent.framedDirection (I := IB)
    (M := M) ⟨x,UnitTangent.frameAtPoint x⟩ θ)) ∂(g.area : Measure M)

variable (B M) in
def Liouville : Prop :=
  Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) →
    ∀ (g : SmoothMetric B M) (t : ℝ) (F : C(g.Sphere, ℝ)),
      liouvilleIntegral g (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) = liouvilleIntegral g F

end External

namespace SmoothMetric

open Real

variable (g : SmoothMetric B M)

omit [ConnectedSpace M] in
theorem integral_liouville_normalized [Nonempty M] (F : C(g.Sphere, ℝ)) :
    ∫ z, F z ∂(g.liouville : Measure g.Sphere) =
      ((g.area : Measure M).real univ)⁻¹ *
        (External.liouvilleIntegral g F / (2 * π)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  rw [g.integral_liouville, average_eq, smul_eq_mul]
  congr 1
  unfold External.liouvilleIntegral
  rw [← integral_div]
  apply integral_congr_ae
  exact Eventually.of_forall fun x ↦
    UnitTangent.integral_framedLaw (I := IB) (M := M) ⟨x, UnitTangent.frameAtPoint x⟩ F

theorem liouville_admissible_oriented (hl : External.Liouville B M)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) : g.liouville ∈ g.admissible := by
  refine ⟨fun t ↦ ?_, g.liouville_reverse, g.liouville_base⟩
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro F
  let f : C(g.Sphere, ℝ) := ⟨F, F.continuous⟩
  change ∫ z, F z ∂(g.liouville : Measure g.Sphere).map (g.flow t) = _
  rw [integral_map (g.flow.continuous_toFun t).measurable.aemeasurable
    F.continuous.aestronglyMeasurable]
  change (∫ z, f.comp ⟨g.flow t, g.flow.continuous_toFun t⟩ z ∂(g.liouville : Measure g.Sphere)) =
    ∫ z, f z ∂(g.liouville : Measure g.Sphere)
  rw [g.integral_liouville_normalized, g.integral_liouville_normalized, hl ⟨o⟩]

end SmoothMetric
end GrassmannianEquidistribution
