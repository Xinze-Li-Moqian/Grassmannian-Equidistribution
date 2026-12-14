import GrassmannianEquidistribution.Paper.Definitions.Fourier.Transport
import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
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

open GrassmannianEquidistribution Surface Real Bundle
open scoped ComplexConjugate RealInnerProductSpace
namespace GrassmannianYangyang.Drafts.Fourier
section
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- GE-D2-mode. Scalar distributions relative to the frozen Liouville probability. -/
def Scalar (u : D) : Prop :=
  letI : R := ⟨g.toRiemannianMetric⟩
  IsDistribution o u

/-- GE-D2-mode. Distributional projection on the opposite test character. -/
def mode (u : D) (k : ℤ) : D :=
  letI : R := ⟨g.toRiemannianMetric⟩
  fun f ↦ u (dualMode o k f)

/-- GE-D2-mode. Smooth projection on the negative exponential phase. -/
def project (k : ℤ) (f : S → ℂ) : S → ℂ :=
  letI : R := ⟨g.toRiemannianMetric⟩
  dualMode o (-k) f

/-- GE-D2-mode. Complement of the local smooth representation locus. -/
def singular (u : D) : Set S :=
  letI : R := ⟨g.toRiemannianMetric⟩
  singularSupport o (liouville g) u

def Low (u : D) : Prop :=
  letI : R := ⟨g.toRiemannianMetric⟩
  IsDistribution o u ∧ IsRealDistribution o u ∧ WeakFirstIntegral o u ∧
    HasMode o u 0 (pairing (liouville g)) ∧ HasMode o u 1 (fun _ ↦ 0)

def Series (u F : D) : Prop :=
  letI : R := ⟨g.toRiemannianMetric⟩
  IsDistribution o F ∧ ∀ f, SmoothTest o f →
    Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
      2 * ∑ k ∈ Finset.range n, u (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (F f))

def Positive (u : D) : Prop :=
  letI : R := ⟨g.toRiemannianMetric⟩
  ∃ F : D, Series g o u F ∧
    (∀ f, SmoothTest o f → (F f + conj (F (fun z ↦ conj (f z)))) / 2 = u f) ∧
    WeakFirstIntegral o F ∧ HasMode o F 0 (pairing (liouville g)) ∧ HasMode o F 1 (fun _ ↦ 0)

/-- GE-L2.6. Positive sum including the admissible case. -/
theorem positiveModes
    : (∀ u : D, Low g o u → Positive g o u) ∧
      ∀ μ ∈ admissible g, Low g o (fun f ↦ ∫ z, f z ∂(μ : Measure S)) := by sorry

/-- GE-S2-Fourier. Bilinear transpose of the two ladder operators. -/
theorem transportModes
    : letI : R := ⟨g.toRiemannianMetric⟩
      ∀ u : D, IsDistribution o u →
      let mode := fun (k : ℤ) (f : S → ℂ) ↦ u (dualMode o k f)
      let η := fun (s : ℤ) (f : S → ℂ) (z : S) ↦
        (flowDerivative f z - s * Complex.I * horizontalDerivative o f z) / 2
      (∀ k s : ℤ, s = 1 ∨ s = -1 →
        HasMode o (fun f ↦ -mode k (η s f)) (k+s) (fun f ↦ -mode k (η s f))) ∧
      (∀ (k : ℤ) f, SmoothTest o f →
        u (flowDerivative (dualMode o k f)) =
        mode (k-1) (η 1 f) + mode (k+1) (η (-1) f)) ∧
      (WeakFirstIntegral o u ↔ ∀ (k : ℤ) f, SmoothTest o f →
        mode (k-1) (η 1 f) + mode (k+1) (η (-1) f) = 0) := by sorry

/-- GE-S2-Szego. Invariant real distribution with prescribed low modes. -/
theorem szego
    (u : D) (h : Low g o u) : Positive g o u := by sorry

