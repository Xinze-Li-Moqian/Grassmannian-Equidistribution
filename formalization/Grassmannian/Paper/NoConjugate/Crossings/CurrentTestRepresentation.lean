module

public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.Geometry.GeodesicCurrents.EndpointCurrent
public import Grassmannian.Paper.NoConjugate.Currents.JointEndpointContinuity
public import Grassmannian.MeasureTheory.Disintegration.TransverseDisintegration
public import Grassmannian.Paper.NoConjugate.Currents.UniformHyperbolicTracking
public import Grassmannian.MeasureTheory.InvariantMeasures.WeakContinuity
public import Mathlib.Analysis.Calculus.BumpFunction.Basic
public import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped CompactlySupported ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

private abbrev Disk : Set ℂ := Metric.ball 0 1

private abbrev Endpoints : Type :=
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

private def poincareDist (z w : Disk) : ℝ :=
  2 * Real.arsinh
    (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))

private def poincareGromov (z w o : Disk) : ℝ :=
  (poincareDist z o + poincareDist w o - poincareDist z w) / 2

private def diskZero : Disk := ⟨0, by simp [Disk]⟩

private lemma norm_lt_one_of_disk (z : Disk) : ‖z.val‖ < 1 := by
  have hz : dist z.val 0 < 1 := z.property
  rwa [dist_zero_right] at hz

private lemma one_sub_sq_norm_pos (z : Disk) : 0 < 1 - ‖z.val‖ ^ 2 := by
  have hz : ‖z.val‖ < 1 := norm_lt_one_of_disk z
  nlinarith [norm_nonneg z.val]

private lemma poincareDist_nonneg (z w : Disk) : 0 ≤ poincareDist z w := by
  unfold poincareDist
  have harg :
      0 ≤ ‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) :=
    div_nonneg (norm_nonneg _) (Real.sqrt_nonneg _)
  exact mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr harg)

private lemma poincareDist_symm (z w : Disk) : poincareDist z w = poincareDist w z := by
  unfold poincareDist
  rw [norm_sub_rev, mul_comm (1 - ‖z.val‖ ^ 2)]

private lemma poincareDist_zero (z : Disk) :
    poincareDist diskZero z = 2 * Real.arsinh (‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2)) := by
  simp [poincareDist, diskZero]

private lemma poincareDist_zero_le (z : Disk) :
    poincareDist z diskZero ≤ 2 * Real.log 2 - Real.log (1 - ‖z.val‖ ^ 2) := by
  rw [poincareDist_symm, poincareDist_zero]
  have h1 : 0 < 1 - ‖z.val‖ ^ 2 := one_sub_sq_norm_pos z
  have hs : 0 < Real.sqrt (1 - ‖z.val‖ ^ 2) := Real.sqrt_pos.mpr h1
  set u := ‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2)
  have hu_sq : 1 + u ^ 2 = 1 / (1 - ‖z.val‖ ^ 2) := by
    rw [div_pow, Real.sq_sqrt h1.le]
    field_simp [h1.ne']
    ring
  have hsqrt : Real.sqrt (1 + u ^ 2) = 1 / Real.sqrt (1 - ‖z.val‖ ^ 2) := by
    rw [hu_sq, Real.sqrt_div zero_le_one, Real.sqrt_one]
  have harsinh : Real.arsinh u = Real.log ((‖z.val‖ + 1) / Real.sqrt (1 - ‖z.val‖ ^ 2)) := by
    rw [Real.arsinh, hsqrt]
    congr 1
    unfold u
    ring
  rw [harsinh]
  have hz : ‖z.val‖ < 1 := norm_lt_one_of_disk z
  have hnum : ‖z.val‖ + 1 ≤ 2 := by linarith
  have hnum_pos : 0 < ‖z.val‖ + 1 := by linarith [norm_nonneg z.val]
  have hle :
      (‖z.val‖ + 1) / Real.sqrt (1 - ‖z.val‖ ^ 2) ≤ 2 / Real.sqrt (1 - ‖z.val‖ ^ 2) :=
    div_le_div_of_nonneg_right hnum hs.le
  calc
    2 * Real.log ((‖z.val‖ + 1) / Real.sqrt (1 - ‖z.val‖ ^ 2))
        ≤ 2 * Real.log (2 / Real.sqrt (1 - ‖z.val‖ ^ 2)) :=
          mul_le_mul_of_nonneg_left (Real.log_le_log (div_pos hnum_pos hs) hle) (by norm_num)
    _ = 2 * (Real.log 2 - Real.log (Real.sqrt (1 - ‖z.val‖ ^ 2))) := by
          rw [Real.log_div (by norm_num) hs.ne']
    _ = 2 * Real.log 2 - Real.log (1 - ‖z.val‖ ^ 2) := by
          rw [Real.log_sqrt h1.le]
          ring

private lemma poincareDist_ge_log {z w : Disk} (hne : z ≠ w) :
    2 * Real.log (2 * ‖z.val - w.val‖) - Real.log (1 - ‖z.val‖ ^ 2) -
      Real.log (1 - ‖w.val‖ ^ 2) ≤ poincareDist z w := by
  unfold poincareDist
  have h1 : 0 < 1 - ‖z.val‖ ^ 2 := one_sub_sq_norm_pos z
  have h2 : 0 < 1 - ‖w.val‖ ^ 2 := one_sub_sq_norm_pos w
  have hs : 0 < Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) :=
    Real.sqrt_pos.mpr (mul_pos h1 h2)
  have hzw : 0 < ‖z.val - w.val‖ := norm_sub_pos_iff.mpr (fun h ↦ hne (Subtype.ext h))
  set v := ‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2))
  have hv : 0 < v := div_pos hzw hs
  have hle : 2 * v ≤ v + Real.sqrt (1 + v ^ 2) := by
    have : v ≤ Real.sqrt (1 + v ^ 2) := by
      calc v = Real.sqrt (v ^ 2) := (Real.sqrt_sq hv.le).symm
        _ ≤ Real.sqrt (1 + v ^ 2) := Real.sqrt_le_sqrt (by linarith)
    linarith
  have hlog : Real.log (2 * v) ≤ Real.arsinh v := by
    rw [Real.arsinh]
    exact Real.log_le_log (by positivity) hle
  calc
    2 * Real.log (2 * ‖z.val - w.val‖) - Real.log (1 - ‖z.val‖ ^ 2) -
        Real.log (1 - ‖w.val‖ ^ 2)
      = 2 * Real.log (2 * v) := by
        have h2v : 2 * v = (2 * ‖z.val - w.val‖) /
            Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) := by
          unfold v; ring
        rw [h2v, Real.log_div (by positivity) hs.ne', Real.log_sqrt (mul_pos h1 h2).le,
          Real.log_mul h1.ne' h2.ne']
        ring
    _ ≤ 2 * Real.arsinh v := by linarith

private lemma poincareGromov_le {z w : Disk} (hne : z ≠ w) :
    poincareGromov z w diskZero ≤ Real.log (2 / ‖z.val - w.val‖) := by
  unfold poincareGromov
  have hzw : 0 < ‖z.val - w.val‖ := norm_sub_pos_iff.mpr (fun h ↦ hne (Subtype.ext h))
  have hz := poincareDist_zero_le z
  have hw := poincareDist_zero_le w
  have hd := poincareDist_ge_log hne
  have hlog : Real.log (2 * ‖z.val - w.val‖) = Real.log 2 + Real.log ‖z.val - w.val‖ :=
    Real.log_mul (by norm_num) hzw.ne'
  have hdiv : Real.log (2 / ‖z.val - w.val‖) = Real.log 2 - Real.log ‖z.val - w.val‖ :=
    Real.log_div (by norm_num) hzw.ne'
  linarith

private lemma norm_le_tanh_of_poincareDist_zero_le {z : Disk} {R : ℝ} (hR : 0 ≤ R)
    (h : poincareDist diskZero z ≤ R) : ‖z.val‖ ≤ Real.tanh (R / 2) := by
  rw [poincareDist_zero] at h
  have h1 : 0 < 1 - ‖z.val‖ ^ 2 := one_sub_sq_norm_pos z
  have hs : 0 < Real.sqrt (1 - ‖z.val‖ ^ 2) := Real.sqrt_pos.mpr h1
  have hle : ‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2) ≤ Real.sinh (R / 2) := by
    have : Real.arsinh (‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2)) ≤ R / 2 := by linarith
    simpa [Real.sinh_arsinh] using Real.sinh_le_sinh.mpr this
  have hmul : ‖z.val‖ ≤ Real.sinh (R / 2) * Real.sqrt (1 - ‖z.val‖ ^ 2) :=
    (div_le_iff₀ hs).mp hle
  have hsinh0 : 0 ≤ Real.sinh (R / 2) := Real.sinh_nonneg_iff.mpr (by linarith)
  have hsq : ‖z.val‖ ^ 2 ≤ Real.sinh (R / 2) ^ 2 * (1 - ‖z.val‖ ^ 2) := by
    have := sq_le_sq' (by nlinarith [norm_nonneg z.val, hsinh0, hs.le]) hmul
    rwa [mul_pow, Real.sq_sqrt h1.le] at this
  have hcosh_sq : Real.cosh (R / 2) ^ 2 = Real.sinh (R / 2) ^ 2 + 1 := by
    linarith [Real.cosh_sq_sub_sinh_sq (R / 2)]
  have hsq' : ‖z.val‖ ^ 2 * Real.cosh (R / 2) ^ 2 ≤ Real.sinh (R / 2) ^ 2 := by
    rw [hcosh_sq]; linarith
  have hcosh_pos : 0 < Real.cosh (R / 2) := Real.cosh_pos _
  have hsq'' : (‖z.val‖ * Real.cosh (R / 2)) ^ 2 ≤ Real.sinh (R / 2) ^ 2 := by
    rwa [mul_pow]
  have hlin : ‖z.val‖ * Real.cosh (R / 2) ≤ Real.sinh (R / 2) := by
    nlinarith [norm_nonneg z.val, hsinh0, hcosh_pos]
  rw [Real.tanh_eq_sinh_div_cosh]
  exact (le_div_iff₀ hcosh_pos).mpr hlin

private lemma poincareDist_zero_le_of_norm_le {z : Disk} {r : ℝ} (hr : r < 1)
    (h : ‖z.val‖ ≤ r) :
    poincareDist diskZero z ≤ 2 * Real.arsinh (r / Real.sqrt (1 - r ^ 2)) := by
  rw [poincareDist_zero]
  have hr0 : 0 ≤ r := le_trans (norm_nonneg z.val) h
  have h1r : 0 < 1 - r ^ 2 := by nlinarith
  have h1z : 1 - r ^ 2 ≤ 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_nonneg z.val]
  have hsq : Real.sqrt (1 - r ^ 2) ≤ Real.sqrt (1 - ‖z.val‖ ^ 2) := Real.sqrt_le_sqrt h1z
  have harg : ‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2) ≤ r / Real.sqrt (1 - r ^ 2) :=
    div_le_div₀ hr0 h (Real.sqrt_pos.mpr h1r) hsq
  exact mul_le_mul_of_nonneg_left (Real.arsinh_le_arsinh.mpr harg) (by norm_num)

