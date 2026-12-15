module

public import Grassmannian.Analysis.Fourier.Angles.CircleMeasure
import Mathlib.Analysis.Normed.Algebra.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# A one-sided continuous circle function cannot vanish on an arc

For z the negative first character, choose 0 < a < b < 1 such that
q = (1-a z)/(1-b z) contracts on the support. Multiplication by q
preserves vanishing positive moments in z and preserves the average.
Iterating and taking the limit therefore kills the average.
-/

open Filter
open scoped Topology

namespace Grassmannian.Surfaces
namespace ArcMoments

/-- Uniform separation from 1 on a compact arc allows a and b to be fixed. -/
private theorem contract {z : ℂ} (hz : ‖z‖ = 1) {a b : ℝ} (hab : a < b)
    (h : 2 * z.re < a + b) :
    ‖(1 - (a : ℂ) * z) / (1 - (b : ℂ) * z)‖ < 1 := by
  have sq (t : ℝ) : ‖1 - (t : ℂ) * z‖ ^ 2 = 1 - 2 * t * z.re + t ^ 2 := by
    have hz' : z.re * z.re + z.im * z.im = 1 := by
      rw [← Complex.normSq_apply, ← Complex.sq_norm, hz, one_pow]
    rw [Complex.sq_norm, Complex.normSq_apply]
    simp only [Complex.sub_re, Complex.sub_im, Complex.one_re, Complex.one_im,
      Complex.re_ofReal_mul, Complex.im_ofReal_mul]
    linear_combination t^2 * hz'
  have hs : ‖1 - (a : ℂ) * z‖ ^ 2 < ‖1 - (b : ℂ) * z‖ ^ 2 := by
    rw [sq, sq]
    nlinarith only [mul_pos (sub_pos.mpr hab) (sub_pos.mpr h)]
  have hl := lt_of_pow_lt_pow_left₀ 2 (norm_nonneg _) hs
  rw [norm_div]
  exact (div_lt_one ((norm_nonneg _).trans_lt hl)).mpr hl

variable {A : Type*} [NormedCommRing A] [NormedAlgebra ℂ A]

/-- If all strictly positive moments vanish, so does the constant moment.
The same implication applies after multiplication by any fixed weight w. -/
private theorem descend (T : A →L[ℂ] ℂ) {z q : A} {a b : ℂ}
    (hb : ‖b • z‖ < 1) (hr : q = 1 + b • (z * q) - a • z)
    (w : A) (hq : Tendsto (fun n : ℕ ↦ T (w * q ^ n)) atTop (𝓝 0))
    (h : ∀ k : ℕ, T (z ^ (k+1) * w) = 0) : T w = 0 := by
  have step (u : A) (hu : ∀ k : ℕ, T (z ^ (k+1) * u) = 0) :
      ∀ k : ℕ, T (z ^ k * (u * q)) = T (z ^ k * u) := by
    have recu (k : ℕ) : T (z ^ k * (u * q)) =
        T (z ^ k * u) + b * T (z ^ (k+1) * (u * q)) := by
      have he : z ^ k * (u * q) = z ^ k * u +
          b • (z ^ (k+1) * (u * q)) - a • (z ^ (k+1) * u) := by
        calc
          _ = z ^ k * (u * (1 + b • (z * q) - a • z)) := by rw [← hr]
          _ = _ := by
            simp only [pow_succ, mul_sub, mul_add, mul_smul_comm, mul_one]
            simp only [mul_assoc, mul_left_comm, mul_comm]
      rw [he, map_sub, map_add, map_smul, map_smul, hu, smul_zero, sub_zero, smul_eq_mul]
    have vanish (k : ℕ) : T (z ^ (k+1) * (u * q)) = 0 := by
      have he (n : ℕ) : T (z ^ (k+1) * (u * q)) =
          b ^ n * T (z ^ (k+1+n) * (u * q)) := by
        induction n with
        | zero => simp
        | succ n ih =>
          rw [ih, recu (k+1+n), show k+1+n = k+n+1 by omega, hu, zero_add, pow_succ b, mul_assoc]
          rw [show k+n+1+1 = k+1+(n+1) by omega]
      have ht := ((T.continuous.tendsto _).comp
        ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hb).mul_const (z ^ (k+1) * (u * q))))
      rw [zero_mul, map_zero] at ht
      apply tendsto_nhds_unique tendsto_const_nhds (ht.congr _)
      intro n
      simp only [Function.comp_apply, smul_pow, smul_mul_assoc, map_smul, smul_eq_mul]
      rw [he n, add_comm (k+1), pow_add z n (k+1), mul_assoc]
    intro k
    rw [recu, vanish, mul_zero, add_zero]
  have hm (n k : ℕ) : T (z ^ k * (w * q ^ n)) = T (z ^ k * w) := by
    induction n generalizing k with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, ← mul_assoc w, step (w * q ^ n) (fun i ↦ (by rw [ih, h])), ih]
  apply tendsto_nhds_unique tendsto_const_nhds (hq.congr _)
  intro n
  simpa using hm n 0

