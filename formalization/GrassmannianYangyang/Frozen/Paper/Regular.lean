module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Provider.Paper.Regular

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open GrassmannianEquidistribution.Surface Real Bundle ContMDiffRiemannianMetric
open scoped ComplexConjugate RealInnerProductSpace
variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "Θ" => AddCircle (2 * π)

variable (μ : ProbabilityMeasure (UnitSphere g))

/-- GE-S3-regular. Smooth invariant representative on a neighborhood of the orbit. -/
theorem regular
    (h : μ ∈ admissible g) (z : S) (hz : HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))) (hs : z ∉ μ.toMeasure.support) :
      letI : R := ⟨g.toRiemannianMetric⟩
      let recOn := fun (F : S → ℂ) (W : Set S) ↦
        ∃ u : D, IsDistribution o u ∧
          (∀ f : S → ℂ, SmoothTest o f →
            Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
              ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f))
              atTop (𝓝 (u f))) ∧ RepresentsOn o (liouville g) u F W
    ∃ (W : Set S) (F : S → ℂ), IsOpen W ∧ (∀ t : ℝ, geodesicFlow g t z ∈ W) ∧ Disjoint W μ.toMeasure.support ∧
      recOn F W ∧ ∀ w : S, w ∈ W → flowDerivative F w = 0 :=
  Provider.regular g o μ h z hz hs

end GrassmannianYangyang
