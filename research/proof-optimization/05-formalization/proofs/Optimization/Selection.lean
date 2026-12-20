module
public import Optimization.Endpoint
import Grassmannian.Geometry.Liouville.WeakContinuity
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Fixed and residual selection using the same two comparisons
This assembly is conditional only on the explicit EndpointData. At a
continuously varying target only a pointwise hypothesis on the relative
conformal interior is needed. At a generic point we apply the closed graph
argument to the set of all invariant probabilities.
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
  {S : Set (SmoothMetric B M)} {r : SmoothMetric B M} {I L Z : Type*} [MeasurableSpace Z]

local notation "G" => SmoothMetric B M
local notation "Tests" => C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯

omit [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [SecondCountableTopology M]
    [Fact (finrank ℝ B = 2)] in
theorem ray_in_core (g : S) (h : g.val ∈ Core S) (F : Tests) :
    ∃ (y : ℕ → S) (t : ℕ → ℝ), Tendsto y atTop (𝓝 g) ∧ (∀ n, 0 < t n) ∧
      Tendsto t atTop (𝓝 0) ∧ ∀ n, (y n).val = g.val.conformal (t n • F) := by
  let a := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  have ha : Tendsto a atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let u := (fun t : ℝ ↦ g.val.conformal (t • F)) ∘ a
  have hu : Tendsto u atTop (𝓝 g.val) := by
    simpa only [zero_smul,SmoothMetric.conformal_zero] using
      ((g.val.continuous_conformal_ray F).tendsto 0).comp ha
  obtain ⟨N,hN⟩ := eventually_atTop.mp (core_of_tendsto h hu
    (Eventually.of_forall fun n ↦ ⟨a n • F,rfl⟩))
  exact ⟨fun n ↦ ⟨u (n+N),hN _ (Nat.le_add_left _ _)⟩, fun n ↦ a (n+N),
    tendsto_subtype_rng.mpr (hu.comp (tendsto_add_atTop_nat N)),
    fun _ ↦ by unfold a; positivity, ha.comp (tendsto_add_atTop_nat N),fun _ ↦ rfl⟩

def CanFollow (r : G) (g : S) (m : ProbabilityMeasure g.val.Sphere) : Prop :=
  ∀ y : ℕ → S, Tendsto y atTop (𝓝 g) →
    ∃ ν : ∀ n, ProbabilityMeasure (y n).val.Sphere, (∀ n, Invariant (y n).val (ν n)) ∧
      Tendsto (fun n ↦ (ν n).map ((y n).val.radial r)) atTop (𝓝 (m.map (g.val.radial r))) ∧
      Tendsto (fun n ↦ (ν n).map (y n).val.base) atTop (𝓝 (m.map g.val.base))

/-- Surface locus represented as a set of metrics with the subspace topology. -/
def RelativeInterior (S N : Set G) : Set G :=
  Subtype.val '' interior {x : S | x.val ∈ N}

omit [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [SecondCountableTopology M] [Fact (finrank ℝ B = 2)] [FiniteDimensional ℝ B] in
theorem interior_core {N : Set G} (hS : Saturated S) :
    RelativeInterior S N ⊆ Core (RelativeInterior S N) := by
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨U,hU,h⟩ := isOpen_induced_iff.mp (isOpen_interior (s := {x : S | x.val ∈ N}))
  rw [← h] at hx
  change ∀ᶠ k in 𝓝 x.val, k ∈ Slice x.val → k ∈ RelativeInterior S N
  filter_upwards [hU.mem_nhds (show x.val ∈ U from hx)] with k hk hs
  exact ⟨⟨k,slice_of_mem hS x.property hs⟩,h ▸ (show
    (⟨k,slice_of_mem hS x.property hs⟩ : S) ∈ Subtype.val ⁻¹' U from hk),rfl⟩

namespace EndpointData
variable (D : EndpointData S r I L Z)
include D

omit [Fact (finrank ℝ B = 2)] in
/-- The same target m is used throughout. Only the intermediate selected
lift p can depend on the test, until applying strong separation. -/
theorem selection (g : S) (hg : g.val ∈ Core S) (m : ProbabilityMeasure g.val.Sphere)
    (hm : Invariant g.val m) (he : Even g.val m) (hf : CanFollow r g m) :
    PrimitiveApprox g.val m := by
  let _ := g.val.sphereSecondCountable
  let T := {H : C(M,ℝ) | ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ H}
  have hd : Dense T := by
    intro F
    apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨u, hu, _⟩ := F.continuous.exists_contMDiff_approx 𝓘(ℝ,B) ⊤
      continuous_const (fun _ ↦ hε)
    refine ⟨⟨u, u.contMDiff.continuous⟩, u.contMDiff.of_le (by simp), ?_⟩
    rw [dist_comm]
    exact ContinuousMap.dist_lt_iff_of_nonempty.mpr hu
  apply distinct_even g.val m he
  have h := D.lifts g
  apply in_oriented_of_matching (Z := Z) g.val h D.crossing m
  · intro p _ hp hv hb
    exact D.modes g m p hm hp he hv hb
  apply recover_fixed (fun p : ProbabilityMeasure g.val.Sphere ↦ p.map g.val.base)
    (ProbabilityMeasure.continuous_map g.val.base.continuous)
    (oriented g.val) isClosed_closure (D.J g) h.continuous (m.map g.val.base) (D.J g m)
    (convex_projected g.val (D.J g) (h.convex g.val) _) hd
  intro F hF
  let f : Tests := ⟨F,hF⟩
  obtain ⟨y,t,hy,ht,ht0,hc⟩ := ray_in_core g hg f
  obtain ⟨ν,hν,hr,hb⟩ := hf y hy
  choose p hp b hpos heq hu hl using fun n ↦
    D.bilateral g (y n) f (t n) (hc n) (ν n) (hν n)
  refine ⟨p,fun n ↦ (ν n).map (y n).val.base,t,b,hp,ht,ht0,hpos,hb,hu,hl,?_⟩
  intro i
  exact (D.change g m hm y hy ν hν hr i).congr'
    (Eventually.of_forall fun n ↦ (congrFun (heq n) i).symm)

/-- Pointwise in the relative conformal core, without a residual qualifier. -/
theorem fixed (g : S) (hg : g.val ∈ Core S) :
    PrimitiveApprox g.val g.val.liouville := by
  have h : g.val.liouville ∈ g.val.admissible := Surfaces.liouvilleMemAdmissible g.val
  apply D.selection g hg g.val.liouville h.flowInvariant h.reversalInvariant
  intro y hy
  have hu := (continuous_subtypeVal.tendsto g).comp hy
  refine ⟨fun n ↦ (y n).val.liouville,?_,
    (r.continuous_liouville_reference.tendsto g.val).comp hu,?_⟩
  · intro n
    have hp : (y n).val.liouville ∈ (y n).val.admissible :=
      Surfaces.liouvilleMemAdmissible (y n).val
    exact hp.flowInvariant
  · simp only [SmoothMetric.liouville_base]
    exact ((SmoothMetric.continuous_areaProbability B M).tendsto g.val).comp hu

/-- One residual set, chosen before all targets, for the topology of S. -/
theorem all_even (hs : S ⊆ Core S) :
    ∀ᶠ g : S in residual S, ∀ m : ProbabilityMeasure g.val.Sphere,
      Invariant g.val m → Even g.val m → PrimitiveApprox g.val m := by
  filter_upwards [generic_follow_surface r (fun g : S ↦ g.val) continuous_subtypeVal]
    with g hg m hm he
  exact D.selection g (hs g.property) m hm he (hg m hm)

end EndpointData
/-- The geometry input is needed only on the relative open locus.
It need not extend to its boundary or to the whole space of metrics. -/
theorem relative_oriented14 (hS : Saturated S)
    (D : EndpointData (RelativeInterior S {g | g.noConjugatePoints}) r I L Z) :
    (∀ g : RelativeInterior S {g | g.noConjugatePoints},
      PrimitiveApprox g.val g.val.liouville) ∧
    (∀ᶠ g : RelativeInterior S {g | g.noConjugatePoints} in residual _,
      ∀ m : ProbabilityMeasure g.val.Sphere, Invariant g.val m →
        Even g.val m → PrimitiveApprox g.val m) :=
  ⟨fun g ↦ D.fixed g (interior_core hS g.property),D.all_even (interior_core hS)⟩

end Grassmannian.Optimization

