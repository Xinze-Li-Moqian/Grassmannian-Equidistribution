import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Grassmannian.Analysis.Analytic.DerivativeBounds
import Mathlib.Analysis.Calculus.ContDiff.Bounds
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Analytic
import Mathlib.Analysis.SpecialFunctions.Exp

/-! A real-variable finite jet estimate for the manuscript's normalized phase.
The analytic map is differentiated only once before estimating its jets.
No complexification, power series composition, or holomorphic cutoff is needed. -/

open Filter Set Grassmannian.Microlocal
open scoped ContDiff Topology
namespace PhasePrototype

-- Same elementary geometric majorant as in WeightedLeibniz.
private theorem leibniz_term {C M R : ℝ} (hC : 0 ≤ C) (hM : 0 ≤ M) (hR : 0 ≤ R)
    {n i : ℕ} (hi : i ≤ n) (hn : 2 * C * n ≤ R) :
    (n.choose i : ℝ) * (C * C ^ i * i.factorial) * (M * R ^ (n - i)) ≤
      (1 / 2 : ℝ) ^ i * (C * M * R ^ n) := by
  have hc : (i.factorial : ℝ) * (n.choose i : ℝ) ≤ (n : ℝ) ^ i := by
    exact_mod_cast (Nat.descFactorial_eq_factorial_mul_choose n i ▸
      n.descFactorial_le_pow i : i.factorial * n.choose i ≤ n ^ i)
  calc
    _ = (i.factorial * (n.choose i : ℝ)) * C ^ i * (C * M * R ^ (n - i)) := by ring
    _ ≤ (n : ℝ) ^ i * C ^ i * (C * M * R ^ (n - i)) := by gcongr
    _ = ((n : ℝ) * C) ^ i * (C * M * R ^ (n - i)) := by rw [mul_pow]
    _ ≤ (1 / 2 * R) ^ i * (C * M * R ^ (n - i)) := by
      exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity)
        (by linarith : (n : ℝ) * C ≤ 1 / 2 * R) _) (by positivity)
    _ = _ := by
      rw [mul_pow, show R ^ n = R ^ i * R ^ (n - i) by
        rw [← pow_add, Nat.add_sub_of_le hi]]
      ring

variable {E F G H : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G] [NormedAddCommGroup H] [NormedSpace ℝ H]

private theorem analytic_bilinear (B : F →L[ℝ] G →L[ℝ] H) (hB : ‖B‖ ≤ 1)
    {x : E} {f : E → F} {g : E → G} (hf : ContDiffAt ℝ ∞ f x) (hg : ContDiffAt ℝ ∞ g x)
    {C M R : ℝ} (hC : 0 ≤ C) (hM : 0 ≤ M) (hR : 0 ≤ R)
    (ha : ∀ i : ℕ, ‖iteratedFDeriv ℝ i f x‖ ≤ C * C ^ i * i.factorial)
    {n : ℕ} (hn : 2 * C * n ≤ R)
    (hb : ∀ j ≤ n, ‖iteratedFDeriv ℝ j g x‖ ≤ M * R ^ j) :
    ‖iteratedFDeriv ℝ n (fun y ↦ B (f y) (g y)) x‖ ≤ 2 * (C * M * R ^ n) := by
  obtain ⟨U, hU, hu⟩ := hf.contDiffOn (m := n) (by simp) (by simp)
  obtain ⟨V, hV, hv⟩ := hg.contDiffOn (m := n) (by simp) (by simp)
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp (inter_mem hU hV)
  have h := B.norm_iteratedFDerivWithin_le_of_bilinear_of_le_one
    (hu.mono (hw.trans inter_subset_left)) (hv.mono (hw.trans inter_subset_right))
    ho.uniqueDiffOn hx (n := n) le_rfl hB
  simp only [fun i ↦ iteratedFDerivWithin_of_isOpen (𝕜 := ℝ) (f := f) i ho hx,
    fun i ↦ iteratedFDerivWithin_of_isOpen (𝕜 := ℝ) (f := g) i ho hx,
    iteratedFDerivWithin_of_isOpen (𝕜 := ℝ) (f := fun y ↦ B (f y) (g y)) n ho hx] at h
  refine h.trans ?_
  calc
    _ ≤ ∑ i ∈ Finset.range (n + 1), (1 / 2 : ℝ) ^ i * (C * M * R ^ n) := by
      refine Finset.sum_le_sum fun i hi ↦ ?_
      refine le_trans ?_ (leibniz_term hC hM hR (Nat.le_of_lt_succ (Finset.mem_range.mp hi)) hn)
      exact mul_le_mul (mul_le_mul_of_nonneg_left (ha i) (by positivity))
        (hb _ (Nat.sub_le _ _)) (norm_nonneg _) (by positivity)
    _ ≤ _ := by
      rw [← Finset.sum_mul]
      exact mul_le_mul_of_nonneg_right (sum_geometric_two_le _) (by positivity)

