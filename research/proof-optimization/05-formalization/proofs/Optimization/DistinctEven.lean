module
public import Optimization.Oriented
import Grassmannian.Paper.Theorem_1_4.Lemma_6_1.Orbit
import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith

/-!
# Escape of repeated traces for every reversal invariant target
No assumption on the projected probability, including non-atomicity.
An oriented orbit and its reversal are disjoint, even at a crossing of
the projected trace.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (g : SmoothMetric B M)

local notation "P" => ProbabilityMeasure g.Sphere

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem reverse_ne (z : g.Sphere) : g.reverse z ≠ z := by
  intro h
  have he := congrArg Subtype.val h
  have hn : -z.val.snd = z.val.snd := eq_of_heq (TotalSpace.mk.inj he).2
  have hc := congrArg (fun v ↦ g.inner z.val.proj z.val.snd v) hn
  simp only [map_neg,g.unit_inner] at hc
  norm_num at hc

theorem reverse_not_on_orbit (z w : g.Sphere) (h : w ∈ g.flow.orbit z) :
    g.reverse w ∉ g.flow.orbit z := by
  obtain ⟨s,rfl⟩ := h
  rintro ⟨t,ht⟩
  let a := (s - t) / 2
  apply reverse_ne g (g.flow (a+t) z)
  have he : -a+s = a+t := by unfold a; ring
  change g.flow t z = g.reverse (g.flow s z) at ht
  have hmid : g.flow (a+t) z = g.reverse (g.flow (a+t) z) := by
    calc
      _ = g.flow a (g.flow t z) := g.flow.map_add ..
      _ = _ := by rw [ht,g.flow_reverse,← g.flow.map_add,he]
  exact hmid.symm

private theorem positive_complement (m : P) (hm : m.map g.reverse = m)
    (γ : g.flow.PeriodicTrajectory) :
    0 < (m : Measure g.Sphere) (g.flow.orbit γ.point)ᶜ := by
  let K := g.flow.orbit γ.point
  have hK : IsClosed K := by
    change IsClosed (g.flow.orbit γ.point)
    rw [← γ.range_circleMap]
    exact (isCompact_range γ.continuous_circleMap).isClosed
  by_contra! hz
  have h : (m : Measure g.Sphere) Kᶜ = 0 := le_antisymm hz bot_le
  have hm' : (m : Measure g.Sphere) (g.reverse ⁻¹' Kᶜ) = 0 := by
    rw [← ProbabilityMeasure.map_apply' m g.reverse.continuous.measurable.aemeasurable
      hK.isOpen_compl.measurableSet, hm, h]
  have h₁ : ∀ᵐ z ∂(m : Measure g.Sphere), z ∈ K := h
  have h₂ : ∀ᵐ z ∂(m : Measure g.Sphere), g.reverse z ∈ K := hm'
  obtain ⟨z,hz₁,hz₂⟩ := (h₁.and h₂).exists
  exact reverse_not_on_orbit g γ.point z hz₁ hz₂

