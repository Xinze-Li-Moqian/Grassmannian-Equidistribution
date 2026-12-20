module
public import Optimization.Joint
public import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
public import Grassmannian.Paper.Preliminaries.EquidistributionUpgrade
import all Grassmannian.Paper.Theorem_1_4.Proposition_5_3.CrossingFatou
import all Grassmannian.Paper.Theorem_1_4.Proposition_5_3.ShortIdentity
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.GeodesicFlow.SquarePerturbation
import Mathlib.Topology.Metrizable.Urysohn
import Grassmannian.MeasureTheory.Probability.Borel
import Mathlib.MeasureTheory.Measure.Portmanteau
public import Mathlib.MeasureTheory.Measure.FiniteMeasureProd
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Null
import TauCeti.Geometry.Manifold.Sard.Basic

/-!
# Transverse crossings, fixed window, arbitrary smooth metric
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module TauCeti Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Windows
open Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M)

local notation "S" => g.Sphere
local notation "P" => ProbabilityMeasure S
local notation "IB" => 𝓘(ℝ, B)

/-- The ordered event of at least one transverse intersection in the
interiors of the two time windows. No injectivity radius hypothesis is
needed for continuity. Counting each intersection requires short windows. -/
def cross (s : ℝ) : Set (S × S) :=
  {q | ∃ a ∈ Ioo 0 s, ∃ b ∈ Ioo 0 s,
    g.base (g.flow a q.1) = g.base (g.flow b q.2) ∧
    g.flow a q.1 ≠ g.flow b q.2 ∧ g.flow a q.1 ≠ g.reverse (g.flow b q.2)}

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem open_cross (s : ℝ) : IsOpen (cross g s) := by
  suffices h : cross g s = meetings g s by rw [h]; exact open_meetings g s
  ext q
  constructor
  · rintro ⟨a,ha,b,hb,he,hne⟩
    exact ⟨(a,b),⟨ha,hb⟩,he,(pos_sineVal_iff he).mpr hne⟩
  · rintro ⟨⟨a,b⟩,⟨ha,hb⟩,he,hs⟩
    exact ⟨a,ha,b,hb,he,(pos_sineVal_iff he).mp hs⟩

private def event (s t : ℝ) : Set (S × S) :=
  {q | ∃ a ∈ Icc (-2*s) (2*s), g.base (g.flow a q.1) = g.base (g.flow t q.2)}

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [Fact (finrank ℝ B = 2)] in
private theorem closed_event (s t : ℝ) : IsClosed (event g s t) := by
  let T := ↥(Icc (-2*s) (2*s))
  let E : Set ((S × S) × T) := {q | g.base (g.flow q.2.val q.1.1) = g.base (g.flow t q.1.2)}
  have he : IsClosed E := isClosed_eq
    (g.base.continuous.comp (g.flow.continuous (continuous_subtypeVal.comp continuous_snd)
      (continuous_fst.comp continuous_fst)))
    (g.base.continuous.comp ((g.flow.continuous_toFun t).comp (continuous_snd.comp continuous_fst)))
  suffices h : event g s t = Prod.fst '' E by rw [h]; exact isClosedMap_fst_of_compactSpace _ he
  ext q
  exact ⟨fun ⟨a,ha,he⟩ ↦ ⟨(q,⟨a,ha⟩),he,rfl⟩,
    by rintro ⟨⟨p,a⟩,ha,rfl⟩; exact ⟨a.val,a.property,ha⟩⟩

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [Fact (finrank ℝ B = 2)] in
private theorem closed_possible (s : ℝ) : IsClosed
    {q : S × S | ∃ a ∈ Icc 0 s, ∃ b ∈ Icc 0 s, g.base (g.flow a q.1) = g.base (g.flow b q.2)} := by
  let T := ↥(Icc 0 s)
  let E : Set ((S × S) × T × T) :=
    {q | g.base (g.flow q.2.1.val q.1.1) = g.base (g.flow q.2.2.val q.1.2)}
  have he : IsClosed E := isClosed_eq
    (g.base.continuous.comp (g.flow.continuous (continuous_subtypeVal.comp
      (continuous_fst.comp continuous_snd)) (continuous_fst.comp continuous_fst)))
    (g.base.continuous.comp (g.flow.continuous (continuous_subtypeVal.comp
      (continuous_snd.comp continuous_snd)) (continuous_snd.comp continuous_fst)))
  convert isClosedMap_fst_of_compactSpace _ he using 1
  ext q
  exact ⟨fun ⟨a,ha,b,hb,he⟩ ↦ ⟨(q,⟨a,ha⟩,⟨b,hb⟩),he,rfl⟩,
    by rintro ⟨⟨p,a,b⟩,ha,rfl⟩; exact ⟨a.val,a.property,b.val,b.property,ha⟩⟩

private theorem trace_null (s : ℝ) (z : S) :
    g.areaProbability.toMeasure ((fun a ↦ g.base (g.flow a z)) '' Icc (-2*s) (2*s)) = 0 := by
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  have h := ((g.smooth_base_orbit z).mdifferentiable (by simp)).isNullSet_range_of_finrank_lt_finrank
    (by rw [finrank_self, Fact.out (p := finrank ℝ B = 2)]; decide)
  have hz : g.area.toMeasure (range (fun a ↦ g.base (g.flow a z))) = 0 := h.riemannianVolume_eq_zero
  rw [SmoothMetric.areaProbability,FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
    smul_apply,measure_mono_null (image_subset_range _ _) hz,smul_zero]


