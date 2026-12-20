module

public import Grassmannian.Dynamics.Contact.Band.Basic
public import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
public import Grassmannian.Geometry.Liouville.Probability
public import Mathlib.Dynamics.Ergodic.Conservative
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Calculus.ContDiff.Basic

/-! Time-one recurrence for the Liouville probability and its use on a transverse disk. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M

variable {Y : Type*} [TopologicalSpace Y] {φ : Flow ℝ Y} {p : Y}

def Recurs (φ : Flow ℝ Y) (p : Y) : Prop :=
  ∃ t : ℕ → ℝ, Tendsto t atTop atTop ∧ Tendsto (fun n ↦ φ (t n) p) atTop (𝓝 p)

theorem Recurs.shift (h : Recurs φ p) (s : ℝ) : Recurs φ (φ s p) := by
  obtain ⟨t, ht, hr⟩ := h
  refine ⟨t, ht, ?_⟩
  have h' := ((φ.continuous_toFun s).tendsto p).comp hr
  exact h'.congr' (Eventually.of_forall fun n ↦ by
    change φ s (φ (t n) p) = φ (t n) (φ s p)
    rw [← φ.map_add, ← φ.map_add, add_comm])

theorem dense_recurs (g : SmoothMetric B M) : Dense {z | Recurs g.flow z} := by
  let μ : Measure g.Sphere := g.liouville.toMeasure
  have : Measure.IsOpenPosMeasure μ := g.liouville_open_pos
  have hp : MeasurePreserving (g.flow 1) μ μ :=
    ⟨(g.flow.continuous_toFun 1).measurable,
      congrArg ProbabilityMeasure.toMeasure ((Surfaces.liouvilleMemAdmissible g).flowInvariant 1)⟩
  refine μ.dense_of_ae ?_
  filter_upwards [hp.conservative.ae_frequently_mem_of_mem_nhds] with z hz
  have hc : MapClusterPt z atTop (fun n : ℕ ↦ (g.flow 1)^[n] z) :=
    mapClusterPt_iff_frequently.mpr hz
  obtain ⟨u, hu, hl⟩ := hc.tendsto_subseq
  have ha (n : ℕ) : (g.flow 1)^[n] z = g.flow n z := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, ← g.flow.map_add, Nat.cast_succ, add_comm]
  exact ⟨fun n ↦ u n, tendsto_natCast_atTop_atTop.comp hu.tendsto_atTop,
    hl.congr' (Eventually.of_forall fun n ↦ ha (u n))⟩

/-- A flow box transfers recurrence from the ambient flow to the transverse
disk. A return to the same disk at a prescribed time is not required. -/
theorem slice_recurs (e : FlowCoordinates φ p Plane) (hd : Dense {z | Recurs φ z}) :
    ∀ᶠ x in 𝓝 (0 : Plane), x ∈ closure {y | Recurs φ (e.slice y)} := by
  have hι : Tendsto (fun y : Plane ↦ ((0 : ℝ),y)) (𝓝 0) (𝓝 0) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  filter_upwards [hι (e.toOpenPartialHomeomorph.open_target.mem_nhds e.target_zero),
    e.slice_tendsto.eventually e.flow_slice.eventually_nhds, e.project_slice] with x hx hb he
  have hh : ContinuousAt e.project (e.slice x) :=
    (e.toOpenPartialHomeomorph.continuousAt (e.toOpenPartialHomeomorph.map_target hx)).snd
  have ht : Tendsto e.project (𝓝 (e.slice x)) (𝓝 x) := by simpa only [he] using hh.tendsto
  apply mem_closure_iff_frequently.mpr
  intro hbad
  have hfreq := mem_closure_iff_frequently.mp (hd (e.slice x))
  obtain ⟨z, hz, hr, hn⟩ := (hfreq.and_eventually (hb.and (ht.eventually hbad))).exists
  apply hn
  have eq : e.slice (e.project z) = φ (-e.clock z) z := by
    exact ((congrArg (φ (-e.clock z)) hr.symm).trans (by
      rw [← φ.map_add, neg_add_cancel, φ.map_zero_apply])).symm
  change Recurs φ (e.slice (e.project z))
  rw [eq]
  exact Recurs.shift hz _

/-- If the differential vanishes at every nearby recurrent disk point,
continuity of the differential and the mean value theorem force constancy. -/
theorem constant_if_critical_recurrent (e : FlowCoordinates φ p Plane)
    (hd : Dense {z | Recurs φ z}) {f : Plane → ℝ}
    (hs : ∀ᶠ x in 𝓝 (0 : Plane), ContDiffAt ℝ ∞ f x)
    (hc : ∀ᶠ x in 𝓝 (0 : Plane), Recurs φ (e.slice x) → fderiv ℝ f x = 0) :
    ∀ᶠ x in 𝓝 (0 : Plane), f x = f 0 := by
  obtain ⟨r, hr, good⟩ := Metric.mem_nhds_iff.mp (hs.and (hc.and (slice_recurs e hd)))
  let U := Metric.ball (0 : Plane) r
  have ho : IsOpen U := Metric.isOpen_ball
  have h1 : ContDiffOn ℝ 1 f U :=
    fun _ hx ↦ ((good hx).1.of_le (by simp)).contDiffWithinAt
  have hz : EqOn (fderiv ℝ f) 0 U := by
    intro x hx
    change fderiv ℝ f x = 0
    by_contra hn
    have hne := ((h1.continuousOn_fderiv_of_isOpen ho le_rfl).continuousAt
      (ho.mem_nhds hx)).eventually_ne hn
    have hfreq := mem_closure_iff_frequently.mp (good hx).2.2
    obtain ⟨y, hy, hu, he⟩ := (hfreq.and_eventually
      ((eventually_mem_set.mpr (ho.mem_nhds hx)).and hne)).exists
    exact he ((good hu).2.1 hy)
  have h0 : (0 : Plane) ∈ U := Metric.mem_ball_self hr
  filter_upwards [ho.mem_nhds h0] with y hy
  exact ho.is_const_of_fderiv_eq_zero (convex_ball (0 : Plane) r).isPreconnected
    (h1.differentiableOn one_ne_zero) hz hy h0

end Grassmannian.NoWidth
