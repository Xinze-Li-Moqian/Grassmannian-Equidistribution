module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.LinkedCrossingCriterion

public noncomputable section

open Bundle Filter Module Set TauCeti
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang

universe u v

/-- Two distinct lifted geodesics of a common metric without conjugate points cross
exactly when their unordered ideal endpoints are linked. The crossing parameters
are unique and the two unit directions agree in neither orientation. -/
theorem linkedCrossingCriterion
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (o : M) (g h : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ e : UniversalCover o ≃ₜ disk,
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ action : FundamentalGroup M o →* (E ≃ₜ E),
        let isLift : UnitSphere g → C(ℝ, disk) → Prop := fun v c ↦
          ∀ t : ℝ, UniversalCover.proj (e.symm (c t)) = baseProjection g (geodesicFlow g t v)
        let hasEnds : C(ℝ, disk) → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        ∀ (c d : C(ℝ, disk)) (v w : UnitSphere g),
          isLift v c → isLift w d → range c ≠ range d →
          ∀ a b : E, hasEnds c a → hasEnds d b →
            ((∃ s t : ℝ, c s = d t) ↔ (a, b) ∈ (currentIntersection action).1) ∧
            {q : ℝ × ℝ | c q.1 = d q.2}.Subsingleton ∧
            ∀ s t : ℝ, c s = d t →
              geodesicFlow g s v ≠ geodesicFlow g t w ∧
                geodesicFlow g s v ≠ reversal g (geodesicFlow g t w) :=
  Provider.linkedCrossingCriterion o g h hg

end GrassmannianYangyang
