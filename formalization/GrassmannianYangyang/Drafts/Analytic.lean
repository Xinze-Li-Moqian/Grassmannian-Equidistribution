import GrassmannianYangyang.Drafts.Density
import GrassmannianYangyang.Frozen.Paper.CovectorTransport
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

open Bundle Real
open GrassmannianEquidistribution (FlowCoordinates Approaches trappedStable)
open GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal
open scoped RealInnerProductSpace
namespace GrassmannianYangyang.Drafts.Analytic
open Fourier
abbrev Plane := ℝ × ℝ
/-- GE-S3-factor. Complex-valued real analytic identity on the straightened graph. -/
theorem zeroGerm
    (f : Plane → ℂ) (ha : AnalyticAt ℝ f 0) (hz : ∀ᶠ x in 𝓝 (0:ℝ), f (x,0) = 0)
    (hx : ∃ᶠ x in 𝓝[≠] (0:ℝ), (x,0) ∈ closure {p : Plane | p.2 ≠ 0 ∧ f p = 0}) :
    ∀ᶠ p in 𝓝 (0:Plane), f p = 0 := by sorry

/-- GE-S3-cut. One compact support and common identity neighborhood. -/
theorem angularCutoffs
    (J : Set ℝ) (hj : IsOpen J) (x : ℝ) (hx : x ∈ J) :
    ∃ a b : ℝ, Icc a b ⊆ J ∧ ∃ C > (0 : ℝ), ∃ ψ : ℕ → ℝ → ℝ,
    (∀ᶠ t in 𝓝 x, ∀ n, ψ n t = 1) ∧ ∀ n : ℕ, 1 ≤ n →
      ContDiff ℝ ∞ (ψ n) ∧ tsupport (ψ n) ⊆ Icc a b ∧
      (∀ j ≤ 2, ∀ t, |iteratedDeriv j (ψ n) t| ≤ C) ∧
      ∀ t, |iteratedDeriv (n+2) (ψ n) t| ≤ C*(C*n)^n := by sorry

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable [IsManifold 𝓘(ℝ,B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2)) (ha : g.IsAnalytic)
local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ,B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "D" => (S → ℂ) → ℂ

def RegularOn (u : D) (V : Set S) (f : S → ℂ) :=
  letI : R := ⟨g.toRiemannianMetric⟩
  letI : RA := ha.bundle
  RepresentsOn o (liouville g) u f V ∧ ∀ c : AngularFrame o ω, ∀ z ∈ V ∩ c.source,
    AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z)

def RegularAt (u : D) (z : S) := ∃ V ∈ 𝓝 z, ∃ f, RegularOn g o ha u V f

/- Push the test pairing forward in coordinates. The resulting density differs
from the scalar distribution by a positive analytic factor depending on the base. -/
def Expansion (u : D) (bound : Option ℝ) :=
  letI : R := ⟨g.toRiemannianMetric⟩
  letI : RA := ha.bundle
  IsDistribution o u ∧ WeakFirstIntegral o u ∧
  ∀ c : AngularFrame o ω, ∃ a : ℕ → M → ℂ, (∀ n, Measurable (a n)) ∧
    (∀ K ⊆ c.U, IsCompact K → ∃ C : ℝ, (∀ b, bound = some b → C ≤ b) ∧
      ∀ᵐ x ∂(areaProbability g : Measure M), x ∈ K → ∀ n, ‖a n x‖ ≤ C) ∧
    ∀ f, SmoothTest o f → tsupport f ⊆ c.source →
      Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, ∫ z : S,
        a k (baseProjection g z) * Complex.exp (Complex.I * ((k+1:ℝ) * angleCoord L (c.chart L z))) *
          f z ∂(liouville g : Measure S)) atTop (𝓝 (u f))

def ChartLaw (u : D) (law : Functional E) (V : Set S) (e : S → E) (U : Set E) :=
  Dist U law ∧ ∀ φ, Test U φ → law φ = u (V.indicator (φ ∘ e))

def Pos (u : D) :=
  letI : R := ⟨g.toRiemannianMetric⟩
  letI : RA := ha.bundle
  ∀ (c : AngularFrame o ω) (law : Functional E),
    ChartLaw g u law c.source (c.chart L) (c.target L) →
    ∀ z ∈ c.source, ∀ ξ, WF (c.target L) law (c.chart L z) ξ →
      ⟪ξ,deriv (fun t ↦ c.chart L (geodesicFlow g t z)) 0⟫ = 0 ∧
      0 < ⟪ξ,L (0,1)⟫ ∧ ∀ (t : ℝ) (d : AngularFrame o ω),
        geodesicFlow g t z ∈ d.source →
        0 < ⟪ξ,fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
          (d.chart L (geodesicFlow g t z)) (L (0,1))⟫

def Part (μ : ProbabilityMeasure S) (u : D) :=
  letI : R := ⟨g.toRiemannianMetric⟩
  IsDistribution o u ∧ ∀ f, SmoothTest o f →
    Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n,
      ∫ z, dualMode o ((k:ℤ)+1) f z ∂(μ : Measure S)) atTop (𝓝 (u f))

/-- GE-L3.3. Strict positive cone and analytic locus. -/
theorem analyticBound
    (u : D) (h : Expansion g o ha u none) :
    Pos g o ha u ∧ ∀ z b, Density.Negative g z b → RegularAt g o ha u z := by sorry

