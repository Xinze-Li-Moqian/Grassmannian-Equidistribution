import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Paper.Theorem_1_3.Alternative.MixtureTests
import Grassmannian.Geometry.Liouville.SegmentAverage
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.Topology.Metrizable.Urysohn

/-! # Passing from projected equidistribution to positive nondegenerate orbit sums

All trajectories belong to one fixed metric. Approximate each marked
trajectory, retaining the marked time as a coordinate. For each prefix
choose a common accuracy in the weak topology of base probabilities.
This choice precedes the choice of the continuous test.
-/

noncomputable section

open Filter MeasureTheory Set Module Real TopologicalSpace
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric TauCeti.MetricCInfty

namespace Grassmannian.Surfaces.Alternative

/-- We may also require the index used in row n to be at least n. -/
private theorem chooseDiagonal {X : Type*} [TopologicalSpace X] [MetrizableSpace X]
    {x : X} {a : ℕ → X} {b : ℕ → ℕ → X}
    (ha : Tendsto a atTop (𝓝 x)) (hb : ∀ n, Tendsto (b n) atTop (𝓝 (a n))) :
    ∃ k : ℕ → ℕ, Tendsto k atTop atTop ∧ Tendsto (fun n ↦ b n (k n)) atTop (𝓝 x) := by
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have h (n : ℕ) : ∃ i, n ≤ i ∧ dist (a n) (b n i) < 1 / ((n : ℝ) + 1) := by
    obtain ⟨i, hi, hd⟩ := ((eventually_ge_atTop n).and
      (Metric.tendsto_nhds.mp (hb n) (1 / ((n : ℝ) + 1)) (by positivity))).exists
    exact ⟨i, hi, by rwa [dist_comm]⟩
  choose k hk hd using h
  refine ⟨k, tendsto_atTop_mono hk tendsto_id, ha.congr_dist ?_⟩
  exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ (hd n).le)
    tendsto_one_div_add_atTop_nhds_zero_nat

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] {g : SmoothMetric B M}

