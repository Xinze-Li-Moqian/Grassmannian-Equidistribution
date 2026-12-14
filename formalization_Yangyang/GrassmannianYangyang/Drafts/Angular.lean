import GrassmannianYangyang.Drafts.Currents
import GrassmannianYangyang.Frozen.Geometry.AngularLaw
import Mathlib.Probability.Kernel.Basic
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

open ProbabilityTheory Real
open scoped ENNReal
namespace GrassmannianYangyang.Drafts.Angular
open Currents
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "p" => baseProjection g
local notation "Φ" => geodesicFlow g
local notation "A₀" => (area g : Measure M)

open Classical in
def dot (z w : S) : ℝ :=
  if h : z.val.proj = w.val.proj then
    g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
def sine (z w : S) := √(1 - dot g z w ^ 2)
def energy (κ : Kernel M S) := ∫ x, ∫ z, ∫ w, sine g z w ∂κ x ∂κ x ∂A₀
def Disintegration (ν : Measure S) (κ : Kernel M S) :=
  IsMarkovKernel κ ∧ (A₀).bind κ = ν ∧ (∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x)
def Short (s : ℝ) := 0 < s ∧ ∃ r > 3*s, ∀ z w : S, p z = p w →
  ∀ a ∈ Ioo 0 r, ∀ b ∈ Ioo 0 r, p (Φ a z) = p (Φ b w) → z = w ∧ a = b
def hits (s : ℝ) (z w : S) := {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
  p (Φ t.1 z) = p (Φ t.2 w) ∧ 0 < sine g (Φ t.1 z) (Φ t.2 w)}
def crossing (s : ℝ) (ν : Measure S) :=
  (ν.prod ν).real {q | (hits g s q.1 q.2).Nonempty}

def d (x y : M) := sInf {t : ℝ | 0 ≤ t ∧ ∃ z : S, p z = x ∧ p (Φ t z) = y}
/- Parallelism in dimension two along a geodesic is equivalent to continuity
and constant scalar product with its velocity. -/
def Transport (T : M → S → S) :=
  Measurable (Function.uncurry T) ∧ ∃ r > (0 : ℝ), ∀ w : S, ∀ x : M, d g (p w) x < r →
    (p w = x → T x w = w) ∧ (p w ≠ x →
      ∃ (z : S) (v : ℝ → S), p z = p w ∧ p (Φ (d g (p w) x) z) = x ∧
        v 0 = w ∧ v (d g (p w) x) = T x w ∧ Continuous v ∧
        ∀ t, p (v t) = p (Φ t z) ∧ dot g (v t) (Φ t z) = dot g w z)

open Classical in
def ball (ε : ℝ) (x y : M) := if d g x y < ε then 1/(π*ε^2) else 0
def kernel (T : M → S → S) (ε : ℝ) (z w : S) :=
  ball g ε (p z) (p w) * sine g z (T (p z) w)
def total (ν : Measure S) (T : M → S → S) (ε : ℝ) :=
  ∫ z, ∫ w, kernel g T ε z w ∂ν ∂ν

variable {Γ : Type*} [Group Γ] [Countable Γ] {A : Action Γ} {h : SmoothMetric B M}
  (P : Model A h) {D : Set (Endpoints × Endpoints)} (ν : Measure (UnitSphere g))
  (κ : Kernel M (UnitSphere g)) (T : M → UnitSphere g → UnitSphere g)

/-- GE-P4.3. Both bounds use the same disintegration. -/
theorem rigidity
    (hg : NoConjugatePoints g) (hd : Domain A D) (hi : Invariant g ν)
    (hm : ν.map p = A₀) (hk : Disintegration g ν κ)
    (α : Law) (ha : Push P g ν α) :
    intersection D α α ≤ energy g κ ∧ energy g κ ≤ 2/π * (A₀).real univ ∧
    (LiouvilleCurrent P g α → ν = mass g) := by sorry