private theorem event_null (m : P) (h : m ∈ g.admissible) (s t : ℝ) :
    (m.toMeasure.prod m.toMeasure) (event g s t) = 0 := by
  let _ := g.sphereSecondCountable
  rw [Measure.prod_apply (closed_event g s t).measurableSet]
  apply lintegral_eq_zero_of_ae_eq_zero
  refine Eventually.of_forall fun z ↦ ?_
  let C := (fun a ↦ g.base (g.flow a z)) '' Icc (-2*s) (2*s)
  have hc : MeasurableSet C :=
    (isCompact_Icc.image (g.smooth_base_orbit z).continuous).isClosed.measurableSet
  have hsub : Prod.mk z ⁻¹' event g s t ⊆ g.flow t ⁻¹' (g.base ⁻¹' C) := by
    rintro w ⟨a,ha,he⟩
    exact ⟨a,ha,he⟩
  refine measure_mono_null hsub ?_
  rw [← ProbabilityMeasure.map_apply' m (g.flow.continuous_toFun t).measurable.aemeasurable
      (hc.preimage g.base.continuous.measurable),
    h.flowInvariant,← ProbabilityMeasure.map_apply' m g.base.continuous.measurable.aemeasurable hc,
    h.areaProjection]
  exact trace_null g s z

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem frontier_subset (s : ℝ) :
    frontier (cross g s) ⊆ (event g s 0 ∪ event g s s) ∪
      Prod.swap ⁻¹' (event g s 0 ∪ event g s s) := by
  rw [(open_cross g s).frontier_eq]
  have hsub : cross g s ⊆ {q : S × S | ∃ a ∈ Icc 0 s, ∃ b ∈ Icc 0 s,
      g.base (g.flow a q.1) = g.base (g.flow b q.2)} := by
    rintro q ⟨a,ha,b,hb,he,-⟩
    exact ⟨a,Ioo_subset_Icc_self ha,b,Ioo_subset_Icc_self hb,he⟩
  rintro ⟨z,w⟩ ⟨hcl,hx⟩
  obtain ⟨a,⟨ha,has⟩,b,⟨hb,hbs⟩,he⟩ := closure_minimal hsub (closed_possible g s) hcl
  change g.base (g.flow a z) = g.base (g.flow b w) at he
  rcases ha.eq_or_lt with h0|ha
  · subst a; exact Or.inr (Or.inl ⟨b,⟨by linarith, by linarith⟩,he.symm⟩)
  rcases has.eq_or_lt with h1|has
  · subst a; exact Or.inr (Or.inr ⟨b,⟨by linarith, by linarith⟩,he.symm⟩)
  rcases hb.eq_or_lt with h0|hb
  · subst b; exact Or.inl (Or.inl ⟨a,⟨by linarith, by linarith⟩,he⟩)
  rcases hbs.eq_or_lt with h1|hbs
  · subst b; exact Or.inl (Or.inr ⟨a,⟨by linarith, by linarith⟩,he⟩)
  have hor : g.flow a z = g.flow b w ∨ g.flow a z = g.reverse (g.flow b w) := by
    by_contra! h
    exact hx ⟨a,⟨ha,has⟩,b,⟨hb,hbs⟩,he,h⟩
  left; left
  rcases hor with h|h
  · refine ⟨-b+a,⟨by linarith,by linarith⟩,?_⟩
    change g.base (g.flow (-b+a) z) = g.base (g.flow 0 w)
    rw [Flow.map_add,h,← Flow.map_add,neg_add_cancel]
  · refine ⟨b+a,⟨by linarith,by linarith⟩,?_⟩
    change g.base (g.flow (b+a) z) = g.base (g.flow 0 w)
    rw [Flow.map_add,h,g.flow_reverse,g.base_reverse,← Flow.map_add,neg_add_cancel]

/-- For every window, tangencies and endpoint encounters cost zero at
the limiting probability. No absolute continuity on the sphere is assumed. -/
theorem boundary_null (m : P) (h : m ∈ g.admissible) (s : ℝ) :
    (m.prod m).toMeasure (frontier (cross g s)) = 0 := by
  let _ := g.sphereSecondCountable
  have hE := (closed_event g s 0).union (closed_event g s s)
  have hn := measure_union_null (event_null g m h s 0) (event_null g m h s s)
  change (m.toMeasure.prod m.toMeasure) _ = 0
  refine measure_mono_null (frontier_subset g s) (measure_union_null hn ?_)
  rw [← Measure.map_apply measurable_swap hE.measurableSet, Measure.prod_swap]
  exact hn

def rate (s : ℝ) (m : P) : ℝ :=
  ((m.prod m).toMeasure (cross g s)).toReal / s^2

theorem rate_limit (s : ℝ) (u : ℕ → P) (m : P) (ht : Tendsto u atTop (𝓝 m))
    (h : m ∈ g.admissible) : Tendsto (fun n ↦ rate g s (u n)) atTop (𝓝 (rate g s m)) := by
  let _ := g.sphereSecondCountable
  have hp : Tendsto (fun n ↦ (u n).prod (u n)) atTop (𝓝 (m.prod m)) :=
    (ProbabilityMeasure.continuous_prod.tendsto (m,m)).comp (ht.prodMk_nhds ht)
  have hw := ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto' hp (boundary_null g m h s)
  exact (ENNReal.tendsto_toReal (measure_ne_top _ _) |>.comp hw).div_const _

end Grassmannian.Optimization.Windows

