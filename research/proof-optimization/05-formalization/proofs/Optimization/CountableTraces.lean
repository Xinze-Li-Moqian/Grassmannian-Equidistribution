module
public import Optimization.Isolate
public import Optimization.Every
import all Optimization.Window
import all Optimization.Count
public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnGeometry
import Mathlib.Analysis.Calculus.FDeriv.Equiv
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
public import Optimization.Frozen

import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.Liouville.RadialFlow
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.MeasureTheory.Probability.Borel
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Countable closed trajectories and short-orbit avoidance
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Common
open Surfaces Surfaces.Alternative Greedy Away

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (r : SmoothMetric B M)
local notation "G" => SmoothMetric B M

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]


/- Only one *chosen* nondegenerate positive period per periodic
point, with no a priori upper bound and no condition on its multiples. -/
omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem countable_orbits {g : SmoothMetric B M} (h : SomeNondegeneratePeriod g) :
    (range (fun γ : g.flow.PeriodicTrajectory ↦ g.flow.orbit γ.point)).Countable := by
  let _ := g.sphereSecondCountable
  let D : Set (g.Sphere × ℝ) := {q | 0 < q.2 ∧ g.flow q.2 q.1 = q.1 ∧
    g.NondegenerateReturn q.1 q.2}
  let U := fun p : g.Sphere × ℝ ↦ {q : g.Sphere × ℝ | g.flow q.2 q.1 = q.1 →
    g.flow.orbit q.1 = g.flow.orbit p.1}
  have hu : ∀ p ∈ D, U p ∈ 𝓝 p := fun _ hp ↦ isolated g hp.1 hp.2.1 hp.2.2
  obtain ⟨A,hA,_,hs⟩ := (HereditarilyLindelofSpace.isLindelof D).elim_nhds_subcover U hu
  apply (hA.image (fun p ↦ g.flow.orbit p.1)).mono
  rintro _ ⟨γ,rfl⟩
  obtain ⟨T,hT,hp,hn⟩ := h γ.point ⟨γ.period,γ.period_pos,γ.apply_period⟩
  obtain ⟨p,hpA,hu⟩ := mem_iUnion₂.mp (hs (show (γ.point,T) ∈ D from ⟨hT,hp,hn⟩))
  exact ⟨p,hpA,(hu hp).symm⟩

theorem sparse_of_countable {g : SmoothMetric B M}
    (hc : (range (fun γ : g.flow.PeriodicTrajectory ↦ g.flow.orbit γ.point)).Countable) :
    Sparse g := by
  let B₀ := range (fun γ : g.flow.PeriodicTrajectory ↦ g.flow.orbit γ.point)
  have hnull : g.areaProbability.toMeasure (⋃ p ∈ B₀, g.base '' p) = 0 := by
    apply (measure_biUnion_null_iff hc).mpr
    rintro _ ⟨γ,rfl⟩
    refine measure_mono_null ?_ (measure_iUnion_null (fun n : ℕ ↦
      Windows.trace_null g n γ.point))
    rintro _ ⟨_,⟨t,rfl⟩,rfl⟩
    obtain ⟨n,hn⟩ := exists_nat_gt |t|
    have hb := abs_lt.mp hn
    exact mem_iUnion.mpr ⟨n,t,⟨by linarith [hb.1],by linarith [hb.2]⟩,rfl⟩
  intro T
  obtain ⟨s,hs⟩ := Windows.short_exists g
  let E := (univ ×ˢ Icc s T) ∩ {p : g.Sphere × ℝ | g.flow p.2 p.1 = p.1}
  let f := fun p : g.Sphere × ℝ ↦ g.base p.1
  have he : IsCompact E := (isCompact_univ.prod isCompact_Icc).inter_right
    (isClosed_eq (g.flow.continuous continuous_snd continuous_fst) continuous_fst)
  refine ⟨f '' E,(he.image (g.base.continuous.comp continuous_fst)).isClosed,
    measure_mono_null ?_ hnull,?_⟩
  · rintro _ ⟨p,hp,rfl⟩
    let γ : g.flow.PeriodicTrajectory :=
      ⟨p.1,p.2,hs.1.trans_le hp.1.2.1,hp.2,g.exists_flow_ne _⟩
    exact mem_iUnion₂.mpr ⟨_,⟨γ,rfl⟩,γ.point,⟨0,g.flow.map_zero_apply _⟩,rfl⟩
  · rintro γ hγ _ ⟨_,⟨t,rfl⟩,rfl⟩
    refine ⟨(g.flow t γ.point,γ.period),⟨⟨mem_univ _,(Windows.short_period g γ hs).le,hγ⟩,?_⟩,rfl⟩
    change g.flow γ.period (g.flow t γ.point) = g.flow t γ.point
    rw [←g.flow.map_add,add_comm,g.flow.map_add,γ.apply_period]

theorem sparse_of_some {S : Set (SmoothMetric B M)} (hd : Dense {q : S |
    SomeNondegeneratePeriod q.val}) : Dense {q : S | Sparse q.val} :=
  hd.mono fun _ h ↦ sparse_of_countable (countable_orbits h)

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [SecondCountableTopology M]
  [Fact (finrank ℝ B = 2)] in
theorem some_of_primitive {g : SmoothMetric B M}
    (h : ∀ γ : g.flow.PeriodicTrajectory, γ.period = g.flow.minimalPeriod γ.point →
      g.NondegenerateReturn γ.point γ.period) : SomeNondegeneratePeriod g := by
  rintro z ⟨T,hT,hz⟩
  let γ : g.flow.PeriodicTrajectory := ⟨z,T,hT,hz,g.exists_flow_ne _⟩
  have he : γ.primitive.point = z := γ.point_primitive
  rw [←he]
  refine ⟨γ.primitive.period,γ.primitive.period_pos,γ.primitive.apply_period,h γ.primitive ?_⟩
  rw [γ.period_primitive,γ.point_primitive]

end Grassmannian.Optimization.Common