private theorem misses_complement (γ : g.flow.PeriodicTrajectory) {K : Set g.Sphere}
    (hK : IsClosed K) {f : g.Sphere → g.Sphere} (hf : Continuous f)
    (hs : ∀ t : ℝ, f (g.flow t γ.point) ∈ K) :
    (((orbitProbability γ).map f : P) : Measure g.Sphere) Kᶜ = 0 := by
  rw [ProbabilityMeasure.map_apply' _ hf.measurable.aemeasurable hK.isOpen_compl.measurableSet,
    orbitProbability, ProbabilityMeasure.map_apply' _ γ.continuous_circleMap.measurable.aemeasurable
      (hf.measurable hK.isOpen_compl.measurableSet)]
  have he : γ.circleMap ⁻¹' (f ⁻¹' Kᶜ) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro t ht
    have hm : γ.circleMap t ∈ g.flow.orbit γ.point := by
      rw [← γ.range_circleMap]; exact ⟨t,rfl⟩
    obtain ⟨s,hs'⟩ := hm
    exact ht (hs' ▸ hs s)
  rw [he,measure_empty]


/-- Removing repetitions preserves the orientation and the time average. -/
theorem primitive_probability {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y]
    [BorelSpace Y] [T2Space Y] [SecondCountableTopology Y] [CompactSpace Y]
    {φ : Flow ℝ Y} (γ : φ.PeriodicTrajectory) :
    orbitProbability γ.primitive = orbitProbability γ := by
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  let H := f.toContinuousMap
  change (∫ y, H y ∂(orbitProbability γ.primitive : Measure Y)) =
    ∫ y, H y ∂(orbitProbability γ : Measure Y)
  rw [integral_orbitProbability,integral_orbitProbability,γ.point_primitive]
  let F := fun t ↦ H (φ t γ.point)
  have hc : Continuous F := H.continuous.comp (φ.continuous continuous_id continuous_const)
  have hp : Function.Periodic F γ.primitive.period :=
    fun t ↦ by simpa only [Flow.PeriodicTrajectory.point_primitive,F]
      using congrArg H (γ.primitive.periodic t)
  obtain ⟨n,hn⟩ := (φ.apply_eq_self_iff_exists_zsmul γ.exists_apply_ne).mp γ.apply_period
  rw [← γ.period_primitive] at hn
  have hi := hp.intervalIntegral_add_zsmul_eq n 0 (fun _ _ ↦ hc.intervalIntegrable _ _)
  simp only [zero_add,hn,zsmul_eq_mul] at hi
  change (∫ t in (0:ℝ)..γ.primitive.period, F t) / γ.primitive.period =
    (∫ t in (0:ℝ)..γ.period, F t) / γ.period
  rw [hi,div_eq_div_iff γ.primitive.period_pos.ne' γ.period_pos.ne', ← hn, zsmul_eq_mul]
  ring

variable [SecondCountableTopology M]

/-- The geometric image is the trace on the base, not the oriented orbit. -/
theorem distinct_even (m : P) (hm : m.map g.reverse = m) (hp : m ∈ oriented g) :
    ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      (∀ n, (γ n).period = g.flow.minimalPeriod (γ n).point) ∧
      Function.Injective (fun n ↦ g.base '' g.flow.orbit (γ n).point) ∧
      Tendsto (fun n ↦ orbitProbability (γ n)) atTop (𝓝 m) := by
  let _ := g.sphereSecondCountable
  obtain ⟨p,hs,hl⟩ := mem_closure_iff_seq_limit.mp hp
  choose γ hγ using hs
  have ht : Tendsto (fun n ↦ orbitProbability (γ n)) atTop (𝓝 m) :=
    hl.congr' (Eventually.of_forall fun n ↦ (hγ n).symm)
  let A := fun n ↦ g.base '' g.flow.orbit (γ n).point
  have he (i : ℕ) : ∀ᶠ n in atTop, A n ≠ A i := by
    let K := g.flow.orbit (γ i).point
    have hK : IsClosed K := by
      change IsClosed (g.flow.orbit (γ i).point)
      rw [← (γ i).range_circleMap]
      exact (isCompact_range (γ i).continuous_circleMap).isClosed
    have hpos (f : g.Sphere → g.Sphere) (hf : Continuous f) (he : m.map f = m) :
        ∀ᶠ n in atTop, 0 < (((orbitProbability (γ n)).map f : P) : Measure g.Sphere) Kᶜ := by
      have hu := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht hf
      rw [he] at hu
      have hl' := ProbabilityMeasure.le_liminf_measure_open_of_tendsto hu hK.isOpen_compl
      exact eventually_lt_of_lt_liminf ((positive_complement g m hm (γ i)).trans_le hl')
    filter_upwards [hpos id continuous_id (ProbabilityMeasure.toMeasure_injective Measure.map_id),
      hpos g.reverse g.reverse.continuous hm] with n h₁ h₂ hn
    obtain ⟨s,h|h⟩ := SmoothMetric.orbit_of_trace_subset (γ n).point (γ i) hn.subset
    · apply h₁.ne'
      apply misses_complement g _ hK continuous_id
      intro t
      exact ⟨t+s,by change g.flow (t+s) _ = g.flow t _; rw [g.flow.map_add,h]⟩
    · apply h₂.ne'
      apply misses_complement g _ hK g.reverse.continuous
      intro t
      exact ⟨-t+s,by
        change g.flow (-t+s) _ = g.reverse (g.flow t _)
        rw [g.flow.map_add,h,g.flow_reverse,neg_neg]⟩
  obtain ⟨k,hk,h'⟩ := injective_subsequence_of_escape A he
  refine ⟨fun n ↦ (γ (k n)).primitive,?_,?_,?_⟩
  · simp
  · simp only [Flow.PeriodicTrajectory.point_primitive]
    exact h'
  · simp only [primitive_probability]
    exact ht.comp hk.tendsto_atTop

end Grassmannian.Optimization