/-- GE-S2-low. Conditional relative-angle densities in the chosen kernel. -/
theorem lowModes
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    Low g o (fun f ↦ ∫ z, f z ∂(μ : Measure S)) ∧ ∀ k : ℤ,
      HasMode o (fun f ↦ ∫ z, f z ∂(μ : Measure S)) k (functionPairing (liouville g) (g.modeDensity o μ k)) ∧
      (∀ z, ‖g.modeDensity o μ k z‖ ≤ 1) ∧
      (Odd k → HasMode o (fun f ↦ ∫ z, f z ∂(μ : Measure S)) k (fun _ ↦ 0)) := by sorry

local notation "Θ" => AddCircle (2 * π)
def Gap : Prop := ∀ J K : Set Θ, IsOpen J → IsCompact K → K ⊆ J → ∀ n : ℕ,
  TendstoUniformlyOn (fun r : ℝ ↦ fun p : Θ × Θ ↦ angularHerglotzDerivative n r (p.1 - p.2))
    (fun p ↦ angularHerglotzDerivative n 1 (p.1 - p.2)) (𝓝[<] 1) (K ×ˢ Jᶜ)

def Abel (μ : ProbabilityMeasure S) (F : D) : Prop :=
  letI : R := ⟨g.toRiemannianMetric⟩
  (∀ (ν : Measure Θ) [IsProbabilityMeasure ν] (r : ℝ), 0 < r → r < 1 → ∀ θ : Θ,
    (∫ φ, radialHerglotz r (θ - φ) ∂ν) = 1 + 2 *
      ∑' k : ℕ, ((r : ℂ) * angularVector θ) ^ (k+1) * angularMoment ν (k+1)) ∧
  ∀ f, SmoothTest o f →
    Tendsto (fun r : ℝ ↦ functionPairing (liouville g)
      (fun z ↦ 1 + 2 * ∑' k : ℕ, (r : ℂ)^(k+1) * g.modeDensity o μ (k+1) z) f)
      (𝓝[<] 1) (𝓝 (F f))

/-- GE-L2.7. Formula for any conditional probability and distributional convergence. -/
theorem abelMeans
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) (F : D)
    (hF : Series g o (fun f ↦ ∫ z, f z ∂(μ : Measure S)) F) : Abel g o μ F ∧ Gap := by sorry

/-- GE-S2-abel. Distributional limit of radial regularizations. -/
theorem abel
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) (F : D)
    (hF : Series g o (fun f ↦ ∫ z, f z ∂(μ : Measure S)) F) : Abel g o μ F := by sorry

/-- GE-S2-gap. All derivative orders away from the diagonal. -/
theorem gap
    : Gap := by sorry
end
/- Local chart statements. Functionals are read only on compactly supported
smooth tests in Ω. The values of their linear extensions elsewhere are irrelevant. -/
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E]
abbrev Functional (E : Type*) := (E → ℂ) →ₗ[ℂ] ℂ
def Test (U : Set E) (f : E → ℂ) := ContDiff ℝ ∞ f ∧ HasCompactSupport f ∧ tsupport f ⊆ U
def Bound (K : Set E) (m : ℕ) (C : ℝ) (u : Functional E) (f : E → ℂ) :=
  ∀ b : ℝ, 0 ≤ b → (∀ j ≤ m, ∀ x ∈ K, ‖iteratedFDeriv ℝ j f x‖ ≤ b) → ‖u f‖ ≤ C*b
def Dist (U : Set E) (u : Functional E) :=
  ∀ K ⊆ U, IsCompact K → ∃ (m : ℕ) (C : ℝ), 0 < C ∧ ∀ f, Test K f → Bound K m C u f
def Estimate (U : Set E) (u : Functional E) (p ξ : E) :=
  ∃ (W K Γ : Set E) (v : ℕ → Functional E) (χ : E → ℂ) (m : ℕ) (C : ℝ),
    IsOpen W ∧ p ∈ W ∧ W ⊆ U ∧ IsCompact K ∧ K ⊆ U ∧
    IsOpen Γ ∧ ξ ∈ Γ ∧ (∀ t : ℝ, 0 < t → ∀ y ∈ Γ, t • y ∈ Γ) ∧
    Test U χ ∧ (∀ᶠ x in 𝓝ˢ K, χ x = 1) ∧ 0 < C ∧
    (∀ n f, Test U f → Bound K m C (v n) f) ∧
    (∀ n f, Test W f → v n f = u f) ∧
    ∀ n : ℕ, 1 ≤ n → ∀ y ∈ Γ,
      ‖y‖^n * ‖v n (fun x ↦ χ x * Complex.exp (-Complex.I * (⟪x,y⟫ : ℂ)))‖ ≤
        C * (C * (n+1))^n
