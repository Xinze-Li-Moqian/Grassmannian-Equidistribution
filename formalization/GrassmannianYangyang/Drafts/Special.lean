import GrassmannianYangyang.Drafts.Density
import GrassmannianYangyang.Drafts.Currents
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

open Bundle TauCeti Real ContMDiffRiemannianMetric
open GrassmannianEquidistribution.Surface
namespace GrassmannianYangyang.Drafts.Special
open Currents
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "IB" => 𝓘(ℝ,B)
local notation "Φ" => geodesicFlow g
local notation "m₀" => (liouville g : Measure (UnitSphere g))

def Implication := ∀ a : ℕ → MarkedOrbit g,
  ProjectedEquidistributed a (baseProjection g) (areaProbability g) →
  ProjectedEquidistributed a (lineProjection g) (lineProbability g)

def NoFocal := ∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
  (∀ t, deriv (deriv j) t + g.scalarCurvature (baseProjection g (Φ t z))/2 * j t = 0) →
    ∀ t > 0, 0 < j t * deriv j t

/-- GE-C6.1. Positive Euler characteristic means sphere or projective plane. -/
theorem sphereImplication
    (h : 0 < surfaceEuler B M) : Implication g := by sorry

/-- GE-R6.2. Flat orientable closed surface. -/
theorem torusCounterexample
    (ho : Orientable IB M) (h : surfaceEuler B M = 0) (hk : ∀ x, g.scalarCurvature x = 0) :
    ∃ μ ∈ admissible g, μ ≠ liouville g := by sorry

/-- GE-S1-nonpositive. Nonpositive Gaussian curvature on either orientation type. -/
theorem nonpositive
    (h : surfaceEuler B M < 0) (hk : ∀ x, g.scalarCurvature x ≤ 0) :
    admissible g = {liouville g} ∧ Implication g := by sorry

/-- GE-S5-primitive. Symmetrization forgets parametrization and iteration. -/
theorem primitive
    (a : MarkedOrbit g) :
    symmetrizedOrbit (reversal g) a = symmetrizedOrbit (reversal g) a.primitive ∧
    Measure.MutuallySingular (symmetrizedOrbit (reversal g) a : Measure S) m₀ ∧
    ∀ b : MarkedOrbit g, b.point ∈ (Φ).orbit a.point ∨ b.point ∈ (Φ).orbit (reversal g a.point) →
      symmetrizedOrbit (reversal g) b = symmetrizedOrbit (reversal g) a := by sorry

/-- GE-S6-sphere. Positive Euler characteristic. -/
theorem sphereUniqueness
    (h : 0 < surfaceEuler B M) : admissible g = {liouville g} := by sorry

/-- GE-S6-inject. The positive degree lowering operator on the sphere. -/
theorem lowering
    (h : surfaceEuler B M = 2) (o : TauCeti.Manifold.Orientation IB M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (k : ℤ), 1 ≤ k → ∀ w : (S → ℂ) → ℂ, IsDistribution o w → HasMode o w k w →
      (∀ f, SmoothTest o f → w (fun z ↦ (flowDerivative f z +
        Complex.I * horizontalDerivative o f z)/2) = 0) → ∀ f, SmoothTest o f → w f = 0 := by sorry

/-- GE-S6-parallel. A transported parallel pair on a flat torus. -/
theorem parallelLaw
    (ho : Orientable IB M) (h : surfaceEuler B M = 0) (hk : ∀ x, g.scalarCurvature x = 0) :
    ∃ v : C(M,S), (∀ x, baseProjection g (v x) = x) ∧
      (∀ x t, Φ t (v x) = v (baseProjection g (Φ t (v x)))) ∧
      ∃ μ ∈ admissible g, μ ≠ liouville g ∧ ∀ f : C(S,ℝ),
        (∫ z, f z ∂(μ : Measure S)) =
        ∫ x, (f (v x) + f (reversal g (v x)))/2 ∂(areaProbability g : Measure M) := by sorry

/-- GE-S6-nofocal. A single sequence before and after symmetrization. -/
theorem noFocalApproximation
    (h : surfaceEuler B M < 0) (hn : NoFocal g) :
    ∃ a : ℕ → MarkedOrbit g, Tendsto (fun n ↦ orbitProbability (a n)) atTop (𝓝 (liouville g)) ∧
      Tendsto (fun n ↦ symmetrizedOrbit (reversal g) (a n)) atTop (𝓝 (liouville g)) := by sorry

variable {X : Type*} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X)
def Expansive := ∃ ε > (0:ℝ), ∀ x y : X, ∀ ρ : ℝ → ℝ, Continuous ρ → Function.Surjective ρ →
  ρ 0 = 0 → (∀ t, dist (ψ t x) (ψ (ρ t) y) ≤ ε) → ∃ s, |s| < ε ∧ ψ s x = y