include ha o in
/-- GE-P3.4. Analytic marked rigidity. -/
theorem rigidity
    (a : MarkedOrbit g) (b : ℝ → ℝ) (hm : Density.Mark g a b) :
    admissible g = {liouville g} := by sorry

/-- GE-S3-positive. Characteristic covectors along the full flow. -/
theorem strictPositive
    (u : D) (h : Expansion g o ha u none) : Pos g o ha u := by sorry

/-- GE-S3-clear. Local analytic regularity at a negative test. -/
theorem clear
    (u : D) (h : Expansion g o ha u none) (z : S) (b : ℝ → ℝ)
    (hn : Density.Negative g z b) : RegularAt g o ha u z := by sorry

/-- GE-S3-realize. Normalization without a constant or doubling. -/
theorem positivePart
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) : ∃ u, Part g o μ u ∧
      Expansion g o ha u (some 1) ∧ Pos g o ha u ∧
      ∀ z b, Density.Negative g z b → RegularAt g o ha u z := by sorry

/-- GE-S3-continue. Positive cone excludes opposite directions. -/
theorem continuation
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) (u : D) (hp : Part g o μ u)
    (hw : Pos g o ha u) (c : ℂ) (V : Set S) (hv : IsOpen V) (hn : V.Nonempty)
    (hr : RegularOn g o ha u V (fun _ ↦ c)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    c = 0 ∧ μ = liouville g ∧ ∀ f, SmoothTest o f → u f = 0 := by sorry

/-- GE-S3-saturate. Analytic representative on the full flow saturation. -/
theorem saturation
    (u : D) (h : letI : R := ⟨g.toRiemannianMetric⟩
                 IsDistribution o u ∧ WeakFirstIntegral o u)
    (a : MarkedOrbit g) (V : Set S) (hv : IsOpen V) (hs : (geodesicFlow g).orbit a.point ⊆ V)
    (f : S → ℂ) (hr : RegularOn g o ha u V f) :
    let W := ⋃ t : ℝ, geodesicFlow g t '' V
    ∃ F, RegularOn g o ha u W F ∧ ∀ z, Approaches (geodesicFlow g) a.point z atTop ∨
      Approaches (geodesicFlow g) a.point z atBot → z ∈ W ∧ F z = f a.point := by sorry

def Stable (a : MarkedOrbit g) (e : FlowCoordinates (geodesicFlow g) a.point Plane) :=
  g.ReturnChart a.period e ∧ AnalyticAt ℝ (e.poincare a.period) 0 ∧
  ContMDiffAt 𝓘(ℝ,Plane) (𝓘(ℝ,B)).tangent ω (fun x ↦ (e.slice x).val) 0 ∧
  ∃ radius > (0:ℝ), ∀ᶠ x in 𝓝 (0:Plane), x ∈ trappedStable (e.poincare a.period) radius ↔ x.2 = 0

include ha in
/-- GE-S3-stable. Straightened local analytic saddle chart. -/
theorem stableChart
    (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period) :
    ∃ e, Stable g a e := by sorry

include ha in
/-- GE-S3-transverse. Punctured sequence with transverse unstable arcs. -/
theorem crossings
    (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period)
    (ht : g.HasTransverseHomoclinic a.point) (e : FlowCoordinates (geodesicFlow g) a.point Plane)
    (he : Stable g a e) :
    ∃ x : ℕ → ℝ, Function.Injective x ∧ Tendsto x atTop (𝓝 0) ∧ ∀ n, x n ≠ 0 ∧
      ∃ c : ℝ → Plane, ContDiffAt ℝ 1 c 0 ∧ c 0 = (x n,0) ∧ (deriv c 0).2 ≠ 0 ∧
        ∀ᶠ t in 𝓝 (0:ℝ), Approaches (geodesicFlow g) a.point (e.slice (c t)) atBot := by sorry

/-- GE-S3-cone. Localized order-two estimates in each closed negative cone. -/
theorem cone
    (u : D) (h : Expansion g o ha u none) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ (c : AngularFrame o ω) (law : Functional E),
      ChartLaw g u law c.source (c.chart L) (c.target L) →
      ∀ p ∈ c.target L, ∀ δ > (0:ℝ),
      ∃ (K W : Set E) (χ : ℕ → E → ℂ) (C : ℝ), 0 < C ∧ IsCompact K ∧ K ⊆ c.target L ∧
        W ∈ 𝓝 p ∧ ∀ n : ℕ, 1 ≤ n → Test K (χ n) ∧ EqOn (χ n) (fun _ ↦ 1) W ∧
        (∀ f, Test (c.target L) f → ∀ b : ℝ, 0 ≤ b →
          (∀ j ≤ 2, ∀ x ∈ K, ‖iteratedFDeriv ℝ j f x‖ ≤ b) → ‖law (χ n * f)‖ ≤ C*b) ∧
        ∀ ξ : E, ⟪ξ,L (0,1)⟫ ≤ -δ*‖ξ‖ →
          ‖law (fun x ↦ χ n x * Complex.exp (-Complex.I * (⟪x,ξ⟫ : ℂ)))‖ ≤
            C*(C*n)^n / (1+‖ξ‖)^n := by sorry
end GrassmannianYangyang.Drafts.Analytic