/-- GE-D2-wave. Nonzero real directions failing the uniform local Fourier estimate. -/
def WF (U : Set E) (u : Functional E) (p ξ : E) :=
  p ∈ U ∧ ξ ≠ 0 ∧ ¬ Estimate U u p ξ

variable [MeasurableSpace E] [BorelSpace E]
def LocalRule (U : Set E) (u : Functional E) :=
  (∀ p ∈ U, ∀ ξ : E, ξ ≠ 0 → (¬ WF U u p ξ ↔ Estimate U u p ξ)) ∧
  ∀ V ⊆ U, IsOpen V → (∀ p ∈ V, ∀ ξ, ¬ WF U u p ξ) →
    ∃ F : E → ℂ, AnalyticOnNhd ℝ F V ∧ ∀ f, Test V f → u f = ∫ x, f x * F x

def MapRule (U : Set E) (u : Functional E) :=
  ∀ (V : Set E) (f h : E → E) (w : Functional E), IsOpen V →
    AnalyticOnNhd ℝ f V → AnalyticOnNhd ℝ h U → MapsTo f V U → MapsTo h U V →
    LeftInvOn h f V → LeftInvOn f h U → Dist V w →
    (∀ φ, Test V φ → w φ = u (U.indicator (fun x ↦ |(fderiv ℝ h x).det| * φ (h x)))) →
    ∀ p ∈ V, ∀ ξ, WF V w p ξ ↔ ∃ η, WF U u (f p) η ∧
      ∀ v, ⟪ξ,v⟫ = ⟪η,fderiv ℝ f p v⟫

/- Each summand is a coefficient times a word of constant directional derivatives.
Apply the transpose to tests in reverse order, including the coefficient. -/
def OperatorRule (U : Set E) (u w : Functional E) :=
  ∀ (m n : ℕ) (a : Fin n → E → ℂ) (v : Fin n → List E),
    (∀ i, AnalyticOnNhd ℝ (a i) U ∧ (v i).length ≤ m) →
    (∀ φ, Test U φ → w φ = ∑ i, u ((v i).foldl
      (fun ψ d x ↦ -fderiv ℝ ψ x d) (fun x ↦ a i x * φ x))) →
    ∀ p ξ, WF U w p ξ ∨ ¬ WF U u p ξ ∨
      ∑ i, (if (v i).length = m then a i p *
        ((v i).map (fun d ↦ Complex.I * (⟪ξ,d⟫ : ℂ))).prod else 0) = 0

variable (U : Set E) (u : Functional E)
/-- GE-L2.9. All chart rules including arbitrary finite-order operators. -/
theorem analyticRules
    (hU : IsOpen U) (hu : Dist U u) :
    LocalRule U u ∧ MapRule U u ∧ OperatorRule U u 0 := by sorry

/-- GE-S2-WF-local. Local criterion and analytic representative. -/
theorem analyticLocal
    (hU : IsOpen U) (hu : Dist U u) : LocalRule U u := by sorry

/-- GE-S2-WF-map. Pullback on a pair of local diffeomorphism charts. -/
theorem analyticMap
    (hU : IsOpen U) (hu : Dist U u) : MapRule U u := by sorry

/-- GE-S2-WF-X. Weak analytic transport in constant directions. -/
theorem characteristic
    (hU : IsOpen U) (hu : Dist U u) (n : ℕ) (v : Fin n → E) (a : Fin n → E → ℝ)
    (ha : ∀ i, AnalyticOnNhd ℝ (a i) U)
    (h : ∀ φ, Test U φ → ∑ i, u (fun x ↦ fderiv ℝ (fun y ↦ a i y • φ y) x (v i)) = 0)
    (p ξ : E) (hw : WF U u p ξ) : ⟪ξ, ∑ i, a i p • v i⟫ = 0 := by sorry
end GrassmannianYangyang.Drafts.Fourier