def Product := ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∃ δ > (0:ℝ), ∀ x y : X, dist x y ≤ δ →
  let W := {z | (∀ t ≥ 0, dist (ψ t z) (ψ t x) ≤ ε) ∧ (∀ t ≤ 0, dist (ψ t z) (ψ t y) ≤ ε)}
  ∃ z ∈ W, W ⊆ ψ.orbit z
def Mixing := ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
  ∀ᶠ t in atTop, (ψ t '' U ∩ V).Nonempty

variable {Γ : Type*} [Group Γ] [Countable Γ] {A : Action Γ} {h : SmoothMetric B M}
  (P : Model A h)
def TraceOf (v : S) (c : PathSpace) :=
  Continuous c ∧ range c ⊆ disk ∧ ∀ t, (Model.p (B := B) P) (c t) = baseProjection g (Φ t v)
def Related (v w : S) := ∃ c d, TraceOf g P v c ∧ TraceOf g P w d ∧
  (∃ C : ℝ, ∀ t, distance (Model.p (B := B) P) g (c t) (d t) ≤ C) ∧
  Tendsto (fun t ↦ distance (Model.p (B := B) P) g (d 0) (c t) - t) atTop (𝓝 0)
def QuotientLaw (q : C(S,X)) := Function.Surjective q ∧ (∀ t z, q (Φ t z) = ψ t (q z)) ∧
  (∀ v w, q v = q w ↔ Related g P v w)

def IntervalFibres (q : C(S,X)) :=
  ∀ y, (q ⁻¹' {y}).Subsingleton ∨ Nonempty ((↥(q ⁻¹' {y})) ≃ₜ (↥(Icc (0:ℝ) 1)))

def StripFibres (q : C(S,X)) := ∀ y, (q ⁻¹' {y}).Subsingleton ∨
  ∃ L > (0:ℝ), ∃ (v : ℝ → S) (c : ℝ → PathSpace),
    (∀ s ∈ Icc 0 L, TraceOf g P (v s) (c s)) ∧ v '' Icc 0 L = q ⁻¹' {y} ∧
    ∀ s ∈ Icc 0 L, ∀ r ∈ Icc 0 L, ∀ t u,
      distance (Model.p (B:=B) P) g (c s t) (c r u) = Real.sqrt ((s-r)^2+(t-u)^2)

variable (hχ : surfaceEuler B M < 0) (ho : Orientable IB M) (hf : NoFocal g)
include hχ ho hf in
/-- GE-S6-quotient. The time-preserving GR relation and local product up to orbit. -/
theorem quotient
    : ∃ (Y : Type) (_ : MetricSpace Y) (_ : CompactSpace Y) (flow : Flow ℝ Y) (q : C(S,Y)),
        QuotientLaw g flow P q ∧ Expansive flow ∧ Product flow ∧ Mixing flow ∧ IntervalFibres g q ∧ StripFibres g P q := by sorry

/-- GE-S6-lift. A fixed point in every periodic fibre at its given time. -/
theorem lift
    (q : C(S,X)) (hq : QuotientLaw g ψ P q) (hi : IntervalFibres g q) :
    (∀ y : X, ∀ T > 0, ψ T y = y → ∃ z, q z = y ∧ Φ T z = z) ∧
      ∀ y : X, ¬∀ t, ψ t y = y := by sorry

variable [MeasurableSpace X] [BorelSpace X]
/-- GE-S6-convex. Equal weights with repetitions. -/
theorem blocks
    (ν : ProbabilityMeasure X) (hinv : ∀ t, ν.map (ψ t) = ν)
    {n : ℕ} (f : Fin n → C(X,ℝ)) (L ε : ℝ) (hl : 0 < L) (he : 0 < ε) :
    ∃ k : ℕ, 3 ≤ k ∧ ∃ a : Fin k → X, ∀ i, |(∑ j, (∫ t in (0:ℝ)..L, f i (ψ t (a j)))/L)/k -
      ∫ x, f i x ∂(ν : Measure X)| < ε := by sorry

include hχ ho hf
/-- GE-S6-null. Positive diameter is equivalent to failure of subsingleton. -/
theorem nullFibres
    (q : C(S,X)) (hq : QuotientLaw g ψ P q) :
    let N := {y | ¬(q ⁻¹' {y}).Subsingleton}
    MeasurableSet N ∧ (m₀).map q N = 0 := by sorry

/-- GE-S6-spec. Approximate each finite test list by one periodic law. -/
theorem specification
    (q : C(S,X)) (hq : QuotientLaw g ψ P q) {n : ℕ} (f : Fin n → C(X,ℝ))
    (ε : ℝ) (he : 0 < ε) : ∃ x : X, ∃ T > 0, ψ T x = x ∧ ∀ i,
      |(∫ t in (0:ℝ)..T, f i (ψ t x))/T - ∫ z, f i (q z) ∂m₀| < ε := by sorry
end GrassmannianYangyang.Drafts.Special
