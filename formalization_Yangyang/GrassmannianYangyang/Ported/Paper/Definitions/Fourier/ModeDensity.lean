-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/ModeDensity.lean (last changed 7f9e95840, sha256 56cdd3da4122cde6177b5004fb6d2e970b314e6d49faa7ddea42cc0c0991ef1e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.RelativeAngle
public import GrassmannianYangyang.Ported.Paper.Section02.Disintegration.Proof
import Mathlib.Probability.Kernel.MeasurableIntegral

/-! # The density of one angular mode of an admissible measure

The kernel uses the character of the angle *from* the integration variable
*to* the evaluation direction. It has weight +k under rotation.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M]

open SmoothMetric Surface Real ProbabilityTheory
local notation "IB" => 𝓘(ℝ, B)
local notation "Θ" => AddCircle (2 * π)

namespace SmoothMetric

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  (μ : ProbabilityMeasure g.Sphere)

def modeDensity (k : ℤ) (z : g.Sphere) : ℂ :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  ∫ w, angleCharacter o k (w,z) ∂fiberKernel g.base μ (g.base z)

theorem modeDensity_bound (k : ℤ) (z : g.Sphere) : ‖g.modeDensity o μ k z‖ ≤ 1 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := fiberKernel_markov g.base μ
  apply (norm_integral_le_integral_norm _).trans
  refine (integral_mono_of_nonneg (ae_of_all _ (fun _ ↦ norm_nonneg _))
    (integrable_const (1 : ℝ)) (ae_of_all _ fun w ↦ angleCharacter_bound o k w z)).trans ?_
  simp

theorem measurable_modeDensity [BorelSpace M] (k : ℤ) : Measurable (g.modeDensity o μ k) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have : SecondCountableTopology (UnitTangent IB M) := g.sphereSecondCountable
  have := fiberKernel_markov g.base μ
  exact (StronglyMeasurable.integral_kernel_prod_right'
    (κ := (fiberKernel g.base μ).comap g.base g.base.continuous.measurable)
    ((measurable_angleCharacter o k).comp measurable_swap).stronglyMeasurable).measurable

theorem modeDensity_turn (k : ℤ) (z : g.Sphere) (s : Θ) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    g.modeDensity o μ k (turn o s z) =
      AddCircle.fourier k s * g.modeDensity o μ k z := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  unfold modeDensity
  rw [← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with w
  exact angleCharacter_turn o k w z s

end SmoothMetric
end GrassmannianEquidistribution
