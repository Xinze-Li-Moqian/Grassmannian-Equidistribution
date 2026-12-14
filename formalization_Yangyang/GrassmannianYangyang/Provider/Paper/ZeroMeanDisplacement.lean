module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import GrassmannianYangyang.Frozen.Paper.AnnularIteration
import Mathlib.Analysis.InnerProductSpace.TwoDim
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.MeasureTheory.Integral.CurveIntegral.Poincare
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Native provider for GE-S3-action (`GrassmannianYangyang.zeroMeanDisplacement`)

Proves that the radial displacement `t ↦ (G^[q] (t, h t)).2 - h t` along any closing resonance
graph has integral zero over `[0, 2π]` for all sufficiently large `q`, by constructing a
single-valued area primitive on a disk around `0` (Step 2), keeping all prefixes inside that disk
via `GE-S3-iterate` (Step 1), telescoping along the `q`-fold iterate (Step 3), and evaluating the
derivative via the fundamental theorem of calculus (Step 4).
-/

@[expose] public noncomputable section

open Filter Set Metric Complex Real Function
open scoped ComplexConjugate Topology ContDiff

namespace GrassmannianYangyang.Provider

attribute [local instance] Complex.finrank_real_complex_fact

local notation "Plane" => ℝ × ℝ
local notation "Ω" => Complex.orientation.areaForm'

/-- Explicit formula for the complex area form `Ω u v = Im (conj u * v)`. -/
private lemma area_apply (u v : ℂ) : Ω u v = (conj u * v).im :=
  Complex.areaForm u v

/-- Twice the pullback of the radial 1-form `x dy - y dx` by `F` minus itself. -/
private def areaDefect (F : ℂ → ℂ) (x : ℂ) : ℂ →L[ℝ] ℝ :=
  (Ω (F x)).comp (fderiv ℝ F x) - Ω x

/-- A real-linear map `ℂ →L[ℝ] ℂ` scales the standard area form by its real determinant. -/
private lemma areaForm_map_eq_det_mul (L : ℂ →L[ℝ] ℂ) (u v : ℂ) :
    Ω (L u) (L v) = L.det * Ω u v := by
  have hrepr : ∀ z : ℂ,
      Complex.basisOneI.repr z 0 = z.re ∧ Complex.basisOneI.repr z 1 = z.im := by
    intro z
    have hz : z = z.re • Complex.basisOneI 0 + z.im • Complex.basisOneI 1 := by
      apply Complex.ext <;> simp only [Complex.coe_basisOneI, Matrix.cons_val_zero,
        Matrix.cons_val_one, add_re, add_im, real_smul, mul_re, mul_im,
        ofReal_re, ofReal_im, one_re, one_im, I_re, I_im] <;> ring
    refine ⟨?_, ?_⟩
    · conv_lhs => rw [hz]
      simp only [map_add, map_smul, Module.Basis.repr_self, Finsupp.coe_add, Finsupp.coe_smul,
        Pi.add_apply, Pi.smul_apply, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne (by decide : (0 : Fin 2) ≠ 1),
        smul_eq_mul, mul_one, mul_zero, add_zero]
    · conv_lhs => rw [hz]
      simp only [map_add, map_smul, Module.Basis.repr_self, Finsupp.coe_add, Finsupp.coe_smul,
        Pi.add_apply, Pi.smul_apply, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne (by decide : (1 : Fin 2) ≠ 0),
        smul_eq_mul, mul_one, mul_zero, zero_add]
  have h1 : Ω (L 1) (L I) = L.det := by
    rw [area_apply, ContinuousLinearMap.det,
      ← LinearMap.det_toMatrix Complex.basisOneI, Matrix.det_fin_two]
    simp only [LinearMap.toMatrix_apply, Complex.coe_basisOneI, Matrix.cons_val_zero,
      Matrix.cons_val_one, ContinuousLinearMap.coe_coe, (hrepr (L 1)).1, (hrepr (L 1)).2,
      (hrepr (L I)).1, (hrepr (L I)).2, mul_im, conj_re, conj_im]
    ring
  have hu : u = u.re • (1 : ℂ) + u.im • I := by
    apply Complex.ext <;> simp only [add_re, add_im, real_smul, mul_re, mul_im,
      ofReal_re, ofReal_im, one_re, one_im, I_re, I_im] <;> ring
  have hv : v = v.re • (1 : ℂ) + v.im • I := by
    apply Complex.ext <;> simp only [add_re, add_im, real_smul, mul_re, mul_im,
      ofReal_re, ofReal_im, one_re, one_im, I_re, I_im] <;> ring
  have hLu : L u = u.re • L 1 + u.im • L I := by
    conv_lhs => rw [hu]
    rw [map_add, map_smul, map_smul]
  have hLv : L v = v.re • L 1 + v.im • L I := by
    conv_lhs => rw [hv]
    rw [map_add, map_smul, map_smul]
  rw [← h1, area_apply, area_apply, area_apply, hLu, hLv]
  simp only [map_add, real_smul, map_mul, Complex.conj_ofReal, add_re, add_im,
    mul_re, mul_im, conj_re, conj_im, ofReal_re, ofReal_im]
  ring