/-- GE-S4-first. Crossing bound for singular conditionals. -/
theorem lowerBound
    (hg : NoConjugatePoints g) (hd : Domain A D) (hi : Invariant g ν)
    (hm : ν.map p = A₀) (hk : Disintegration g ν κ)
    (α : Law) (ha : Push P g ν α) : intersection D α α ≤ energy g κ := by sorry

/-- GE-S4-max. Equality characterizes the Haar kernel. -/
theorem maximum
    (hi : Invariant g ν) (hm : ν.map p = A₀) (hk : Disintegration g ν κ) :
    energy g κ ≤ 2/π * (A₀).real univ ∧
    (energy g κ = 2/π * (A₀).real univ ↔ ∀ᵐ x ∂A₀, κ x = (angularLaw g x : Measure S)) ∧
    (energy g κ = 2/π * (A₀).real univ ↔ ν = mass g) := by sorry

/-- GE-S4-short. Ordered crossing mass at a short time. -/
theorem shortIdentity
    (hg : NoConjugatePoints g) (hd : Domain A D) (hi : Invariant g ν)
    (hm : ν.map p = A₀) (α : Law) (ha : Push P g ν α) (s : ℝ) (hs : Short g s) :
    crossing g s ν = s^2 * intersection D α α := by sorry

/-- GE-S4-bigon. Interior transverse parameters are unique. -/
theorem uniqueCrossing
    (hg : NoConjugatePoints g) (s : ℝ) (hs : Short g s) (z w : S) :
    (hits g s z w).Subsingleton := by sorry

open Classical in
/-- GE-S4-jac. Integrated local crossing bound. -/
theorem jacobian
    (hg : NoConjugatePoints g) (s : ℝ) (hs : Short g s) (ht : Transport g T) (z w : S) :
    (if (hits g s z w).Nonempty then 1 else 0 : ℝ≥0∞) ≤
      liminf (fun ε ↦ ∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s,
        ENNReal.ofReal (kernel g T ε (Φ a z) (Φ b w))) (𝓝[>] 0) := by sorry

/-- GE-S4-fatou. Independent translations in the two time variables. -/
theorem fatou
    (hg : NoConjugatePoints g) (s : ℝ) (hs : Short g s) (ht : Transport g T)
    (hi : Invariant g ν) (hm : ν.map p = A₀) :
    crossing g s ν ≤ s^2 * liminf (total g ν T) (𝓝[>] 0) := by sorry

/-- GE-S4-diff. Spatial approximate identity at singular angular laws. -/
theorem differentiation
    (ht : Transport g T) (hi : Invariant g ν) (hm : ν.map p = A₀) (hk : Disintegration g ν κ) :
    Tendsto (total g ν T) (𝓝[>] 0) (𝓝 (energy g κ)) := by sorry

/-- GE-S4-frame. Uniform error for replacements agreeing to first order in distance. -/
theorem frameError
    (ht : Transport g T) (F : S → S → ℝ) (hf : Measurable (Function.uncurry F))
    (hF : ∃ C r : ℝ, 0 < r ∧ ∀ z w : S, d g (p z) (p w) < r →
      |F z w - sine g z (T (p z) w)| ≤ C*d g (p z) (p w)) :
    (∃ C : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x, |(∫ y, ball g ε x y ∂A₀) - 1| ≤ C*ε^2) ∧
    ∀ δ > (0 : ℝ), ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ ρ : Measure S, IsFiniteMeasure ρ →
      ρ.map p = A₀ → |total g ρ T ε - (∫ z, ∫ w, ball g ε (p z) (p w)*F z w ∂ρ ∂ρ)| < δ := by sorry

/-- GE-S4-sine. Uniform absolute convergence in radians. -/
theorem sineSeries
    : let a := fun (n : ℕ) (t : ℝ) ↦ (4/π)*Real.cos (2*(n+1)*t)/(4*(n+1:ℝ)^2-1)
      (∀ t : ℝ, HasSum (fun n ↦ a n t) (2/π - |Real.sin t|)) ∧
      ∃ b : ℕ → ℝ, Summable b ∧ ∀ n t, |a n t| ≤ b n := by sorry
end GrassmannianYangyang.Drafts.Angular