private lemma line_hits_ball_of_ends {δ : ℝ}
    (htri : ∀ x y z : Disk, poincareDist x z ≤ poincareDist x y + poincareDist y z)
    (hgromov : ∀ x y z o : Disk,
      min (poincareGromov x y o) (poincareGromov y z o) - δ ≤ poincareGromov x z o)
    (line : C(ℝ, Disk)) (hiso : ∀ s t : ℝ, poincareDist (line s) (line t) = |t - s|)
    {a b : ℂ} (hab : a ≠ b)
    (hbot : Tendsto (fun t ↦ (line t).val) atBot (𝓝 a))
    (htop : Tendsto (fun t ↦ (line t).val) atTop (𝓝 b)) :
    ∃ t₀ : ℝ, poincareDist diskZero (line t₀) ≤ Real.log (4 / ‖a - b‖) + 2 * δ := by
  have hdiff : 0 < ‖a - b‖ := norm_sub_pos_iff.mpr hab
  have ha_ev : ∀ᶠ s in atBot, ‖(line s).val - a‖ < ‖a - b‖ / 4 := by
    simpa [Metric.mem_ball, dist_eq_norm] using
      hbot.eventually (Metric.ball_mem_nhds a (div_pos hdiff (by norm_num : (0 : ℝ) < 4)))
  have hb_ev : ∀ᶠ u in atTop, ‖(line u).val - b‖ < ‖a - b‖ / 4 := by
    simpa [Metric.mem_ball, dist_eq_norm] using
      htop.eventually (Metric.ball_mem_nhds b (div_pos hdiff (by norm_num : (0 : ℝ) < 4)))
  obtain ⟨s, hs, hs0⟩ := (ha_ev.and (eventually_lt_atBot (0 : ℝ))).exists
  obtain ⟨u, hu, hu0⟩ := (hb_ev.and (eventually_gt_atTop (0 : ℝ))).exists
  have hsu : s ≤ u := le_trans hs0.le hu0.le
  have hsep : ‖a - b‖ / 2 ≤ ‖(line s).val - (line u).val‖ := by
    have h1 : ‖a - b‖ ≤ ‖a - (line s).val‖ + ‖(line s).val - (line u).val‖ +
        ‖(line u).val - b‖ := by
      calc ‖a - b‖
          = ‖(a - (line s).val) + ((line s).val - (line u).val) + ((line u).val - b)‖ := by
              congr 1; ring
        _ ≤ ‖(a - (line s).val) + ((line s).val - (line u).val)‖ + ‖(line u).val - b‖ :=
            norm_add_le _ _
        _ ≤ ‖a - (line s).val‖ + ‖(line s).val - (line u).val‖ + ‖(line u).val - b‖ := by
            gcongr; exact norm_add_le _ _
    rw [norm_sub_rev a (line s).val] at h1
    linarith
  have hsu_pos : 0 < ‖(line s).val - (line u).val‖ := by linarith
  have hne : line s ≠ line u := fun heq ↦ by
    have : ‖(line s).val - (line u).val‖ = 0 := by simp [heq]
    linarith
  let φ : ℝ → ℝ := fun t ↦
    (poincareDist (line s) diskZero - (t - s)) - (poincareDist (line u) diskZero - (u - t))
  have hφ_s : 0 ≤ φ s := by
    have htri' := htri (line u) (line s) diskZero
    rw [poincareDist_symm (line u) (line s), hiso s u,
      abs_of_nonneg (sub_nonneg.mpr hsu)] at htri'
    simp only [φ, sub_self, sub_zero]
    linarith
  have hφ_u : φ u ≤ 0 := by
    have htri' := htri (line s) (line u) diskZero
    rw [hiso s u, abs_of_nonneg (sub_nonneg.mpr hsu)] at htri'
    simp only [φ, sub_self, sub_zero]
    linarith
  obtain ⟨t₀, ht₀, hφ0⟩ := intermediate_value_Icc' hsu (by unfold φ; fun_prop) ⟨hφ_u, hφ_s⟩
  have hst : poincareDist (line s) (line t₀) = t₀ - s := by
    rw [hiso, abs_of_nonneg (sub_nonneg.mpr ht₀.1)]
  have htu : poincareDist (line u) (line t₀) = u - t₀ := by
    rw [poincareDist_symm, hiso, abs_of_nonneg (sub_nonneg.mpr ht₀.2)]
  have hsu_d : poincareDist (line s) (line u) = u - s := by
    rw [hiso, abs_of_nonneg (sub_nonneg.mpr hsu)]
  have hg := hgromov (line s) diskZero (line u) (line t₀)
  have hφ_eq :
      poincareDist (line s) diskZero - (t₀ - s) = poincareDist (line u) diskZero - (u - t₀) :=
    sub_eq_zero.mp hφ0
  have hgp1 : poincareGromov (line s) diskZero (line t₀) =
      (poincareDist diskZero (line t₀) - poincareGromov (line s) (line u) diskZero) / 2 := by
    unfold poincareGromov; rw [hst, hsu_d]; linarith
  have hgp2 : poincareGromov diskZero (line u) (line t₀) =
      (poincareDist diskZero (line t₀) - poincareGromov (line s) (line u) diskZero) / 2 := by
    unfold poincareGromov; rw [htu, hsu_d, poincareDist_symm diskZero (line u)]; linarith
  have hgp3 : poincareGromov (line s) (line u) (line t₀) = 0 := by
    unfold poincareGromov; rw [hst, htu, hsu_d]; ring
  rw [hgp1, hgp2, hgp3, min_self] at hg
  have hbound : poincareGromov (line s) (line u) diskZero ≤ Real.log (4 / ‖a - b‖) := by
    calc poincareGromov (line s) (line u) diskZero
        ≤ Real.log (2 / ‖(line s).val - (line u).val‖) := poincareGromov_le hne
      _ ≤ Real.log (2 / (‖a - b‖ / 2)) :=
          Real.log_le_log (div_pos (by norm_num) hsu_pos)
            (div_le_div_of_nonneg_left (by norm_num) (by positivity) hsep)
      _ = Real.log (4 / ‖a - b‖) := by congr 1; ring
  exact ⟨t₀, by linarith⟩

private lemma endpoint_min_sep (ψ : Endpoints →C_c ℝ) :
    ∃ c₀ : ℝ, 0 < c₀ ∧ ∀ x : Endpoints, ψ x ≠ 0 →
      ∀ a b : ℂ, (a + b, a * b) = x.val → c₀ ≤ ‖a - b‖ := by
  let f : Endpoints → ℝ := fun x ↦ ‖x.val.1 ^ 2 - 4 * x.val.2‖
  have hf_cont : Continuous f := by unfold f; fun_prop
  have hf_pos : ∀ x : Endpoints, 0 < f x := by
    intro x
    obtain ⟨a, b, _, _, hab, hq⟩ := x.property
    have hsq : x.val.1 ^ 2 - 4 * x.val.2 = (a - b) ^ 2 := by
      rw [← congrArg Prod.fst hq, ← congrArg Prod.snd hq]; ring
    simp only [f, hsq, norm_pow]
    exact pow_pos (norm_sub_pos_iff.mpr hab) 2
  by_cases hne : (tsupport ψ).Nonempty
  · obtain ⟨x₀, _, hmin⟩ :=
      ψ.hasCompactSupport.isCompact.exists_isMinOn hne hf_cont.continuousOn
    refine ⟨Real.sqrt (f x₀), Real.sqrt_pos.mpr (hf_pos x₀), fun x hx a b hq ↦ ?_⟩
    have hle : f x₀ ≤ f x := hmin (subset_tsupport ψ hx)
    have hfx : f x = ‖a - b‖ ^ 2 := by
      simp only [f, ← congrArg Prod.fst hq, ← congrArg Prod.snd hq]
      have : (a + b) ^ 2 - 4 * (a * b) = (a - b) ^ 2 := by ring
      rw [this, norm_pow]
    rw [hfx] at hle
    simpa [Real.sqrt_sq (norm_nonneg (a - b))] using Real.sqrt_le_sqrt hle
  · refine ⟨1, zero_lt_one, fun x hx ↦ False.elim (hne ⟨x, subset_tsupport ψ hx⟩)⟩

private def seqParamSet : Set ℝ :=
  insert (0 : ℝ) (range (fun n : ℕ ↦ (1 : ℝ) / (n + 1 : ℝ)))

private abbrev SeqParam : Type := seqParamSet

private lemma seqParamSet_compact : IsCompact seqParamSet :=
  tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range

private instance : CompactSpace SeqParam :=
  isCompact_iff_compactSpace.mp seqParamSet_compact

private def seqParamLim : SeqParam := ⟨0, mem_insert 0 _⟩

private def seqParamAt (n : ℕ) : SeqParam :=
  ⟨(1 : ℝ) / (n + 1 : ℝ), mem_insert_of_mem _ (mem_range_self n)⟩

private lemma tendsto_seqParamAt : Tendsto seqParamAt atTop (𝓝 seqParamLim) := by
  rw [tendsto_subtype_rng]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

private def metricOf {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M) (a : SeqParam) : SmoothMetric B M :=
  if h : a.val = 0 then g
  else gSeq (Classical.choose ((mem_insert_iff.mp a.property).resolve_left h))

private lemma metricOf_lim {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M) :
    metricOf g gSeq seqParamLim = g := by
  simp [metricOf, seqParamLim]

private lemma metricOf_at {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M) (n : ℕ) :
    metricOf g gSeq (seqParamAt n) = gSeq n := by
  have hne : (seqParamAt n).val ≠ 0 := by simp only [seqParamAt]; positivity
  unfold metricOf
  rw [dite_eq_right_of_eq_false (eq_false hne)]
  congr 1
  generalize_proofs h
  set m : ℕ := Classical.choose h
  have hspec : (1 : ℝ) / ((m : ℝ) + 1) = (1 : ℝ) / ((n : ℝ) + 1) := Classical.choose_spec h
  have hinv : (m : ℝ) + 1 = (n : ℝ) + 1 := by
    have h1 := congrArg Inv.inv hspec
    simpa [one_div] using h1
  exact Nat.cast_injective (add_right_cancel hinv)

private lemma metricOf_mem {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M) (a : SeqParam) :
    metricOf g gSeq a ∈ insert g (range gSeq) := by
  by_cases h : a.val = 0
  · simp [metricOf, h]
  · unfold metricOf
    rw [dite_eq_right_of_eq_false (eq_false h)]
    exact mem_insert_of_mem _ (mem_range_self _)

