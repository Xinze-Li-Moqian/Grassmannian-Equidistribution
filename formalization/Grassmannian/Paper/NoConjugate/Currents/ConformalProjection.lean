module

public import Grassmannian.Paper.NoConjugate.LengthComparison.Proof
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.MeasureTheory.Measure.Prokhorov
public import Grassmannian.Paper.NoConjugate.Currents.OrbitHull
public import Grassmannian.Paper.NoConjugate.EulerCharacteristic
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.MeasureTheory.Probability.Parametric
import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection

import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real

public noncomputable section

open Bundle Filter MeasureTheory Module Set
open scoped CompactlySupported ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {k : SmoothMetric B M} {o : M}

local notation "Tests" => C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem speed_conformal (g : SmoothMetric B M) (f : Tests) (z : UnitSphere g) :
    Real.sqrt ((g.conformal f).inner z.val.proj z.val.snd z.val.snd) = Real.exp (f (g.base z)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hu : g.inner z.val.proj z.val.snd z.val.snd = 1 := by
    change inner ℝ z.val.snd z.val.snd = 1
    rw [real_inner_self_eq_norm_sq, z.property, one_pow]
  rw [g.conformal_inner, hu, mul_one, two_mul, Real.exp_add,
    Real.sqrt_mul_self (Real.exp_nonneg _)]
  rfl

private theorem conformal_length_bound (Q : CurrentDiskModel k o) (g : SmoothMetric B M)
    (f : Tests) (hg : NoConjugatePoints g) (hh : NoConjugatePoints (g.conformal f)) (D : Q.Domain)
    (α C : (geodesicCurrents Q.action).1) (m : ProbabilityMeasure (UnitSphere g))
    (hα : (endpointCurrent g Q.p Q.hp).2.2 m.toFiniteMeasure α.val)
    (hC : liouvilleCurrent (g.conformal f) Q.p Q.hp C.val) :
    currentLength (g.conformal f) Q.p Q.hp Q.action D α C hC ≤
      ∫ x, Real.exp (f x) ∂((m.map g.base : ProbabilityMeasure M) : Measure M) := by
  have h := Q.currentLength_le_speed g (g.conformal f) hg hh D α C m hα hC
  let F : C(M, ℝ) := ⟨fun x ↦ Real.exp (f x), Real.continuous_exp.comp f.contMDiff.continuous⟩
  change _ ≤ ∫ x, F x ∂((m.map g.base : ProbabilityMeasure M) : Measure M)
  rw [integral_map_probability]
  simpa only [F, ContinuousMap.coe_mk, speed_conformal g f] using h

/-- A normalized Liouville endpoint current and its area-scaled Crofton current. -/
theorem CurrentDiskModel.exists_liouvilleProbabilityCurrent (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) :
    ∃ α C : (geodesicCurrents Q.action).1,
      (endpointCurrent g Q.p Q.hp).2.2 g.liouville.toFiniteMeasure α.val ∧
      liouvilleCurrent g Q.p Q.hp C.val ∧ C.val = (g.area.mass : ℝ≥0∞) • α.val := by
  have ha := liouvilleMemAdmissible g
  obtain ⟨α, hα⟩ := Q.exists_endpointCurrent g hg g.liouville.toFiniteMeasure
    (congrArg ProbabilityMeasure.toFiniteMeasure ha.reversalInvariant)
    (fun t ↦ congrArg ProbabilityMeasure.toFiniteMeasure (ha.flowInvariant t))
  have hC := endpointCurrent_smul Q g _ α.val g.area.mass hα
  have hcur := (endpointCurrentRadon g k hg o Q.e Q.p Q.hp Q.proj_eq Q.distance_eq
    Q.deck Q.boundary Q.action Q.deck_disk Q.deck_boundary Q.action_eq).2
    (unnormalizedLiouville g) hC.2.1 hC.2.2.1
  exact ⟨α, ⟨_, hcur.2 _ hC⟩, hα, hC, rfl⟩

private def expSlope (x : ℝ) : ℝ := if x = 0 then 1 else (Real.exp x - 1) / x

private theorem continuous_expSlope : Continuous expSlope := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : x = 0
  · subst x
    rw [continuousAt_iff_punctured_nhds, show expSlope 0 = 1 by simp [expSlope]]
    have h := hasDerivAt_iff_tendsto_slope_zero.mp (Real.hasDerivAt_exp 0)
    simp only [zero_add, Real.exp_zero, smul_eq_mul] at h
    apply h.congr'
    filter_upwards [eventually_mem_nhdsWithin] with y hy
    have hy' : y ≠ 0 := hy
    simp [expSlope, hy', div_eq_inv_mul]
  · have he : expSlope =ᶠ[𝓝 x] fun y ↦ (Real.exp y - 1) / y := by
      filter_upwards [(isClosed_singleton (x := (0 : ℝ))).isOpen_compl.mem_nhds hx] with y hy
      have hy0 : y ≠ 0 := hy
      simp [expSlope, hy0]
    have hv : expSlope x = (Real.exp x - 1) / x := by simp [expSlope, hx]
    have ht : Tendsto (fun y ↦ (Real.exp y - 1) / y) (𝓝 x) (𝓝 ((Real.exp x - 1) / x)) :=
      (Real.continuous_exp.sub continuous_const).continuousAt.div continuous_id.continuousAt hx
    change Tendsto expSlope (𝓝 x) (𝓝 (expSlope x))
    rw [hv]
    exact ht.congr' he.symm

private theorem expSlope_mul {t : ℝ} (ht : t ≠ 0) (x : ℝ) :
    expSlope (t * x) * x = (Real.exp (t * x) - 1) / t := by
  by_cases hx : x = 0
  · simp [hx]
  · have he : expSlope (t * x) = (Real.exp (t * x) - 1) / (t * x) := by
      simp [expSlope, mul_ne_zero ht hx]
    rw [he]
    field_simp [ht, hx]

omit [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] in
private theorem exp_integral_tendsto (φ : M → ℝ) (hφ : Continuous φ)
    {t : ℕ → ℝ} (ht : Tendsto t atTop (𝓝 0))
    {m : ℕ → ProbabilityMeasure M} {p : ProbabilityMeasure M}
    (hm : Tendsto m atTop (𝓝 p)) :
    Tendsto (fun n ↦ ∫ x, Real.exp (t n * φ x) ∂(m n : Measure M)) atTop (𝓝 1) := by
  have h := Grassmannian.tendsto_integral_parametric ht
    (ProbabilityMeasure.toFiniteMeasure_continuous.continuousAt.tendsto.comp hm)
    ⟨fun q ↦ Real.exp (q.1 * φ q.2),
      Real.continuous_exp.comp (continuous_fst.mul (hφ.comp continuous_snd))⟩
  simpa [Function.comp_apply] using h

omit [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] in
private theorem exp_difference_tendsto (φ : M → ℝ) (hφ : Continuous φ)
    {t : ℕ → ℝ} (ht : Tendsto t atTop (𝓝 0)) (ht' : ∀ n, t n ≠ 0)
    {m : ℕ → ProbabilityMeasure M} {p : ProbabilityMeasure M}
    (hm : Tendsto m atTop (𝓝 p)) :
    Tendsto (fun n ↦ (∫ x, Real.exp (t n * φ x) ∂(m n : Measure M) - 1) / t n)
      atTop (𝓝 (∫ x, φ x ∂(p : Measure M))) := by
  have h := Grassmannian.tendsto_integral_parametric ht
    (ProbabilityMeasure.toFiniteMeasure_continuous.continuousAt.tendsto.comp hm)
    ⟨fun q ↦ expSlope (q.1 * φ q.2) * φ q.2,
      (continuous_expSlope.comp (continuous_fst.mul (hφ.comp continuous_snd))).mul
        (hφ.comp continuous_snd)⟩
  have hl : (∫ y, expSlope ((0 : ℝ) * φ y) * φ y ∂(p : Measure M)) =
      ∫ y, φ y ∂(p : Measure M) := by simp [expSlope]
  change Tendsto (fun n ↦ ∫ x, expSlope (t n * φ x) * φ x ∂(m n : Measure M)) atTop
    (𝓝 (∫ x, expSlope (0 * φ x) * φ x ∂(p : Measure M))) at h
  rw [hl] at h
  apply h.congr
  intro n
  simp only [expSlope_mul (ht' n)]
  have hi : Integrable (fun x ↦ Real.exp (t n * φ x)) (m n : Measure M) :=
    (Real.continuous_exp.comp (hφ.const_mul _)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  rw [integral_div, integral_sub hi (integrable_const _), integral_const, probReal_univ, one_smul]

/-- A positive conformal variation gives a supporting probability in the
orbital hull with the prescribed Liouville endpoint current. -/
theorem CurrentDiskModel.conformal_current_test (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (D : Q.Domain)
    (hg : (⟨g, g.mem_conformalClass_self⟩ : g.conformalClass) ∈
      interior {h : g.conformalClass | NoConjugatePoints h.val})
    (α C : (geodesicCurrents Q.action).1)
    (hα : (endpointCurrent g Q.p Q.hp).2.2 g.liouville.toFiniteMeasure α.val)
    (hC : liouvilleCurrent g Q.p Q.hp C.val)
    (liftCurrent : ∀ (β : (geodesicCurrents Q.action).1), β.val ≠ 0 →
      0 < currentLength g Q.p Q.hp Q.action D β C hC ∧
        ∃ m ∈ g.orbitHull, ∃ γ : (geodesicCurrents Q.action).1,
          (endpointCurrent g Q.p Q.hp).2.2 m.toFiniteMeasure γ.val ∧
          β.val = ENNReal.ofReal (currentLength g Q.p Q.hp Q.action D β C hC) • γ.val)
    (φ : Tests) :
    ∃ p ∈ g.orbitHull, (endpointCurrent g Q.p Q.hp).2.2 p.toFiniteMeasure α.val ∧
      (∫ x, φ x ∂(g.areaProbability : Measure M)) ≤
        ∫ x, φ x ∂((p.map g.base : ProbabilityMeasure M) : Measure M) := by
  let ray (t : ℝ) : g.conformalClass := ⟨g.conformal (t • φ), ⟨t • φ, rfl⟩⟩
  have hray : Continuous ray := g.continuous_conformalClass_ray φ
  have hzero : ray 0 = ⟨g, g.mem_conformalClass_self⟩ := Subtype.ext (by simp [ray])
  have hnc : NoConjugatePoints g := interior_subset hg
  have ht₀ := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
  have hev : ∀ᶠ n : ℕ in atTop, NoConjugatePoints (ray (1 / ((n : ℝ) + 1))).val := by
    have h := hray.continuousAt.tendsto.comp ht₀
    rw [hzero] at h
    exact (h.eventually (isOpen_interior.mem_nhds hg)).mono (fun n hn ↦ interior_subset hn)
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  let t (n : ℕ) := 1 / (((n + N : ℕ) : ℝ) + 1)
  have htp (n : ℕ) : 0 < t n := by simp only [t]; positivity
  have ht : Tendsto t atTop (𝓝 0) := ht₀.comp (tendsto_add_atTop_nat N)
  let h (n : ℕ) := (ray (t n)).val
  have hh (n : ℕ) : NoConjugatePoints (h n) := hN (n + N) (by omega)
  have hhlim : Tendsto h atTop (𝓝 g) := by
    have he := (continuous_subtypeVal.comp hray).continuousAt.tendsto.comp ht
    change Tendsto h atTop (𝓝 (ray 0).val) at he
    rwa [hzero] at he
  choose β K hβ hK _ using fun n ↦ Q.exists_liouvilleProbabilityCurrent (h n) (hh n)
  have hβlen (n : ℕ) := Q.currentLength_eq_one (h n) (hh n) D (β n) (K n)
    (h n).liouville (hβ n) (hK n)
  have hβne (n : ℕ) : (β n).val ≠ 0 := by
    intro he
    have hb := hβlen n
    change (Real.pi / 2) * (((β n).val.prod (K n).val) D.val).toReal = 1 at hb
    simp [he] at hb
  let b (n : ℕ) := currentLength g Q.p Q.hp Q.action D (β n) C hC
  have hL (n : ℕ) : ∃ (p : ProbabilityMeasure (UnitSphere g)) (γ : (geodesicCurrents Q.action).1),
      p ∈ g.orbitHull ∧ (endpointCurrent g Q.p Q.hp).2.2 p.toFiniteMeasure γ.val ∧
      (β n).val = ENNReal.ofReal (b n) • γ.val ∧ 0 < b n := by
    obtain ⟨hb, p, hp, γ, hγ, hscale⟩ := liftCurrent (β n) (hβne n)
    exact ⟨p, γ, hp, hγ, hscale, hb⟩
  choose p γ hp hγ hscale hb using hL
  obtain ⟨p₀, hp₀, j, hj, hlim⟩ := (isClosed_closure.isCompact : IsCompact g.orbitHull).tendsto_subseq hp
  let u (n : ℕ) := ∫ x, Real.exp (-(t (j n)) * φ x) ∂((h (j n)).areaProbability : Measure M)
  let v (n : ℕ) := ∫ x, Real.exp (t (j n) * φ x) ∂((p (j n)).map g.base : Measure M)
  have hu (n : ℕ) : b (j n) ≤ u n := by
    have hi : (h (j n)).conformal (-(t (j n) • φ)) = g := by
      change (g.conformal (t (j n) • φ)).conformal (-(t (j n) • φ)) = g
      rw [g.conformal_add, add_neg_cancel, g.conformal_zero]
    have h := conformal_length_bound Q (h (j n)) (-(t (j n) • φ)) (hh (j n))
      (hi.symm ▸ hnc) D (β (j n)) C (h (j n)).liouville (hβ (j n)) (hi.symm ▸ hC)
    simpa only [hi, u, b, Grassmannian.SmoothMetric.liouville_base,
      ContMDiffMap.coe_neg, Pi.neg_apply, ContMDiffMap.coe_smul, Pi.smul_apply, smul_eq_mul, neg_mul] using h
  have hv (n : ℕ) : 1 ≤ b (j n) * v n := by
    have hlo := conformal_length_bound Q g (t (j n) • φ) hnc (hh (j n)) D (γ (j n))
      (K (j n)) (p (j n)) (hγ (j n)) (hK (j n))
    have hscale' := Q.currentLength_smul (h (j n)) D (γ (j n)) (K (j n)) (hK (j n))
      (Real.toNNReal (b (j n))) (β (j n)) (hscale (j n))
    rw [hβlen, Real.coe_toNNReal _ (hb (j n)).le] at hscale'
    rw [hscale']
    exact mul_le_mul_of_nonneg_left (by
      simpa only [v, ContMDiffMap.coe_smul, Pi.smul_apply, smul_eq_mul] using hlo) (hb (j n)).le
  have htj : Tendsto (fun n ↦ t (j n)) atTop (𝓝 0) := ht.comp hj.tendsto_atTop
  have hag : Tendsto (fun n ↦ (h (j n)).areaProbability) atTop (𝓝 g.areaProbability) :=
    (Grassmannian.SmoothMetric.continuous_areaProbability B M).continuousAt.tendsto.comp
      (hhlim.comp hj.tendsto_atTop)
  have hpm : Tendsto (fun n ↦ (p (j n)).map g.base) atTop (𝓝 (p₀.map g.base)) :=
    (ProbabilityMeasure.continuous_map g.base.continuous).continuousAt.tendsto.comp hlim
  have hul : Tendsto u atTop (𝓝 1) := exp_integral_tendsto φ φ.contMDiff.continuous
    (by simpa using htj.neg) hag
  have hvl : Tendsto v atTop (𝓝 1) := exp_integral_tendsto φ φ.contMDiff.continuous htj hpm
  have hbl : Tendsto (b ∘ j) atTop (𝓝 1) := by
    have hlow : Tendsto (fun n ↦ 1 / v n) atTop (𝓝 (1 : ℝ)) := by
      have h := (tendsto_const_nhds (x := (1 : ℝ))).div hvl one_ne_zero
      change Tendsto (fun n ↦ 1 / v n) atTop (𝓝 ((1 : ℝ) / 1)) at h
      simpa only [div_one] using h
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow hul ?_ (Eventually.of_forall hu)
    filter_upwards [hvl.eventually (lt_mem_nhds one_pos)] with n hn
    exact (div_le_iff₀ hn).mpr (hv n)
  obtain ⟨hpR, hpF⟩ := g.orbitHull_invariant hp₀
  obtain ⟨γ₀, hγ₀⟩ := Q.exists_endpointCurrent g hnc p₀.toFiniteMeasure
    (congrArg ProbabilityMeasure.toFiniteMeasure hpR)
    (fun t ↦ congrArg ProbabilityMeasure.toFiniteMeasure (hpF t))
  have hγlim := Q.tendsto_endpointCurrent g hnc (p ∘ j) p₀ hlim
    (fun n ↦ (γ (j n)).val) γ₀.val (fun n ↦ hγ (j n)) hγ₀
  have hβlim := Q.tendsto_liouvilleProbabilityCurrent g h hnc hh hhlim
    (fun n ↦ (β n).val) α.val hβ hα
  have heq : γ₀.val = α.val := by
    let _ := KleinCover.ends_locallyCompact
    have _ := γ₀.property.1
    have _ := α.property.1
    apply Measure.ext_of_integral_eq_on_compactlySupported
    intro F
    have h1 := hbl.mul (Q.tendsto_test hγlim F)
    have h2 := (Q.tendsto_test hβlim F).comp hj.tendsto_atTop
    simp only [one_mul, Function.comp_apply] at h1
    simp only [hscale, integral_smul_measure, ENNReal.toReal_ofReal
      (hb _).le, smul_eq_mul] at h2
    exact tendsto_nhds_unique h1 h2
  refine ⟨p₀, hp₀, heq ▸ hγ₀, ?_⟩
  have hd₁ := exp_difference_tendsto φ φ.contMDiff.continuous
    (t := fun n ↦ -(t (j n))) (by simpa using htj.neg) (fun n ↦ neg_ne_zero.mpr (htp (j n)).ne') hag
  have hd₂ := exp_difference_tendsto φ φ.contMDiff.continuous htj (fun n ↦ (htp (j n)).ne') hpm
  have hright := hbl.mul hd₂
  simp only [one_mul] at hright
  apply le_of_tendsto_of_tendsto hd₁ hright
  refine Eventually.of_forall fun n ↦ ?_
  have h₁ := hu n
  have h₂ := hv n
  change (u n - 1) / -t (j n) ≤ b (j n) * ((v n - 1) / t (j n))
  rw [div_neg, ← neg_div, ← mul_div_assoc, div_le_div_iff_of_pos_right (htp (j n))]
  linarith

end Grassmannian.Surfaces