/-- Step 2 (closedness): when `F` is `C²` and area-preserving at `x`, `areaDefect F` has a
symmetric Fréchet derivative at `x`. -/
private lemma closed_areaDefect {F : ℂ → ℂ} {x : ℂ} (hF : ContDiffAt ℝ 2 F x)
    (hdet : (fderiv ℝ F x).det = 1) :
    DifferentiableAt ℝ (areaDefect F) x ∧
    ∀ u v, fderiv ℝ (areaDefect F) x u v = fderiv ℝ (areaDefect F) x v u := by
  have harea : ∀ u v, Ω (fderiv ℝ F x u) (fderiv ℝ F x v) = Ω u v := fun u v ↦ by
    rw [areaForm_map_eq_det_mul, hdet, one_mul]
  have hf := hF.differentiableAt (by norm_num)
  have hd := (hF.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have hp := (((Ω).hasFDerivAt.comp x hf.hasFDerivAt).clm_comp hd.hasFDerivAt).sub
    (Ω).hasFDerivAt
  refine ⟨hp.differentiableAt, fun u v ↦ ?_⟩
  have he : fderiv ℝ (areaDefect F) x = _ := hp.fderiv
  rw [he]
  change Ω (F x) (fderiv ℝ (fderiv ℝ F) x u v) +
      Ω (fderiv ℝ F x u) (fderiv ℝ F x v) - Ω u v =
    Ω (F x) (fderiv ℝ (fderiv ℝ F) x v u) +
      Ω (fderiv ℝ F x v) (fderiv ℝ F x u) - Ω v u
  rw [(hF.isSymmSndFDerivAt (by norm_num)).eq u v,
    harea u v, harea v u, add_sub_cancel_right, add_sub_cancel_right]

/-- Step 2 (primitive on a disk): Poincaré lemma yields a global primitive `A₀` for
`areaDefect F` on `ball 0 R`. -/
private lemma disk_primitive {F : ℂ → ℂ} {R : ℝ}
    (h : ∀ x ∈ ball (0 : ℂ) R, ContDiffAt ℝ 2 F x ∧ (fderiv ℝ F x).det = 1) :
    ∃ A₀ : ℂ → ℝ, ∀ x ∈ ball (0 : ℂ) R, HasFDerivAt A₀ (areaDefect F x) x :=
  (convex_ball (0 : ℂ) R).exists_forall_hasFDerivAt_of_fderiv_symmetric isOpen_ball
    (fun x hx ↦ (closed_areaDefect (h x hx).1 (h x hx).2).1.differentiableWithinAt)
    (fun x hx ↦ (closed_areaDefect (h x hx).1 (h x hx).2).2)

/-- Step 3 (telescoping): summing `A₀ ∘ F^[j]` over `j < n` gives a primitive for
`areaDefect (F^[n])` at every point whose first `n` prefixes lie in `ball 0 R`. -/
private lemma iterate_primitive {F : ℂ → ℂ} {R : ℝ} {A₀ : ℂ → ℝ}
    (h : ∀ x ∈ ball (0 : ℂ) R, ContDiffAt ℝ 2 F x ∧ (fderiv ℝ F x).det = 1)
    (hA₀ : ∀ x ∈ ball (0 : ℂ) R, HasFDerivAt A₀ (areaDefect F x) x) (n : ℕ) :
    ∀ x : ℂ, (∀ j < n, F^[j] x ∈ ball (0 : ℂ) R) →
      ContDiffAt ℝ 2 (F^[n]) x ∧
      HasFDerivAt (fun y ↦ ∑ j ∈ Finset.range n, A₀ (F^[j] y))
        (areaDefect (F^[n]) x) x := by
  induction n with
  | zero =>
    intro x _
    refine ⟨contDiffAt_id, ?_⟩
    have h0 : areaDefect id x = 0 := by
      ext v
      change Ω x (fderiv ℝ id x v) - Ω x v = 0
      rw [fderiv_id, ContinuousLinearMap.id_apply, sub_self]
    rw [iterate_zero, h0]
    simp only [Finset.range_zero, Finset.sum_empty]
    exact hasFDerivAt_const (0 : ℝ) x
  | succ n ih =>
    intro x hx
    obtain ⟨hd, hp⟩ := ih x (fun j hj ↦ hx j (Nat.lt_succ_of_lt hj))
    have hy : F^[n] x ∈ ball (0 : ℂ) R := hx n (Nat.lt_succ_self n)
    have hF : ContDiffAt ℝ 2 F (F^[n] x) := (h _ hy).1
    have he : DifferentiableAt ℝ (F^[n]) x := hd.differentiableAt (by norm_num)
    have hf : DifferentiableAt ℝ F (F^[n] x) := hF.differentiableAt (by norm_num)
    rw [iterate_succ']
    refine ⟨hF.comp x hd, ?_⟩
    have hsum : (fun y ↦ ∑ j ∈ Finset.range (n + 1), A₀ (F^[j] y)) =
        fun y ↦ (∑ j ∈ Finset.range n, A₀ (F^[j] y)) + A₀ (F^[n] y) :=
      funext fun y ↦ Finset.sum_range_succ (fun j ↦ A₀ (F^[j] y)) n
    rw [hsum]
    have hdef : areaDefect (F ∘ F^[n]) x =
        areaDefect (F^[n]) x + (areaDefect F (F^[n] x)).comp (fderiv ℝ (F^[n]) x) := by
      ext v
      change Ω (F (F^[n] x)) (fderiv ℝ (F ∘ F^[n]) x v) - Ω x v =
        (Ω (F^[n] x) (fderiv ℝ (F^[n]) x v) - Ω x v) +
        (Ω (F (F^[n] x)) (fderiv ℝ F (F^[n] x) (fderiv ℝ (F^[n]) x v)) -
          Ω (F^[n] x) (fderiv ℝ (F^[n]) x v))
      rw [fderiv_comp x hf he, ContinuousLinearMap.comp_apply]
      ring
    rw [hdef]
    exact hp.add ((hA₀ _ hy).comp x he.hasFDerivAt)

/-- Polar ray `r * exp (I * t)` in `ℂ`. -/
private def ray (t r : ℝ) : ℂ := (r : ℂ) * Complex.exp (Complex.I * (t : ℂ))

/-- Derivative of `t ↦ ray t (r t)`. -/
private lemma hasDerivAt_ray {r : ℝ → ℝ} {t a : ℝ} (hr : HasDerivAt r a t) :
    HasDerivAt (fun u ↦ ray u (r u))
      ((a : ℂ) * Complex.exp (Complex.I * (t : ℂ)) +
        (r t : ℂ) * (Complex.exp (Complex.I * (t : ℂ)) * Complex.I)) t := by
  have hexp : HasDerivAt (fun u : ℝ ↦ Complex.exp (Complex.I * (u : ℂ)))
      (Complex.exp (Complex.I * (t : ℂ)) * Complex.I) t := by
    have hlin : HasDerivAt (fun u : ℝ ↦ Complex.I * (u : ℂ)) Complex.I t := by
      simpa only [ofReal_one, mul_one] using (hasDerivAt_id' t).ofReal_comp.const_mul Complex.I
    simpa only [mul_comm] using hlin.cexp
  exact hr.ofReal_comp.mul hexp

/-- Evaluating `Ω (ray t r)` on the velocity of `u ↦ ray u (r u)` cancels the radial derivative
and yields `r^2`. -/
private lemma areaForm_ray_velocity (t r a : ℝ) :
    Ω (ray t r) ((a : ℂ) * Complex.exp (Complex.I * (t : ℂ)) +
      (r : ℂ) * (Complex.exp (Complex.I * (t : ℂ)) * Complex.I)) = r ^ 2 := by
  rw [area_apply, ray]
  have hconj : conj (Complex.exp (Complex.I * (t : ℂ))) *
      Complex.exp (Complex.I * (t : ℂ)) = 1 := by
    rw [← Complex.exp_conj, map_mul, Complex.conj_I, Complex.conj_ofReal, ← Complex.exp_add]
    ring_nf
    exact Complex.exp_zero
  have hprod : conj ((r : ℂ) * Complex.exp (Complex.I * (t : ℂ))) *
      ((a : ℂ) * Complex.exp (Complex.I * (t : ℂ)) +
        (r : ℂ) * (Complex.exp (Complex.I * (t : ℂ)) * Complex.I)) =
      ((r * a : ℝ) : ℂ) + ((r ^ 2 : ℝ) : ℂ) * Complex.I := by
    rw [map_mul, Complex.conj_ofReal]
    calc
      (r : ℂ) * conj (Complex.exp (Complex.I * (t : ℂ))) *
          ((a : ℂ) * Complex.exp (Complex.I * (t : ℂ)) +
            (r : ℂ) * (Complex.exp (Complex.I * (t : ℂ)) * Complex.I))
        = (r : ℂ) * (a : ℂ) * (conj (Complex.exp (Complex.I * (t : ℂ))) *
            Complex.exp (Complex.I * (t : ℂ))) +
          (r : ℂ) * (r : ℂ) * (conj (Complex.exp (Complex.I * (t : ℂ))) *
            Complex.exp (Complex.I * (t : ℂ))) * Complex.I := by ring
      _ = ((r * a : ℝ) : ℂ) + ((r ^ 2 : ℝ) : ℂ) * Complex.I := by
        rw [hconj]
        push_cast
        ring
  rw [hprod]
  simp only [add_im, ofReal_re, ofReal_im, mul_im, I_re, I_im, mul_one, mul_zero,
    add_zero, zero_add]

/-- Step 4 (derivative along the lifted loop): if `Fn` maps `ray t (r₁ t)` to `ray t (r₂ t)` and
`A` is a primitive of `areaDefect Fn`, then `t ↦ A (ray t (r₁ t))` has derivative
`r₂^2 - r₁^2`. -/
private lemma hasDerivAt_action_ray {Fn : ℂ → ℂ} {A : ℂ → ℝ} {r₁ r₂ : ℝ → ℝ}
    (heq : ∀ u, Fn (ray u (r₁ u)) = ray u (r₂ u)) {t a₁ a₂ : ℝ}
    (hr₁ : HasDerivAt r₁ a₁ t) (hr₂ : HasDerivAt r₂ a₂ t)
    (hFn : DifferentiableAt ℝ Fn (ray t (r₁ t)))
    (hA : HasFDerivAt A (areaDefect Fn (ray t (r₁ t))) (ray t (r₁ t))) :
    HasDerivAt (fun u ↦ A (ray u (r₁ u))) (r₂ t ^ 2 - r₁ t ^ 2) t := by
  have hcomp : HasDerivAt (fun u ↦ Fn (ray u (r₁ u)))
      (fderiv ℝ Fn (ray t (r₁ t))
        ((a₁ : ℂ) * Complex.exp (Complex.I * (t : ℂ)) +
          (r₁ t : ℂ) * (Complex.exp (Complex.I * (t : ℂ)) * Complex.I))) t :=
    hFn.hasFDerivAt.comp_hasDerivAt t (hasDerivAt_ray hr₁)
  have hfun : (fun u ↦ Fn (ray u (r₁ u))) = fun u ↦ ray u (r₂ u) := funext heq
  rw [hfun] at hcomp
  have hfderiv_eq := hcomp.unique (hasDerivAt_ray hr₂)
  have hAd := hA.comp_hasDerivAt t (hasDerivAt_ray hr₁)
  have hval : areaDefect Fn (ray t (r₁ t))
      ((a₁ : ℂ) * Complex.exp (Complex.I * (t : ℂ)) +
        (r₁ t : ℂ) * (Complex.exp (Complex.I * (t : ℂ)) * Complex.I)) =
      r₂ t ^ 2 - r₁ t ^ 2 := by
    change Ω (Fn (ray t (r₁ t)))
        (fderiv ℝ Fn (ray t (r₁ t))
          ((a₁ : ℂ) * Complex.exp (Complex.I * (t : ℂ)) +
            (r₁ t : ℂ) * (Complex.exp (Complex.I * (t : ℂ)) * Complex.I))) -
      Ω (ray t (r₁ t))
        ((a₁ : ℂ) * Complex.exp (Complex.I * (t : ℂ)) +
          (r₁ t : ℂ) * (Complex.exp (Complex.I * (t : ℂ)) * Complex.I)) =
      r₂ t ^ 2 - r₁ t ^ 2
    rw [heq t, hfderiv_eq, areaForm_ray_velocity, areaForm_ray_velocity]
  rwa [hval] at hAd

/-- Step 1 (prefix lift and regularity): if every prefix `G^[j] p` (`j ≤ n`) stays in `large`,
then `chart q (G^[j] p) = F^[j] (chart q p)` and `G^[j]` is smooth at `p`. -/
private lemma lift_iterate_eq_and_smooth {F : ℂ → ℂ} {a : ℝ} {D : Set ℂ} {q : ℕ}
    {large : Set ℝ} {G : Plane → Plane}
    (hG : ∀ p : Plane, p.2 ∈ large →
      ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) ∈ D ∧
      ((√(2 * (G p).2 / q) : ℂ) * Complex.exp (Complex.I * (G p).1)) =
        F ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) ∧
      0 < (G p).2 ∧ |(G p).1 - p.1 - a| < π ∧ ContDiffAt ℝ ∞ G p)
    {p : Plane} {n : ℕ} (hstay : ∀ j ≤ n, (G^[j] p).2 ∈ large) :
    ((√(2 * (G^[n] p).2 / q) : ℂ) * Complex.exp (Complex.I * (G^[n] p).1)) =
      F^[n] ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) ∧
    ContDiffAt ℝ ∞ (G^[n]) p := by
  induction n with
  | zero => exact ⟨rfl, contDiffAt_id⟩
  | succ n ih =>
    obtain ⟨heq, hsm⟩ := ih (fun j hj ↦ hstay j (Nat.le_succ_of_le hj))
    have hmem : (G^[n] p).2 ∈ large := hstay n (Nat.le_succ n)
    obtain ⟨_, hstep, _, _, hGsm⟩ := hG (G^[n] p) hmem
    refine ⟨?_, ?_⟩
    · rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      exact hstep.trans (congrArg F heq)
    · rw [Function.iterate_succ']
      exact hGsm.comp p hsm

/-- Fixed-`q` evaluation (Steps 1, 3, 4): once `q` is large enough that all prefixes of the graph
stay inside `ball 0 R`, the radial displacement integral over `[0, 2π]` vanishes. -/
private lemma zeroMeanDisplacement_fixed_q {F : ℂ → ℂ} {a b R : ℝ} {D : Set ℂ}
    {A₀ : ℂ → ℝ} {q : ℕ} {G : Plane → Plane} {m : ℤ} {h : ℝ → ℝ}
    (hb : b ≠ 0) (hRpos : 0 < R) (hqpos : 0 < q) (hqR : 12 * π / (q * |b|) < R ^ 2)
    (hFball : ∀ x ∈ ball (0 : ℂ) R, ContDiffAt ℝ 2 F x ∧ (fderiv ℝ F x).det = 1)
    (hA₀ : ∀ x ∈ ball (0 : ℂ) R, HasFDerivAt A₀ (areaDefect F x) x)
    (hG : ∀ p : Plane, p.2 ∈ Icc (π / (2 * |b|)) (6 * π / |b|) →
      ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) ∈ D ∧
      ((√(2 * (G p).2 / q) : ℂ) * Complex.exp (Complex.I * (G p).1)) =
        F ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) ∧
      0 < (G p).2 ∧ |(G p).1 - p.1 - a| < π ∧ ContDiffAt ℝ ∞ G p)
    (hstay : ∀ t : ℝ, ∀ j ≤ q, (G^[j] (t, h t)).2 ∈ Icc (π / (2 * |b|)) (6 * π / |b|))
    (hh_smooth : ContDiff ℝ ∞ h) (hh_per : Function.Periodic h (2 * π))
    (hh_ann : ∀ t : ℝ, h t ∈ Icc (π / |b|) (5 * π / |b|))
    (hang_eq : ∀ t : ℝ, (G^[q] (t, h t)).1 = t + 2 * π * m) :
    (∫ t in (0 : ℝ)..2 * π, (G^[q] (t, h t)).2 - h t) = 0 := by
  have hqR_pos : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr hqpos
  have hab : 0 < |b| := abs_pos.mpr hb
  let r₁ : ℝ → ℝ := fun t ↦ √(2 * h t / q)
  let r₂ : ℝ → ℝ := fun t ↦ √(2 * (G^[q] (t, h t)).2 / q)
  have hr₁_pos : ∀ t, 0 < 2 * h t / q := fun t ↦
    div_pos (mul_pos two_pos (lt_of_lt_of_le (div_pos Real.pi_pos hab) (hh_ann t).1)) hqR_pos
  have hr₂_pos : ∀ t, 0 < 2 * (G^[q] (t, h t)).2 / q := fun t ↦
    div_pos (mul_pos two_pos
      (lt_of_lt_of_le (div_pos Real.pi_pos (mul_pos two_pos hab)) (hstay t q le_rfl).1)) hqR_pos
  have hpref_eq : ∀ t : ℝ, ∀ j ≤ q,
      ((√(2 * (G^[j] (t, h t)).2 / q) : ℂ) * Complex.exp (Complex.I * (G^[j] (t, h t)).1)) =
        F^[j] (ray t (r₁ t)) ∧ ContDiffAt ℝ ∞ (G^[j]) (t, h t) :=
    fun t j hj ↦ lift_iterate_eq_and_smooth hG (fun k hk ↦ hstay t k (hk.trans hj))
  have hpref_ball : ∀ t : ℝ, ∀ j < q, F^[j] (ray t (r₁ t)) ∈ ball (0 : ℂ) R := by
    intro t j hj
    rw [mem_ball_zero_iff, ← (hpref_eq t j hj.le).1, norm_mul,
      Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _),
      Complex.norm_exp_I_mul_ofReal, mul_one]
    have hlo : 0 ≤ (G^[j] (t, h t)).2 :=
      le_trans (div_nonneg Real.pi_pos.le (mul_nonneg zero_le_two hab.le)) (hstay t j hj.le).1
    have hle : 2 * (G^[j] (t, h t)).2 / q ≤ 12 * π / (q * |b|) := by
      have h2 : 2 * (G^[j] (t, h t)).2 ≤ 12 * π / |b| := by
        calc
          2 * (G^[j] (t, h t)).2 ≤ 2 * (6 * π / |b|) := by linarith [(hstay t j hj.le).2]
          _ = 12 * π / |b| := by ring
      calc
        2 * (G^[j] (t, h t)).2 / q ≤ (12 * π / |b|) / q :=
          div_le_div_of_nonneg_right h2 hqR_pos.le
        _ = 12 * π / (q * |b|) := by ring
    calc
      √(2 * (G^[j] (t, h t)).2 / q) < √(R ^ 2) :=
        Real.sqrt_lt_sqrt (div_nonneg (mul_nonneg zero_le_two hlo) hqR_pos.le)
          (lt_of_le_of_lt hle hqR)
      _ = R := Real.sqrt_sq hRpos.le
  have hFq_eq : ∀ t : ℝ, F^[q] (ray t (r₁ t)) = ray t (r₂ t) := by
    intro t
    rw [← (hpref_eq t q le_rfl).1, hang_eq t, ray]
    congr 1
    have hsplit : Complex.I * ((t + 2 * π * (m : ℝ) : ℝ) : ℂ) =
        Complex.I * (t : ℂ) + (m : ℤ) * (2 * π * Complex.I) := by
      push_cast
      ring
    rw [hsplit, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]
  have hS_diff : Differentiable ℝ (fun t ↦ (G^[q] (t, h t)).2) := fun t ↦
    (contDiffAt_snd.comp t
      ((hpref_eq t q le_rfl).2.comp t (contDiffAt_id.prodMk hh_smooth.contDiffAt))).differentiableAt
      (by norm_num)
  have hr₁_diff : Differentiable ℝ r₁ := fun t ↦
    (((hh_smooth.differentiable (by norm_num) t).const_mul 2).div_const (q : ℝ)).sqrt
      (hr₁_pos t).ne'
  have hr₂_diff : Differentiable ℝ r₂ := fun t ↦
    (((hS_diff t).const_mul 2).div_const (q : ℝ)).sqrt (hr₂_pos t).ne'
  let H : ℝ → ℝ := fun t ↦
    ((q : ℝ) / 2) * ∑ j ∈ Finset.range q, A₀ (F^[j] (ray t (r₁ t)))
  have hH_deriv : ∀ t : ℝ, HasDerivAt H ((G^[q] (t, h t)).2 - h t) t := by
    intro t
    obtain ⟨hFq_c2, hA_deriv⟩ :=
      iterate_primitive hFball hA₀ q (ray t (r₁ t)) (hpref_ball t)
    have hmul := (hasDerivAt_action_ray hFq_eq (hr₁_diff t).hasDerivAt (hr₂_diff t).hasDerivAt
      (hFq_c2.differentiableAt (by norm_num)) hA_deriv).const_mul ((q : ℝ) / 2)
    have hval : ((q : ℝ) / 2) * (r₂ t ^ 2 - r₁ t ^ 2) = (G^[q] (t, h t)).2 - h t := by
      simp only [r₁, r₂, Real.sq_sqrt (hr₁_pos t).le, Real.sq_sqrt (hr₂_pos t).le]
      field_simp [hqR_pos.ne']
    rwa [hval] at hmul
  have hint : IntervalIntegrable (fun t ↦ (G^[q] (t, h t)).2 - h t) MeasureTheory.volume
      0 (2 * π) :=
    (hS_diff.continuous.sub hh_smooth.continuous).intervalIntegrable 0 (2 * π)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ ↦ hH_deriv t) hint]
  have hper_ray : ray (2 * π) (r₁ (2 * π)) = ray 0 (r₁ 0) := by
    have hh2pi : h (2 * π) = h 0 := by simpa only [zero_add] using hh_per 0
    have hr2pi : r₁ (2 * π) = r₁ 0 := by simp only [r₁, hh2pi]
    rw [ray, ray, hr2pi]
    congr 1
    have h0 : Complex.I * ((0 : ℝ) : ℂ) = 0 := by simp only [ofReal_zero, mul_zero]
    have h2 : Complex.I * ((2 * π : ℝ) : ℂ) = 2 * π * Complex.I := by push_cast; ring
    rw [h0, h2, Complex.exp_zero, Complex.exp_two_pi_mul_I]
  simp only [H, hper_ray, sub_self]