/-- Recover the unnormalized arclength integral by multiplying the
continuous segment average by the marked time. -/
private theorem arclength_tendsto (g : SmoothMetric B M) (H : C(M, ℝ))
    (γ : g.flow.PeriodicTrajectory) (δ : ℕ → g.flow.PeriodicTrajectory)
    (hd : Tendsto (fun n ↦ ((δ n).point, (δ n).period)) atTop (𝓝 (γ.point, γ.period))) :
    Tendsto (fun n ↦ ∫ t in (0 : ℝ)..(δ n).period, H (g.base (g.flow t (δ n).point)))
      atTop (𝓝 (∫ t in (0 : ℝ)..γ.period, H (g.base (g.flow t γ.point)))) := by
  have hp : Tendsto (fun n ↦ (g, g.radial g (δ n).point, (δ n).period)) atTop
      (𝓝 (g, g.radial g γ.point, γ.period)) :=
    tendsto_const_nhds.prodMk_nhds
      ((((g.radial g).continuous.tendsto _).comp hd.fst_nhds).prodMk_nhds hd.snd_nhds)
  have he (β : g.flow.PeriodicTrajectory) :
      g.segmentAverage H (g, g.radial g β.point, β.period) * β.period =
        ∫ t in (0 : ℝ)..β.period, H (g.base (g.flow t β.point)) := by
    rw [g.segmentAverage_eq H g β.point β.period_pos, div_mul_cancel₀ _ β.period_pos.ne']
  simpa only [Function.comp_apply, he] using
    (((g.continuous_segmentAverage H).tendsto _).comp hp).mul hd.snd_nhds

variable [MeasurableSpace M] [BorelSpace M]

private def baseBlock (g : SmoothMetric B M) {k : ℕ}
    (γ : Fin (k + 1) → g.flow.PeriodicTrajectory) : ProbabilityMeasure M :=
  (orbitBlock g γ (fun _ ↦ 1) (fun _ ↦ zero_lt_one)).map g.base

private theorem integral_baseBlock (g : SmoothMetric B M) {k : ℕ}
    (γ : Fin (k + 1) → g.flow.PeriodicTrajectory) (H : C(M, ℝ)) :
    (∫ x, H x ∂(baseBlock g γ).toMeasure) =
      (∑ i, ∫ t in (0 : ℝ)..(γ i).period, H (g.base (g.flow t (γ i).point))) /
        (∑ i, (γ i).period) := by
  simpa only [baseBlock, one_mul] using
    orbitBlock_integral_base g γ (fun _ ↦ 1) (fun _ ↦ zero_lt_one) H

private theorem baseBlock_tendsto (g : SmoothMetric B M) {k : ℕ}
    (γ : Fin (k + 1) → g.flow.PeriodicTrajectory)
    (δ : Fin (k + 1) → ℕ → g.flow.PeriodicTrajectory)
    (hd : ∀ i, Tendsto (fun n ↦ ((δ i n).point, (δ i n).period)) atTop
      (𝓝 ((γ i).point, (γ i).period))) :
    Tendsto (fun n ↦ baseBlock g (fun i ↦ δ i n)) atTop (𝓝 (baseBlock g γ)) := by
  apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
  intro F
  let H := F.toContinuousMap
  change Tendsto (fun n ↦ ∫ x, H x ∂(baseBlock g (fun i ↦ δ i n)).toMeasure)
    atTop (𝓝 (∫ x, H x ∂(baseBlock g γ).toMeasure))
  simp_rw [integral_baseBlock]
  exact (tendsto_finsetSum Finset.univ fun i _ ↦
    arclength_tendsto g H (γ i) (δ i) (hd i)).div
    (tendsto_finsetSum Finset.univ fun i _ ↦ (hd i).snd_nhds)
    (Finset.sum_pos (fun i _ ↦ (γ i).period_pos) Finset.univ_nonempty).ne'

variable [Nonempty M]

/-- Arbitrary positive arclength weights are rescaled by a common factor
in each block, making the total mass *exactly* the contact volume. -/
theorem ProjectedRegularMixtures.smoothPositiveOrbitSums (h : ProjectedRegularMixtures g) :
    SmoothPositiveOrbitSums g := by
  obtain ⟨N, γ, w, hw, hnd, he⟩ := h
  let A := (g.area : Measure M).real univ
  have hA : 0 < A := by
    have := g.area_open_pos
    exact ENNReal.toReal_pos (isOpen_univ.measure_ne_zero (g.area : Measure M) univ_nonempty)
      (measure_ne_top _ _)
  let V := 2 * π * A
  have hV : 0 < V := by unfold V; positivity
  let L (n : ℕ) := ∑ i, w n i * (γ n i).period
  have hL (n : ℕ) : 0 < L n := Finset.sum_pos
    (fun i _ ↦ mul_pos (hw n i) (γ n i).period_pos) Finset.univ_nonempty
  refine ⟨N, γ, fun n i ↦ V / L n * w n i,
    fun n i ↦ mul_pos (div_pos hV (hL n)) (hw n i), hnd, ?_⟩
  intro f hf
  let H : C(M, ℝ) := ⟨f, hf.continuous⟩
  have ht := (he H).const_mul V
  have hlim : V * (∫ x, H x ∂(g.areaProbability : Measure M)) =
      2 * π * ∫ x, f x ∂(g.area : Measure M) := by
    rw [g.integral_areaProbability, average_eq, smul_eq_mul, ← div_eq_inv_mul]
    change 2 * π * A * ((∫ x, f x ∂(g.area : Measure M)) / A) = _
    rw [mul_assoc, mul_div_cancel₀ _ hA.ne']
  rw [hlim] at ht
  refine ht.congr fun n ↦ ?_
  simp only [mul_assoc, ← Finset.mul_sum]
  exact (show V * ((∑ i, w n i * ∫ t in (0 : ℝ)..(γ n i).period,
      f (g.base (g.flow t (γ n i).point))) / L n) =
    V / L n * (∑ i, w n i * ∫ t in (0 : ℝ)..(γ n i).period,
      f (g.base (g.flow t (γ n i).point))) from by ring)

theorem projectedRegularMixtures_iff_smoothPositiveOrbitSums :
    ProjectedRegularMixtures g ↔ SmoothPositiveOrbitSums g :=
  ⟨ProjectedRegularMixtures.smoothPositiveOrbitSums,
    SmoothPositiveOrbitSums.projectedRegularMixtures⟩

variable [SecondCountableTopology M]

/-- Row n contributes precisely n+1 trajectories. For every fixed j the
j-th marked trajectory in these rows tends to the j-th input mark, in
both phase and time. No compatibility of distinct rows is needed. -/
theorem MarkedApproximation.projectedUnitBlocks (ha : MarkedApproximation g)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (he : ProjectedEquidistributed γ g.base g.areaProbability) :
    ∃ β : ℕ → ℕ → g.flow.PeriodicTrajectory,
      (∀ n j, g.NondegenerateReturn (β n j).point (β n j).period) ∧
      (∀ j, Tendsto (fun n ↦ ((β n j).point, (β n j).period)) atTop
        (𝓝 ((γ j).point, (γ j).period))) ∧
      ∀ H : C(M, ℝ), Tendsto (fun n ↦
        (∑ i : Fin (n + 1), ∫ t in (0 : ℝ)..(β n i.val).period,
          H (g.base (g.flow t (β n i.val).point))) /
          (∑ i : Fin (n + 1), (β n i.val).period))
        atTop (𝓝 (∫ x, H x ∂(g.areaProbability : Measure M))) := by
  choose δ hnd hd using fun j ↦ ha.sequence (γ j).point (γ j).period_pos (γ j).apply_period
  let a (n : ℕ) := baseBlock g (fun i : Fin (n + 1) ↦ γ i.val)
  let b (n k : ℕ) := baseBlock g (fun i : Fin (n + 1) ↦ δ i.val k)
  have h₁ : Tendsto a atTop (𝓝 g.areaProbability) := by
    apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
    intro F
    refine (he F.toContinuousMap).congr fun n ↦ ?_
    simp only [← Fin.sum_univ_eq_sum_range]
    exact (integral_baseBlock g (fun i : Fin (n + 1) ↦ γ i.val) F.toContinuousMap).symm
  have h₂ (n : ℕ) : Tendsto (b n) atTop (𝓝 (a n)) :=
    baseBlock_tendsto g (fun i : Fin (n + 1) ↦ γ i.val) (fun i ↦ δ i.val)
      (fun i ↦ hd i.val)
  obtain ⟨k, hk, ht⟩ := chooseDiagonal h₁ h₂
  refine ⟨fun n j ↦ δ j (k n), fun n j ↦ hnd j (k n), fun j ↦ (hd j).comp hk, fun H ↦ ?_⟩
  have hv := ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp ht
    (BoundedContinuousFunction.mkOfCompact H)
  exact hv.congr fun n ↦ integral_baseBlock g (fun i : Fin (n + 1) ↦ δ i.val (k n)) H

theorem MarkedApproximation.projectedRegularMixtures (ha : MarkedApproximation g)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (he : ProjectedEquidistributed γ g.base g.areaProbability) :
    ProjectedRegularMixtures g := by
  obtain ⟨β, hnd, _, hb⟩ := ha.projectedUnitBlocks γ he
  exact projectedRegularMixtures_of_unitBlocks g id (fun n i ↦ β n i.val)
    (fun n i ↦ hnd n i.val) hb

theorem MarkedApproximation.smoothPositiveOrbitSums (ha : MarkedApproximation g)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (he : ProjectedEquidistributed γ g.base g.areaProbability) :
    SmoothPositiveOrbitSums g :=
  (ha.projectedRegularMixtures γ he).smoothPositiveOrbitSums

#print axioms MarkedApproximation.projectedUnitBlocks
#print axioms MarkedApproximation.projectedRegularMixtures
#print axioms ProjectedRegularMixtures.smoothPositiveOrbitSums
#print axioms projectedRegularMixtures_iff_smoothPositiveOrbitSums
#print axioms MarkedApproximation.smoothPositiveOrbitSums

end Grassmannian.Surfaces.Alternative