universe u
/-- Unlike the generic bound with an extra factorial, this respects the cutoff scale D ≥ n. -/
theorem compose {Y Z : Type u} [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    [NormedAddCommGroup Z] [NormedSpace ℝ Z] {Q : E → Y} {B : Y → Z}
    {x : E} (hQ : AnalyticAt ℝ Q x) [CompleteSpace Y] (hB : ContDiff ℝ ∞ B)
    {C D M : ℝ} (hC : 0 ≤ C) (hM : 0 ≤ M)
    (ha : ∀ i : ℕ, ‖iteratedFDeriv ℝ i (fderiv ℝ Q) x‖ ≤ C * C ^ i * i.factorial)
    {n : ℕ} (hn : n ≤ D)
    (hb : ∀ j ≤ n, ‖iteratedFDeriv ℝ j B (Q x)‖ ≤ M * D ^ j) :
    ‖iteratedFDeriv ℝ n (B ∘ Q) x‖ ≤ M * (2 * C * D) ^ n := by
  induction n using Nat.case_strong_induction_on generalizing Z M with
  | zero => simpa [norm_iteratedFDeriv_zero] using hb 0 le_rfl
  | succ n ih =>
    have hD := (Nat.cast_nonneg _).trans hn
    have hc : fderiv ℝ (B ∘ Q) =ᶠ[𝓝 x]
        fun y ↦ (ContinuousLinearMap.compL ℝ E Y Z).flip (fderiv ℝ Q y)
          ((fderiv ℝ B ∘ Q) y) := by
      filter_upwards [hQ.eventually_analyticAt] with y hy
      exact fderiv_comp y (hB.differentiable (by simp) _) hy.differentiableAt
    rw [iteratedFDeriv_succ_eq_comp_right, Function.comp_apply, LinearIsometryEquiv.norm_map,
      (hc.iteratedFDeriv (𝕜 := ℝ) n).self_of_nhds]
    have hd : ContDiff ℝ ∞ (fderiv ℝ B) := hB.fderiv_right (by simp)
    refine (analytic_bilinear (ContinuousLinearMap.compL ℝ E Y Z).flip
      (by rw [ContinuousLinearMap.opNorm_flip]; exact ContinuousLinearMap.norm_compL_le ..)
      hQ.fderiv.contDiffAt (hd.contDiffAt.comp x hQ.contDiffAt)
      hC (M := M * D) (by positivity) (R := 2*C*D) (by positivity) ha
      (mul_le_mul_of_nonneg_left ((Nat.cast_le.mpr n.le_succ).trans hn) (by positivity))
      ?_).trans_eq ?_
    · intro i hi
      refine ih i hi hd (by positivity) ((Nat.cast_le.mpr (hi.trans n.le_succ)).trans hn) ?_
      intro j hj
      have h := hb (j+1) (Nat.succ_le_succ (hj.trans hi))
      rw [iteratedFDeriv_succ_eq_comp_right, Function.comp_apply, LinearIsometryEquiv.norm_map,
        pow_succ', ← mul_assoc] at h
      exact h
    · rw [pow_succ]; ring

variable [CompleteSpace E] [FiniteDimensional ℝ E]

/-- Normalize only the last coordinate, keeping all parameters fixed. -/
def change (p : E × ℝ → ℝ) (z : E × ℝ) := (z.1, p z)

private theorem invert {p : E × ℝ → ℝ} {z : E × ℝ}
    (hp : AnalyticAt ℝ p z) (hne : fderiv ℝ p z (0, 1) ≠ 0) :
    ∃ I : E × ℝ → E × ℝ, AnalyticAt ℝ I (change p z) ∧
      (∀ᶠ y in 𝓝 z, I (change p y) = y) ∧
      ∀ᶠ w in 𝓝 (change p z), change p (I w) = w := by
  let L := (ContinuousLinearMap.fst ℝ E ℝ).prod (fderiv ℝ p z)
  have hi : LinearMap.ker L.toLinearMap = ⊥ := by
    apply LinearMap.ker_eq_bot'.mpr
    rintro ⟨a,b⟩ h
    change (a, fderiv ℝ p z (a,b)) = (0,0) at h
    obtain ⟨rfl,hb⟩ := Prod.mk.inj h
    rw [show ((0,b) : E × ℝ) = b • (0, (1 : ℝ)) by simp, map_smul, smul_eq_mul] at hb
    simp [(mul_eq_zero.mp hb).resolve_right hne]
  have hs := LinearMap.range_eq_top.mpr (LinearMap.injective_iff_surjective.mp
    (LinearMap.ker_eq_bot.mp hi))
  let e := ContinuousLinearEquiv.ofBijective L hi hs
  have hd : HasStrictFDerivAt (change p) (e : (E × ℝ) →L[ℝ] E × ℝ) z :=
    hasStrictFDerivAt_fst.prodMk hp.hasStrictFDerivAt
  exact ⟨hd.localInverse _ _ _, (hd.toOpenPartialHomeomorph _).analyticAt_symm'
    hd.mem_toOpenPartialHomeomorph_source (analyticAt_fst.prod hp)
    hd.hasFDerivAt.fderiv, hd.eventually_left_inverse, hd.eventually_right_inverse⟩

noncomputable def jac (I : E × ℝ → E × ℝ) (w : E × ℝ) :=
  fderiv ℝ (Prod.snd ∘ I) w (0, 1)

variable {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y]

/-- The estimate concerns the full joint jet, hence controls the angular jet too. -/
def Good (p : E × ℝ → ℝ) (R : E × ℝ → Y) (z : E × ℝ) (C : ℝ) :=
  ∃ I : E × ℝ → E × ℝ, AnalyticAt ℝ I (change p z) ∧ I (change p z) = z ∧
    (∀ᶠ w in 𝓝 (change p z), change p (I w) = w) ∧
    ∀ (B : Y → ℂ), ContDiff ℝ ∞ B → ∀ (M D : ℝ), 0 ≤ M → ∀ n : ℕ, n ≤ D →
      (∀ j ≤ n, ‖iteratedFDeriv ℝ j B (R z)‖ ≤ M * D ^ j) →
      ‖iteratedFDeriv ℝ n (fun w ↦ jac I w • B (R (I w))) (change p z)‖ ≤
        2 * (C * M * (2 * C * D) ^ n)

omit [CompleteSpace E] [FiniteDimensional ℝ E] [CompleteSpace Y] in
private theorem Good.mono {p : E × ℝ → ℝ} {R : E × ℝ → Y} {z : E × ℝ} {C C' : ℝ}
    (h : Good p R z C) (hc : 0 ≤ C) (hle : C ≤ C') : Good p R z C' := by
  obtain ⟨I, ha, hl, hr, hb⟩ := h
  refine ⟨I, ha, hl, hr, fun B hB M D hM n hn hjet ↦ (hb B hB M D hM n hn hjet).trans ?_⟩
  have := (Nat.cast_nonneg _).trans hn
  have := hc.trans hle
  gcongr

private theorem nearby {p : E × ℝ → ℝ} {R : E × ℝ → Y} {z : E × ℝ}
    (hp : AnalyticAt ℝ p z) (hR : AnalyticAt ℝ R z) (hne : fderiv ℝ p z (0, 1) ≠ 0) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ᶠ y in 𝓝 z, Good p R y C := by
  obtain ⟨I, ha, hl, hr⟩ := invert hp hne
  have hQ := hR.comp_of_eq ha hl.self_of_nhds
  let ev := ContinuousLinearMap.apply ℝ ℝ ((0,1) : E × ℝ)
  have hj : AnalyticAt ℝ (jac I) (change p z) :=
    (ev.analyticAt _).comp (analyticAt_snd.comp ha).fderiv
  obtain ⟨A, hA, hq⟩ := factorial_bound_of_analyticAt hQ.fderiv
  obtain ⟨J, hJ, hjb⟩ := factorial_bound_of_analyticAt hj
  let C := max A J
  have hc : 1 ≤ C := hA.trans (le_max_left _ _)
  have hc' := zero_le_one.trans hc
  have ht : Tendsto (change p) (𝓝 z) (𝓝 (change p z)) := (analyticAt_fst.prod hp).continuousAt
  refine ⟨C, hc, ?_⟩
  filter_upwards [hl, ht.eventually hr.eventually_nhds, ht.eventually ha.eventually_analyticAt,
    ht.eventually hQ.eventually_analyticAt, ht.eventually hj.eventually_analyticAt,
    ht.eventually hq, ht.eventually hjb] with y hy hy' hi hQy hjy hqy hjby
  refine ⟨I, hi, hy, hy', fun B hB M D hM n hn hjet ↦ ?_⟩
  have hD := (Nat.cast_nonneg _).trans hn
  refine analytic_bilinear (ContinuousLinearMap.lsmul ℝ ℝ : ℝ →L[ℝ] ℂ →L[ℝ] ℂ)
    ContinuousLinearMap.opNorm_lsmul_le hjy.contDiffAt (hB.contDiffAt.comp _ hQy.contDiffAt)
    hc' hM (by positivity) ?_ (mul_le_mul_of_nonneg_left hn (by positivity)) ?_
  · intro i
    have := zero_le_one.trans hJ
    have : J ≤ C := le_max_right _ _
    exact (hjby i).trans (by gcongr)
  · intro j hj'
    refine compose hQy hB hc' hM ?_ ((Nat.cast_le.mpr hj').trans hn) ?_
    · intro i
      have := zero_le_one.trans hA
      have : A ≤ C := le_max_left _ _
      exact (hqy i).trans (by gcongr)
    · intro k hk
      rw [Function.comp_apply, hy]
      exact hjet k (hk.trans hj')

theorem compact_phase {p : E × ℝ → ℝ} {R : E × ℝ → Y} {K : Set (E × ℝ)}
    (hK : IsCompact K) (hp : AnalyticOnNhd ℝ p K) (hR : AnalyticOnNhd ℝ R K)
    (hne : ∀ z ∈ K, fderiv ℝ p z (0, 1) ≠ 0) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ z ∈ K, Good p R z C := by
  refine hK.induction_on ?_ ?_ ?_ ?_
  · exact ⟨1, le_rfl, by simp⟩
  · rintro s t h ⟨C, hc, hh⟩
    exact ⟨C, hc, fun z hz ↦ hh z (h hz)⟩
  · rintro s t ⟨C, hc, hh⟩ ⟨D, hd, hk⟩
    refine ⟨max C D, hc.trans (le_max_left _ _), ?_⟩
    rintro z (hz | hz)
    · exact (hh z hz).mono (zero_le_one.trans hc) (le_max_left _ _)
    · exact (hk z hz).mono (zero_le_one.trans hd) (le_max_right _ _)
  · intro z hz
    obtain ⟨C, hc, hh⟩ := nearby (hp z hz) (hR z hz) (hne z hz)
    exact ⟨_, mem_nhdsWithin_of_mem_nhds hh, C, hc, fun _ h ↦ h⟩

omit [CompleteSpace E] [FiniteDimensional ℝ E] in
private theorem restrict_angle {f : E × ℝ → ℂ} {x : E} {p : ℝ}
    (hf : ContDiffAt ℝ ∞ f (x,p)) (n : ℕ) :
    ‖iteratedDeriv n (fun t ↦ f (x,t)) p‖ ≤ ‖iteratedFDeriv ℝ n f (x,p)‖ := by
  let L := ContinuousLinearMap.inr ℝ E ℝ
  have hL : ‖L‖ ≤ 1 := by
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro y
    simp [L, Prod.norm_def]
  let g : E × ℝ → ℂ := fun z ↦ f (z + (x,0))
  have he : L p + (x,0) = (x,p) := by simp [L]
  have hshift : ContDiffAt ℝ ∞ f (L p + (x,0)) := by rwa [he]
  have hg : ContDiffAt ℝ ∞ g (L p) :=
    hshift.comp (f := fun y ↦ y + (x,0)) (L p) (contDiffAt_id.add contDiffAt_const)
  obtain ⟨U, hu, hgu⟩ := hg.contDiffOn (m := n) (by simp) (by simp)
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have hp : IsOpen (L ⁻¹' V) := ho.preimage L.continuous
  have h := L.iteratedFDerivWithin_comp_right (hgu.mono hv) ho.uniqueDiffOn
    hp.uniqueDiffOn hx (i := n) le_rfl
  rw [iteratedFDerivWithin_of_isOpen n hp hx, iteratedFDerivWithin_of_isOpen n ho hx] at h
  have hfg : (fun t ↦ f (x,t)) = g ∘ L := by funext t; simp [g,L]
  rw [← norm_iteratedFDeriv_eq_norm_iteratedDeriv, hfg, h]
  refine (ContinuousMultilinearMap.norm_compContinuousLinearMap_le ..).trans ?_
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, g,
    iteratedFDeriv_comp_add_right, he]
  exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hL)

/-- Fixed-radius holomorphic extensions are unnecessary. A real analytic inverse germ
at each normalized parameter suffices, with one uniform derivative constant. -/
theorem angular_factorial {p : E × ℝ → ℝ} {R : E × ℝ → Y} {K : Set (E × ℝ)}
    (hK : IsCompact K) (hp : AnalyticOnNhd ℝ p K) (hR : AnalyticOnNhd ℝ R K)
    (hne : ∀ z ∈ K, fderiv ℝ p z (0, 1) ≠ 0) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ z ∈ K, ∃ I : E × ℝ → E × ℝ,
      AnalyticAt ℝ I (change p z) ∧ I (change p z) = z ∧
      (∀ᶠ w in 𝓝 (change p z), change p (I w) = w) ∧
      ∀ (B : Y → ℂ), ContDiff ℝ ∞ B → ∀ (M D : ℝ), 0 ≤ M → 1 ≤ D → ∀ n : ℕ,
        (∀ j ≤ n, ‖iteratedFDeriv ℝ j B (R z)‖ ≤ M * (D*n) ^ j) →
        ‖iteratedDeriv n (fun t ↦ jac I (z.1,t) • B (R (I (z.1,t)))) (p z)‖ ≤
          2 * (C * M * ((2 * C * D * Real.exp 1) ^ n * n.factorial)) := by
  obtain ⟨C, hc, hu⟩ := compact_phase hK hp hR hne
  refine ⟨C, hc, fun z hz ↦ ?_⟩
  obtain ⟨I, hi, hl, hr, hb⟩ := hu z hz
  refine ⟨I, hi, hl, hr, fun B hB M D hM hD n hn ↦ ?_⟩
  let ev := ContinuousLinearMap.apply ℝ ℝ ((0,1) : E × ℝ)
  have hj : AnalyticAt ℝ (jac I) (change p z) :=
    (ev.analyticAt _).comp (analyticAt_snd.comp hi).fderiv
  have hQ := (hR z hz).comp_of_eq hi hl
  have hf : ContDiffAt ℝ ∞ (fun w ↦ jac I w • B (R (I w))) (change p z) :=
    hj.contDiffAt.smul (hB.contDiffAt.comp _ hQ.contDiffAt)
  refine (restrict_angle hf n).trans ((hb B hB M _ hM n
    (le_mul_of_one_le_left (Nat.cast_nonneg _) hD) hn).trans ?_)
  have hpow : (n : ℝ) ^ n ≤ Real.exp 1 ^ n * n.factorial := by
    rw [← div_le_iff₀ (by positivity : (0:ℝ) < n.factorial), ← Real.exp_natCast_mul, mul_one]
    exact Real.pow_div_factorial_le_exp _ (Nat.cast_nonneg _) n
  rw [← mul_assoc (2*C) D, mul_pow (2*C*D) (n:ℝ), mul_pow (2*C*D) (Real.exp 1), mul_assoc
    ((2*C*D)^n)]
  have := zero_le_one.trans hc
  have := zero_le_one.trans hD
  gcongr

end PhasePrototype
#print axioms PhasePrototype.angular_factorial
