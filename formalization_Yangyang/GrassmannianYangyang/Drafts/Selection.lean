import GrassmannianYangyang.Drafts.Currents
import GrassmannianYangyang.Drafts.Geodesics
import GrassmannianYangyang.Frozen.Geometry.Admissible
import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
import GrassmannianYangyang.Frozen.Geometry.Liouville
import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Frozen.Geometry.Radial
import GrassmannianYangyang.Frozen.Geometry.OrbitProbability
import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
import GrassmannianPorted.Paper.Definitions.Measures.Borel

noncomputable section
open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000

open Bundle
namespace GrassmannianYangyang.Drafts.Selection
open Currents
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g r : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)
local notation "O" => interior (Set.ofPred (fun k : SmoothMetric B M ↦ NoConjugatePoints k))
local notation "Test" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯
local notation "A₀" => (area g : Measure M)

def SmoothFamily {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (h : E → G) :=
  ContMDiff ((𝓘(ℝ,E)).prod IB) ((IB).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ∞
    (fun q : E × M ↦ TotalSpace.mk' (E := fun x : M ↦ TangentSpace IB x →L[ℝ] TangentSpace IB x →L[ℝ] ℝ) (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).inner q.2))

/-- GE-S5-continue. A local branch at the prescribed traversal. -/
theorem continuation
    (hg : g ∈ O) {x : M} (δ : FundamentalGroup M x) (hd : δ ≠ 1)
    (a : MarkedOrbit g) (ha : g.represents δ a) :
    ∃ U : Set G, IsOpen U ∧ g ∈ U ∧ U ⊆ O ∧ ∃ b : ∀ k : U, MarkedOrbit k.val,
      (∀ k : U, k.val.represents δ (b k)) ∧ (∀ k : U, ∀ e : k.val = g, (e ▸ b k : MarkedOrbit g) = a) ∧
      Continuous (fun k ↦ (b k).period) ∧
      Continuous (fun k : U ↦ radial k.val g (b k).point) ∧
      ∀ (d : ℕ) (h : (Fin d → ℝ) → U), SmoothFamily (fun t ↦ (h t).val) →
        ContDiff ℝ ∞ (fun t ↦ (b (h t)).period) ∧
        ContMDiff 𝓘(ℝ,Fin d → ℝ) ((IB).tangent) ∞ (fun t ↦ (b (h t)).point.val) := by sorry

/-- GE-S5-distinct. Extract injective base images. -/
theorem distinct
    (a : ℕ → MarkedOrbit g)
    (h : Tendsto (fun n ↦ symmetrizedOrbit (reversal g) (a n)) atTop (𝓝 (liouville g))) :
    ∃ k : ℕ → ℕ, StrictMono k ∧ Function.Injective
      (fun n ↦ baseProjection g '' (geodesicFlow g).orbit (a (k n)).point) := by sorry

/-- GE-S5-residual. Open dense loci on the relative metric space. -/
theorem residualApproximation
    (χ : surfaceEuler B M < 0)
    (d : ProbabilityMeasure (UnitSphere r) → ProbabilityMeasure (UnitSphere r) → ℝ)
    (hc : Continuous (Function.uncurry d)) (hz : ∀ u v, 0 ≤ d u v ∧ (d u v = 0 ↔ u = v)) :
    let E := fun n : ℕ ↦ {h : ↥O | ∃ a : MarkedOrbit h.val,
      d (referenceOrbit r h.val a) ((liouville h.val).map (radial h.val r)) < 1/(n+1:ℝ)}
    (∀ n, IsOpen (E n) ∧ Dense (E n)) ∧
    ∀ h ∈ ⋂ n, E n, ∃ a : ℕ → MarkedOrbit h.val,
      Tendsto (fun n ↦ referenceOrbit r h.val (a n)) atTop
        (𝓝 ((liouville h.val).map (radial h.val r))) := by sorry

def weighted {k : G} (w : ℝ) (a : MarkedOrbit k) :=
  ENNReal.ofReal (w*a.period) • (referenceOrbit k k a : Measure (UnitSphere k))

/-- GE-S5-normalize. Divide by mass on the reference bundle. -/
theorem normalize
    (h : ℕ → G) (a : ∀ n, MarkedOrbit (h n)) (w : ℕ → ℝ) (hw : ∀ n, 0 < w n)
    (hl : Weak (fun n ↦ (weighted (w n) (a n)).map (radial (h n) r))
      ((mass g).map (radial g r))) :
    Tendsto (fun n ↦ referenceOrbit r (h n) (a n)) atTop (𝓝 ((liouville g).map (radial g r))) := by sorry

variable {Γ : Type*} [Group Γ] [Countable Γ] {A : Action Γ} {k : SmoothMetric B M}
  (P : Model A k) (D : Set (Endpoints × Endpoints)) (C : SmoothMetric B M → Law)

def Data {A : Action Γ} (w : ℕ → ℝ) (c : ℕ → Law) :=
  (∀ n, 0 < w n ∧ ∃ a, ClassLaw A a (c n)) ∧
  Vague (fun n ↦ ENNReal.ofReal (w n) • c n) (C g) ∧
  ∀ h, NoConjugatePoints h → Tendsto (fun n ↦ w n * length D (C h) (c n)) atTop
    (𝓝 (length D (C h) (C g)))

variable (hd : Domain A D) (hc : ∀ h, NoConjugatePoints h → LiouvilleCurrent P h (C h))
  (hg : g ∈ O)

/-- GE-S5-limit. The two simultaneous limits determine the finite measure. -/
theorem limit
    (hg' : g ∈ O) (h : ℕ → G) (hh : ∀ n, h n ∈ O) (ht : Tendsto h atTop (𝓝 g))
    (ν : ∀ n, Measure (UnitSphere (h n))) (hi : ∀ n, Invariant (h n) (ν n))
    (α : ℕ → Law) (ha : ∀ n, Push P (h n) (ν n) (α n))
    (hb : Weak (fun n ↦ (ν n).map (baseProjection (h n))) A₀)
    (hC : LiouvilleCurrent P g (C g)) (hv : Vague α (C g)) :
    Weak (fun n ↦ (ν n).map (radial (h n) r)) ((mass g).map (radial g r)) := by sorry

include hd hc hg
/-- GE-S5-current. Choose once before varying the metric. -/
theorem currentSequence
    : ∃ w c, Data g (A := A) D C w c := by sorry

variable (w : ℕ → ℝ) (c : ℕ → Law) (hdata : Data g (A := A) D C w c)
include hdata in
/-- GE-S5-diagonal. One increasing subsequence and one marked orbit per metric. -/
theorem diagonal
    : ∃ (i : ℕ → ℕ) (h : ℕ → G) (a : ∀ n, MarkedOrbit (h n)),
      StrictMono i ∧ (∀ n, h n ∈ O) ∧ Tendsto h atTop (𝓝 g) ∧
      (∀ n, Push P (h n) (weighted (w (i n)) (a n)) (ENNReal.ofReal (w (i n)) • c (i n))) ∧
      Weak (fun n ↦ (weighted (w (i n)) (a n)).map (baseProjection (h n))) A₀ ∧
      Vague (fun n ↦ ENNReal.ofReal (w (i n)) • c (i n)) (C g) := by sorry

variable {m : ℕ} (f : Fin m → C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯)
local notation "E" => EuclideanSpace ℝ (Fin m)
def metric (t : E) := Geodesics.family g f (fun i ↦ t i)
def exponent (t : E) (x : M) := ∑ i, t i * f i x
def cost (n : ℕ) (t : E) := w n * length D (C (metric g f t)) (c n)
def penalty (n : ℕ) (t : E) :=
  cost g D C w c f n t - (∫ x, Real.exp (exponent f t x) ∂A₀) - ‖t‖^2

/-- GE-S5-variation. Full marked period without normalization. -/
theorem firstVariation
    (t : E) (ht : metric g f t ∈ O) (i : Fin m) (δ : Γ) (α : Law) (ha : ClassLaw A δ α)
    (a : MarkedOrbit (metric g f t)) (hr : Currents.Represents P (metric g f t) a δ) :
    HasDerivAt (fun s : ℝ ↦ length D (C (metric g f (t + s • EuclideanSpace.single i 1))) α)
      (∫ u in (0:ℝ)..a.period, f i (baseProjection (metric g f t) (geodesicFlow (metric g f t) u a.point))) 0 := by sorry

/-- GE-S5-log. Constant one independent of the positive weight. -/
theorem logComparison
    (a t : E) (ha : metric g f a ∈ O) (ht : metric g f t ∈ O)
    (δ : Γ) (α : Law) (hα : ClassLaw A δ α) (b : ℝ) (hb : 0 < b) :
    |Real.log (b * length D (C (metric g f t)) α) - Real.log (b * length D (C (metric g f a)) α)| ≤
      ⨆ x : M, |exponent f t x - exponent f a x| := by sorry

include hdata
/-- GE-S5-uniform. Uniform convergence on a common closed ball. -/
theorem uniform
    (h1 : ∃ i, ∀ x, f i x = 1) :
    ∃ R > (0 : ℝ), (∀ t ∈ Metric.closedBall (0:E) R, metric g f t ∈ O) ∧
      TendstoUniformlyOn (cost g D C w c f) (fun t ↦ length D (C (metric g f t)) (C g))
        atTop (Metric.closedBall 0 R) := by sorry

variable (R : ℝ) (hr : 0 < R) (hb : ∀ t ∈ Metric.closedBall (0:E) R, metric g f t ∈ O)
include hr hb
/-- GE-S5-penalty. Every choice of maximizers converges to zero. -/
theorem maximizers
    : let K := Metric.closedBall (0:E) R
      let Q := penalty g D C w c f
      (∀ n, ∃ x ∈ K, IsMaxOn (Q n) K x) ∧
      ∀ t : ℕ → E, (∀ n, t n ∈ K ∧ IsMaxOn (Q n) K (t n)) →
        Tendsto t atTop (𝓝 0) ∧ ∀ᶠ n in atTop, ‖t n‖ < R := by sorry

/-- GE-S5-moments. The same maximizer for every test. -/
theorem moments
    (t : ℕ → E) (ht : ∀ n, t n ∈ Metric.closedBall 0 R ∧
      IsMaxOn (penalty g D C w c f n) (Metric.closedBall 0 R) (t n))
    (a : ∀ n, MarkedOrbit (metric g f (t n)))
    (ha : ∀ n, ∃ δ, ClassLaw A δ (c n) ∧ Currents.Represents P (metric g f (t n)) (a n) δ) :
    let I := fun n i ↦ w n * ∫ u in (0:ℝ)..(a n).period,
      f i (baseProjection (metric g f (t n)) (geodesicFlow (metric g f (t n)) u (a n).point))
    (∀ᶠ n in atTop, ∀ i, I n i =
      (∫ x, f i x * Real.exp (exponent f (t n) x) ∂A₀) + 2*t n i) ∧
      ∀ i, Tendsto (fun n ↦ I n i) atTop (𝓝 (∫ x, f i x ∂A₀)) := by sorry
end GrassmannianYangyang.Drafts.Selection
