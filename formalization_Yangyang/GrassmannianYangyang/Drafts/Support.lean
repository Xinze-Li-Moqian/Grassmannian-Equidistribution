import GrassmannianYangyang.Drafts.Fourier
import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianYangyang.Frozen.Paper.NormalIndex
import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
import GrassmannianYangyang.Frozen.Geometry.Admissible
import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
import GrassmannianYangyang.Frozen.Geometry.Liouville
import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Frozen.Geometry.Radial
import GrassmannianYangyang.Frozen.Geometry.OrbitProbability
import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel

noncomputable section
open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000

open Bundle ContMDiffRiemannianMetric Real
open GrassmannianEquidistribution.Surface
open scoped GrassmannianEquidistribution.OrientationLift
namespace GrassmannianYangyang.Drafts.Support
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
variable (μ : ProbabilityMeasure (UnitSphere g)) (γ : ℕ → MarkedOrbit g)
def Conjugate (z : S) := HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))
def average (n : ℕ) :=
  GrassmannianEquidistribution.weightedProbability (Finset.range (n+1)) (fun i ↦ (γ i).period)
    (fun i _ ↦ (γ i).period_pos.le)
    (Finset.sum_pos (fun i _ ↦ (γ i).period_pos) (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
    (fun i ↦ referenceOrbit g g (γ i))
def Cluster := ∃ k : ℕ → ℕ, StrictMono k ∧ Tendsto (fun n ↦ average g γ (k n)) atTop (𝓝 μ)

/-- GE-L3.1. Support of an admissible probability. -/
theorem supportInclusion
    (h : μ ∈ admissible g) : {z | Conjugate g z} ⊆ (μ : Measure S).support := by sorry

/-- GE-C3.2. A full orbit with conjugate points. -/
theorem conjugateMember
    (hg : ¬ NoConjugatePoints g)
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)) :
    ∃ n, Conjugate g (γ n).point := by sorry

/-- GE-S3-cluster. Nonempty cluster set contained in the admissible locus. -/
theorem clusters
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)) :
    (∃ ν, Cluster g ν γ) ∧ ∀ ν, Cluster g ν γ → ν ∈ admissible g := by sorry

/-- GE-S3-hit. Transfer a hit through a positive finite average. -/
theorem hit
    (hc : Cluster g μ γ) (h : ∃ z ∈ (μ : Measure S).support, Conjugate g z) :
    ∃ n, Conjugate g (γ n).point := by sorry

/-- GE-S3-cover. The prescribed orientation lift. -/
theorem liftSupport
    (h : μ ∈ admissible g) :
    let a := orientationCover g
    let k := a.2.2.1
    let p := a.2.2.2.1
    (∀ z : UnitSphere k, Conjugate g (p z) →
      HasConjugatePoints k (fun t ↦ baseProjection k (geodesicFlow k t z))) ∧
    p '' (a.2.2.2.2.2 μ : Measure (UnitSphere k)).support ⊆ (μ : Measure S).support := by sorry

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
def Reconstruction (F : S → ℂ) (W : Set S) :=
  letI : R := ⟨g.toRiemannianMetric⟩
  ∃ u, Fourier.Series g o (fun f ↦ ∫ z, f z ∂(μ : Measure S)) u ∧
    RepresentsOn o (liouville g) u F W

/-- GE-S3-regular. Smooth invariant representative on a neighborhood of the orbit. -/
theorem regular
    (h : μ ∈ admissible g) (z : S) (hz : Conjugate g z) (hs : z ∉ (μ : Measure S).support) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ W F, IsOpen W ∧ (∀ t, geodesicFlow g t z ∈ W) ∧ Disjoint W (μ : Measure S).support ∧
      Reconstruction g μ o F W ∧ ∀ w ∈ W, flowDerivative F w = 0 := by sorry

def ProductGap (U : Set M) (J : Set ℝ) (e : M → S) (κ : M → ProbabilityMeasure ℝ)
    (F : S → ℂ) :=
  letI : R := ⟨g.toRiemannianMetric⟩
  let r := fun x (t : ℝ) ↦ turn o t (e x)
  let W := Set.image (Function.uncurry r) (U ×ˢ J)
  IsOpen U ∧ IsOpen J ∧ ContinuousOn e U ∧ (∀ x ∈ U, baseProjection g (e x) = x) ∧
  IsOpen W ∧ Disjoint W (μ : Measure S).support ∧ Reconstruction g μ o F W ∧
  Measurable κ ∧ ∀ f : C(S,ℝ),
    (∫ z in baseProjection g ⁻¹' U, f z ∂(μ : Measure S)) =
    ∫ x in U, (∫ t, f (r x t) ∂(κ x : Measure ℝ)) ∂(areaProbability g : Measure M)

variable (U : Set M) (J : Set ℝ) (e : M → UnitSphere g) (κ : M → ProbabilityMeasure ℝ)
  (F : UnitSphere g → ℂ)
/-- GE-S3-gap. One exceptional base set for both identities. -/
theorem gapIdentity
    (h : μ ∈ admissible g) (hp : ProductGap g μ o U J e κ F)
    (K : Set ℝ) (hc : IsCompact K) (hk : K ⊆ J) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ᵐ x ∂(areaProbability g : Measure M), x ∈ U →
      (κ x : Measure ℝ) J = 0 ∧ ∀ θ ∈ K,
      F (turn o θ (e x)) = Complex.I * (↑(∫ φ, Real.cot ((θ-φ)/2) ∂(κ x : Measure ℝ)) : ℂ) ∧
      verticalDerivative o F (turn o θ (e x)) =
        -Complex.I/2 * (↑(∫ φ, (Real.sin ((θ-φ)/2)^2)⁻¹ ∂(κ x : Measure ℝ)) : ℂ) := by sorry

/-- GE-S3-sign. Pointwise bound on the smooth gap. -/
theorem derivativeSign
    (h : μ ∈ admissible g) (hp : ProductGap g μ o U J e κ F) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ x ∈ U, ∀ θ ∈ J, (verticalDerivative o F (turn o θ (e x))).im ≤ -1/2 := by sorry

/-- GE-S3-J. The transported derivative on the entire orbit. -/
theorem positiveJacobi
    (h : μ ∈ admissible g) (z : S) (hz : Conjugate g z) (hs : z ∉ (μ : Measure S).support)
    (W : Set S) (hw : IsOpen W) (ht : ∀ t, geodesicFlow g t z ∈ W)
    (hf : Reconstruction g μ o F W) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let j := fun t ↦ -(verticalDerivative o F (geodesicFlow g t z)).im
    ContDiff ℝ ∞ j ∧ ∀ t, 1/2 ≤ j t ∧ deriv (deriv j) t +
      g.scalarCurvature (baseProjection g (geodesicFlow g t z))/2 * j t = 0 := by sorry
end GrassmannianYangyang.Drafts.Support
