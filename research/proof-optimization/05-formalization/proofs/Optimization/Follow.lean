module
public import Grassmannian.Geometry.Liouville.Reference
public import Grassmannian.MeasureTheory.Probability.Parametric
import Grassmannian.MeasureTheory.Probability.Transport
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Bases
import Mathlib.Topology.Metrizable.Urysohn
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Moving all invariant probabilities on a single residual set
First use compactness to project closed hitting sets and remove countably
many boundaries. Then use the actual radially conjugated flows to follow
a measure through any continuous family of smooth metrics.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization

/-- A compact-valued closed graph admits simultaneous sequential
continuations at a residual set of parameters. The continuations depend
on the sequence and the chosen point, the residual set on neither. -/
theorem generic_follow {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace Y] [MetrizableSpace Y] [SecondCountableTopology Y]
    (K : X → Set Y) (hne : ∀ x, (K x).Nonempty)
    (hg : IsClosed {p : X × Y | p.2 ∈ K p.1}) :
    ∀ᶠ x in residual X, ∀ y ∈ K x, ∀ u : ℕ → X, Tendsto u atTop (𝓝 x) →
      ∃ v : ℕ → Y, (∀ n, v n ∈ K (u n)) ∧ Tendsto v atTop (𝓝 y) := by
  let _ : MetricSpace Y := metrizableSpaceMetric Y
  let H := fun V : Set Y ↦ {x | ∃ y ∈ K x, y ∈ closure V}
  have hc (V : Set Y) : IsClosed (H V) := by
    convert isClosedMap_fst_of_compactSpace _
      (hg.inter (isClosed_closure (s := V) |>.preimage continuous_snd)) using 1
    ext x
    simp [H]
  obtain ⟨b,hb,_,hbase⟩ := exists_countable_basis Y
  have ht : ∀ᶠ x in residual X, ∀ V ∈ b, x ∈ closure (H V)ᶜ ↔ x ∈ (H V)ᶜ :=
    (eventually_countable_ball hb).mpr fun V _ ↦
      eventuallyEqSet_iff.mp (closure_residualEq (hc V).isOpen_compl.isLocallyClosed)
  filter_upwards [ht] with x hx y hy u hu
  have hk (n : ℕ) : IsCompact (K (u n)) :=
    (show IsClosed (K (u n)) from
      hg.preimage (continuous_const (y := u n) |>.prodMk continuous_id)).isCompact
  choose v hv hm using fun n ↦ (hk n).exists_isMinOn (hne _)
    (continuous_id.dist (continuous_const (y := y))).continuousOn
  refine ⟨v,hv,Metric.tendsto_nhds.mpr fun ε hε ↦ ?_⟩
  obtain ⟨U,hU,hcU,hsU⟩ := exists_mem_nhds_isClosed_subset (Metric.ball_mem_nhds y hε)
  obtain ⟨V,hV,hyV,hsV⟩ := hbase.mem_nhds_iff.mp hU
  have hh : H V ∈ 𝓝 x := by
    have hn : x ∉ closure (H V)ᶜ := fun hc ↦ (hx V hV).mp hc ⟨y,hy,subset_closure hyV⟩
    exact mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hn)
      fun z hz ↦ Classical.byContradiction fun hu ↦ hz (subset_closure hu)
  filter_upwards [hu.eventually hh] with n hn
  obtain ⟨z,hz,hzV⟩ := hn
  exact lt_of_le_of_lt (hm n hz) (hsU (closure_minimal hsV hcU hzV))


variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (r : SmoothMetric B M) {X : Type*} [TopologicalSpace X]

local notation "G" => SmoothMetric B M
local notation "D" => ProbabilityMeasure r.Sphere

def invariantLaws (g : G) : Set D := {p | ∀ t : ℝ, p.map (r.radialFlow g t) = p}

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [SecondCountableTopology M] in
theorem map_invariant (g : G) {μ : ProbabilityMeasure g.Sphere}
    (h : ∀ t : ℝ, μ.map (g.flow t) = μ) : μ.map (g.radial r) ∈ invariantLaws r g := by
  intro t
  rw [map_probability_comp _ (g.radial r).continuous.measurable
    ((r.radialFlow g).continuous_toFun t).measurable]
  have he : (r.radialFlow g t) ∘ (g.radial r) = (g.radial r) ∘ g.flow t := by
    funext z
    rw [Function.comp_apply, r.radialFlow_apply, show r.radial g (g.radial r z) = z from
      g.radialMap_inverse r z, Function.comp_apply]
  rw [he, ← map_probability_comp _ (g.flow.continuous_toFun t).measurable
    (g.radial r).continuous.measurable, h]

