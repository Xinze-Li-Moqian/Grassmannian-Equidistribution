module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import GrassmannianYangyang.Frozen.Paper.AnnularScaling
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# Native proof of `GE-S3-iterate` (`annularIteration`)

Controls all prefixes `G^[j]` (`j ≤ q`) and establishes the uniform `O_{C¹}(q^{-1/2})` error
estimate on `ann = [π/|b|, 5π/|b|]` for every allowed smooth lift `G` on the enlarged annulus
`large = [π/(2|b|), 6π/|b|]`, via `GrassmannianYangyang.annularScaling` (`GE-S3-scale`).
-/

@[expose] public noncomputable section

open Filter Set Real
open scoped Topology ContDiff

namespace GrassmannianYangyang.Provider

local notation "Plane" => ℝ × ℝ

/-! ### Step 1 & 2: Uniqueness of allowed lifts and transfer on the open interior -/

private lemma lift_unique_at {a : ℝ} {q : ℕ} (hq : 0 < q) {p u v : Plane}
    (hu2 : 0 < u.2) (hv2 : 0 < v.2)
    (hu1 : |u.1 - p.1 - a| < π) (hv1 : |v.1 - p.1 - a| < π)
    (hch : (√(2 * u.2 / q) : ℂ) * Complex.exp (Complex.I * u.1) =
      (√(2 * v.2 / q) : ℂ) * Complex.exp (Complex.I * v.1)) : u = v := by
  have hq_pos : (0 : ℝ) < q := by exact_mod_cast hq
  have hnorm_exp : ∀ t : ℝ, ‖Complex.exp (Complex.I * (t : ℂ))‖ = 1 := fun t ↦ by
    rw [mul_comm]; exact Complex.norm_exp_ofReal_mul_I t
  have hsq_eq : 2 * u.2 / (q : ℝ) = 2 * v.2 / (q : ℝ) := by
    have h1 := congrArg (fun z : ℂ ↦ ‖z‖ ^ 2) hch
    simp only [norm_mul, hnorm_exp, mul_one, Complex.norm_real, Real.norm_eq_abs, sq_abs] at h1
    rwa [Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)] at h1
  have h2 : u.2 = v.2 := by
    have h' : 2 * u.2 = 2 * v.2 := (div_left_inj₀ hq_pos.ne').mp hsq_eq
    linarith
  have hrad_ne : (√(2 * u.2 / q) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (Real.sqrt_pos.mpr (by positivity)).ne'
  rw [← h2] at hch
  have hexp : Complex.exp (Complex.I * u.1) = Complex.exp (Complex.I * v.1) :=
    mul_left_cancel₀ hrad_ne hch
  obtain ⟨k, hk⟩ := Complex.exp_eq_exp_iff_exists_int.mp hexp
  have him : u.1 = v.1 + (k : ℝ) * (2 * π) := by
    have h := congrArg Complex.im hk
    simp only [Complex.mul_im, Complex.mul_re, Complex.I_re, Complex.I_im, Complex.ofReal_re,
      Complex.ofReal_im, zero_mul, one_mul, add_zero, sub_zero, Complex.add_im, Complex.intCast_re,
      Complex.intCast_im, Complex.re_ofNat, Complex.im_ofNat, mul_zero] at h
    linarith
  have hdiff_lt : |u.1 - v.1| < 2 * π := by
    have hsub : u.1 - v.1 = (u.1 - p.1 - a) - (v.1 - p.1 - a) := by ring
    rw [hsub]
    exact (abs_sub _ _).trans_lt (by linarith)
  have hk_abs : |(k : ℝ)| < 1 := by
    have h1 : |(k : ℝ)| * (2 * π) < 1 * (2 * π) := by
      have h2' : u.1 - v.1 = (k : ℝ) * (2 * π) := by linarith
      rw [h2', abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * π)] at hdiff_lt
      linarith
    exact lt_of_mul_lt_mul_right h1 (by positivity)
  have hk0 : k = 0 := by
    have hlt : (-1 : ℝ) < k ∧ (k : ℝ) < 1 := abs_lt.mp hk_abs
    have h1 : (-1 : ℤ) < k := by exact_mod_cast hlt.1
    have h2 : k < (1 : ℤ) := by exact_mod_cast hlt.2
    omega
  have h1 : u.1 = v.1 := by simpa [hk0] using him
  exact Prod.ext h1 h2

/-! ### Step 3 & 4: Affine shear model `H`, derivative `A`, and prefix induction -/

/-- The affine shear linear part `A (u, v) = (u + (b/q) v, v)` of the model map. -/
private def shearLin (b : ℝ) (q : ℕ) : Plane →L[ℝ] Plane :=
  (ContinuousLinearMap.fst ℝ ℝ ℝ + (b / q) • ContinuousLinearMap.snd ℝ ℝ ℝ).prod
    (ContinuousLinearMap.snd ℝ ℝ ℝ)

private lemma shearLin_apply (b : ℝ) (q : ℕ) (v : Plane) :
    shearLin b q v = (v.1 + b / q * v.2, v.2) := by
  simp [shearLin, smul_eq_mul]

private lemma shearLin_opNorm_le (b : ℝ) {q : ℕ} (hq : 0 < q) :
    ‖shearLin b q‖ ≤ 1 + |b| / q := by
  have hq_pos : (0 : ℝ) < q := by exact_mod_cast hq
  refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun v ↦ ?_
  rw [shearLin_apply, Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
  have hv1 : |v.1| ≤ ‖v‖ := le_max_left ‖v.1‖ ‖v.2‖
  have hv2 : |v.2| ≤ ‖v‖ := le_max_right ‖v.1‖ ‖v.2‖
  refine max_le ?_ ?_
  · calc |v.1 + b / q * v.2| ≤ |v.1| + |b / (q : ℝ) * v.2| := abs_add_le _ _
      _ = |v.1| + |b| / q * |v.2| := by rw [abs_mul, abs_div, Nat.abs_cast]
      _ ≤ ‖v‖ + |b| / q * ‖v‖ := by gcongr
      _ = (1 + |b| / q) * ‖v‖ := by ring
  · have hnonneg : 0 ≤ |b| / (q : ℝ) * ‖v‖ := by positivity
    linarith

private lemma model_iterate (a b : ℝ) (q : ℕ) (j : ℕ) (p : Plane) :
    (fun x : Plane ↦ (x.1 + a + b * x.2 / q, x.2))^[j] p =
      (p.1 + j * a + j * (b * p.2 / q), p.2) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply', ih]
    ext
    · change p.1 + j * a + j * (b * p.2 / q) + a + b * p.2 / q =
        p.1 + ((j + 1 : ℕ) : ℝ) * a + ((j + 1 : ℕ) : ℝ) * (b * p.2 / q)
      push_cast; ring
    · rfl

private lemma model_hasFDerivAt (a b : ℝ) (q : ℕ) (p : Plane) :
    HasFDerivAt (fun x : Plane ↦ (x.1 + a + b * x.2 / q, x.2)) (shearLin b q) p := by
  have ha : HasFDerivAt (fun x : Plane ↦ x.1 + a) (ContinuousLinearMap.fst ℝ ℝ ℝ) p :=
    (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.add_const a
  have hb : HasFDerivAt (fun x : Plane ↦ b * x.2 / q)
      ((b / q) • ContinuousLinearMap.snd ℝ ℝ ℝ) p := by
    have h' := ((ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt (x := p)).const_mul (b / q)
    simpa [mul_div_assoc, div_mul_eq_mul_div] using h'
  exact (ha.add hb).prodMk (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt

private lemma model_sub_eq_shearLin (a b : ℝ) (q : ℕ) (x y : Plane) :
    ((x.1 + a + b * x.2 / q, x.2) : Plane) - (y.1 + a + b * y.2 / q, y.2) =
      shearLin b q (x - y) := by
  rw [shearLin_apply]
  ext
  · change (x.1 + a + b * x.2 / q) - (y.1 + a + b * y.2 / q) = (x.1 - y.1) + b / q * (x.2 - y.2)
    ring
  · rfl

private lemma final_model_fderiv (a b : ℝ) {q : ℕ} (hq : 0 < q) (p : Plane) :
    fderiv ℝ (fun x : Plane ↦ (x.1 + q * a + b * x.2, x.2)) p = (shearLin b q) ^ q := by
  have hq_ne : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  have h1 : HasFDerivAt (fun x : Plane ↦ (x.1 + q * a + b * x.2, x.2))
      ((ContinuousLinearMap.fst ℝ ℝ ℝ + b • ContinuousLinearMap.snd ℝ ℝ ℝ).prod
        (ContinuousLinearMap.snd ℝ ℝ ℝ)) p :=
    (((ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.add_const (q * a)).add
      (((ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt (x := p)).const_mul b)).prodMk
      (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt
  rw [h1.fderiv]
  have hpow : ∀ n : ℕ, ∀ v : Plane, ((shearLin b q) ^ n) v = (v.1 + n * (b / q) * v.2, v.2) := by
    intro n
    induction n with
    | zero => intro v; simp
    | succ n ih =>
      intro v
      rw [pow_succ', ContinuousLinearMap.mul_def, ContinuousLinearMap.comp_apply, ih v,
        shearLin_apply]
      ext
      · change v.1 + (n : ℝ) * (b / q) * v.2 + b / q * v.2 =
          v.1 + ((n + 1 : ℕ) : ℝ) * (b / q) * v.2
        push_cast; ring
      · rfl
  apply ContinuousLinearMap.ext; intro v
  rw [hpow q v]
  ext
  · change v.1 + b * v.2 = v.1 + (q : ℝ) * (b / (q : ℝ)) * v.2
    field_simp [hq_ne]
  · rfl

/-! ### Step 3, 4 & 5: Simultaneous prefix containment, derivative, and error induction -/

private lemma fderiv_iter_error_step {A DG B : Plane →L[ℝ] Plane} {α η : ℝ} {j : ℕ}
    (hη : 0 ≤ η) (hα_ge : 1 ≤ α) (hA_le : ‖A‖ ≤ α) (hDR_le : ‖DG - A‖ ≤ η)
    (hB_le : ‖B‖ ≤ α ^ j) (hD_le : ‖B - A ^ j‖ ≤ α ^ j * (j * η)) :
    ‖DG.comp B - A ^ (j + 1)‖ ≤ α ^ (j + 1) * ((j + 1 : ℕ) * η) := by
  have hα_pos : 0 ≤ α := by linarith
  have hα_pow_mono : α ^ j ≤ α ^ (j + 1) := by
    rw [pow_succ]; exact le_mul_of_one_le_right (pow_nonneg hα_pos j) hα_ge
  rw [pow_succ']
  have hsplit : DG.comp B - A * A ^ j = A.comp (B - A ^ j) + (DG - A).comp B := by
    apply ContinuousLinearMap.ext; intro v
    change DG (B v) - A ((A ^ j) v) = A (B v - (A ^ j) v) + (DG (B v) - A (B v))
    rw [map_sub]; abel
  rw [hsplit]
  calc ‖A.comp (B - A ^ j) + (DG - A).comp B‖
      ≤ ‖A.comp (B - A ^ j)‖ + ‖(DG - A).comp B‖ := norm_add_le _ _
    _ ≤ ‖A‖ * ‖B - A ^ j‖ + ‖DG - A‖ * ‖B‖ :=
        add_le_add (ContinuousLinearMap.opNorm_comp_le _ _)
          (ContinuousLinearMap.opNorm_comp_le _ _)
    _ ≤ α * (α ^ j * (j * η)) + η * α ^ j :=
        add_le_add (mul_le_mul hA_le hD_le (norm_nonneg _) hα_pos)
          (mul_le_mul hDR_le hB_le (norm_nonneg _) hη)
    _ ≤ α * (α ^ j * (j * η)) + α ^ (j + 1) * η := by
        have : η * α ^ j ≤ η * α ^ (j + 1) := mul_le_mul_of_nonneg_left hα_pow_mono hη
        linarith
    _ = α ^ (j + 1) * ((j + 1 : ℕ) * η) := by rw [pow_succ']; push_cast; ring

private lemma iterate_prefix_and_error {a b l₁ r₁ η : ℝ} {q : ℕ} (hq : 0 < q) (hη : 0 ≤ η)
    {G : Plane → Plane}
    (hG_diff : ∀ x : Plane, x.2 ∈ Ioo l₁ r₁ → DifferentiableAt ℝ G x)
    (hG_close : ∀ x : Plane, x.2 ∈ Ioo l₁ r₁ →
      ‖G x - (x.1 + a + b * x.2 / q, x.2)‖ +
        ‖fderiv ℝ G x - shearLin b q‖ ≤ η)
    {p : Plane} (hp_l : l₁ < p.2 - q * η) (hp_r : p.2 + q * η < r₁) :
    let H : Plane → Plane := fun x ↦ (x.1 + a + b * x.2 / q, x.2)
    let α : ℝ := 1 + |b| / q + η
    ∀ j : ℕ, j ≤ q →
      |(G^[j] p).2 - p.2| ≤ j * η ∧
      (G^[j] p).2 ∈ Ioo l₁ r₁ ∧
      DifferentiableAt ℝ (G^[j]) p ∧
      ‖fderiv ℝ (G^[j]) p‖ ≤ α ^ j ∧
      ‖G^[j] p - H^[j] p‖ ≤ α ^ j * (j * η) ∧
      ‖fderiv ℝ (G^[j]) p - (shearLin b q) ^ j‖ ≤ α ^ j * (j * η) := by
  let H : Plane → Plane := fun x ↦ (x.1 + a + b * x.2 / q, x.2)
  let A : Plane →L[ℝ] Plane := shearLin b q
  let α : ℝ := 1 + |b| / q + η
  have hA_le : ‖A‖ ≤ α := (shearLin_opNorm_le b hq).trans (by linarith [hη])
  have hα_ge : 1 ≤ α := by
    have : 0 ≤ |b| / (q : ℝ) := by positivity
    linarith [hη]
  have hα_pos : 0 ≤ α := by linarith
  dsimp only
  intro j
  induction j with
  | zero =>
    intro _
    have hmem : p.2 ∈ Ioo l₁ r₁ := ⟨by linarith [mul_nonneg (Nat.cast_nonneg q) hη],
      by linarith [mul_nonneg (Nat.cast_nonneg q) hη]⟩
    refine ⟨by simp, hmem, differentiableAt_id, ?_, by simp,
      by simp [fderiv_id, ContinuousLinearMap.one_def]⟩
    rw [Function.iterate_zero, fderiv_id, pow_zero]
    exact ContinuousLinearMap.norm_id_le
  | succ j ih =>
    intro hjq
    obtain ⟨hrad, hmem, hdiff_j, hB_le, he_le, hD_le⟩ := ih (Nat.le_of_succ_le hjq)
    set x := G^[j] p
    have hcl := hG_close x hmem
    have hR_le : ‖G x - H x‖ ≤ η := le_trans (le_add_of_nonneg_right (norm_nonneg _)) hcl
    have hDR_le : ‖fderiv ℝ G x - A‖ ≤ η := le_trans (le_add_of_nonneg_left (norm_nonneg _)) hcl
    have hDG_le : ‖fderiv ℝ G x‖ ≤ α := by
      have h1 : ‖fderiv ℝ G x‖ ≤ ‖A‖ + ‖fderiv ℝ G x - A‖ := by
        simpa using norm_add_le A (fderiv ℝ G x - A)
      have hA0 := shearLin_opNorm_le b hq
      linarith
    have hrad' : |(G x).2 - p.2| ≤ (j + 1 : ℕ) * η := by
      have hstep : |(G x).2 - x.2| ≤ η := by
        have h1 : |(G x - H x).2| ≤ ‖G x - H x‖ := le_max_right ‖(G x - H x).1‖ ‖(G x - H x).2‖
        exact le_trans h1 hR_le
      have htri : |(G x).2 - p.2| ≤ |(G x).2 - x.2| + |x.2 - p.2| := by
        simpa [sub_add_sub_cancel] using abs_add_le ((G x).2 - x.2) (x.2 - p.2)
      push_cast; linarith
    have hmem' : (G x).2 ∈ Ioo l₁ r₁ := by
      have hj1 : ((j + 1 : ℕ) : ℝ) * η ≤ q * η :=
        mul_le_mul_of_nonneg_right (by exact_mod_cast hjq) hη
      have habs := abs_le.mp (hrad'.trans hj1)
      exact ⟨by linarith, by linarith⟩
    have hdiff' : DifferentiableAt ℝ (G^[j + 1]) p := by
      rw [Function.iterate_succ']
      exact (hG_diff x hmem).comp p hdiff_j
    have hfd_succ : fderiv ℝ (G^[j + 1]) p = (fderiv ℝ G x).comp (fderiv ℝ (G^[j]) p) := by
      rw [Function.iterate_succ']
      exact fderiv_comp p (hG_diff x hmem) hdiff_j
    have hB' : ‖fderiv ℝ (G^[j + 1]) p‖ ≤ α ^ (j + 1) := by
      rw [hfd_succ, pow_succ']
      exact (ContinuousLinearMap.opNorm_comp_le _ _).trans
        (mul_le_mul hDG_le hB_le (norm_nonneg _) hα_pos)
    have hα_pow_ge : 1 ≤ α ^ (j + 1) := one_le_pow₀ hα_ge
    have he' : ‖G^[j + 1] p - H^[j + 1] p‖ ≤ α ^ (j + 1) * ((j + 1 : ℕ) * η) := by
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      have hsplit : G x - H (H^[j] p) = A (x - H^[j] p) + (G x - H x) := by
        rw [← model_sub_eq_shearLin a b q x (H^[j] p)]; abel
      rw [hsplit]
      calc ‖A (x - H^[j] p) + (G x - H x)‖
          ≤ ‖A (x - H^[j] p)‖ + ‖G x - H x‖ := norm_add_le _ _
        _ ≤ ‖A‖ * ‖x - H^[j] p‖ + η := add_le_add (ContinuousLinearMap.le_opNorm _ _) hR_le
        _ ≤ α * (α ^ j * (j * η)) + α ^ (j + 1) * η := by
            have h1 := mul_le_mul hA_le he_le (norm_nonneg _) hα_pos
            have h2 : η ≤ α ^ (j + 1) * η := le_mul_of_one_le_left hη hα_pow_ge
            linarith
        _ = α ^ (j + 1) * ((j + 1 : ℕ) * η) := by rw [pow_succ']; push_cast; ring
    have hD' : ‖fderiv ℝ (G^[j + 1]) p - A ^ (j + 1)‖ ≤ α ^ (j + 1) * ((j + 1 : ℕ) * η) := by
      rw [hfd_succ]
      exact fderiv_iter_error_step hη hα_ge hA_le hDR_le hB_le hD_le
    exact ⟨by rwa [Function.iterate_succ_apply'], by rwa [Function.iterate_succ_apply'],
      hdiff', hB', he', hD'⟩

private lemma one_add_pow_le_exp_bound {b C₀ : ℝ} {q : ℕ} (hq : 1 ≤ q) (hC₀ : 0 < C₀) :
    (1 + |b| / (q : ℝ) + C₀ / ((q : ℝ) * √(q : ℝ))) ^ q ≤ Real.exp (|b| + C₀) := by
  have hq_pos : (0 : ℝ) < q := by exact_mod_cast (by omega : 0 < q)
  have hsq_ge : (1 : ℝ) ≤ √(q : ℝ) := by
    rw [← Real.sqrt_one]; exact Real.sqrt_le_sqrt (by exact_mod_cast hq)
  have hx_nonneg : 0 ≤ |b| / (q : ℝ) + C₀ / ((q : ℝ) * √(q : ℝ)) := by positivity
  have h1 : 1 + (|b| / (q : ℝ) + C₀ / ((q : ℝ) * √(q : ℝ))) ≤
      Real.exp (|b| / (q : ℝ) + C₀ / ((q : ℝ) * √(q : ℝ))) := by
    linarith [Real.add_one_le_exp (|b| / (q : ℝ) + C₀ / ((q : ℝ) * √(q : ℝ)))]
  calc (1 + |b| / (q : ℝ) + C₀ / ((q : ℝ) * √(q : ℝ))) ^ q
      ≤ (Real.exp (|b| / (q : ℝ) + C₀ / ((q : ℝ) * √(q : ℝ)))) ^ q := by
        rw [add_assoc]; exact pow_le_pow_left₀ (by linarith) h1 q
    _ = Real.exp ((q : ℝ) * (|b| / (q : ℝ) + C₀ / ((q : ℝ) * √(q : ℝ)))) :=
        (Real.exp_natCast_mul q _).symm
    _ ≤ Real.exp (|b| + C₀) := by
        apply Real.exp_le_exp.mpr
        have hqC : (q : ℝ) * (C₀ / ((q : ℝ) * √(q : ℝ))) = C₀ / √(q : ℝ) := by
          field_simp [hq_pos.ne']
        have hqb : (q : ℝ) * (|b| / (q : ℝ)) = |b| := mul_div_cancel₀ _ hq_pos.ne'
        rw [mul_add, hqb, hqC]
        linarith [div_le_self hC₀.le hsq_ge]

/-- GE-S3-iterate. Control of every prefix and the final C¹ error. -/
theorem annularIteration
    (F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) (hd : IsOpen D) (hz : 0 ∈ D)
    (hb : b ≠ 0) (ha : ∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n*a : ℝ)) ≠ 1)
    (hj : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j
      (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b*‖z‖^2/2 : ℝ)) * z) (0 : ℂ) = 0)
    (hs : ∀ x : ℂ, x ∈ D → ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1) :
    let chart := fun (q : ℕ) (p : Plane) ↦
      (√(2*p.2/q) : ℂ) * Complex.exp (Complex.I*p.1)
    let lift := fun (q : ℕ) (J : Set ℝ) (G : Plane → Plane) ↦
      ∀ p : Plane, p.2 ∈ J → chart q p ∈ D ∧ chart q (G p) = F (chart q p) ∧
        0 < (G p).2 ∧ |(G p).1 - p.1 - a| < π ∧ ContDiffAt ℝ ∞ G p
    let ann := Icc (π/|b|) (5*π/|b|)
    let large := Icc (π/(2*|b|)) (6*π/|b|)
    let close := fun (G H : Plane → Plane) (J : Set ℝ) (r : ℝ) ↦
      ∀ p : Plane, p.2 ∈ J → ‖G p - H p‖ + ‖fderiv ℝ G p - fderiv ℝ H p‖ ≤ r
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ q : ℕ in atTop, ∀ G : Plane → Plane, lift q large G →
      (∀ p : Plane, p.2 ∈ ann → ∀ j : ℕ, j ≤ q → (G^[j] p).2 ∈ large) ∧
      close (G^[q]) (fun p ↦ (p.1+q*a+b*p.2,p.2)) ann (C/√q) := by
  intro chart lift ann large close
  have hb_pos : 0 < |b| := abs_pos.mpr hb
  have hl_pos : 0 < π / (2 * |b|) := by positivity
  have hlr : π / (2 * |b|) ≤ 6 * π / |b| := by
    rw [div_le_div_iff₀ (by positivity) hb_pos]; nlinarith [Real.pi_pos]
  obtain ⟨C₀, hC₀_pos, hscale⟩ :=
    _root_.GrassmannianYangyang.annularScaling F a b D hd hz hb ha hj hs
      (π / (2 * |b|)) (6 * π / |b|) hl_pos hlr
  let M : ℝ := Real.exp (|b| + C₀)
  refine ⟨2 * M * C₀, by positivity, ?_⟩
  have hmargin_pos : 0 < π / (2 * |b|) := hl_pos
  have hev_margin : ∀ᶠ q : ℕ in atTop, 1 ≤ q ∧ C₀ / √(q : ℝ) < π / (2 * |b|) := by
    have hsqrt_tend : Tendsto (fun q : ℕ ↦ √(q : ℝ)) atTop atTop :=
      (tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 2)).comp tendsto_natCast_atTop_atTop |>.congr
        fun q ↦ (Real.sqrt_eq_rpow (q : ℝ)).symm
    filter_upwards [eventually_ge_atTop 1,
      hsqrt_tend.eventually_gt_atTop (max 1 (C₀ / (π / (2 * |b|))))] with q hq1 hqs
    refine ⟨hq1, ?_⟩
    have hsq_pos : 0 < √(q : ℝ) := lt_trans zero_lt_one (lt_of_le_of_lt (le_max_left _ _) hqs)
    rw [div_lt_iff₀ hsq_pos]
    have := (div_lt_iff₀ hmargin_pos).mp (lt_of_le_of_lt (le_max_right _ _) hqs)
    linarith
  filter_upwards [hscale, hev_margin] with q ⟨G₀, hG₀_lift, hG₀_close⟩ ⟨hq1, hq_margin⟩ G hG_lift
  have hq_pos : 0 < q := Nat.succ_le_iff.mp hq1
  have hq_rpos : (0 : ℝ) < q := by exact_mod_cast hq_pos
  have hsq_pos : 0 < √(q : ℝ) := Real.sqrt_pos.mpr hq_rpos
  have hG_eq : ∀ x : Plane, x.2 ∈ large → G x = G₀ x := fun x hx ↦
    lift_unique_at hq_pos (hG_lift x hx).2.2.1 (hG₀_lift x hx).2.2.1
      (hG_lift x hx).2.2.2.1 (hG₀_lift x hx).2.2.2.1
      ((hG_lift x hx).2.1.trans (hG₀_lift x hx).2.1.symm)
  let η : ℝ := C₀ / ((q : ℝ) * √(q : ℝ))
  have hη_nonneg : 0 ≤ η := by positivity
  have hqη_eq : (q : ℝ) * η = C₀ / √(q : ℝ) := by dsimp only [η]; field_simp [hq_rpos.ne']
  have hG_diff : ∀ x : Plane, x.2 ∈ Ioo (π / (2 * |b|)) (6 * π / |b|) → DifferentiableAt ℝ G x :=
    fun x hx ↦ (hG_lift x ⟨hx.1.le, hx.2.le⟩).2.2.2.2.differentiableAt (by simp)
  have hG_close : ∀ x : Plane, x.2 ∈ Ioo (π / (2 * |b|)) (6 * π / |b|) →
      ‖G x - (x.1 + a + b * x.2 / q, x.2)‖ + ‖fderiv ℝ G x - shearLin b q‖ ≤ η := by
    intro x hx
    have hnb : G =ᶠ[𝓝 x] G₀ := by
      filter_upwards [(isOpen_Ioo.preimage continuous_snd).mem_nhds hx] with y hy
      exact hG_eq y ⟨hy.1.le, hy.2.le⟩
    rw [hG_eq x ⟨hx.1.le, hx.2.le⟩, hnb.fderiv_eq, ← (model_hasFDerivAt a b q x).fderiv]
    exact hG₀_close x ⟨hx.1.le, hx.2.le⟩
  have hM_ge : (1 + |b| / (q : ℝ) + η) ^ q ≤ M := one_add_pow_le_exp_bound hq1 hC₀_pos
  have hstep : ∀ p : Plane, p.2 ∈ ann →
      ∀ j ≤ q, (G^[j] p).2 ∈ large ∧
        (j = q → ‖G^[q] p - (p.1 + q * a + b * p.2, p.2)‖ +
          ‖fderiv ℝ (G^[q]) p - fderiv ℝ (fun x : Plane ↦ (x.1 + q * a + b * x.2, x.2)) p‖ ≤
          2 * M * C₀ / √(q : ℝ)) := by
    intro p hp
    have hpl : π / (2 * |b|) < p.2 - (q : ℝ) * η := by
      rw [hqη_eq]; have := hp.1
      have hhalf : π / |b| - π / (2 * |b|) = π / (2 * |b|) := by field_simp [hb_pos.ne']; ring
      linarith
    have hpr : p.2 + (q : ℝ) * η < 6 * π / |b| := by
      rw [hqη_eq]; have := hp.2
      have hgap : 6 * π / |b| - 5 * π / |b| = π / |b| := by ring
      have hhalf : π / (2 * |b|) < π / |b| := by
        rw [div_lt_div_iff₀ (by positivity) hb_pos]; nlinarith [Real.pi_pos]
      linarith
    have hall := iterate_prefix_and_error hq_pos hη_nonneg hG_diff hG_close hpl hpr
    intro j hj
    refine ⟨⟨(hall j hj).2.1.1.le, (hall j hj).2.1.2.le⟩, fun _ ↦ ?_⟩
    obtain ⟨_, _, _, _, he, hD⟩ := hall q le_rfl
    rw [model_iterate] at he
    rw [final_model_fderiv a b hq_pos p]
    have hq_mod : (p.1 + q * a + (q : ℝ) * (b * p.2 / q), p.2) =
        (p.1 + q * a + b * p.2, p.2) := by
      ext
      · change p.1 + q * a + (q : ℝ) * (b * p.2 / (q : ℝ)) = p.1 + q * a + b * p.2
        rw [mul_div_cancel₀ _ hq_rpos.ne']
      · rfl
    rw [hq_mod] at he
    calc ‖G^[q] p - (p.1 + q * a + b * p.2, p.2)‖ + ‖fderiv ℝ (G^[q]) p - shearLin b q ^ q‖
        ≤ (1 + |b| / (q : ℝ) + η) ^ q * ((q : ℝ) * η) +
          (1 + |b| / (q : ℝ) + η) ^ q * ((q : ℝ) * η) := add_le_add he hD
      _ ≤ M * (C₀ / √(q : ℝ)) + M * (C₀ / √(q : ℝ)) := by
          rw [hqη_eq]
          have h1 := mul_le_mul_of_nonneg_right hM_ge (by positivity : 0 ≤ C₀ / √(q : ℝ))
          linarith
      _ = 2 * M * C₀ / √(q : ℝ) := by ring
  exact ⟨fun p hp j hj ↦ (hstep p hp j hj).1, fun p hp ↦ (hstep p hp q le_rfl).2 rfl⟩

end GrassmannianYangyang.Provider
