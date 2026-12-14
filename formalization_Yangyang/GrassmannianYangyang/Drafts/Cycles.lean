import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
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

open Real
namespace GrassmannianYangyang.Drafts.Cycles

abbrev Plane := ℝ × ℝ
def model (a b : ℝ) (z : ℂ) := Complex.exp (Complex.I * (a + b*‖z‖^2/2 : ℝ)) * z
def Germ (F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) :=
  IsOpen D ∧ 0 ∈ D ∧ b ≠ 0 ∧ (∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n*a : ℝ)) ≠ 1) ∧
  (∀ j ≤ 3, iteratedFDeriv ℝ j (F - model a b) (0 : ℂ) = 0) ∧
  (∀ x ∈ D, ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1)
def Closes (F : ℂ → ℂ) (D : Set ℂ) (n : ℕ) (x : ℂ) :=
  0 < n ∧ F^[n] x = x ∧ ∀ j < n, F^[j] x ∈ D
def Regular (F : ℂ → ℂ) (D : Set ℂ) :=
  ∀ n x, Closes F D n x → ((fderiv ℝ (F^[n]) x) - 1).det ≠ 0
def tr (F : ℂ → ℂ) (x : ℂ) := LinearMap.trace ℝ ℂ (fderiv ℝ F x).toLinearMap
def chart (q : ℕ) (p : Plane) := (√(2*p.2/q) : ℂ) * Complex.exp (Complex.I*p.1)
def ann (b : ℝ) := Icc (π/|b|) (5*π/|b|)
def large (b : ℝ) := Icc (π/(2*|b|)) (6*π/|b|)
def Lift (F : ℂ → ℂ) (a : ℝ) (D : Set ℂ) (q : ℕ) (J : Set ℝ) (G : Plane → Plane) :=
  ∀ p : Plane, p.2 ∈ J → chart q p ∈ D ∧ chart q (G p) = F (chart q p) ∧
    0 < (G p).2 ∧ |(G p).1 - p.1 - a| < π ∧ ContDiffAt ℝ ∞ G p
def Close (G H : Plane → Plane) (J : Set ℝ) (r : ℝ) :=
  ∀ p : Plane, p.2 ∈ J → ‖G p - H p‖ + ‖fderiv ℝ G p - fderiv ℝ H p‖ ≤ r
def Graph (G : Plane → Plane) (b : ℝ) (m : ℤ) (h : ℝ → ℝ) :=
  ContDiff ℝ ∞ h ∧ Function.Periodic h (2*π) ∧ (∀ t, h t ∈ ann b) ∧
  ∀ t s, s ∈ ann b → ((G (t,s)).1 = t + 2*π*m ↔ s = h t) ∧
    0 < b * deriv (fun y ↦ (G (t,y)).1) s
variable {F : ℂ → ℂ} {a b : ℝ} {D : Set ℂ} (hg : Germ F a b D)
include hg
/-- GE-L3-local. Hyperbolicity by the area-one real trace criterion. -/
theorem cycles
    (hr : Regular F D) (U : Set ℂ) (hu : U ∈ 𝓝 (0 : ℂ)) :
    ∃ q x, x ≠ 0 ∧ Closes F (D ∩ U) q x ∧ 2 < |tr (F^[q]) x| := by sorry

/-- GE-S3-scale. Uniform C¹ lift on each compact positive interval. -/
theorem scaling
    (l r : ℝ) (hl : 0 < l) (hr : l ≤ r) :
    ∃ C > (0 : ℝ), ∀ᶠ q : ℕ in atTop, ∃ G, Lift F a D q (Icc l r) G ∧
      Close G (fun p ↦ (p.1+a+b*p.2/q,p.2)) (Icc l r) (C/(q*√q)) := by sorry

/-- GE-S3-iterate. Control of every prefix and the final C¹ error. -/
theorem iteration
    : ∃ C > (0 : ℝ), ∀ᶠ q : ℕ in atTop, ∀ G, Lift F a D q (large b) G →
      (∀ p : Plane, p.2 ∈ ann b → ∀ j ≤ q, (G^[j] p).2 ∈ large b) ∧
      Close (G^[q]) (fun p ↦ (p.1+q*a+b*p.2,p.2)) (ann b) (C/√q) := by sorry

/-- GE-S3-resonance. Signed phase error and unique angular closing graph. -/
theorem resonance
    : ∀ᶠ q : ℕ in atTop, ∃ m : ℤ, (b/|b|)*(2*π*m-q*a) ∈ Icc (2*π) (4*π) ∧
      ∀ G, Lift F a D q (large b) G → ∃ h, Graph (G^[q]) b m h := by sorry

/-- GE-S3-action. Exactness along the resonance graph. -/
theorem zeroMean
    : ∀ᶠ q : ℕ in atTop, ∀ G, Lift F a D q (large b) G →
      ∀ m h, Graph (G^[q]) b m h → (∫ t in (0:ℝ)..2*π, (G^[q] (t,h t)).2 - h t) = 0 := by sorry

/-- GE-S3-trace. Nonprime closing iterates allowed. -/
theorem positiveTrace
    (hr : Regular F D) : ∃ C > (0 : ℝ), ∀ᶠ q : ℕ in atTop, ∃ x, x ≠ 0 ∧
      Closes F D q x ∧ 2 < tr (F^[q]) x ∧ ∀ j < q, ‖F^[j] x‖ ≤ C/√q := by sorry
end GrassmannianYangyang.Drafts.Cycles