private lemma seqParamAt_isolated (n : ℕ) :
    ({seqParamAt n} : Set SeqParam) ∈ 𝓝 (seqParamAt n) := by
  let ε : ℝ := 1 / ((n + 1 : ℝ) * (n + 2 : ℝ))
  have hε : 0 < ε := by positivity
  filter_upwards [Metric.ball_mem_nhds (seqParamAt n) hε] with y hy
  rw [mem_singleton_iff]
  by_cases hy0 : y.val = 0
  · exfalso
    have hdist : (1 : ℝ) / (n + 1 : ℝ) < ε := by
      have h1 : |0 - (1 : ℝ) / (n + 1 : ℝ)| < ε := by
        simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hy0, seqParamAt] using hy
      rw [zero_sub, abs_neg, abs_of_pos (by positivity)] at h1
      exact h1
    have hlt : (n + 1 : ℝ) * (n + 2 : ℝ) < (n + 1 : ℝ) :=
      (one_div_lt_one_div (by positivity) (by positivity)).mp hdist
    nlinarith
  · obtain ⟨m, hm⟩ := (mem_insert_iff.mp y.property).resolve_left hy0
    have hy_eq : y = seqParamAt m := Subtype.ext hm.symm
    suffices m = n by rw [hy_eq, this]
    by_contra hmn
    have hdist : |(1 : ℝ) / (m + 1 : ℝ) - 1 / (n + 1 : ℝ)| < ε := by
      simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hy_eq, seqParamAt] using hy
    have hden_pos : (0 : ℝ) < (m + 1 : ℝ) * (n + 1 : ℝ) := by positivity
    have heq : (1 : ℝ) / (m + 1 : ℝ) - 1 / (n + 1 : ℝ) =
        ((n + 1 : ℝ) - (m + 1 : ℝ)) / ((m + 1 : ℝ) * (n + 1 : ℝ)) := by field_simp
    rw [heq, abs_div, abs_of_pos hden_pos] at hdist
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · have hmn_r : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
      have hge1 : (1 : ℝ) ≤ (n + 1 : ℝ) - (m + 1 : ℝ) := by linarith
      have hle_den : (m + 1 : ℝ) * (n + 1 : ℝ) ≤ (n + 1 : ℝ) * (n + 2 : ℝ) := by nlinarith
      have hge_eps : ε ≤ |(n + 1 : ℝ) - (m + 1 : ℝ)| / ((m + 1 : ℝ) * (n + 1 : ℝ)) := by
        rw [abs_of_pos (by linarith)]
        exact div_le_div₀ (by linarith) hge1 hden_pos hle_den
      linarith
    · have hnm_r : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hgt
      have habs : |(n + 1 : ℝ) - (m + 1 : ℝ)| = (m : ℝ) - (n : ℝ) := by
        rw [abs_sub_comm, abs_of_pos (by linarith)]; ring
      rw [habs] at hdist
      have hcross : ((m : ℝ) - (n : ℝ)) * ((n + 1 : ℝ) * (n + 2 : ℝ)) <
          (m + 1 : ℝ) * (n + 1 : ℝ) := by
        have := (div_lt_div_iff₀ hden_pos
          (by positivity : (0 : ℝ) < (n + 1 : ℝ) * (n + 2 : ℝ))).mp hdist
        linarith
      have hcancel : ((m : ℝ) - (n : ℝ)) * (n + 2 : ℝ) < (m + 1 : ℝ) :=
        lt_of_mul_lt_mul_right
          (by linarith : ((m : ℝ) - (n : ℝ)) * (n + 2 : ℝ) * (n + 1 : ℝ) <
            (m + 1 : ℝ) * (n + 1 : ℝ))
          (by positivity)
      nlinarith

private lemma continuous_metricOf {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M)
    (hconv : Tendsto gSeq atTop (𝓝 g)) :
    Continuous (metricOf g gSeq) := by
  rw [continuous_iff_continuousAt]
  intro a
  by_cases ha : a.val = 0
  · have ha_eq : a = seqParamLim := Subtype.ext ha
    subst ha_eq
    rw [ContinuousAt, metricOf_lim, Filter.tendsto_def]
    intro U hU
    obtain ⟨N, hN⟩ := (hconv.eventually hU).exists_forall_of_atTop
    have hball : Metric.ball (seqParamLim : SeqParam) (1 / (N + 1 : ℝ)) ∈ 𝓝 seqParamLim :=
      Metric.ball_mem_nhds _ (by positivity)
    filter_upwards [hball] with y hy
    change metricOf g gSeq y ∈ U
    by_cases hy0 : y.val = 0
    · rw [show y = seqParamLim from Subtype.ext hy0, metricOf_lim]
      exact mem_of_mem_nhds hU
    · obtain ⟨n, hn⟩ := (mem_insert_iff.mp y.property).resolve_left hy0
      have hy_eq : y = seqParamAt n := Subtype.ext hn.symm
      rw [hy_eq, metricOf_at]
      apply hN
      have hdist : (1 : ℝ) / (n + 1 : ℝ) < 1 / (N + 1 : ℝ) := by
        have h1 : |y.val - 0| < 1 / (N + 1 : ℝ) := by
          simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, seqParamLim] using hy
        rw [sub_zero, hy_eq] at h1
        change |(1 : ℝ) / (n + 1 : ℝ)| < 1 / (N + 1 : ℝ) at h1
        rwa [abs_of_pos (by positivity)] at h1
      have hlt : (N + 1 : ℝ) < (n + 1 : ℝ) :=
        (one_div_lt_one_div (by positivity) (by positivity)).mp hdist
      have : (N : ℝ) < (n : ℝ) := by linarith
      exact le_of_lt (Nat.cast_lt.mp this)
  · obtain ⟨n, hn⟩ := (mem_insert_iff.mp a.property).resolve_left ha
    have ha_eq : a = seqParamAt n := Subtype.ext hn.symm
    subst ha_eq
    exact continuousAt_const.congr (Filter.eventually_of_mem (seqParamAt_isolated n)
      fun y hy ↦ by rw [mem_singleton_iff.mp hy])

