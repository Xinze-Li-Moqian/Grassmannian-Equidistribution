module
public import Optimization.Follow
public import Optimization.FixedOrientation
public import Optimization.DistinctEven
public import Optimization.Core
import Grassmannian.Geometry.Liouville.WeakContinuity
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Reverse selection from geometric current inputs

A single comparison bound for a conformal pair suffices. The comparison
at the two metrics will use different invariant laws. No regularity of a
minimizing representative as a function of the metric is assumed.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization
open Comparison

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M
local notation "Tests" => C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯

/-- The predicates used for currents below do not impose a prescribed
base marginal. In particular the two comparison metrics need not have
the same normalized area. -/
def Invariant (g : G) (m : ProbabilityMeasure g.Sphere) : Prop :=
  ∀ t : ℝ, m.map (g.flow t) = m

def Even (g : G) (m : ProbabilityMeasure g.Sphere) : Prop := m.map g.reverse = m

/-- A *single* orbit at each index. The trace is taken in the surface. -/
def PrimitiveApprox (g : G) (m : ProbabilityMeasure g.Sphere) : Prop :=
  ∃ γ : ℕ → g.flow.PeriodicTrajectory,
    (∀ n, (γ n).period = g.flow.minimalPeriod (γ n).point) ∧
    Function.Injective (fun n ↦ g.base '' g.flow.orbit (γ n).point) ∧
    Tendsto (fun n ↦ orbitProbability (γ n)) atTop (𝓝 m)

/-- The reference metric r may be chosen independently of S. The type I
indexes current evaluations, L indexes ordered-current evaluations. The
auxiliary space Z can record the two arcs and a crossing. -/
structure EndpointData (S : Set G) (r : G) (I L Z : Type*) [MeasurableSpace Z] where
  J : ∀ g : S, ProbabilityMeasure g.val.Sphere → I → ℝ
  Jo : ∀ g : S, ProbabilityMeasure g.val.Sphere → L → ℝ
  length : S → (I → ℝ) → ℝ
  crossing : (I → ℝ) → (I → ℝ) → ℝ
  lifts : ∀ g : S, CurrentLifts g.val L (J g) (Jo g)
  unit : ∀ (g : S) m, Invariant g.val m → length g (J g m) = 1
  hom : ∀ (g y : S) m, Invariant y.val m → ∀ b : ℝ, 0 < b →
    length g (b • J y m) = b * length g (J y m)
  positive : ∀ (g y : S) m, Invariant y.val m → 0 < length g (J y m)
  counts : ∀ (g y : S) m, Invariant y.val m →
    ∃ (γ : ℕ → g.val.flow.PeriodicTrajectory) (w : ℕ → ℝ),
      Tendsto w atTop (𝓝 (length g (J y m))) ∧
      ∀ i, Tendsto (fun n ↦ w n * J g (orbitProbability (γ n)) i) atTop (𝓝 (J y m i))
  bound : ∀ (g y : S) (F : Tests) (t : ℝ), y.val = g.val.conformal (t • F) →
    ∀ m, Invariant g.val m →
    length y (J g m) ≤ momentExp (m.map g.val.base) ⟨F,F.contMDiff.continuous⟩ t
  change : ∀ (g : S) m, Invariant g.val m → ∀ (y : ℕ → S), Tendsto y atTop (𝓝 g) →
    ∀ ν : ∀ n, ProbabilityMeasure (y n).val.Sphere, (∀ n, Invariant (y n).val (ν n)) →
      Tendsto (fun n ↦ (ν n).map ((y n).val.radial r)) atTop (𝓝 (m.map (g.val.radial r))) →
      ∀ i, Tendsto (fun n ↦ J (y n) (ν n) i) atTop (𝓝 (J g m i))
  modes : ∀ (g : S) m p, Invariant g.val m → Invariant g.val p → Even g.val m →
    Even g.val p → p.map g.val.base = m.map g.val.base → ∃ μ : Measure Z,
    Nonempty (Angular.Modes p m (g.val.area : Measure M) μ
      (crossing (J g p) (J g p) - crossing (J g p) (J g m) -
        crossing (J g m) (J g p) + crossing (J g m) (J g m)))

namespace EndpointData

variable {S : Set (SmoothMetric B M)} {r : SmoothMetric B M} {I L Z : Type*} [MeasurableSpace Z]
  (D : EndpointData S r I L Z)

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
/-- A normalized lift at g of an arbitrary invariant law's current at y.
The limiting rescaling factor is allowed to differ from one. -/
theorem transfer (g y : S) (m : ProbabilityMeasure y.val.Sphere) (hm : Invariant y.val m) :
    ∃ p : ProbabilityMeasure g.val.Sphere, p ∈ oriented g.val ∧ D.length g (D.J y m) • D.J g p = D.J y m := by
  let _ := g.val.sphereSecondCountable
  obtain ⟨γ,w,hw,hi⟩ := D.counts g y m hm
  obtain ⟨p,k,hk,hp⟩ := CompactSpace.tendsto_subseq (fun n ↦ orbitProbability (γ n))
  have ho : p ∈ oriented g.val :=
    mem_closure_of_tendsto hp (Eventually.of_forall fun n ↦ ⟨γ (k n),rfl⟩)
  have ht := ((D.lifts g).continuous p ho).tendsto.comp (tendsto_nhdsWithin_iff.mpr
    ⟨hp,Eventually.of_forall fun n ↦ subset_closure (mem_range_self (γ (k n)))⟩)
  exact ⟨p,ho,funext fun i ↦ tendsto_nhds_unique
    ((hw.comp hk.tendsto_atTop).mul (tendsto_pi_nhds.mp ht i))
    ((hi i).comp hk.tendsto_atTop)⟩

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
/-- Both bounds are applications of the same geometric estimate, and
one normalized lift supplies the lower bound. -/
theorem bilateral (g y : S) (F : Tests) (t : ℝ) (hy : y.val = g.val.conformal (t • F))
    (m : ProbabilityMeasure y.val.Sphere) (hm : Invariant y.val m) :
    ∃ p : ProbabilityMeasure g.val.Sphere, p ∈ oriented g.val ∧ ∃ b : ℝ, 0 < b ∧ b • D.J g p = D.J y m ∧
      b ≤ momentExp (m.map y.val.base) ⟨F,F.contMDiff.continuous⟩ (-t) ∧
      1 ≤ b * momentExp (p.map g.val.base) ⟨F,F.contMDiff.continuous⟩ t := by
  obtain ⟨p,hp,he⟩ := D.transfer g y m hm
  have hp' : Invariant g.val p := invariant_in_oriented g.val p hp
  have hb := D.positive g y m hm
  have hg : g.val = y.val.conformal (-t • F) := by
    rw [hy,g.val.conformal_add,neg_smul,add_neg_cancel,g.val.conformal_zero]
  refine ⟨p,hp,_,hb,he,D.bound y g F _ hg m hm,?_⟩
  have h := D.hom y g p hp' _ hb
  rw [he,D.unit y m hm] at h
  exact h.le.trans (mul_le_mul_of_nonneg_left (D.bound g y F t hy p hp') hb.le)

end EndpointData
end Grassmannian.Optimization

