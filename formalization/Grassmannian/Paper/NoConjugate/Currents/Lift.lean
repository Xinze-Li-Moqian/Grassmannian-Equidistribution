module

public import Grassmannian.Paper.NoConjugate.Currents.Probability
public import Grassmannian.Paper.NoConjugate.LengthComparison.Proof
public import Grassmannian.Paper.NoConjugate.MinimizingGeodesics.Proof
public import Grassmannian.Paper.NoConjugate.Currents.OrbitalCurrent
public import Grassmannian.Paper.NoConjugate.Currents.OrientationCoverCurveDensity
public import Grassmannian.Paper.NoConjugate.Currents.OrbitHull
import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Measure.Prokhorov

import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real

public noncomputable section

open Filter MeasureTheory Module Set
open scoped CompactlySupported ContDiff ENNReal Manifold NNReal TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

local notation "Ends" => {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {k : SmoothMetric B M} {o : M}

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem symmetrizedOrbit_primitive (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    symmetrizedOrbit g.reverse γ.primitive = symmetrizedOrbit g.reverse γ := by
  suffices orbitProbability γ.primitive = orbitProbability γ by
    rw [symmetrizedOrbit, symmetrizedOrbit, this]
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro F
  change (∫ z, F.toContinuousMap z ∂(orbitProbability γ.primitive : Measure (UnitSphere g))) =
    ∫ z, F.toContinuousMap z ∂(orbitProbability γ : Measure (UnitSphere g))
  rw [integral_orbitProbability, integral_orbitProbability]
  let f := fun t : ℝ ↦ F (g.flow t γ.point)
  have hp : Function.Periodic f γ.primitive.period := fun t ↦ by
    exact congrArg F (by simpa only [Flow.PeriodicTrajectory.point_primitive] using γ.primitive.periodic t)
  obtain ⟨n, hn⟩ := AddSubgroup.mem_zmultiples_iff.mp γ.period_mem_zmultiples_period_primitive
  have hT : (n : ℝ) * γ.primitive.period = γ.period := by simpa [zsmul_eq_mul] using hn
  have hn0 : (n : ℝ) ≠ 0 := fun h ↦ γ.period_pos.ne' (by simpa [h] using hT.symm)
  have hf : Continuous f :=
    F.continuous.comp (g.flow.continuous continuous_id continuous_const)
  have hi := hp.intervalIntegral_add_zsmul_eq n 0
    (fun a b ↦ hf.intervalIntegrable _ _)
  simp only [zero_add, zsmul_eq_mul] at hi
  rw [hT] at hi
  simp only [Flow.PeriodicTrajectory.point_primitive]
  change (∫ t in (0 : ℝ)..γ.primitive.period, f t) / γ.primitive.period =
    (∫ t in (0 : ℝ)..γ.period, f t) / γ.period
  rw [hi, ← hT]
  field_simp [hn0, γ.primitive.period_pos.ne']

private theorem orbital_representation (Q : CurrentDiskModel k o) (g : SmoothMetric B M)
    (hg : NoConjugatePoints g) {δ : FundamentalGroup M o} {α : Measure Ends}
    (hα : (closedCurveCurrent k o Q.boundary).1 δ α) :
    ∃ (γ : MarkedOrbit g) (a : ℝ≥0), 0 < a ∧
      (endpointCurrent g Q.p Q.hp).2.2
        (a • (symmetrizedOrbit g.reverse γ.primitive).toFiniteMeasure) α := by
  have hδ : δ ≠ 1 := by
    obtain ⟨b, n, x, y, hxy, ⟨hb, hprim⟩, hn, hp, _, _, _⟩ := hα
    intro h
    have he : b ^ n = 1 := by simpa [h] using hp
    have hpow : b ^ (n + 1) = b := by rw [pow_succ, he, one_mul]
    exact (Nat.ne_of_gt (Nat.succ_lt_succ hn)) (hprim b (n + 1) hpow)
  obtain ⟨γ, hγ, _⟩ := classMinimizer g δ hδ
  refine ⟨γ, Real.toNNReal γ.period, Real.toNNReal_pos.mpr γ.period_pos, ?_⟩
  rw [symmetrizedOrbit_primitive]
  exact orbitalCurrent g k hg o Q.e Q.p Q.hp Q.proj_eq Q.distance_eq
    Q.deck Q.boundary Q.deck_disk Q.deck_boundary γ α ⟨δ, Or.inl hγ, hα⟩

private theorem scaled_orbit_mixture (Q : CurrentDiskModel k o) (g : SmoothMetric B M)
    (hg : NoConjugatePoints g) {N : ℕ} (δ : Fin (N + 1) → FundamentalGroup M o)
    (σ : Fin (N + 1) → Measure Ends) (w : Fin (N + 1) → ℝ≥0) (hw : ∀ i, 0 < w i)
    (hσ : ∀ i, (closedCurveCurrent k o Q.boundary).1 (δ i) (σ i)) :
    ∃ (m : ProbabilityMeasure (UnitSphere g)) (β : (geodesicCurrents Q.action).1) (b : ℝ≥0),
      m ∈ g.orbitHull ∧ 0 < b ∧ (endpointCurrent g Q.p Q.hp).2.2 m.toFiniteMeasure β.val ∧
        (∑ i, (w i : ℝ≥0∞) • σ i) = (b : ℝ≥0∞) • β.val := by
  classical
  choose γ a ha hrep using (fun i ↦ orbital_representation Q g hg (hσ i))
  let c (i : Fin (N + 1)) := w i * a i
  let b := ∑ i, c i
  have hc (i) : 0 < c i := mul_pos (hw i) (ha i)
  have hb : 0 < b := Finset.sum_pos (fun i _ ↦ hc i) Finset.univ_nonempty
  have hbcoe : 0 < (b : ℝ) := NNReal.coe_pos.mpr hb
  let p i := symmetrizedOrbit g.reverse (γ i).primitive
  let m := weightedProbability Finset.univ (fun i ↦ (c i : ℝ))
    (fun i _ ↦ (NNReal.coe_pos.mpr (hc i)).le) (by simpa [b] using hbcoe) p
  have hm : m ∈ g.orbitHull := by
    apply subset_closure
    refine ⟨N, fun i ↦ (γ i).primitive, fun i ↦ (c i : ℝ),
      fun i ↦ NNReal.coe_pos.mpr (hc i), fun i ↦ ?_, rfl⟩
    simp [Flow.PeriodicTrajectory.period_primitive, Flow.PeriodicTrajectory.point_primitive]
  let S : FiniteMeasure (UnitSphere g) := ∑ i, c i • (p i).toFiniteMeasure
  let mixture := ∑ i, (w i : ℝ≥0∞) • σ i
  have hS : (endpointCurrent g Q.p Q.hp).2.2 S mixture := by
    apply Q.endpointCurrent_fin_sum g hg
    intro i
    simpa only [c, p, mul_smul] using endpointCurrent_smul Q g _ _ (w i) (hrep i)
  have hSm : b⁻¹ • S = m.toFiniteMeasure := by
    apply FiniteMeasure.toMeasure_injective
    have hsum (I : Finset (Fin (N + 1))) :
        ((∑ i ∈ I, c i • (p i).toFiniteMeasure : FiniteMeasure (UnitSphere g)) :
          Measure (UnitSphere g)) = ∑ i ∈ I, (c i : ℝ≥0∞) • (p i : Measure (UnitSphere g)) := by
      induction I using Finset.induction_on with
      | empty => rfl
      | insert i I hi ih =>
        rw [Finset.sum_insert hi, Finset.sum_insert hi]
        change ((c i • (p i).toFiniteMeasure : FiniteMeasure (UnitSphere g)) :
          Measure (UnitSphere g)) + _ = _
        rw [ih, FiniteMeasure.toMeasure_smul]
        rfl
    rw [FiniteMeasure.toMeasure_smul, show (S : Measure (UnitSphere g)) = _ from hsum _,
      Finset.smul_sum]
    change _ = ∑ i, ENNReal.ofReal ((c i : ℝ) / ∑ j, (c j : ℝ)) • (p i : Measure (UnitSphere g))
    apply Finset.sum_congr rfl
    intro i _
    calc
      _ = ((b⁻¹ * c i : ℝ≥0) : ℝ≥0∞) • (p i : Measure (UnitSphere g)) := by
        have hcoeff (x y : ℝ≥0) (μ : Measure (UnitSphere g)) :
            x • ((y : ℝ≥0∞) • μ) = ((x * y : ℝ≥0) : ℝ≥0∞) • μ := by
          calc
            _ = (x : ℝ≥0∞) • ((y : ℝ≥0∞) • μ) := rfl
            _ = _ := by rw [ENNReal.coe_mul, mul_smul]
        exact hcoeff b⁻¹ (c i) (p i)
      _ = _ := by
        congr 1
        rw [← NNReal.coe_sum, show ∑ i, c i = b from rfl, ← NNReal.coe_div,
          ENNReal.ofReal_coe_nnreal, div_eq_mul_inv, mul_comm]
  have hnormalize := endpointCurrent_smul Q g _ _ b⁻¹ hS
  rw [hSm] at hnormalize
  have hrad := (endpointCurrentRadon g k hg o Q.e Q.p Q.hp Q.proj_eq Q.distance_eq
    Q.deck Q.boundary Q.action Q.deck_disk Q.deck_boundary Q.action_eq).2
    m.toFiniteMeasure hnormalize.2.1 hnormalize.2.2.1
  refine ⟨m, ⟨_, hrad.2 _ hnormalize⟩, b, hm, hb, hnormalize, ?_⟩
  change mixture = (b : ℝ≥0∞) • (((b⁻¹ : ℝ≥0) : ℝ≥0∞) • mixture)
  rw [← mul_smul, ← ENNReal.coe_mul, mul_inv_cancel₀ hb.ne', ENNReal.coe_one, one_smul]

private theorem test_pos (μ : Measure Ends) [μ.Regular] (hm : μ ≠ 0) :
    ∃ f : Ends →C_c ℝ, (∀ x, 0 ≤ f x) ∧ 0 < ∫ x, f x ∂μ := by
  let _ := KleinCover.ends_locallyCompact
  by_contra! h
  apply hm
  apply Measure.ext_of_integral_eq_on_compactlySupported
  intro f
  have hpos (g : Ends →C_c ℝ) (hg : ∀ x, 0 ≤ g x) :
      (∫ x, g x ∂μ) = 0 := le_antisymm (h g hg) (integral_nonneg hg)
  let af : Ends →C_c ℝ :=
    { toFun := fun x ↦ |f x|
      continuous_toFun := f.continuous.abs
      hasCompactSupport' := f.hasCompactSupport.comp_left (abs_zero : |(0 : ℝ)| = 0) }
  have hn : (∫ x, |f x| ∂μ) = 0 := hpos af (fun x ↦ abs_nonneg (f x))
  simp only [integral_zero_measure]
  have hnorm : ‖∫ x, f x ∂μ‖ ≤ ∫ x, ‖f x‖ ∂μ := norm_integral_le_integral_norm _
  rw [show (∫ x, ‖f x‖ ∂μ) = 0 by simpa only [Real.norm_eq_abs] using hn] at hnorm
  exact norm_eq_zero.mp (le_antisymm hnorm (norm_nonneg _))

/-- After normalizing by its length, a nonzero current approximated by finite positive
combinations of counting currents is represented by an orbital-hull probability. -/
theorem CurrentDiskModel.liftCurrent_of_curveDensity (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (D : Q.Domain)
    (α C : (geodesicCurrents Q.action).1) (hα : α.val ≠ 0)
    (hC : liouvilleCurrent g Q.p Q.hp C.val)
    (happrox : letI := (geodesicCurrents Q.action).2
      ∃ (N : ℕ → ℕ) (w : ∀ n, Fin (N n + 1) → ℝ≥0)
        (δ : ∀ n, Fin (N n + 1) → FundamentalGroup M o) (σ : ∀ n, Fin (N n + 1) → Measure Ends),
        (∀ n i, 0 < w n i) ∧ (∀ n i, (closedCurveCurrent k o Q.boundary).1 (δ n i) (σ n i)) ∧
          Tendsto (fun n ↦ ∑ i, (w n i : ℝ≥0∞) • σ n i) atTop (𝓝 α.val)) :
    0 < currentLength g Q.p Q.hp Q.action D α C hC ∧
      ∃ m ∈ g.orbitHull, ∃ β : (geodesicCurrents Q.action).1,
        (endpointCurrent g Q.p Q.hp).2.2 m.toFiniteMeasure β.val ∧
          α.val = ENNReal.ofReal (currentLength g Q.p Q.hp Q.action D α C hC) • β.val := by
  classical
  let _ := (geodesicCurrents Q.action).2
  let _ := KleinCover.ends_locallyCompact
  obtain ⟨N, w, δ, σ, hw, hσ, ht⟩ := happrox
  choose m β a hm ha hβ hscale using fun n ↦ scaled_orbit_mixture Q g hg (δ n) (σ n) (w n) (hw n) (hσ n)
  have hc : IsCompact g.orbitHull := isClosed_closure.isCompact
  obtain ⟨p, hp, j, hj, hlim⟩ := hc.tendsto_subseq hm
  obtain ⟨hpR, hpF⟩ := g.orbitHull_invariant hp
  obtain ⟨τ, hτ⟩ := Q.exists_endpointCurrent g hg p.toFiniteMeasure
    (congrArg ProbabilityMeasure.toFiniteMeasure hpR)
    (fun t ↦ congrArg ProbabilityMeasure.toFiniteMeasure (hpF t))
  have hτlen := Q.currentLength_eq_one g hg D τ C p hτ hC
  have hτ0 : τ.val ≠ 0 := by
    intro h
    change (Real.pi / 2) * ((τ.val.prod C.val) D.val).toReal = 1 at hτlen
    simp [h] at hτlen
  have hβlim := Q.tendsto_endpointCurrent g hg (m ∘ j) p hlim (fun n ↦ (β (j n)).val)
    τ.val (fun n ↦ hβ (j n)) hτ
  have _ := τ.property.1
  have _ := α.property.1
  obtain ⟨f, hf, hfp⟩ := test_pos τ.val hτ0
  obtain ⟨e, he, hep⟩ := test_pos α.val hα
  let ψ := f + e
  have hpos (μ : Measure Ends) [μ.Regular] (u v : Ends →C_c ℝ) (hv : ∀ x, 0 ≤ v x)
      (hu : 0 < ∫ x, u x ∂μ) : 0 < ∫ x, (u + v) x ∂μ := by
    change 0 < ∫ x, u x + v x ∂μ
    have hiu : Integrable (fun x ↦ u x) μ :=
      u.continuous.integrable_of_hasCompactSupport u.hasCompactSupport
    have hiv : Integrable (fun x ↦ v x) μ :=
      v.continuous.integrable_of_hasCompactSupport v.hasCompactSupport
    rw [integral_add hiu hiv]
    have hnon : 0 ≤ ∫ x, v x ∂μ := integral_nonneg (fun x ↦ hv x)
    linarith
  have hτpos : 0 < ∫ x, ψ x ∂τ.val := hpos τ.val _ _ he hfp
  have hαpos : 0 < ∫ x, ψ x ∂α.val := by
    rw [show ψ = e + f from add_comm _ _]
    exact hpos α.val _ _ hf hep
  let b (n : ℕ) : ℝ≥0 := a (j n)
  have hseq : Tendsto (fun n ↦ (b n : ℝ≥0∞) • (β (j n)).val) atTop (𝓝 α.val) := by
    have hs : Tendsto (fun n ↦ ∑ i, (w (j n) i : ℝ≥0∞) • σ (j n) i) atTop (𝓝 α.val) :=
      ht.comp hj.tendsto_atTop
    simpa only [hscale, b] using hs
  let L := (∫ x, ψ x ∂α.val) / (∫ x, ψ x ∂τ.val)
  have hL : 0 < L := div_pos hαpos hτpos
  have hb : Tendsto (fun n ↦ (b n : ℝ)) atTop (𝓝 L) := by
    have hnum := Q.tendsto_test hseq ψ
    have hden := Q.tendsto_test hβlim ψ
    apply (hnum.div hden hτpos.ne').congr'
    filter_upwards [hden.eventually_ne hτpos.ne'] with n hn
    change (∫ x, ψ x ∂((b n : ℝ≥0∞) • (β (j n)).val)) /
      (∫ x, ψ x ∂(β (j n)).val) = (b n : ℝ)
    rw [integral_smul_measure, ENNReal.coe_toReal, smul_eq_mul, mul_div_cancel_right₀ _ hn]
  have heq : α.val = (Real.toNNReal L : ℝ≥0∞) • τ.val := by
    have _ : ((Real.toNNReal L : ℝ≥0∞) • τ.val).Regular :=
      τ.property.1.smul ENNReal.coe_ne_top
    apply Measure.ext_of_integral_eq_on_compactlySupported
    intro F
    have hprod := hb.mul (Q.tendsto_test hβlim F)
    simp only [integral_smul_measure, ENNReal.coe_toReal, Real.coe_toNNReal _ hL.le, smul_eq_mul]
    apply tendsto_nhds_unique _ hprod
    simpa only [integral_smul_measure, ENNReal.coe_toReal, smul_eq_mul] using
      Q.tendsto_test hseq F
  have hlen := Q.currentLength_smul g D τ C hC (Real.toNNReal L) α heq
  rw [hτlen, mul_one, Real.coe_toNNReal _ hL.le] at hlen
  refine ⟨hlen.symm ▸ hL, p, hp, τ, hτ, ?_⟩
  simpa only [hlen, ENNReal.ofReal] using heq

/-- Lemma 5.15. A nonzero current has positive length and its normalization is
the endpoint current of a probability in the closed orbital hull. -/
theorem CurrentDiskModel.liftCurrent (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (D : Q.Domain)
    (α C : (geodesicCurrents Q.action).1) (hα : α.val ≠ 0)
    (hC : liouvilleCurrent g Q.p Q.hp C.val) :
    0 < currentLength g Q.p Q.hp Q.action D α C hC ∧
      ∃ m ∈ g.orbitHull, ∃ β : (geodesicCurrents Q.action).1,
        (endpointCurrent g Q.p Q.hp).2.2 m.toFiniteMeasure β.val ∧
          α.val = ENNReal.ofReal (currentLength g Q.p Q.hp Q.action D α C hC) • β.val :=
  Q.liftCurrent_of_curveDensity g hg D α C hα hC (Q.curveDensity α)

end Grassmannian.Surfaces