private lemma lift_compact_lt_top
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M]
    (k : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (ν : FiniteMeasure (UnitSphere k)) (lift : Measure (Disk × UnitSphere k))
    (hlift : (endpointCurrent k p hp).1 ν lift)
    {S : Set Disk} (hS : IsCompact S) :
    lift (S ×ˢ (univ : Set (UnitSphere k))) < ⊤ := by
  have hloc : IsLocalHomeomorph p := hp.isLocalHomeomorph
  choose W hW_open hW_mem hW_inj using hloc.isLocallyInjective
  have hcov : S ⊆ ⋃ x : Disk, W x := fun x _ ↦ mem_iUnion.mpr ⟨x, hW_mem x⟩
  obtain ⟨t, htcov⟩ := hS.elim_finite_subcover W hW_open hcov
  have hsub :
      S ×ˢ (univ : Set (UnitSphere k)) ⊆ ⋃ x ∈ t, W x ×ˢ (univ : Set (UnitSphere k)) := by
    intro q hq
    obtain ⟨x, hxt, hqx⟩ := mem_iUnion₂.mp (htcov hq.1)
    exact mem_iUnion₂.mpr ⟨x, hxt, hqx, trivial⟩
  calc
    lift (S ×ˢ univ) ≤ lift (⋃ x ∈ t, W x ×ˢ univ) := measure_mono hsub
    _ ≤ ∑ x ∈ t, lift (W x ×ˢ univ) := measure_biUnion_finset_le _ _
    _ < ⊤ := by
      refine ENNReal.sum_lt_top.mpr fun x _ ↦ ?_
      have h1 : lift (W x ×ˢ univ) =
          ((lift.restrict (W x ×ˢ univ)).map Prod.snd) univ := by
        rw [Measure.map_apply measurable_snd MeasurableSet.univ, preimage_univ,
          Measure.restrict_apply_univ]
      rw [h1, hlift.2 (W x) (hW_open x) (hW_inj x)]
      exact (Measure.restrict_apply_le _ _).trans_lt
        (measure_lt_top (ν : Measure (UnitSphere k)) univ)

private lemma covering_path_unique {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {p : X → Y} (hp : IsCoveringMap p) (c₁ c₂ : C(ℝ, X))
    (h0 : c₁ 0 = c₂ 0) (hproj : ∀ t : ℝ, p (c₁ t) = p (c₂ t)) :
    c₁ = c₂ := by
  ext t
  exact congrFun (hp.eq_of_comp_eq c₁.continuous c₂.continuous (funext hproj) 0 h0) t

private lemma compact_closedBall_disk {ρ : ℝ} (hρ : ρ < 1) :
    IsCompact {z : Disk | ‖z.val‖ ≤ ρ} := by
  have hcomp_C : IsCompact (Metric.closedBall (0 : ℂ) ρ) := isCompact_closedBall 0 ρ
  have hsub_C : Metric.closedBall (0 : ℂ) ρ ⊆ range (Subtype.val : Disk → ℂ) := by
    intro z hz
    rw [Subtype.range_coe]
    exact Metric.closedBall_subset_ball hρ hz
  have heq : {z : Disk | ‖z.val‖ ≤ ρ} = Subtype.val ⁻¹' Metric.closedBall (0 : ℂ) ρ := by
    ext z; simp [Metric.mem_closedBall, dist_zero_right]
  rw [heq]
  exact Topology.IsInducing.subtypeVal.isCompact_preimage' hcomp_C hsub_C

private lemma joint_lift_path
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    {A : Type*} [TopologicalSpace A]
    (met : A → SmoothMetric B M) (hmet : Continuous met)
    (z0 : A → Disk) (hz0 : Continuous z0)
    (v0 : A → UnitSphere g) (hv0 : Continuous v0)
    (hinc : ∀ w : A, p (z0 w) = baseProjection g (v0 w)) :
    ∃ liftPath : C(A × ℝ, Disk),
      (∀ w : A, liftPath (w, 0) = z0 w) ∧
      (∀ (w : A) (t : ℝ), p (liftPath (w, t)) =
        baseProjection (met w) (geodesicFlow (met w) t (radial g (met w) (v0 w)))) := by
  have hflow_cont : Continuous (fun q : SmoothMetric B M × ℝ × UnitSphere g ↦
      radial q.1 g (geodesicFlow q.1 q.2.1 (radial g q.1 q.2.2))) :=
    (Grassmannian.Surfaces.weakContinuityMeasures g).2.2.2.1
  let u : unitInterval × (A × ℝ) → SmoothMetric B M × ℝ × UnitSphere g :=
    fun q ↦ (met q.2.1, q.1.val * q.2.2, v0 q.2.1)
  have hu : Continuous u := by
    refine Continuous.prodMk (hmet.comp (continuous_fst.comp continuous_snd)) ?_
    refine Continuous.prodMk ?_ (hv0.comp (continuous_fst.comp continuous_snd))
    exact (continuous_subtypeVal.comp continuous_fst).mul (continuous_snd.comp continuous_snd)
  let H_base : C(unitInterval × (A × ℝ), M) :=
    ⟨fun q ↦ baseProjection g
        (radial (u q).1 g (geodesicFlow (u q).1 (u q).2.1 (radial g (u q).1 (u q).2.2))),
      (baseProjection g).continuous.comp (hflow_cont.comp hu)⟩
  let f0 : C(A × ℝ, Disk) := ⟨fun q ↦ z0 q.1, hz0.comp continuous_fst⟩
  have hH0 : ∀ q : A × ℝ, H_base (0, q) = p (f0 q) := by
    intro q
    change baseProjection g (radial (met q.1) g
      (geodesicFlow (met q.1) (0 * q.2) (radial g (met q.1) (v0 q.1)))) = p (z0 q.1)
    rw [zero_mul, Flow.map_zero_apply, (met q.1).radial_base g _, g.radial_base (met q.1) _]
    exact (hinc q.1).symm
  let L_hom : C(unitInterval × (A × ℝ), Disk) := hp.liftHomotopy H_base f0 hH0
  refine ⟨⟨fun q ↦ L_hom (1, q),
    L_hom.continuous.comp (Continuous.prodMk continuous_const continuous_id)⟩, ?_, ?_⟩
  · intro w
    have hconst : ∀ s : unitInterval, p (L_hom (s, (w, 0))) = p (f0 (w, 0)) := by
      intro s
      have hL : p (L_hom (s, (w, 0))) = H_base (s, (w, 0)) :=
        congrFun (hp.liftHomotopy_lifts H_base f0 hH0) (s, (w, 0))
      rw [hL]
      change baseProjection g (radial (met w) g
        (geodesicFlow (met w) (s.val * 0) (radial g (met w) (v0 w)))) = p (z0 w)
      rw [mul_zero, Flow.map_zero_apply, (met w).radial_base g _, g.radial_base (met w) _]
      exact (hinc w).symm
    have huniq := hp.eq_of_comp_eq
      (L_hom.continuous.comp (Continuous.prodMk continuous_id continuous_const))
      continuous_const (funext hconst) (0 : unitInterval)
      (hp.liftHomotopy_zero H_base f0 hH0 (w, 0))
    exact congrFun huniq 1
  · intro w t
    have hL : p (L_hom (1, (w, t))) = H_base (1, (w, t)) :=
      congrFun (hp.liftHomotopy_lifts H_base f0 hH0) (1, (w, t))
    change p (L_hom (1, (w, t))) = _
    rw [hL]
    change baseProjection g (radial (met w) g
      (geodesicFlow (met w) (1 * t) (radial g (met w) (v0 w)))) = _
    rw [one_mul]
    exact (met w).radial_base g _

private lemma integrable_of_compact_lift
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M]
    (g k : SmoothMetric B M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (ν : FiniteMeasure (UnitSphere k)) (lift : Measure (Disk × UnitSphere k))
    (hlift : (endpointCurrent k p hp).1 ν lift)
    (K_disk : Set Disk) (hK_disk : IsCompact K_disk)
    (f : Disk × UnitSphere g → ℝ) (hf_cont : Continuous f)
    (hf_zero : ∀ z : Disk × UnitSphere g, z.1 ∉ K_disk → f z = 0) :
    Integrable (fun z : Disk × UnitSphere k ↦ f (z.1, radial k g z.2)) lift := by
  let fk : Disk × UnitSphere k → ℝ := fun z ↦ f (z.1, radial k g z.2)
  have hfk_cont : Continuous fk :=
    hf_cont.comp (continuous_fst.prodMk ((radial k g).continuous.comp continuous_snd))
  have hK_comp : IsCompact (K_disk ×ˢ (univ : Set (UnitSphere g))) :=
    hK_disk.prod isCompact_univ
  have hlift_K : lift (K_disk ×ˢ (univ : Set (UnitSphere k))) < ⊤ :=
    lift_compact_lt_top k p hp ν lift hlift hK_disk
  obtain ⟨M_f, hM_f⟩ := hK_comp.exists_bound_of_continuousOn hf_cont.continuousOn
  refine ⟨hfk_cont.aestronglyMeasurable, ?_⟩
  unfold HasFiniteIntegral
  have hle : (∫⁻ z, ‖fk z‖ₑ ∂lift) ≤
      ENNReal.ofReal (max M_f 0) * lift (K_disk ×ˢ (univ : Set (UnitSphere k))) := by
    calc (∫⁻ z, ‖fk z‖ₑ ∂lift)
        ≤ ∫⁻ z, (K_disk ×ˢ (univ : Set (UnitSphere k))).indicator
            (fun _ ↦ ENNReal.ofReal (max M_f 0)) z ∂lift := by
          refine lintegral_mono fun z ↦ ?_
          by_cases hz : z ∈ K_disk ×ˢ (univ : Set (UnitSphere k))
          · rw [indicator_of_mem hz]
            have hmemK : (z.1, radial k g z.2) ∈ K_disk ×ˢ (univ : Set (UnitSphere g)) :=
              ⟨hz.1, trivial⟩
            have hnorm : ‖fk z‖ ≤ max M_f 0 :=
              le_trans (hM_f _ hmemK) (le_max_left _ _)
            rw [Real.eNorm_eq_ofReal_abs, ← Real.norm_eq_abs]
            exact ENNReal.ofReal_le_ofReal hnorm
          · rw [indicator_of_notMem hz]
            have hnotK : z.1 ∉ K_disk := fun hmem ↦ hz ⟨hmem, trivial⟩
            simp [fk, hf_zero (z.1, radial k g z.2) hnotK]
      _ = ENNReal.ofReal (max M_f 0) * lift (K_disk ×ˢ (univ : Set (UnitSphere k))) := by
          rw [lintegral_indicator (hK_disk.isClosed.measurableSet.prod MeasurableSet.univ),
            setLIntegral_const]
  exact lt_of_le_of_lt hle (ENNReal.mul_lt_top ENNReal.ofReal_lt_top hlift_K)

private lemma integral_formula_of_linewise
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g k : SmoothMetric B M) (hk_nc : NoConjugatePoints k) (o : M)
    (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (ψ : Endpoints →C_c ℝ) (χ : ℂ → ℝ) (K_disk : Set Disk) (hK_disk : IsCompact K_disk)
    (f : Disk × UnitSphere g → ℝ) (hf_cont : Continuous f)
    (hf_zero : ∀ z : Disk × UnitSphere g, z.1 ∉ K_disk → f z = 0)
    (hlinewise : ∀ (c : C(ℝ, Disk)) (v : UnitSphere k) (x : Endpoints),
      (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
      (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
        Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
      Integrable (fun t : ℝ ↦ χ (c t).val) ∧
        (ψ x ≠ 0 → (1 : ℝ) ≤ ∫ t : ℝ, χ (c t).val) ∧
        f (c 0, radial k g v) = χ (c 0).val * ψ x / (∫ t : ℝ, χ (c t).val))
    (ν : FiniteMeasure (UnitSphere k))
    (lift : Measure (Disk × UnitSphere k)) (α : Measure Endpoints)
    (hlift : (endpointCurrent k p hp).1 ν lift)
    (hα : (endpointCurrent k p hp).2.2 ν α) :
    (∫ x, ψ x ∂α) = ∫ z, f (z.1, radial k g z.2) ∂lift := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  obtain ⟨_, hrev, hflow, τ, ends, ⟨hτ_sf, initial, hinit_meas, hτ_line, hτ_lift⟩,
    hends_meas, hτ_ends, hα_eq⟩ := hα
  let deck : FundamentalGroup M o →* (Disk ≃ₜ Disk) :=
    { toFun := fun δ ↦ e.symm.trans ((Homeomorph.smul δ).trans e)
      map_one' := by ext z; simp
      map_mul' := fun δ₁ δ₂ ↦ by ext z; simp [mul_smul] }
  have hdeck : ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
      deck δ (e x) = e (δ • x) := fun δ x ↦ by simp [deck]
  have huniq_lift := (Grassmannian.Surfaces.transverseDisintegration k hk_nc o e p hp deck
    hpe hdeck).2.2 ν hrev hflow
  let _ : MeasurableSpace C(ℝ, Disk) := borel C(ℝ, Disk)
  have _ : BorelSpace C(ℝ, Disk) := ⟨rfl⟩
  have _ : SigmaFinite τ := hτ_sf
  have hlift_eq : lift = (τ.prod (volume : Measure ℝ)).map
      (fun z ↦ (z.1 z.2, geodesicFlow k z.2 (initial z.1))) :=
    huniq_lift.1.unique hlift hτ_lift
  let Φ : C(ℝ, Disk) × ℝ → Disk × UnitSphere k :=
    fun z ↦ (z.1 z.2, geodesicFlow k z.2 (initial z.1))
  have hΦ_meas : Measurable Φ := by
    refine Measurable.prodMk continuous_eval.measurable ?_
    exact ((geodesicFlow k).continuous continuous_fst continuous_snd).measurable.comp
      (measurable_snd.prodMk (hinit_meas.comp measurable_fst))
  let fk : Disk × UnitSphere k → ℝ := fun z ↦ f (z.1, radial k g z.2)
  have hfk_cont : Continuous fk :=
    hf_cont.comp (continuous_fst.prodMk ((radial k g).continuous.comp continuous_snd))
  have hfk_int : Integrable fk lift :=
    integrable_of_compact_lift g k p hp ν lift hlift K_disk hK_disk f hf_cont hf_zero
  have hcomp_int : Integrable (fk ∘ Φ) (τ.prod (volume : Measure ℝ)) :=
    (integrable_map_measure hfk_cont.aestronglyMeasurable hΦ_meas.aemeasurable).mp
      (hlift_eq ▸ hfk_int)
  have hLHS : (∫ x, ψ x ∂α) = ∫ c, ψ (ends c) ∂τ := by
    rw [← hα_eq]
    exact integral_map hends_meas.aemeasurable ψ.continuous.aestronglyMeasurable
  have hRHS : (∫ z, fk z ∂lift) = ∫ c, (∫ t : ℝ, fk (Φ (c, t))) ∂τ := by
    rw [hlift_eq, integral_map hΦ_meas.aemeasurable hfk_cont.aestronglyMeasurable]
    exact integral_prod _ hcomp_int
  rw [hLHS, hRHS]
  refine integral_congr_ae ?_
  filter_upwards [hτ_line, hτ_ends] with c hc_line hc_ends
  have hpt : ∀ t : ℝ, fk (Φ (c, t)) = χ (c t).val * (ψ (ends c) / ∫ s : ℝ, χ (c s).val) := by
    intro t
    let c_t : C(ℝ, Disk) :=
      ⟨fun s ↦ c (t + s), c.continuous.comp (continuous_const.add continuous_id)⟩
    have hc_t_proj : ∀ s : ℝ, p (c_t s) =
        baseProjection k (geodesicFlow k s (geodesicFlow k t (initial c))) := fun s ↦ by
      change p (c (t + s)) = _
      rw [(hc_line (t + s)).1, add_comm t s, Flow.map_add]
    have hc_t_ends : ∃ a' b' : ℂ, Tendsto (fun s ↦ (c_t s).val) atBot (𝓝 a') ∧
        Tendsto (fun s ↦ (c_t s).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = (ends c).val := by
      obtain ⟨a', b', ha', hb', hq⟩ := hc_ends
      exact ⟨a', b', ha'.comp (tendsto_atBot_add_const_left atBot t tendsto_id),
        hb'.comp (tendsto_atTop_add_const_left atTop t tendsto_id), hq⟩
    have hform := (hlinewise c_t (geodesicFlow k t (initial c)) (ends c) hc_t_proj hc_t_ends).2.2
    have hshift : (∫ s : ℝ, χ (c_t s).val) = ∫ s : ℝ, χ (c s).val :=
      integral_add_left_eq_self (fun s ↦ χ (c s).val) t
    change f (c t, radial k g (geodesicFlow k t (initial c))) = _
    have hc0 : c_t 0 = c t := by simp [c_t]
    rw [← hc0, hform, hc0, hshift, mul_div_assoc]
  simp_rw [hpt]
  rw [integral_mul_const]
  by_cases hψc : ψ (ends c) = 0
  · simp [hψc]
  · have hlb := (hlinewise c (initial c) (ends c) (fun t ↦ (hc_line t).1) hc_ends).2.1 hψc
    have hne : (∫ s : ℝ, χ (c s).val) ≠ 0 := (lt_of_lt_of_le zero_lt_one hlb).ne'
    field_simp [hne]

private lemma linewise_cutoff_lower_bound
    {scale δ_hyp c₀ r : ℝ}
    (hscale : 1 ≤ scale) (hc₀ : 0 < c₀)
    (hr_ge : Real.tanh ((max 0 (Real.log (4 / c₀) + 2 * δ_hyp) +
      92 * scale ^ 2 * δ_hyp + scale) / 2) ≤ r)
    (hR1_nonneg : 0 ≤ max 0 (Real.log (4 / c₀) + 2 * δ_hyp) +
      92 * scale ^ 2 * δ_hyp + scale)
    (htri : ∀ x y z : Disk, poincareDist x z ≤ poincareDist x y + poincareDist y z)
    (hgromov : ∀ x y z o : Disk,
      min (poincareGromov x y o) (poincareGromov y z o) - δ_hyp ≤ poincareGromov x z o)
    (χ : ℂ → ℝ) (hχ_nonneg : ∀ z, 0 ≤ χ z) (hχ_one : EqOn χ 1 (Metric.closedBall 0 r))
    (ψ : Endpoints →C_c ℝ)
    (hsep : ∀ x : Endpoints, ψ x ≠ 0 → ∀ a b : ℂ, (a + b, a * b) = x.val → c₀ ≤ ‖a - b‖)
    (c : C(ℝ, Disk)) (hint : Integrable (fun t : ℝ ↦ χ (c t).val))
    (hqi_hi : ∀ s t : ℝ, poincareDist (c s) (c t) ≤ scale * |t - s|)
    (a b : Metric.sphere (0 : ℂ) 1) (hab : a ≠ b)
    (hc_bot : Tendsto (fun t ↦ (c t).val) atBot (𝓝 a.val))
    (hc_top : Tendsto (fun t ↦ (c t).val) atTop (𝓝 b.val))
    (line : C(ℝ, Disk)) (hline_iso : ∀ s t : ℝ, poincareDist (line s) (line t) = |t - s|)
    (hline_bot : Tendsto (fun t ↦ (line t).val) atBot (𝓝 a.val))
    (hline_top : Tendsto (fun t ↦ (line t).val) atTop (𝓝 b.val))
    (hline_trk : ∀ t : ℝ, ∃ s : ℝ, poincareDist (line t) (c s) ≤ 92 * scale ^ 2 * δ_hyp)
    (x : Endpoints) (hends : ∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val)
    (hψx : ψ x ≠ 0) :
    (1 : ℝ) ≤ ∫ t : ℝ, χ (c t).val := by
  obtain ⟨a', b', ha', hb', hq⟩ := hends
  have hsep_ab : c₀ ≤ ‖a.val - b.val‖ := by
    rw [← tendsto_nhds_unique ha' hc_bot, ← tendsto_nhds_unique hb' hc_top]
    exact hsep x hψx a' b' hq
  have hab_val : a.val ≠ b.val := fun h ↦ hab (Subtype.ext h)
  obtain ⟨t₀, ht₀⟩ :=
    line_hits_ball_of_ends htri hgromov line hline_iso hab_val hline_bot hline_top
  obtain ⟨s₀, hs₀⟩ := hline_trk t₀
  have hlog_le : Real.log (4 / ‖a.val - b.val‖) ≤ Real.log (4 / c₀) :=
    Real.log_le_log (div_pos (by norm_num) (norm_sub_pos_iff.mpr hab_val))
      (div_le_div_of_nonneg_left (by norm_num) hc₀ hsep_ab)
  have hd_s0 : poincareDist diskZero (c s₀) ≤
      max 0 (Real.log (4 / c₀) + 2 * δ_hyp) + 92 * scale ^ 2 * δ_hyp := by
    calc poincareDist diskZero (c s₀)
        ≤ poincareDist diskZero (line t₀) + poincareDist (line t₀) (c s₀) := htri _ _ _
      _ ≤ (Real.log (4 / ‖a.val - b.val‖) + 2 * δ_hyp) + 92 * scale ^ 2 * δ_hyp :=
          add_le_add ht₀ hs₀
      _ ≤ (Real.log (4 / c₀) + 2 * δ_hyp) + 92 * scale ^ 2 * δ_hyp := by linarith
      _ ≤ _ := add_le_add (le_max_right _ _) (le_refl _)
  have hball_s0 : ∀ t ∈ Icc (s₀ - 1) (s₀ + 1), χ (c t).val = 1 := by
    intro t ht
    have hdt : poincareDist (c s₀) (c t) ≤ scale := by
      have habs : |t - s₀| ≤ 1 := abs_le.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩
      calc poincareDist (c s₀) (c t) ≤ scale * |t - s₀| := hqi_hi s₀ t
        _ ≤ scale * 1 := mul_le_mul_of_nonneg_left habs (le_trans zero_le_one hscale)
        _ = scale := mul_one scale
    have hdz : poincareDist diskZero (c t) ≤
        max 0 (Real.log (4 / c₀) + 2 * δ_hyp) + 92 * scale ^ 2 * δ_hyp + scale :=
      le_trans (htri _ _ _) (add_le_add hd_s0 hdt)
    have hnorm : ‖(c t).val‖ ≤ r :=
      le_trans (norm_le_tanh_of_poincareDist_zero_le hR1_nonneg hdz) hr_ge
    exact hχ_one (by simpa [Metric.mem_closedBall, dist_zero_right] using hnorm)
  have hIcc_le : (2 : ℝ) ≤ ∫ t in Icc (s₀ - 1) (s₀ + 1), χ (c t).val := by
    rw [setIntegral_congr_fun measurableSet_Icc hball_s0]; simp; linarith
  have hset_le : (∫ t in Icc (s₀ - 1) (s₀ + 1), χ (c t).val) ≤ ∫ t : ℝ, χ (c t).val :=
    setIntegral_le_integral hint (Eventually.of_forall fun _ ↦ hχ_nonneg _)
  linarith

private lemma linewise_cutoff_bounds
    {scale δ_hyp c₀ r rOut R_out B_time : ℝ}
    (hscale : 1 ≤ scale) (hc₀ : 0 < c₀) (hrOut_lt : rOut < 1)
    (hR_out : R_out = 2 * Real.arsinh (rOut / Real.sqrt (1 - rOut ^ 2)))
    (hB_time : B_time = 2 * scale * R_out)
    (hr_ge : Real.tanh ((max 0 (Real.log (4 / c₀) + 2 * δ_hyp) +
      92 * scale ^ 2 * δ_hyp + scale) / 2) ≤ r)
    (hR1_nonneg : 0 ≤ max 0 (Real.log (4 / c₀) + 2 * δ_hyp) +
      92 * scale ^ 2 * δ_hyp + scale)
    (htri : ∀ x y z : Disk, poincareDist x z ≤ poincareDist x y + poincareDist y z)
    (hgromov : ∀ x y z o : Disk,
      min (poincareGromov x y o) (poincareGromov y z o) - δ_hyp ≤ poincareGromov x z o)
    (χ : ℂ → ℝ) (hχ_cont : Continuous χ) (hχ_nonneg : ∀ z, 0 ≤ χ z)
    (hχ_one : EqOn χ 1 (Metric.closedBall 0 r))
    (hχ_zero : ∀ z : ℂ, rOut < ‖z‖ → χ z = 0)
    (ψ : Endpoints →C_c ℝ)
    (hsep : ∀ x : Endpoints, ψ x ≠ 0 → ∀ a b : ℂ, (a + b, a * b) = x.val → c₀ ≤ ‖a - b‖)
    (c : C(ℝ, Disk))
    (hqi : ∀ s t : ℝ, |t - s| / scale ≤ poincareDist (c s) (c t) ∧
      poincareDist (c s) (c t) ≤ scale * |t - s|)
    (a b : Metric.sphere (0 : ℂ) 1) (hab : a ≠ b)
    (hc_bot : Tendsto (fun t ↦ (c t).val) atBot (𝓝 a.val))
    (hc_top : Tendsto (fun t ↦ (c t).val) atTop (𝓝 b.val))
    (line : C(ℝ, Disk)) (hline_iso : ∀ s t : ℝ, poincareDist (line s) (line t) = |t - s|)
    (hline_bot : Tendsto (fun t ↦ (line t).val) atBot (𝓝 a.val))
    (hline_top : Tendsto (fun t ↦ (line t).val) atTop (𝓝 b.val))
    (hline_trk : ∀ t : ℝ, ∃ s : ℝ, poincareDist (line t) (c s) ≤ 92 * scale ^ 2 * δ_hyp) :
    Integrable (fun t : ℝ ↦ χ (c t).val) ∧
    (‖(c 0).val‖ ≤ rOut →
      (∫ t : ℝ, χ (c t).val) = ∫ t in Icc (-B_time) B_time, χ (c t).val) ∧
    (∀ x : Endpoints, (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
        Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
      ψ x ≠ 0 → (1 : ℝ) ≤ ∫ t : ℝ, χ (c t).val) := by
  have hvisit : ∀ t₁ t : ℝ, ‖(c t₁).val‖ ≤ rOut → ‖(c t).val‖ ≤ rOut → |t - t₁| ≤ B_time := by
    intro t₁ t h1 h2
    have hd1 : poincareDist diskZero (c t₁) ≤ R_out :=
      hR_out ▸ poincareDist_zero_le_of_norm_le hrOut_lt h1
    have hd2 : poincareDist diskZero (c t) ≤ R_out :=
      hR_out ▸ poincareDist_zero_le_of_norm_le hrOut_lt h2
    have hdt : poincareDist (c t₁) (c t) ≤ 2 * R_out := by
      calc poincareDist (c t₁) (c t)
          ≤ poincareDist (c t₁) diskZero + poincareDist diskZero (c t) := htri _ _ _
        _ = poincareDist diskZero (c t₁) + poincareDist diskZero (c t) := by
              rw [poincareDist_symm]
        _ ≤ R_out + R_out := add_le_add hd1 hd2
        _ = 2 * R_out := by ring
    have hle : |t - t₁| ≤ (2 * R_out) * scale :=
      (div_le_iff₀ (lt_of_lt_of_le zero_lt_one hscale)).mp (le_trans (hqi t₁ t).1 hdt)
    calc |t - t₁| ≤ (2 * R_out) * scale := hle
      _ = B_time := by rw [hB_time]; ring
  have hint : Integrable (fun t : ℝ ↦ χ (c t).val) := by
    by_cases hex : ∃ t₁ : ℝ, ‖(c t₁).val‖ ≤ rOut
    · obtain ⟨t₁, ht₁⟩ := hex
      have hcomp : HasCompactSupport (fun t : ℝ ↦ χ (c t).val) := by
        refine HasCompactSupport.of_support_subset_isCompact
          (isCompact_Icc (a := t₁ - B_time) (b := t₁ + B_time)) fun t ht ↦ ?_
        have hle : ‖(c t).val‖ ≤ rOut := by
          by_contra hgt; exact ht (hχ_zero _ (lt_of_not_ge hgt))
        have habs := abs_le.mp (hvisit t₁ t ht₁ hle)
        exact ⟨by linarith, by linarith⟩
      exact (hχ_cont.comp (continuous_subtypeVal.comp c.continuous)).integrable_of_hasCompactSupport
        hcomp
    · push Not at hex
      have hzero : (fun t : ℝ ↦ χ (c t).val) = 0 := funext fun t ↦ hχ_zero _ (hex t)
      rw [hzero]
      exact integrable_zero _ _ _
  refine ⟨hint, ?_, fun x hends hψx ↦ linewise_cutoff_lower_bound hscale hc₀ hr_ge hR1_nonneg
    htri hgromov χ hχ_nonneg hχ_one ψ hsep c hint (fun s t ↦ (hqi s t).2) a b hab hc_bot hc_top
    line hline_iso hline_bot hline_top hline_trk x hends hψx⟩
  intro h0
  symm
  refine setIntegral_eq_integral_of_forall_compl_eq_zero fun t ht ↦ ?_
  apply hχ_zero
  by_contra hle
  have habs : |t| ≤ B_time := by simpa using hvisit 0 t h0 (le_of_not_gt hle)
  rw [abs_le] at habs
  exact ht ⟨habs.1, habs.2⟩

private lemma continuous_cutoff_extension
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) {rOut rExt : ℝ} (hr : rOut < rExt)
    (χ : ℂ → ℝ) (hχ_cont : Continuous χ) (hχ_zero : ∀ z : ℂ, rOut < ‖z‖ → χ z = 0)
    (G : C(SeqParam × {z : Disk // ‖z.val‖ ≤ rExt} × UnitSphere g, ℝ)) :
    Continuous (fun q : SeqParam × (Disk × UnitSphere g) ↦
      if hz : ‖q.2.1.val‖ ≤ rExt then χ q.2.1.val * G (q.1, ⟨q.2.1, hz⟩, q.2.2) else 0) := by
  let X := Disk × UnitSphere g
  let Y := SeqParam × {z : Disk // ‖z.val‖ ≤ rExt} × UnitSphere g
  let F_param : SeqParam × X → ℝ := fun q ↦
    if hz : ‖q.2.1.val‖ ≤ rExt then χ q.2.1.val * G (q.1, ⟨q.2.1, hz⟩, q.2.2) else 0
  rw [continuous_iff_continuousAt]
  intro ⟨a, z, v⟩
  by_cases hlt : ‖z.val‖ < rExt
  · let U : Set (SeqParam × X) := {q | ‖q.2.1.val‖ < rExt}
    have hU_open : IsOpen U :=
      isOpen_lt ((continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)).norm)
        continuous_const
    have hcont_on : ContinuousOn F_param U := by
      let emb : U → Y := fun q ↦ (q.val.1, ⟨q.val.2.1, le_of_lt q.property⟩, q.val.2.2)
      have hemb_cont : Continuous emb := by
        refine Continuous.prodMk (continuous_fst.comp continuous_subtypeVal) ?_
        refine Continuous.prodMk ?_
          (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))
        exact Continuous.subtype_mk
          (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)) _
      have h1 : Continuous (fun q : U ↦ χ q.val.2.1.val * G (emb q)) :=
        (hχ_cont.comp (continuous_subtypeVal.comp
          (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)))).mul
          (G.continuous.comp hemb_cont)
      rw [continuousOn_iff_continuous_domRestrict]
      refine h1.congr fun q ↦ ?_
      simp only [domRestrict_apply, F_param, emb]
      rw [dite_eq_left_of_eq_true (eq_true (le_of_lt q.property))]
    exact hcont_on.continuousAt (hU_open.mem_nhds hlt)
  · have hgt : rOut < ‖z.val‖ := lt_of_lt_of_le hr (le_of_not_gt hlt)
    let U : Set (SeqParam × X) := {q | rOut < ‖q.2.1.val‖}
    have hU_open : IsOpen U :=
      isOpen_lt continuous_const
        ((continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)).norm)
    have hzero_on : ∀ q ∈ U, F_param q = 0 := fun q hq ↦ by
      simp only [F_param]
      split_ifs
      · rw [hχ_zero _ hq, zero_mul]
      · rfl
    exact continuousAt_const.congr
      (Filter.eventually_of_mem (hU_open.mem_nhds hgt) fun q hq ↦ (hzero_on q hq).symm)

private lemma tendstoUniformly_of_compact_support
    {X : Type*} [TopologicalSpace X]
    (F_param : SeqParam → X → ℝ)
    (hcont : Continuous (fun q : SeqParam × X ↦ F_param q.1 q.2))
    (K : Set X) (hK : IsCompact K)
    (hzero : ∀ (a : SeqParam) (z : X), z ∉ K → F_param a z = 0) :
    TendstoUniformly (fun j z ↦ F_param (seqParamAt j) z) (F_param seqParamLim) atTop := by
  let F_curry : C(SeqParam, C(X, ℝ)) :=
    ContinuousMap.curry ⟨fun q : SeqParam × X ↦ F_param q.1 q.2, hcont⟩
  have htend : Tendsto (fun j ↦ F_curry (seqParamAt j)) atTop (𝓝 (F_curry seqParamLim)) :=
    (F_curry.continuous.tendsto seqParamLim).comp tendsto_seqParamAt
  have hunif_K :
      TendstoUniformlyOn (fun j z ↦ F_param (seqParamAt j) z) (F_param seqParamLim) atTop K :=
    (ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn.mp htend) K hK
  rw [Metric.tendstoUniformlyOn_iff] at hunif_K
  rw [Metric.tendstoUniformly_iff]
  intro ε hε
  filter_upwards [hunif_K ε hε] with j hj z
  by_cases hz : z ∈ K
  · exact hj z hz
  · rw [hzero seqParamLim z hz, hzero (seqParamAt j) z hz, dist_self]
    exact hε

private lemma eval_ambient_on_line
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M)
    (p : C(Disk, M)) (hp : IsCoveringMap p)
    (ψ : Endpoints →C_c ℝ) (χ : ℂ → ℝ) {rOut rExt B_time : ℝ}
    (hr : rOut < rExt) (hχ_zero : ∀ z : ℂ, rOut < ‖z‖ → χ z = 0)
    (G : C(SeqParam × {z : Disk // ‖z.val‖ ≤ rExt} × UnitSphere g, ℝ))
    (Inc : Set (SeqParam × {z : Disk // ‖z.val‖ ≤ rExt} × UnitSphere g))
    (hInc_def : Inc = {w | p w.2.1.val = baseProjection g w.2.2})
    (endsOnInc : Inc → Endpoints) (liftPath : C(Inc × ℝ, Disk))
    (hlift0 : ∀ w : Inc, liftPath (w, 0) = w.val.2.1.val)
    (hlift_proj : ∀ (w : Inc) (t : ℝ), p (liftPath (w, t)) =
      baseProjection (metricOf g gSeq w.val.1)
        (geodesicFlow (metricOf g gSeq w.val.1) t
          (radial g (metricOf g gSeq w.val.1) w.val.2.2)))
    (hends_eq_fn : ∀ (w : Inc) (c : C(ℝ, Disk)) (x : Endpoints),
      c 0 = w.val.2.1.val →
      (∀ t : ℝ, p (c t) = baseProjection (metricOf g gSeq w.val.1)
        (geodesicFlow (metricOf g gSeq w.val.1) t
          (radial g (metricOf g gSeq w.val.1) w.val.2.2))) →
      (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
        Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
      endsOnInc w = x)
    (hG_ext : ∀ w : Inc, G w.val =
      ψ (endsOnInc w) / max (∫ t in Icc (-B_time) B_time, χ (liftPath (w, t)).val) 1)
    (a : SeqParam) (c : C(ℝ, Disk)) (v : UnitSphere (metricOf g gSeq a)) (x : Endpoints)
    (hproj : ∀ t : ℝ, p (c t) = baseProjection (metricOf g gSeq a)
      (geodesicFlow (metricOf g gSeq a) t v))
    (hends : ∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
      Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val)
    (htrunc : ‖(c 0).val‖ ≤ rOut →
      (∫ t : ℝ, χ (c t).val) = ∫ t in Icc (-B_time) B_time, χ (c t).val)
    (hlb : ψ x ≠ 0 → (1 : ℝ) ≤ ∫ t : ℝ, χ (c t).val) :
    (if hz : ‖(c 0).val‖ ≤ rExt then
      χ (c 0).val * G (a, ⟨c 0, hz⟩, radial (metricOf g gSeq a) g v) else 0) =
      χ (c 0).val * ψ x / (∫ t : ℝ, χ (c t).val) := by
  by_cases h0 : ‖(c 0).val‖ ≤ rOut
  · have h0_ext : ‖(c 0).val‖ ≤ rExt := le_trans h0 hr.le
    have hinc : p (c 0) = baseProjection g (radial (metricOf g gSeq a) g v) := by
      have := hproj 0
      rw [Flow.map_zero_apply] at this
      rw [this, (metricOf g gSeq a).radial_base g v]
    let w : Inc := ⟨(a, ⟨c 0, h0_ext⟩, radial (metricOf g gSeq a) g v), hInc_def ▸ hinc⟩
    have hrad_inv : radial g (metricOf g gSeq a) (radial (metricOf g gSeq a) g v) = v :=
      (radial (metricOf g gSeq a) g).symm_apply_apply v
    have hlift_eq_c : ∀ t : ℝ, liftPath (w, t) = c t := by
      let c_lift : C(ℝ, Disk) := ⟨fun t ↦ liftPath (w, t),
        liftPath.continuous.comp (Continuous.prodMk continuous_const continuous_id)⟩
      intro t
      exact congrFun (congrArg DFunLike.coe (covering_path_unique hp c_lift c (hlift0 w)
        (fun s ↦ by
          change p (liftPath (w, s)) = p (c s)
          rw [hlift_proj w s, hrad_inv, hproj s]))) t
    have hends_eq : endsOnInc w = x :=
      hends_eq_fn w c x rfl (fun t ↦ by rw [hrad_inv, hproj t]) hends
    rw [dite_eq_left_of_eq_true (eq_true h0_ext), hG_ext w, hends_eq]
    have hT : (∫ t in Icc (-B_time) B_time, χ (liftPath (w, t)).val) = ∫ t : ℝ, χ (c t).val := by
      rw [htrunc h0]; simp only [hlift_eq_c]
    rw [hT]
    by_cases hψx : ψ x = 0
    · simp [hψx]
    · rw [max_eq_left (hlb hψx), mul_div_assoc]
  · have hχ0 : χ (c 0).val = 0 := hχ_zero _ (lt_of_not_ge h0)
    split_ifs
    · rw [hχ0, zero_mul, zero_mul, zero_div]
    · rw [hχ0, zero_mul, zero_div]

private lemma build_inc_endpoints
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (o : M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ j : ℕ, NoConjugatePoints (gSeq j))
    (hconv : Tendsto gSeq atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (_hp : IsCoveringMap p)
      (_hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
      (_hdist : ∀ x y : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (poincareDist (e x) (e y)))
      {rExt : ℝ} (Inc : Set (SeqParam × {z : Disk // ‖z.val‖ ≤ rExt} × UnitSphere g))
      (_hInc_def : Inc = {w | p w.2.1.val = baseProjection g w.2.2}),
      ∃ endsOnInc : C(Inc, Endpoints),
        ∀ (w : Inc) (c : C(ℝ, Disk)) (x : Endpoints),
          c 0 = w.val.2.1.val →
          (∀ t : ℝ, p (c t) = baseProjection (metricOf g gSeq w.val.1)
            (geodesicFlow (metricOf g gSeq w.val.1) t
              (radial g (metricOf g gSeq w.val.1) w.val.2.2))) →
          (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
            Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
          endsOnInc w = x := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  intro e p hp hpe hdist rExt Inc hInc_def
  have hmetric_cont : Continuous (metricOf g gSeq) := continuous_metricOf g gSeq hconv
  have hmetric_nc : ∀ a : SeqParam, NoConjugatePoints (metricOf g gSeq a) := fun a ↦ by
    rcases metricOf_mem g gSeq a with heq | ⟨j, hj⟩
    · rw [heq]; exact hg
    · rw [← hj]; exact hgSeq j
  have hpe_symm : ∀ z : Disk, p z = UniversalCover.proj (e.symm z) := fun z ↦ by
    simpa using hpe (e.symm z)
  obtain ⟨endpoint, hendpoint⟩ := Grassmannian.Surfaces.jointEndpointContinuity o h g e hdist
  let toInitial : Inc → {z : SmoothMetric B M × (Disk × UnitSphere g) //
      NoConjugatePoints z.1 ∧ UniversalCover.proj (e.symm z.2.1) = baseProjection g z.2.2} :=
    fun w ↦ ⟨(metricOf g gSeq w.val.1, (w.val.2.1.val, w.val.2.2)),
      ⟨hmetric_nc w.val.1, by rw [← hpe_symm]; exact hInc_def ▸ w.property⟩⟩
  have htoInitial_cont : Continuous toInitial := Continuous.subtype_mk
    (Continuous.prodMk (hmetric_cont.comp (continuous_fst.comp continuous_subtypeVal))
      (Continuous.prodMk
        (continuous_subtypeVal.comp
          (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)))
        (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))) _
  let pairEnds : {ab : Metric.sphere (0 : ℂ) 1 × Metric.sphere (0 : ℂ) 1 // ab.1 ≠ ab.2} →
      Endpoints := fun ab ↦ ⟨(ab.val.1.val + ab.val.2.val, ab.val.1.val * ab.val.2.val),
        ⟨ab.val.1.val, ab.val.2.val, by simp, by simp, fun h ↦ ab.property (Subtype.ext h), rfl⟩⟩
  have hpairEnds_cont : Continuous pairEnds := Continuous.subtype_mk
    (Continuous.prodMk
      ((continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)).add
        (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)))
      ((continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)).mul
        (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)))) _
  refine ⟨⟨fun w ↦ pairEnds (endpoint (toInitial w)),
    hpairEnds_cont.comp (endpoint.continuous.comp htoInitial_cont)⟩, ?_⟩
  intro w c x hc0 hcp hce
  obtain ⟨c', hc'0, hc'proj, hc'bot, hc'top⟩ := hendpoint (toInitial w)
  have hc_eq : c' = c := covering_path_unique hp c' c (hc'0.trans hc0.symm) fun s ↦ by
    have h1 := hc'proj s; dsimp only [toInitial] at h1
    rw [hpe_symm (c' s), h1, hcp s]
  rw [hc_eq] at hc'bot hc'top
  obtain ⟨a', b', ha', hb', hq⟩ := hce
  apply Subtype.ext
  rw [← hq, tendsto_nhds_unique ha' hc'bot, tendsto_nhds_unique hb' hc'top]
  rfl

private lemma build_ambient_family
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M] [Nonempty M]
    (g h : SmoothMetric B M) (o : M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ j : ℕ, NoConjugatePoints (gSeq j))
    (hconv : Tendsto gSeq atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (hp : IsCoveringMap p)
      (_hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
      (_hdist : ∀ x y : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal (poincareDist (e x) (e y)))
      (ψ : Endpoints →C_c ℝ) (χ : ℂ → ℝ) (_hχ_cont : Continuous χ)
      {rOut B_time : ℝ} (_hrOut_lt : rOut < 1)
      (_hχ_zero : ∀ z : ℂ, rOut < ‖z‖ → χ z = 0)
      (_hline_props : ∀ (k : SmoothMetric B M), k ∈ insert g (range gSeq) →
        ∀ (c : C(ℝ, Disk)) (v : UnitSphere k),
          (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
          Integrable (fun t : ℝ ↦ χ (c t).val) ∧
          (‖(c 0).val‖ ≤ rOut →
            (∫ t : ℝ, χ (c t).val) = ∫ t in Icc (-B_time) B_time, χ (c t).val) ∧
          (∀ x : Endpoints, (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
              Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
            ψ x ≠ 0 → (1 : ℝ) ≤ ∫ t : ℝ, χ (c t).val)),
      let K_disk : Set Disk := {z : Disk | ‖z.val‖ ≤ rOut}
      ∃ F_param : SeqParam → Disk × UnitSphere g → ℝ,
        Continuous (fun q : SeqParam × (Disk × UnitSphere g) ↦ F_param q.1 q.2) ∧
        (∀ (a : SeqParam) (z : Disk × UnitSphere g), z.1 ∉ K_disk → F_param a z = 0) ∧
        ∀ (a : SeqParam) (k : SmoothMetric B M), k = metricOf g gSeq a →
          ∀ (c : C(ℝ, Disk)) (v : UnitSphere k) (x : Endpoints),
            (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
            (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
              Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
            F_param a (c 0, radial k g v) = χ (c 0).val * ψ x / (∫ t : ℝ, χ (c t).val) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  intro e p hp hpe hdist ψ χ hχ_cont rOut B_time hrOut_lt hχ_zero hline_props
  dsimp only
  let rExt : ℝ := (rOut + 1) / 2
  have hrOut_lt_rExt : rOut < rExt := by dsimp only [rExt]; linarith
  have hrExt_lt : rExt < 1 := by dsimp only [rExt]; linarith
  let D_ext : Type := {z : Disk // ‖z.val‖ ≤ rExt}
  have _ : CompactSpace D_ext := isCompact_iff_compactSpace.mp (compact_closedBall_disk hrExt_lt)
  let Y := SeqParam × D_ext × UnitSphere g
  let IncSet : Set Y := {w : Y | p w.2.1.val = baseProjection g w.2.2}
  have hInc_closed : IsClosed IncSet :=
    isClosed_eq
      (p.continuous.comp (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)))
      ((baseProjection g).continuous.comp (continuous_snd.comp continuous_snd))
  let Inc := IncSet
  have _ : CompactSpace Inc := isCompact_iff_compactSpace.mp hInc_closed.isCompact
  obtain ⟨endsOnInc, hendsOnInc⟩ :=
    build_inc_endpoints g h o gSeq hg hgSeq hconv e p hp hpe hdist IncSet rfl
  obtain ⟨liftPath, hliftPath_zero, hliftPath_proj⟩ :=
    joint_lift_path g p hp (fun w : Inc ↦ metricOf g gSeq w.val.1)
      ((continuous_metricOf g gSeq hconv).comp (continuous_fst.comp continuous_subtypeVal))
      (fun w : Inc ↦ w.val.2.1.val)
      (continuous_subtypeVal.comp
        (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)))
      (fun w : Inc ↦ w.val.2.2)
      (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)) (fun w ↦ w.property)
  let T_trunc : Inc → ℝ := fun w ↦ ∫ t in Icc (-B_time) B_time, χ (liftPath (w, t)).val
  have hT_trunc_cont : Continuous T_trunc := by
    have harg : Continuous (fun q : Inc × ℝ ↦ χ (liftPath q).val) :=
      hχ_cont.comp (continuous_subtypeVal.comp liftPath.continuous)
    exact continuous_parametric_integral_of_continuous harg isCompact_Icc
  let q_inc : C(Inc, ℝ) := ⟨fun w ↦ ψ (endsOnInc w) / max (T_trunc w) 1,
    (ψ.continuous.comp endsOnInc.continuous).div (hT_trunc_cont.max continuous_const)
      (fun _ ↦ (lt_of_lt_of_le zero_lt_one (le_max_right _ _)).ne')⟩
  obtain ⟨G, _, hG_ext⟩ := q_inc.exists_extension_forall_mem_of_isClosedEmbedding
    (t := univ) (fun _ ↦ trivial) univ_nonempty hInc_closed.isClosedEmbedding_subtypeVal
  let F_param : SeqParam → Disk × UnitSphere g → ℝ := fun a z ↦
    if hz : ‖z.1.val‖ ≤ rExt then χ z.1.val * G (a, ⟨z.1, hz⟩, z.2) else 0
  refine ⟨F_param, continuous_cutoff_extension g hrOut_lt_rExt χ hχ_cont hχ_zero G, ?_, ?_⟩
  · intro a z hz
    simp only [F_param]
    split_ifs
    · rw [hχ_zero _ (lt_of_not_ge hz), zero_mul]
    · rfl
  · intro a k hk_eq c v x hproj hends
    subst hk_eq
    obtain ⟨_, htrunc, hlb⟩ := hline_props _ (metricOf_mem g gSeq a) c v hproj
    exact eval_ambient_on_line g gSeq p hp ψ χ hrOut_lt_rExt hχ_zero G IncSet rfl
      endsOnInc liftPath hliftPath_zero hliftPath_proj hendsOnInc
      (fun w ↦ congrFun hG_ext w) a c v x hproj hends htrunc (hlb x hends)

private lemma poincareDist_triangle_of_edist
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk),
      (∀ x y : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (poincareDist (e x) (e y))) →
      ∀ x y z : Disk, poincareDist x z ≤ poincareDist x y + poincareDist y z := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  intro e hdist x y z
  have h1 := Manifold.riemannianEDist_triangle
    (I := 𝓘(ℝ, B)) (x := e.symm x) (y := e.symm y) (z := e.symm z)
  rw [hdist, hdist, hdist] at h1
  simp only [e.apply_symm_apply] at h1
  rw [← ENNReal.ofReal_add (poincareDist_nonneg x y) (poincareDist_nonneg y z)] at h1
  exact (ENNReal.ofReal_le_ofReal_iff
    (add_nonneg (poincareDist_nonneg x y) (poincareDist_nonneg y z))).mp h1

private lemma assemble_formula
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ j : ℕ, NoConjugatePoints (gSeq j))
    (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (ψ : Endpoints →C_c ℝ) (χ : ℂ → ℝ) {rOut B_time : ℝ} (hrOut_lt : rOut < 1)
    (F_param : SeqParam → Disk × UnitSphere g → ℝ)
    (hF_cont : Continuous (fun q : SeqParam × (Disk × UnitSphere g) ↦ F_param q.1 q.2))
    (hF_zero : ∀ (a : SeqParam) (z : Disk × UnitSphere g),
      z.1 ∉ {z : Disk | ‖z.val‖ ≤ rOut} → F_param a z = 0)
    (hline_props : ∀ (k : SmoothMetric B M), k ∈ insert g (range gSeq) →
      ∀ (c : C(ℝ, Disk)) (v : UnitSphere k),
        (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
        Integrable (fun t : ℝ ↦ χ (c t).val) ∧
        (‖(c 0).val‖ ≤ rOut →
          (∫ t : ℝ, χ (c t).val) = ∫ t in Icc (-B_time) B_time, χ (c t).val) ∧
        (∀ x : Endpoints, (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
            Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
          ψ x ≠ 0 → (1 : ℝ) ≤ ∫ t : ℝ, χ (c t).val))
    (hF_line : ∀ (a : SeqParam) (k : SmoothMetric B M), k = metricOf g gSeq a →
      ∀ (c : C(ℝ, Disk)) (v : UnitSphere k) (x : Endpoints),
        (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
        (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
        F_param a (c 0, radial k g v) = χ (c 0).val * ψ x / (∫ t : ℝ, χ (c t).val))
    (a : SeqParam) (k : SmoothMetric B M) (hk_eq : k = metricOf g gSeq a) :
    let K_disk : Set Disk := {z : Disk | ‖z.val‖ ≤ rOut}
    Continuous (F_param a) ∧ tsupport (F_param a) ⊆ K_disk ×ˢ univ ∧
    (∀ (c : C(ℝ, Disk)) (v : UnitSphere k) (x : Endpoints),
      (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
      (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
        Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
      Integrable (fun t : ℝ ↦ χ (c t).val) ∧ (ψ x ≠ 0 → (1 : ℝ) ≤ ∫ t : ℝ, χ (c t).val) ∧
        F_param a (c 0, radial k g v) = χ (c 0).val * ψ x / (∫ t : ℝ, χ (c t).val)) ∧
    ∀ (ν : FiniteMeasure (UnitSphere k))
      (lift : Measure (Disk × UnitSphere k)) (α : Measure Endpoints),
      (endpointCurrent k p hp).1 ν lift → (endpointCurrent k p hp).2.2 ν α →
      (∫ x, ψ x ∂α) = ∫ z, F_param a (z.1, radial k g z.2) ∂lift := by
  let K_disk : Set Disk := {z : Disk | ‖z.val‖ ≤ rOut}
  have hK_disk : IsCompact K_disk := compact_closedBall_disk hrOut_lt
  have hK_comp : IsCompact (K_disk ×ˢ (univ : Set (UnitSphere g))) := hK_disk.prod isCompact_univ
  have hf_cont : Continuous (F_param a) :=
    hF_cont.comp (Continuous.prodMk continuous_const continuous_id)
  have hk_mem : k ∈ insert g (range gSeq) := hk_eq ▸ metricOf_mem g gSeq a
  have hk_nc : NoConjugatePoints k := by
    rcases hk_mem with heq | ⟨j, hj⟩
    · rw [heq]; exact hg
    · rw [← hj]; exact hgSeq j
  have hlw : ∀ (c : C(ℝ, Disk)) (v : UnitSphere k) (x : Endpoints),
      (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
      (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
        Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
      Integrable (fun t : ℝ ↦ χ (c t).val) ∧ (ψ x ≠ 0 → (1 : ℝ) ≤ ∫ t : ℝ, χ (c t).val) ∧
        F_param a (c 0, radial k g v) = χ (c 0).val * ψ x / (∫ t : ℝ, χ (c t).val) :=
    fun c v x hproj hends ↦
      ⟨(hline_props k hk_mem c v hproj).1, (hline_props k hk_mem c v hproj).2.2 x hends,
        hF_line a k hk_eq c v x hproj hends⟩
  exact ⟨hf_cont, closure_minimal (fun z hz ↦ by
    by_contra hn; exact hz (hF_zero a z fun hm ↦ hn ⟨hm, trivial⟩)) hK_comp.isClosed, hlw,
    integral_formula_of_linewise g k hk_nc o e p hp hpe ψ χ K_disk hK_disk (F_param a)
      hf_cont (hF_zero a) hlw⟩

/-- Step 1 assembly: build the common smooth cutoff `χ`, radius `r`, outer cutoff radius `rOut`,
and uniform linewise bounds from `uniformHyperbolicTracking`. -/
private lemma build_cutoff_data
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]
    (g h : SmoothMetric B M) (o : M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ j : ℕ, NoConjugatePoints (gSeq j))
    (hconv : Tendsto gSeq atTop (𝓝 g))
    (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M))
    (hpe : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (hdist : ∀ x y : UniversalCover o,
      letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      let z : ℂ := (e x).val
      let w : ℂ := (e y).val
      Manifold.riemannianEDist 𝓘(ℝ, B) x y =
        ENNReal.ofReal
          (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))))
    (ψ : Endpoints →C_c ℝ) :
    ∃ (χ : ℂ → ℝ) (r rOut B_time : ℝ),
      ContDiff ℝ ∞ χ ∧ HasCompactSupport χ ∧ tsupport χ ⊆ Disk ∧
      (∀ z : ℂ, 0 ≤ χ z) ∧ 0 < r ∧ r < rOut ∧ rOut < 1 ∧
      EqOn χ 1 (Metric.closedBall 0 r) ∧ (∀ z : ℂ, rOut < ‖z‖ → χ z = 0) ∧
      ∀ (k : SmoothMetric B M), k ∈ insert g (range gSeq) →
        ∀ (c : C(ℝ, Disk)) (v : UnitSphere k),
          (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
          Integrable (fun t : ℝ ↦ χ (c t).val) ∧
          (‖(c 0).val‖ ≤ rOut →
            (∫ t : ℝ, χ (c t).val) = ∫ t in Icc (-B_time) B_time, χ (c t).val) ∧
          (∀ x : Endpoints, (∃ a' b' : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a') ∧
              Tendsto (fun t ↦ (c t).val) atTop (𝓝 b') ∧ (a' + b', a' * b') = x.val) →
            ψ x ≠ 0 → (1 : ℝ) ≤ ∫ t : ℝ, χ (c t).val) := by
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  obtain ⟨scale, δ_hyp, hscale, hδ_hyp, hgromov, htrack⟩ :=
    Grassmannian.Surfaces.uniformHyperbolicTracking o h g gSeq hg hgSeq hconv e hdist
  have htri := poincareDist_triangle_of_edist h o e hdist
  obtain ⟨c₀, hc₀, hsep⟩ := endpoint_min_sep ψ
  let R₁ : ℝ := max 0 (Real.log (4 / c₀) + 2 * δ_hyp) + 92 * scale ^ 2 * δ_hyp + scale
  have hR₁ : 0 ≤ R₁ := by
    have : 0 ≤ max (0 : ℝ) (Real.log (4 / c₀) + 2 * δ_hyp) := le_max_left _ _
    have : 0 ≤ 92 * scale ^ 2 * δ_hyp := by positivity
    dsimp only [R₁]; linarith
  let r : ℝ := max (1 / 2) (Real.tanh (R₁ / 2))
  have hr_pos : 0 < r := lt_of_lt_of_le (by norm_num) (le_max_left _ _)
  have hr_lt : r < 1 := max_lt (by norm_num) (Real.tanh_lt_one _)
  let rOut : ℝ := (r + 1) / 2
  have hr_lt_rOut : r < rOut := by dsimp only [rOut]; linarith
  have hrOut_lt : rOut < 1 := by dsimp only [rOut]; linarith
  let bump : ContDiffBump (0 : ℂ) := ⟨r, rOut, hr_pos, hr_lt_rOut⟩
  let χ : ℂ → ℝ := bump
  have hχ_zero : ∀ z : ℂ, rOut < ‖z‖ → χ z = 0 := fun z hz ↦
    image_eq_zero_of_notMem_tsupport (by
      rw [bump.tsupport_eq, Metric.mem_closedBall, dist_zero_right]; linarith)
  let B_time : ℝ := 2 * scale * (2 * Real.arsinh (rOut / Real.sqrt (1 - rOut ^ 2)))
  refine ⟨χ, r, rOut, B_time, bump.contDiff, bump.hasCompactSupport,
    by rw [bump.tsupport_eq]; exact Metric.closedBall_subset_ball hrOut_lt,
    fun _ ↦ bump.nonneg, hr_pos, hr_lt_rOut, hrOut_lt,
    fun _ hz ↦ bump.one_of_mem_closedBall hz, hχ_zero, fun k hk c v hproj ↦ ?_⟩
  obtain ⟨hqi, a, b, hab, hc_bot, hc_top, ⟨l, hl_iso, hl_bot, hl_top, _, hl_trk⟩, _⟩ :=
    htrack k hk v c fun t ↦ by rw [← hpe (e.symm (c t)), e.apply_symm_apply, hproj t]
  exact linewise_cutoff_bounds hscale hc₀ hrOut_lt rfl rfl (le_max_right _ _) hR₁ htri hgromov
    χ bump.continuous (fun _ ↦ bump.nonneg) (fun _ hz ↦ bump.one_of_mem_closedBall hz)
    hχ_zero ψ hsep c hqi a b hab hc_bot hc_top l hl_iso hl_bot hl_top hl_trk

/-- A compact endpoint test has a common cutoff formula for local lifts along a
smoothly convergent sequence. Its radially transported integrands converge
uniformly on a common compact support. -/
theorem currentTestRepresentation
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (o : M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ j : ℕ, NoConjugatePoints (gSeq j))
    (hconv : Tendsto gSeq atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    let X := disk × UnitSphere g
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ ψ : E →C_c ℝ,
        let hasEnds : C(ℝ, disk) → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        ∃ (χ : ℂ → ℝ) (r δ : ℝ) (K : Set X) (FSeq : ℕ → X → ℝ) (F : X → ℝ),
          ContDiff ℝ ∞ χ ∧ HasCompactSupport χ ∧ tsupport χ ⊆ disk ∧
          (∀ z : ℂ, 0 ≤ χ z) ∧ 0 < r ∧ r < 1 ∧ EqOn χ 1 (Metric.closedBall 0 r) ∧
          0 < δ ∧ IsCompact K ∧
          let Formula : SmoothMetric B M → (X → ℝ) → Prop := fun k f ↦
            Continuous f ∧ tsupport f ⊆ K ∧
            (∀ (c : C(ℝ, disk)) (v : UnitSphere k) (x : E),
              (∀ t : ℝ, p (c t) = baseProjection k (geodesicFlow k t v)) →
              hasEnds c x →
              Integrable (fun t : ℝ ↦ χ (c t).val) ∧
                (ψ x ≠ 0 → δ ≤ ∫ t : ℝ, χ (c t).val) ∧
                f (c 0, radial k g v) =
                  χ (c 0).val * ψ x / (∫ t : ℝ, χ (c t).val)) ∧
            ∀ (ν : FiniteMeasure (UnitSphere k))
              (lift : Measure (disk × UnitSphere k)) (α : Measure E),
              (endpointCurrent k p hp).1 ν lift →
              (endpointCurrent k p hp).2.2 ν α →
              (∫ x, ψ x ∂α) = ∫ z, f (z.1, radial k g z.2) ∂lift
          (∀ j : ℕ, Formula (gSeq j) (FSeq j)) ∧ Formula g F ∧
            TendstoUniformly FSeq F atTop := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  have _ : Nonempty M := ⟨o⟩
  dsimp only
  intro e p hp hpe hdist ψ
  obtain ⟨χ, r, rOut, B_time, hχ_smooth, hχ_supp, hχ_disk, hχ_nonneg, hr_pos, hr_lt_rOut,
      hrOut_lt, hχ_one, hχ_zero, hline_props⟩ :=
    build_cutoff_data g h o gSeq hg hgSeq hconv e p hpe hdist ψ
  obtain ⟨F_param, hF_cont, hF_zero, hF_line⟩ :=
    build_ambient_family g h o gSeq hg hgSeq hconv e p hp hpe hdist ψ χ hχ_smooth.continuous
      hrOut_lt hχ_zero hline_props
  have hK_comp : IsCompact ({z : Disk | ‖z.val‖ ≤ rOut} ×ˢ (univ : Set (UnitSphere g))) :=
    (compact_closedBall_disk hrOut_lt).prod isCompact_univ
  have hFormula := assemble_formula g o gSeq hg hgSeq e p hp hpe ψ χ hrOut_lt
    F_param hF_cont hF_zero hline_props hF_line
  exact ⟨χ, r, 1, {z : Disk | ‖z.val‖ ≤ rOut} ×ˢ univ, fun j z ↦ F_param (seqParamAt j) z,
    F_param seqParamLim, hχ_smooth, hχ_supp, hχ_disk, hχ_nonneg, hr_pos, hr_lt_rOut.trans hrOut_lt,
    hχ_one, zero_lt_one, hK_comp,
    fun j ↦ hFormula (seqParamAt j) (gSeq j) (metricOf_at g gSeq j).symm,
    hFormula seqParamLim g (metricOf_lim g gSeq).symm,
    tendstoUniformly_of_compact_support F_param hF_cont ({z : Disk | ‖z.val‖ ≤ rOut} ×ˢ univ)
      hK_comp (fun a z hz ↦ hF_zero a z (fun hm ↦ hz ⟨hm, trivial⟩))⟩

end Grassmannian.Surfaces
