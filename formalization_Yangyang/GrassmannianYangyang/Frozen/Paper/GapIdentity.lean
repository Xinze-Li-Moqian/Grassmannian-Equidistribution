module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Provider.Paper.GapIdentity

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
variable (U : Set M) (J : Set ℝ) (e : M → UnitSphere g) (κ : M → ProbabilityMeasure ℝ)
  (F : UnitSphere g → ℂ)

/-- GE-S3-gap. One exceptional base set for both identities. -/
theorem gapIdentity
    (h : μ ∈ admissible g)
    (K : Set ℝ) (hc : IsCompact K) (hk : K ⊆ J) :
      letI : R := ⟨g.toRiemannianMetric⟩
      let recOn := fun (F : S → ℂ) (W : Set S) ↦
        ∃ u : D, IsDistribution o u ∧
          (∀ f : S → ℂ, SmoothTest o f →
            Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
              ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f))
              atTop (𝓝 (u f))) ∧ RepresentsOn o (liouville g) u F W
      (let r : M → ℝ → S := fun x (t : ℝ) ↦ turn o t (e x)
      let W := Set.image (Function.uncurry r) (U ×ˢ J)
      IsOpen U ∧ IsOpen J ∧ ContinuousOn e U ∧ (∀ x : M, x ∈ U → (e x).val.proj = x) ∧
      IsOpen W ∧ Disjoint W μ.toMeasure.support ∧ recOn F W ∧
      Measurable κ ∧ ∀ f : C(S,ℝ),
        (∫ z in baseProjection g ⁻¹' U, f z ∂μ.toMeasure) =
        ∫ x in U, (∫ t, f (r x t) ∂(κ x).toMeasure) ∂(areaProbability g).toMeasure) →
    ∀ᵐ x ∂(area g).toMeasure, x ∈ U →
      (κ x).toMeasure J = 0 ∧ ∀ θ : ℝ, θ ∈ K →
      F (turn o θ (e x)) = Complex.I * (↑(∫ φ, Real.cot ((θ-φ)/2) ∂(κ x).toMeasure) : ℂ) ∧
      verticalDerivative o F (turn o θ (e x)) =
        -Complex.I/2 * (↑(∫ φ, (Real.sin ((θ-φ)/2)^2)⁻¹ ∂(κ x).toMeasure) : ℂ) :=
  Provider.gapIdentity g o μ U J e κ F h K hc hk

end GrassmannianYangyang
