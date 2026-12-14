module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.LiftedAxis

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti TauCeti.Manifold ContMDiffRiemannianMetric
open scoped TauCeti
open GrassmannianEquidistribution (HasMonodromy)

variable (g : SmoothMetric B M) {o : M} (δ : FundamentalGroup M o)

/-- Lifts of marked geodesics and competitors, with the translation length of every power. -/
theorem liftedAxis
    (hg : NoConjugatePoints g) (γ : MarkedOrbit g) :
    let lifts := fun c : ℝ → UniversalCover o ↦ Continuous c ∧
      (∀ t : ℝ, UniversalCover.proj (c t) = baseProjection g (geodesicFlow g t γ.point)) ∧
      c γ.period = δ • c 0
    (g.represents δ γ → ∃ c : ℝ → UniversalCover o, lifts c) ∧
    (∀ (b : ℝ → M) (a : FundamentalGroup M o), a = δ ∨ a = δ⁻¹ →
      IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 b 0 1 →
      HasMonodromy (UniversalCover.proj (x₀ := o)) a (fun t ↦ b t.val) →
      ∃ p : ℝ → UniversalCover o, Continuous p ∧
        EqOn (UniversalCover.proj ∘ p) b (Icc 0 1) ∧ p 1 = a • p 0) ∧
    ∀ c : ℝ → UniversalCover o, lifts c →
      (∀ t : ℝ, c (t + γ.period) = δ • c t) ∧
      ∀ n : ℕ, (⨅ p : ℝ → UniversalCover o, ⨅ (_ : Continuous p ∧ p 0 = c 0 ∧
        p 1 = δ^n • c 0 ∧ IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (UniversalCover.proj ∘ p) 0 1),
        g.loopLength (UniversalCover.proj ∘ p)) = ENNReal.ofReal (n*γ.period) :=
  GrassmannianYangyang.Provider.liftedAxis g δ hg γ

end GrassmannianYangyang
