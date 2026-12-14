module

public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Provider.Paper.PositiveJacobi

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
variable (F : UnitSphere g → ℂ)

/-- GE-S3-J. The transported derivative on the entire orbit. -/
theorem positiveJacobi
    (h : μ ∈ admissible g) (z : S) (hz : HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))) (hs : z ∉ μ.toMeasure.support)
    (W : Set S) (hw : IsOpen W) (ht : ∀ t : ℝ, geodesicFlow g t z ∈ W)
    :
      letI : R := ⟨g.toRiemannianMetric⟩
      let recOn := fun (F : S → ℂ) (W : Set S) ↦
        ∃ u : D, IsDistribution o u ∧
          (∀ f : S → ℂ, SmoothTest o f →
            Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
              ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f))
              atTop (𝓝 (u f))) ∧ RepresentsOn o (liouville g) u F W
      recOn F W →
      let j : ℝ → ℝ := fun t ↦ -(verticalDerivative o F (geodesicFlow g t z)).im
      ContDiff ℝ ∞ j ∧ ∀ t : ℝ, 1/2 ≤ j t ∧ deriv (deriv j) t +
      g.scalarCurvature (baseProjection g (geodesicFlow g t z))/2 * j t = 0 :=
  Provider.positiveJacobi g o μ F h z hz hs W hw ht

end GrassmannianYangyang