/-- Native provider proof of `GE-S3-action` (`GrassmannianYangyang.zeroMeanDisplacement`). -/
theorem zeroMeanDisplacement
    (F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) (hd : IsOpen D) (hz : 0 ∈ D)
    (hb : b ≠ 0) (ha : ∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n * a : ℝ)) ≠ 1)
    (hj : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j
      (F - fun z : ℂ ↦
        Complex.exp (Complex.I * (a + b * ‖z‖ ^ 2 / 2 : ℝ)) * z) (0 : ℂ) = 0)
    (hs : ∀ x : ℂ, x ∈ D → ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1) :
    let chart := fun (q : ℕ) (p : Plane) ↦
      (√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)
    let lift := fun (q : ℕ) (J : Set ℝ) (G : Plane → Plane) ↦
      ∀ p : Plane, p.2 ∈ J → chart q p ∈ D ∧ chart q (G p) = F (chart q p) ∧
        0 < (G p).2 ∧ |(G p).1 - p.1 - a| < π ∧ ContDiffAt ℝ ∞ G p
    let ann := Icc (π / |b|) (5 * π / |b|)
    let large := Icc (π / (2 * |b|)) (6 * π / |b|)
    let graph := fun (G : Plane → Plane) (m : ℤ) (h : ℝ → ℝ) ↦
      ContDiff ℝ ∞ h ∧ Function.Periodic h (2 * π) ∧ (∀ t : ℝ, h t ∈ ann) ∧
      ∀ t s : ℝ, s ∈ ann → ((G (t, s)).1 = t + 2 * π * m ↔ s = h t) ∧
        0 < b * deriv (fun y ↦ (G (t, y)).1) s
    ∀ᶠ q : ℕ in atTop, ∀ G : Plane → Plane, lift q large G →
      ∀ (m : ℤ) (h : ℝ → ℝ), graph (G^[q]) m h →
        (∫ t in (0 : ℝ)..2 * π, (G^[q] (t, h t)).2 - h t) = 0 := by
  dsimp only
  obtain ⟨R, hRpos, hball⟩ := Metric.isOpen_iff.mp hd 0 hz
  have hFball : ∀ x ∈ ball (0 : ℂ) R, ContDiffAt ℝ 2 F x ∧ (fderiv ℝ F x).det = 1 :=
    fun x hx ↦ ⟨(hs x (hball hx)).1.of_le (by norm_num), (hs x (hball hx)).2⟩
  obtain ⟨A₀, hA₀⟩ := disk_primitive hFball
  obtain ⟨_, _, hiter⟩ := GrassmannianYangyang.annularIteration F a b D hd hz hb ha hj hs
  have hq_large : ∀ᶠ q : ℕ in atTop, 0 < q ∧ 12 * π / (q * |b|) < R ^ 2 := by
    have h1 : ∀ᶠ q : ℕ in atTop, 0 < q := eventually_gt_atTop 0
    have h2 : ∀ᶠ q : ℕ in atTop, 12 * π / (R ^ 2 * |b|) < (q : ℝ) :=
      tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop _)
    filter_upwards [h1, h2] with q hq1 hq2
    refine ⟨hq1, ?_⟩
    have hab : 0 < |b| := abs_pos.mpr hb
    have hqR : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr hq1
    rw [div_lt_iff₀ (mul_pos hqR hab)]
    rw [div_lt_iff₀ (mul_pos (sq_pos_of_pos hRpos) hab)] at hq2
    linarith
  filter_upwards [hiter, hq_large] with q hiter_q ⟨hqpos, hqR⟩ G hG m h hgraph
  obtain ⟨hh_smooth, hh_per, hh_ann, hh_graph⟩ := hgraph
  exact zeroMeanDisplacement_fixed_q hb hRpos hqpos hqR hFball hA₀ hG
    (fun t ↦ (hiter_q G hG).1 (t, h t) (hh_ann t)) hh_smooth hh_per hh_ann
    (fun t ↦ ((hh_graph t (h t) (hh_ann t)).1).mpr rfl)

end GrassmannianYangyang.Provider