end ArcMoments

open MeasureTheory Real


local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _
local notation "Z" => (AddCircle.fourier (-1) : C(Θ, ℂ))

private noncomputable def averageArc : C(Θ, ℂ) →L[ℂ] ℂ :=
  let I : C(Θ, ℂ) →ₗ[ℂ] ℂ :=
    { toFun := fun f ↦ ∫ θ, f θ ∂𝕙
      map_add' := fun f g ↦ integral_add
        (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
        (g.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      map_smul' := fun c f ↦ integral_smul c f }
  I.mkContinuous 1 (fun f ↦ by
    simpa only [I, LinearMap.coe_mk, AddHom.coe_mk, probReal_univ, mul_one, one_mul] using
      norm_integral_le_of_norm_le_const (μ := 𝕙)
        (Eventually.of_forall fun θ ↦ f.norm_coe_le_norm θ))

private theorem arc_contract {T : Θ → ℂ} (h0 : ∀ᶠ θ in 𝓝 0, T θ = 0)
    (hn : ∃ x, T x ≠ 0) :
    ∃ (q : C(Θ, ℂ)) (a b : ℂ), ‖b • Z‖ < 1 ∧ q = 1 + b • (Z * q) - a • Z ∧
      ∀ x, T x ≠ 0 → ‖q x‖ < 1 := by
  obtain ⟨U,hU,hOp,hmem⟩ := mem_nhds_iff.mp h0
  obtain ⟨x,hx⟩ := hn
  have hc : Continuous (fun x ↦ (Z x).re) := Complex.continuous_re.comp (Z).continuous
  obtain ⟨p,hp,hmax⟩ := (isClosed_compl_iff.mpr hOp).isCompact.exists_isMaxOn
    ⟨x,fun h ↦ hx (hU h)⟩ hc.continuousOn
  have hz (x : Θ) : ‖Z x‖ = 1 := Circle.norm_coe _
  have hp' : (Z p).re < 1 := by
    refine lt_of_le_of_ne ((Complex.re_le_norm _).trans_eq (hz p)) ?_
    intro he
    have hi : (Z p).im = 0 := by
      have eq := Complex.sq_norm (Z p)
      rw [hz, Complex.normSq_apply, he] at eq
      nlinarith
    have heq : Z p = Z 0 := by rw [AddCircle.fourier_eval_zero]; exact Complex.ext he hi
    have hne : -p = -(0 : Θ) := by
      apply AddCircle.injective_toCircle (by positivity : 2 * π ≠ 0)
      apply Circle.coe_injective
      simpa only [AddCircle.fourier_apply, neg_one_zsmul] using heq
    exact hp ((neg_injective hne).symm ▸ hmem)
  obtain ⟨a,ha,ha'⟩ := exists_between (max_lt hp' zero_lt_one)
  obtain ⟨b,hb,hb'⟩ := exists_between ha'
  have hb0 : 0 < b := ((le_max_right _ _).trans_lt ha).trans hb
  have hd (x : Θ) : 1 - (b : ℂ) * Z x ≠ 0 := sub_ne_zero.mpr (by
    intro he
    have hn := congrArg norm he
    rw [norm_one, norm_mul, hz, Complex.norm_of_nonneg hb0.le, mul_one] at hn
    exact hb'.ne hn.symm)
  let q : C(Θ, ℂ) := ⟨fun x ↦ (1 - (a : ℂ) * Z x) / (1 - (b : ℂ) * Z x),
    (continuous_const.sub (continuous_const.mul (Z).continuous)).div
      (continuous_const.sub (continuous_const.mul (Z).continuous)) hd⟩
  refine ⟨q,a,b,?_,?_,fun x hx ↦ ArcMoments.contract (hz x) hb ?_⟩
  · rw [norm_smul, Complex.norm_of_nonneg hb0.le, AddCircle.fourier_norm, mul_one]
    exact hb'
  · ext1 x
    change q x = 1 + (b : ℂ) * (Z x * q x) - (a : ℂ) * Z x
    have he : q x * (1 - (b : ℂ) * Z x) = 1 - (a : ℂ) * Z x := div_mul_cancel₀ _ (hd x)
    linear_combination he
  · have ht : (Z x).re ≤ (Z p).re := hmax (show x ∈ Uᶜ from fun h ↦ hx (hU h))
    linarith [((le_max_left _ _).trans_lt ha : (Z p).re < a)]

private theorem arc_limit (w q : C(Θ, ℂ)) (hq : ∀ x, w x ≠ 0 → ‖q x‖ < 1) :
    Tendsto (fun n : ℕ ↦ averageArc (w * q ^ n)) atTop (𝓝 0) := by
  have h := tendsto_integral_of_dominated_convergence (μ := 𝕙)
    (F := fun n θ ↦ w θ * q θ ^ n) (f := fun _ ↦ (0 : ℂ)) (fun θ ↦ ‖w θ‖)
    (fun n ↦ (w.continuous.mul (q.continuous.pow n)).aestronglyMeasurable)
    (w.continuous.norm.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (fun n ↦ Eventually.of_forall fun θ ↦ by
      by_cases hw : w θ = 0
      · simp [hw]
      rw [norm_mul, norm_pow]
      exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) (hq θ hw).le))
    (Eventually.of_forall fun θ ↦ by
      by_cases hw : w θ = 0
      · simp [hw]
      simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one (hq θ hw)).const_mul (w θ))
  rw [integral_zero] at h
  exact h

private theorem arc_power (k : ℕ) : Z ^ k = AddCircle.fourier (-(k:ℤ)) := by
  induction k with
  | zero => ext1 x; simp only [pow_zero, Nat.cast_zero, neg_zero, AddCircle.fourier_zero]; rfl
  | succ k ih =>
    rw [pow_succ, ih, Nat.cast_succ, neg_add]
    ext1 x
    exact AddCircle.fourier_add.symm

/-- A continuous circle function with only nonpositive frequencies is determined
by its values on any neighborhood of the identity. -/
public theorem arc_unique (T : Θ → ℂ) (hT : Continuous T) (h0 : ∀ᶠ θ in 𝓝 0, T θ = 0)
    (h : ∀ k : ℕ, ∫ θ, (AddCircle.fourier (-1) θ : ℂ) ^ (k+1) * T θ ∂𝕙 = 0) :
    ∀ θ, T θ = 0 := by
  by_contra! hn
  obtain ⟨q,a,b,hb,hr,hq⟩ := arc_contract h0 hn
  let F : C(Θ, ℂ) := ⟨T,hT⟩
  have hm (n : ℕ) : ∀ j : ℤ, j < n → averageArc (AddCircle.fourier j * F) = 0 := by
    induction n with
    | zero =>
      intro j hj
      let k := (-j - 1).toNat
      rw [show j = -((k+1:ℕ) : ℤ) by dsimp [k]; omega, ← arc_power]
      exact h k
    | succ n ih =>
      intro j hj
      obtain hlt | rfl := (show j ≤ (n:ℤ) by omega).lt_or_eq
      · exact ih j hlt
      apply ArcMoments.descend averageArc hb hr
      · apply arc_limit
        exact fun x hx ↦ hq x (fun hz ↦ hx (by rw [mul_apply, show F x = 0 from hz, mul_zero]))
      intro k
      rw [arc_power, ← mul_assoc, show (AddCircle.fourier _ * AddCircle.fourier _ : C(Θ,ℂ)) =
        AddCircle.fourier (-((k+1:ℕ):ℤ) + n) from ContinuousMap.ext fun x ↦ AddCircle.fourier_add.symm]
      exact ih _ (by omega)
  have hc : AddCircle.fourierCoeff F = 0 := by
    ext1 n
    exact hm ((-n).toNat+1) (-n) (by omega)
  have hs : Summable (AddCircle.fourierCoeff F) := by rw [hc]; exact summable_zero
  have he := AddCircle.hasSum_fourier_series_of_summable hs
  rw [hc] at he
  have hzero : F = 0 := by simpa using he.tsum_eq.symm
  obtain ⟨x,hx⟩ := hn
  exact hx (congrArg (fun f : C(Θ,ℂ) ↦ f x) hzero)

end Grassmannian.Surfaces