theorem generic_follow_invariant (f : X → G) (hf : Continuous f) :
    ∀ᶠ x in residual X, ∀ y ∈ invariantLaws r (f x),
      ∀ u : ℕ → X, Tendsto u atTop (𝓝 x) →
      ∃ v : ℕ → D, (∀ n, v n ∈ invariantLaws r (f (u n))) ∧
        Tendsto v atTop (𝓝 y) := by
  let _ := r.sphereSecondCountable
  apply generic_follow (fun x ↦ invariantLaws r (f x))
  · intro x
    have h : (f x).liouville ∈ (f x).admissible := Surfaces.liouvilleMemAdmissible (f x)
    exact ⟨_,map_invariant r (f x) h.flowInvariant⟩
  · change IsClosed {p : X × D | ∀ t : ℝ, p.2.map (r.radialFlow (f p.1) t) = p.2}
    rw [Set.ofPred_forall]
    apply isClosed_iInter
    intro t
    refine isClosed_eq ?_ continuous_snd
    apply continuous_probability_map_compact (f := fun x ↦ r.radialFlow (f x) t)
    exact (r.continuous_radial_time t).comp ((hf.comp continuous_fst).prodMk continuous_snd)


omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [SecondCountableTopology M] in
theorem unmap_invariant (g : G) {μ : D} (h : μ ∈ invariantLaws r g) (t : ℝ) :
    (μ.map (r.radial g)).map (g.flow t) = μ.map (r.radial g) := by
  rw [map_probability_comp _ (r.radial g).continuous.measurable
    (g.flow.continuous_toFun t).measurable]
  have he : (g.flow t) ∘ (r.radial g) = (r.radial g) ∘ r.radialFlow g t := by
    funext z
    rw [Function.comp_apply, Function.comp_apply, r.radialFlow_apply]
    exact (g.radialMap_inverse r _).symm
  rw [he, ← map_probability_comp _ ((r.radialFlow g).continuous_toFun t).measurable
    (r.radial g).continuous.measurable, h t]

/-- The radial conjugation and the base are the only changes of space.
This theorem imposes no hypothesis on Jacobi fields or the dynamics. -/
theorem generic_follow_surface (f : X → G) (hf : Continuous f) :
    ∀ᶠ x in residual X, ∀ μ : ProbabilityMeasure (f x).Sphere,
      (∀ t : ℝ, μ.map ((f x).flow t) = μ) →
      ∀ u : ℕ → X, Tendsto u atTop (𝓝 x) →
      ∃ ν : ∀ n, ProbabilityMeasure (f (u n)).Sphere,
        (∀ n t, (ν n).map ((f (u n)).flow t) = ν n) ∧
        Tendsto (fun n ↦ (ν n).map ((f (u n)).radial r)) atTop (𝓝 (μ.map ((f x).radial r))) ∧
        Tendsto (fun n ↦ (ν n).map (f (u n)).base) atTop (𝓝 (μ.map (f x).base)) := by
  filter_upwards [generic_follow_invariant r f hf] with x hx μ hμ u hu
  obtain ⟨v,hv,ht⟩ := hx _ (map_invariant r _ hμ) u hu
  refine ⟨fun n ↦ (v n).map (r.radial (f (u n))),fun n ↦ unmap_invariant r _ (hv n),?_,?_⟩
  · simp only [SmoothMetric.radial_probability_inverse]
    exact ht
  · have h := (ProbabilityMeasure.continuous_map r.base.continuous).continuousAt.tendsto.comp ht
    change Tendsto (fun n ↦ (v n).map r.base) atTop
      (𝓝 ((μ.map ((f x).radial r)).map r.base)) at h
    simp only [map_probability_comp _ (Continuous.measurable (Homeomorph.continuous _))
      (Continuous.measurable (ContinuousMap.continuous _))] at h ⊢
    exact h

end Grassmannian.Optimization

