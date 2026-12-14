module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import GrassmannianYangyang.Frozen.Paper.AnnularIteration
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Periodic angular closing graph (`GE-S3-resonance`)

Starting from the frozen iterate estimates of `GE-S3-iterate`, we choose the
signed resonance integer `m` uniformly before quantifying over lifts `G`,
establish `C^∞` regularity and `2π`-translation covariance of `G^[q]` on the
annular strip, extract the unique interior root `h(t)` at each angle by the
intermediate and mean value theorems, and recover `ContDiff ℝ ∞ h` and
`2π`-periodicity via smooth local inverses (`ContDiffAt.to_localInverse`).
-/

@[expose] public noncomputable section

open Filter Set Real
open scoped Topology ContDiff

namespace GrassmannianYangyang.Provider

local notation "Plane" => ℝ × ℝ

section Helpers

/-- Step 1 helper: for `b ≠ 0`, `a : ℝ`, and `q : ℕ`, there is an integer `m`
with signed phase error `(b / |b|) * (2 * π * m - q * a) ∈ [2π, 4π]`. -/
private theorem exists_signed_resonance_int {b : ℝ} (hb : b ≠ 0) (a : ℝ) (q : ℕ) :
    ∃ m : ℤ, (b / |b|) * (2 * π * m - q * a) ∈ Icc (2 * π) (4 * π) := by
  let σ : ℝ := b / |b|
  let x : ℝ := q * a / (2 * π)
  let n : ℤ := ⌈σ * x⌉ + 1
  have hpi : 0 < 2 * π := Real.two_pi_pos
  have hle : σ * x ≤ (⌈σ * x⌉ : ℝ) := Int.le_ceil (σ * x)
  have hlt : (⌈σ * x⌉ : ℝ) < σ * x + 1 := Int.ceil_lt_add_one (σ * x)
  by_cases hpos : 0 < b
  · refine ⟨n, ?_⟩
    have hσ : σ = 1 := div_self hpos.ne' ▸ by simp [σ, abs_of_pos hpos]
    have hdiff : σ * (2 * π * (n : ℝ) - q * a) = 2 * π * ((n : ℝ) - σ * x) := by
      rw [hσ]; dsimp only [x]; field_simp [hpi.ne']
    rw [hdiff]
    have h1 : (1 : ℝ) ≤ (n : ℝ) - σ * x := by push_cast [n]; linarith
    have h2 : (n : ℝ) - σ * x ≤ 2 := by push_cast [n]; linarith
    exact ⟨by nlinarith, by nlinarith⟩
  · refine ⟨-n, ?_⟩
    have hneg : b < 0 := lt_of_le_of_ne (le_of_not_gt hpos) hb
    have hσ : σ = -1 := by
      simp only [σ, abs_of_neg hneg, div_neg, div_self hneg.ne]
    have hdiff : σ * (2 * π * ((-n : ℤ) : ℝ) - q * a) = 2 * π * ((n : ℝ) - σ * x) := by
      push_cast; rw [hσ]; dsimp only [x]; field_simp [hpi.ne']; ring
    rw [hdiff]
    have h1 : (1 : ℝ) ≤ (n : ℝ) - σ * x := by push_cast [n]; linarith
    have h2 : (n : ℝ) - σ * x ≤ 2 := by push_cast [n]; linarith
    exact ⟨by nlinarith, by nlinarith⟩

/-- Step 2 helper: composing `ContDiffAt ℝ ∞` germs along prefixes in `large` gives
`ContDiffAt ℝ ∞ (G^[j]) p` for every `j ≤ q`. -/
private theorem iterate_contDiffAt_of_stay {G : Plane → Plane} {large : Set ℝ} {q : ℕ}
    (hG : ∀ w : Plane, w.2 ∈ large → ContDiffAt ℝ ∞ G w)
    {p : Plane} (hstay : ∀ j : ℕ, j ≤ q → (G^[j] p).2 ∈ large) :
    ∀ j : ℕ, j ≤ q → ContDiffAt ℝ ∞ (G^[j]) p := by
  intro j
  induction j with
  | zero =>
    intro _
    exact contDiffAt_id
  | succ k ih =>
    intro hk
    have hk' : k ≤ q := Nat.le_of_succ_le hk
    have hstep : ContDiffAt ℝ ∞ G (G^[k] p) := hG (G^[k] p) (hstay k hk')
    simpa only [Function.iterate_succ'] using hstep.comp p (ih hk')

/-- Step 2 helper: a single lift step `G` commutes with the `2π`-shift `T(t, s) = (t + 2π, s)`
at every point of `ℝ × large`. -/
private theorem lift_shift_2pi {F : ℂ → ℂ} {a : ℝ} {q : ℕ} {D : Set ℂ} {large : Set ℝ}
    {G : Plane → Plane} (hq : 0 < q)
    (hlift : ∀ p : Plane, p.2 ∈ large →
      ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) ∈ D ∧
      (√(2 * (G p).2 / q) : ℂ) * Complex.exp (Complex.I * (G p).1) =
        F ((√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)) ∧
      0 < (G p).2 ∧ |(G p).1 - p.1 - a| < π ∧ ContDiffAt ℝ ∞ G p)
    {p : Plane} (hp : p.2 ∈ large) :
    G (p.1 + 2 * π, p.2) = ((G p).1 + 2 * π, (G p).2) := by
  let p' : Plane := (p.1 + 2 * π, p.2)
  have hp' : p'.2 ∈ large := hp
  obtain ⟨_, hGp, hGp2, hGpa, _⟩ := hlift p hp
  obtain ⟨_, hGp', hGp'2, hGp'a, _⟩ := hlift p' hp'
  have hexp_p : Complex.exp (Complex.I * (p.1 + 2 * π : ℝ)) = Complex.exp (Complex.I * p.1) := by
    have hmul :
        Complex.I * ((p.1 + 2 * π : ℝ) : ℂ) = Complex.I * (p.1 : ℂ) + 2 * π * Complex.I := by
      push_cast; ring
    rw [hmul, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
  have hchart_eq :
      (√(2 * (G p').2 / q) : ℂ) * Complex.exp (Complex.I * (G p').1) =
      (√(2 * (G p).2 / q) : ℂ) * Complex.exp (Complex.I * (G p).1) := by
    rw [hGp', hGp]
    simp only [p', hexp_p]
  have hqpos : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr hq
  have hnorm_eq : √(2 * (G p').2 / q) = √(2 * (G p).2 / q) := by
    have h1 := congrArg (fun z : ℂ ↦ ‖z‖) hchart_eq
    simp only [norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _),
      Complex.norm_exp_I_mul_ofReal, mul_one] at h1
    exact h1
  have hrad_pos : 0 < √(2 * (G p).2 / q) := Real.sqrt_pos.mpr (by positivity)
  have hsnd : (G p').2 = (G p).2 := by
    have hsq := congrArg (fun r : ℝ ↦ r ^ 2) hnorm_eq
    rw [Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)] at hsq
    have hmul := congrArg (fun r : ℝ ↦ r * (q : ℝ) / 2) hsq
    field_simp [hqpos.ne'] at hmul
    exact hmul
  have hexp_G : Complex.exp (Complex.I * (G p').1) = Complex.exp (Complex.I * (G p).1) := by
    rw [hsnd] at hchart_eq
    exact mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr hrad_pos.ne') hchart_eq
  obtain ⟨k, hk⟩ := Complex.exp_eq_exp_iff_exists_int.mp hexp_G
  have hdiff_k : (G p').1 - (G p).1 = (k : ℝ) * (2 * π) := by
    have hk' : Complex.I * (((G p').1 - (G p).1 - (k : ℝ) * (2 * π) : ℝ) : ℂ) = 0 := by
      push_cast
      linear_combination hk
    have hzero : (((G p').1 - (G p).1 - (k : ℝ) * (2 * π) : ℝ) : ℂ) = 0 :=
      mul_left_cancel₀ Complex.I_ne_zero (by simpa only [mul_zero] using hk')
    have hreal : (G p').1 - (G p).1 - (k : ℝ) * (2 * π) = 0 := Complex.ofReal_eq_zero.mp hzero
    linarith
  have hlt_2pi : |(G p').1 - (G p).1 - 2 * π| < 2 * π := by
    have hrew : (G p').1 - (G p).1 - 2 * π =
        ((G p').1 - p'.1 - a) - ((G p).1 - p.1 - a) := by
      simp only [p']; ring
    rw [hrew]
    calc
      |((G p').1 - p'.1 - a) - ((G p).1 - p.1 - a)|
        ≤ |(G p').1 - p'.1 - a| + |(G p).1 - p.1 - a| := abs_sub _ _
      _ < π + π := add_lt_add hGp'a hGpa
      _ = 2 * π := by ring
  have hk_eq : k = 1 := by
    rw [hdiff_k] at hlt_2pi
    have hfac : (k : ℝ) * (2 * π) - 2 * π = ((k - 1 : ℤ) : ℝ) * (2 * π) := by
      push_cast; ring
    rw [hfac, abs_mul, abs_of_pos Real.two_pi_pos] at hlt_2pi
    have habs : |((k - 1 : ℤ) : ℝ)| < 1 := by nlinarith [Real.two_pi_pos]
    have hint : |k - 1| < 1 := by exact_mod_cast habs
    have ⟨hlo, hhi⟩ := abs_lt.mp hint
    omega
  refine Prod.ext ?_ hsnd
  rw [hk_eq, Int.cast_one, one_mul] at hdiff_k
  linarith

/-- Step 2 helper: iterating `lift_shift_2pi` over prefixes in `large` gives
`G^[j] (t + 2π, s) = ((G^[j] (t, s)).1 + 2π, (G^[j] (t, s)).2)` for all `j ≤ q`. -/
private theorem iterate_shift_2pi {G : Plane → Plane} {large : Set ℝ} {q : ℕ}
    (hshift : ∀ w : Plane, w.2 ∈ large → G (w.1 + 2 * π, w.2) = ((G w).1 + 2 * π, (G w).2))
    {p : Plane} (hstay : ∀ j : ℕ, j ≤ q → (G^[j] p).2 ∈ large) :
    ∀ j : ℕ, j ≤ q → G^[j] (p.1 + 2 * π, p.2) = ((G^[j] p).1 + 2 * π, (G^[j] p).2) := by
  intro j
  induction j with
  | zero =>
    intro _
    rfl
  | succ k ih =>
    intro hk
    have hk' : k ≤ q := Nat.le_of_succ_le hk
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih hk']
    exact hshift (G^[k] p) (hstay k hk')

/-- Step 3 helper: the Fréchet derivative of the affine model `(t, s) ↦ (t + qa + bs, s)`
at any point sends `(0, 1)` to `(b, 1)`. -/
private theorem fderiv_affine_apply_e2 (c b : ℝ) (p : Plane) :
    fderiv ℝ (fun w : Plane ↦ (w.1 + c + b * w.2, w.2)) p (0, 1) = (b, 1) := by
  let L : Plane →L[ℝ] Plane :=
    (ContinuousLinearMap.fst ℝ ℝ ℝ + b • ContinuousLinearMap.snd ℝ ℝ ℝ).prod
      (ContinuousLinearMap.snd ℝ ℝ ℝ)
  have hfd : HasFDerivAt (fun w : Plane ↦ (w.1 + c + b * w.2, w.2)) L p := by
    have h1 : HasFDerivAt (fun w : Plane ↦ w.1 + c) (ContinuousLinearMap.fst ℝ ℝ ℝ) p :=
      (hasFDerivAt_fst (𝕜 := ℝ) (E := ℝ) (F := ℝ) (p := p)).add_const c
    have h2 : HasFDerivAt (fun w : Plane ↦ b * w.2) (b • ContinuousLinearMap.snd ℝ ℝ ℝ) p :=
      (hasFDerivAt_snd (𝕜 := ℝ) (E := ℝ) (F := ℝ) (p := p)).const_mul b
    exact (h1.add h2).prodMk (hasFDerivAt_snd (𝕜 := ℝ) (E := ℝ) (F := ℝ) (p := p))
  rw [hfd.fderiv]
  simp [L]

/-- Step 3 helper: if `G` is differentiable at `(t, s)` and `C¹`-close to the affine map
`(u, v) ↦ (u + c + b v, v)` with error `r`, then `|∂_s (G (t, ·)).1 s - b| ≤ r`. -/
private theorem partial_theta_approx {G : Plane → Plane} {c b r : ℝ} {t s : ℝ}
    (hdiff : DifferentiableAt ℝ G (t, s))
    (hclose :
      ‖fderiv ℝ G (t, s) - fderiv ℝ (fun w : Plane ↦ (w.1 + c + b * w.2, w.2)) (t, s)‖ ≤ r) :
    HasDerivAt (fun y : ℝ ↦ (G (t, y)).1) ((fderiv ℝ G (t, s) (0, 1)).1) s ∧
    |deriv (fun y : ℝ ↦ (G (t, y)).1) s - b| ≤ r := by
  have hline : HasDerivAt (fun y : ℝ ↦ (t, y)) ((0 : ℝ), (1 : ℝ)) s :=
    (hasDerivAt_const s t).prodMk (hasDerivAt_id s)
  have hcomp : HasDerivAt (fun y : ℝ ↦ G (t, y)) (fderiv ℝ G (t, s) (0, 1)) s :=
    hdiff.hasFDerivAt.comp_hasDerivAt s hline
  have hfirst : HasDerivAt (fun y : ℝ ↦ (G (t, y)).1) ((fderiv ℝ G (t, s) (0, 1)).1) s :=
    (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt s hcomp
  refine ⟨hfirst, ?_⟩
  rw [hfirst.deriv]
  have hlin := fderiv_affine_apply_e2 c b (t, s)
  have hv_norm : ‖((0 : ℝ), (1 : ℝ))‖ = 1 := by simp [Prod.norm_def]
  have hbound : ‖(fderiv ℝ G (t, s) -
      fderiv ℝ (fun w : Plane ↦ (w.1 + c + b * w.2, w.2)) (t, s)) (0, 1)‖ ≤ r := by
    calc
      ‖(fderiv ℝ G (t, s) -
          fderiv ℝ (fun w : Plane ↦ (w.1 + c + b * w.2, w.2)) (t, s)) (0, 1)‖
        ≤ ‖fderiv ℝ G (t, s) -
            fderiv ℝ (fun w : Plane ↦ (w.1 + c + b * w.2, w.2)) (t, s)‖ * ‖((0 : ℝ), (1 : ℝ))‖ :=
          ContinuousLinearMap.le_opNorm _ _
      _ ≤ r * 1 := by rw [hv_norm]; exact mul_le_mul_of_nonneg_right hclose zero_le_one
      _ = r := mul_one r
  have hfst_le : |(fderiv ℝ G (t, s) (0, 1)).1 - b| ≤
      ‖(fderiv ℝ G (t, s) -
        fderiv ℝ (fun w : Plane ↦ (w.1 + c + b * w.2, w.2)) (t, s)) (0, 1)‖ := by
    change |(fderiv ℝ G (t, s) (0, 1)).1 - b| ≤
      ‖fderiv ℝ G (t, s) (0, 1) -
        fderiv ℝ (fun w : Plane ↦ (w.1 + c + b * w.2, w.2)) (t, s) (0, 1)‖
    rw [hlin, ← Real.norm_eq_abs]
    exact norm_fst_le (fderiv ℝ G (t, s) (0, 1) - (b, 1))
  exact hfst_le.trans hbound

/-- Step 4 helper: any planar `C^∞` map `Φ(x, y) = (x, f(x, y))` with `∂_y f(t, s₀) ≠ 0`
has an invertible Fréchet derivative at `(t, s₀)`. -/
private theorem lowerTriangular_equiv {f : Plane → ℝ} {t s₀ : ℝ}
    (hf : ContDiffAt ℝ ∞ f (t, s₀))
    (hB : deriv (fun y : ℝ ↦ f (t, y)) s₀ ≠ 0) :
    ∃ eL : Plane ≃L[ℝ] Plane,
      HasFDerivAt (fun p : Plane ↦ (p.1, f p)) (eL : Plane →L[ℝ] Plane) (t, s₀) := by
  let Lf : Plane →L[ℝ] ℝ := fderiv ℝ f (t, s₀)
  let L : Plane →L[ℝ] Plane := (ContinuousLinearMap.fst ℝ ℝ ℝ).prod Lf
  have hΦ_fd : HasFDerivAt (fun p : Plane ↦ (p.1, f p)) L (t, s₀) :=
    (hasFDerivAt_fst (𝕜 := ℝ) (E := ℝ) (F := ℝ) (p := (t, s₀))).prodMk
      (hf.differentiableAt (by simp)).hasFDerivAt
  have hB_eq : Lf (0, 1) = deriv (fun y : ℝ ↦ f (t, y)) s₀ := by
    have hline : HasDerivAt (fun y : ℝ ↦ (t, y)) ((0 : ℝ), (1 : ℝ)) s₀ :=
      (hasDerivAt_const s₀ t).prodMk (hasDerivAt_id s₀)
    exact ((hf.differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt s₀ hline).deriv.symm
  let A : ℝ := Lf (1, 0)
  let B : ℝ := Lf (0, 1)
  have hB' : B ≠ 0 := by dsimp only [B]; rwa [hB_eq]
  have hLf_apply (u v : ℝ) : Lf (u, v) = A * u + B * v := by
    have hdecomp : (u, v) = u • ((1 : ℝ), (0 : ℝ)) + v • ((0 : ℝ), (1 : ℝ)) := by
      ext <;> simp
    rw [hdecomp, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    ring
  let Linv : Plane →L[ℝ] Plane :=
    (ContinuousLinearMap.fst ℝ ℝ ℝ).prod
      (B⁻¹ • (ContinuousLinearMap.snd ℝ ℝ ℝ - A • ContinuousLinearMap.fst ℝ ℝ ℝ))
  have hleft : Linv.comp L = ContinuousLinearMap.id ℝ Plane := by
    apply ContinuousLinearMap.ext
    rintro ⟨u, v⟩
    ext
    · rfl
    · change B⁻¹ * (Lf (u, v) - A * u) = v
      rw [hLf_apply u v]
      field_simp [hB']
      ring
  have hright : L.comp Linv = ContinuousLinearMap.id ℝ Plane := by
    apply ContinuousLinearMap.ext
    rintro ⟨u, v⟩
    ext
    · rfl
    · change Lf (u, B⁻¹ * (v - A * u)) = v
      rw [hLf_apply]
      field_simp [hB']
      ring
  exact ⟨ContinuousLinearEquiv.ofContinuousLinearMap L Linv hright hleft, hΦ_fd⟩

/-- Step 4 helper: if `f` is `C^∞` at `(t, h t)` with `h t ∈ (s₁, s₂)`, `f (t, h t) = 0`,
`∂_y f(t, h t) ≠ 0`, and `h x` is the unique root of `f (x, ·)` in `[s₁, s₂]` for every `x`,
then `h` is `C^∞` at `t`. -/
private theorem contDiffAt_implicit_root {f : Plane → ℝ} {h : ℝ → ℝ} {s₁ s₂ t : ℝ}
    (hf : ContDiffAt ℝ ∞ f (t, h t))
    (hmem : h t ∈ Ioo s₁ s₂)
    (hB : deriv (fun y : ℝ ↦ f (t, y)) (h t) ≠ 0)
    (huniq : ∀ x y : ℝ, y ∈ Icc s₁ s₂ → (f (x, y) = 0 ↔ y = h x)) :
    ContDiffAt ℝ ∞ h t := by
  let Φ : Plane → Plane := fun p ↦ (p.1, f p)
  have hΦ : ContDiffAt ℝ ∞ Φ (t, h t) := contDiffAt_fst.prodMk hf
  obtain ⟨eL, hΦ_fd⟩ := lowerTriangular_equiv hf hB
  let Ψ : Plane → Plane := hΦ.localInverse hΦ_fd (by simp)
  have hΨ_smooth : ContDiffAt ℝ ∞ Ψ (Φ (t, h t)) := hΦ.to_localInverse hΦ_fd (by simp)
  have hht_zero : f (t, h t) = 0 := (huniq t (h t) (Ioo_subset_Icc_self hmem)).mpr rfl
  have hΦ_val : Φ (t, h t) = (t, 0) := Prod.ext rfl hht_zero
  have hΦ_strict : HasStrictFDerivAt Φ (eL : Plane →L[ℝ] Plane) (t, h t) :=
    hΦ.hasStrictFDerivAt hΦ_fd (by simp)
  have hΨ_eq : Ψ = hΦ_strict.localInverse Φ eL (t, h t) := rfl
  have hΨ_at : Ψ (t, 0) = (t, h t) := by
    rw [← hΦ_val, hΨ_eq]
    exact hΦ_strict.localInverse_apply_image
  have hΨ_rinv : ∀ᶠ w : Plane in 𝓝 (t, 0), Φ (Ψ w) = w := by
    rw [← hΦ_val, hΨ_eq]
    exact hΦ_strict.eventually_right_inverse
  let gLoc : ℝ → ℝ := fun x ↦ (Ψ (x, 0)).2
  have hgLoc_smooth : ContDiffAt ℝ ∞ gLoc t := by
    have hline : ContDiffAt ℝ ∞ (fun x : ℝ ↦ (x, (0 : ℝ))) t :=
      contDiffAt_id.prodMk contDiffAt_const
    rw [hΦ_val] at hΨ_smooth
    exact contDiffAt_snd.comp t (hΨ_smooth.comp t hline)
  have hline_cont : ContinuousAt (fun x : ℝ ↦ (x, (0 : ℝ))) t :=
    continuousAt_id.prodMk continuousAt_const
  have hrinv_x : ∀ᶠ x : ℝ in 𝓝 t, Φ (Ψ (x, 0)) = (x, 0) :=
    hline_cont.eventually hΨ_rinv
  have hmem_x : ∀ᶠ x : ℝ in 𝓝 t, gLoc x ∈ Ioo s₁ s₂ := by
    have hg_val : gLoc t = h t := congrArg Prod.snd hΨ_at
    exact hgLoc_smooth.continuousAt.eventually (isOpen_Ioo.mem_nhds (hg_val.symm ▸ hmem))
  have hev : h =ᶠ[𝓝 t] gLoc := by
    filter_upwards [hrinv_x, hmem_x] with x hΦx hmx
    have hfst : (Ψ (x, 0)).1 = x := congrArg Prod.fst hΦx
    have hsnd : f (Ψ (x, 0)) = 0 := congrArg Prod.snd hΦx
    have hfx : f (x, gLoc x) = 0 := by
      have hp : (x, gLoc x) = Ψ (x, 0) := Prod.ext hfst.symm rfl
      rwa [hp]
    exact ((huniq x (gLoc x) (Ioo_subset_Icc_self hmx)).mp hfx).symm
  exact hgLoc_smooth.congr_of_eventuallyEq hev

/-- Step 3 helper: value and partial-derivative bounds for the signed phase discrepancy
`f(t, s) = (b / |b|) * ((Θmap (t, s)).1 - t - 2πm)` on `ℝ × ann`. -/
private theorem signed_phase_estimates {b a : ℝ} {q : ℕ} {m : ℤ} {Θmap : Plane → Plane}
    (hb : b ≠ 0) {r : ℝ} (hr_b : r < |b| / 2)
    (hsmooth : ∀ p : Plane, p.2 ∈ Icc (π / |b|) (5 * π / |b|) → ContDiffAt ℝ ∞ Θmap p)
    (hclose : ∀ p : Plane, p.2 ∈ Icc (π / |b|) (5 * π / |b|) →
      ‖Θmap p - (p.1 + q * a + b * p.2, p.2)‖ +
      ‖fderiv ℝ Θmap p - fderiv ℝ (fun w : Plane ↦ (w.1 + q * a + b * w.2, w.2)) p‖ ≤ r) :
    let ann : Set ℝ := Icc (π / |b|) (5 * π / |b|)
    let σ : ℝ := b / |b|
    let d : ℝ := σ * (2 * π * m - q * a)
    let f : Plane → ℝ := fun p ↦ σ * ((Θmap p).1 - p.1 - 2 * π * m)
    ∀ t s : ℝ, s ∈ ann →
      |f (t, s) - (|b| * s - d)| ≤ r ∧
      HasDerivAt (fun y : ℝ ↦ f (t, y)) (σ * deriv (fun y ↦ (Θmap (t, y)).1) s) s ∧
      |b| / 2 < deriv (fun y : ℝ ↦ f (t, y)) s ∧
      0 < b * deriv (fun y ↦ (Θmap (t, y)).1) s := by
  intro ann σ d f t s hs
  have habs_pos : 0 < |b| := abs_pos.mpr hb
  have hσ_abs : |σ| = 1 := by simp [σ, abs_div, div_self habs_pos.ne']
  have hσ_mul_b : σ * b = |b| := by
    by_cases hpos : 0 < b
    · simp [σ, abs_of_pos hpos, div_self hpos.ne']
    · have hneg : b < 0 := lt_of_le_of_ne (le_of_not_gt hpos) hb
      simp [σ, abs_of_neg hneg, div_neg, div_self hneg.ne]
  have hval : |f (t, s) - (|b| * s - d)| ≤ r := by
    have hdiff : f (t, s) - (|b| * s - d) = σ * ((Θmap (t, s)).1 - (t + q * a + b * s)) := by
      have h1 : |b| * s = σ * (b * s) := by rw [← mul_assoc, hσ_mul_b]
      simp only [f, d, h1]; ring
    rw [hdiff, abs_mul, hσ_abs, one_mul]
    have hval_le : ‖Θmap (t, s) - (t + q * a + b * s, s)‖ ≤ r := by
      have hc := hclose (t, s) hs
      have hnn := norm_nonneg (fderiv ℝ Θmap (t, s) -
        fderiv ℝ (fun w : Plane ↦ (w.1 + q * a + b * w.2, w.2)) (t, s))
      linarith
    have hfst_le : |(Θmap (t, s)).1 - (t + q * a + b * s)| ≤
        ‖Θmap (t, s) - (t + q * a + b * s, s)‖ := by
      rw [← Real.norm_eq_abs]
      exact norm_fst_le (Θmap (t, s) - (t + q * a + b * s, s))
    exact hfst_le.trans hval_le
  have hfd_le : ‖fderiv ℝ Θmap (t, s) -
      fderiv ℝ (fun w : Plane ↦ (w.1 + q * a + b * w.2, w.2)) (t, s)‖ ≤ r := by
    have hc := hclose (t, s) hs
    have hnn := norm_nonneg (Θmap (t, s) - (t + q * a + b * s, s))
    linarith
  obtain ⟨hθd, hθerr⟩ := partial_theta_approx ((hsmooth (t, s) hs).differentiableAt (by simp))
    hfd_le
  have hfd : HasDerivAt (fun y : ℝ ↦ f (t, y)) (σ * deriv (fun y ↦ (Θmap (t, y)).1) s) s := by
    rw [hθd.deriv]
    have hsub := (hθd.sub_const t).sub_const (2 * π * (m : ℝ))
    simpa only [f] using hsub.const_mul σ
  have hferr : abs (deriv (fun y : ℝ ↦ f (t, y)) s - |b|) ≤ r := by
    rw [hfd.deriv, ← hσ_mul_b, ← mul_sub, abs_mul, hσ_abs, one_mul]
    exact hθerr
  have hfpos : |b| / 2 < deriv (fun y : ℝ ↦ f (t, y)) s := by
    have := (abs_le.mp hferr).1; linarith
  have hbpos : 0 < b * deriv (fun y ↦ (Θmap (t, y)).1) s := by
    have hmul : b * deriv (fun y ↦ (Θmap (t, y)).1) s =
        |b| * deriv (fun y : ℝ ↦ f (t, y)) s := by
      rw [hfd.deriv, ← mul_assoc]
      congr 1
      simp only [σ]
      field_simp [habs_pos.ne']
    rw [hmul]
    exact mul_pos habs_pos (by linarith)
  exact ⟨hval, hfd, hfpos, hbpos⟩

/-- Step 3 + 4 assembly: once `G^[q]` is `C^∞`, `2π`-equivariant, and `C¹`-close to
`(t, s) ↦ (t + qa + bs, s)` on `ℝ × ann` with error `< min(π/2, |b|/2)` and signed phase
error `d = (b/|b|) * (2πm - qa) ∈ [2π, 4π]`, there is a unique smooth `2π`-periodic
closing graph `h` on `ann` with `0 < b * ∂_s Θ`. -/
private theorem build_closing_graph {b a : ℝ} {q : ℕ} {m : ℤ} {Θmap : Plane → Plane}
    (hb : b ≠ 0) (hd_mem : (b / |b|) * (2 * π * m - q * a) ∈ Icc (2 * π) (4 * π))
    {r : ℝ} (hr_pi : r < π / 2) (hr_b : r < |b| / 2)
    (hsmooth : ∀ p : Plane, p.2 ∈ Icc (π / |b|) (5 * π / |b|) → ContDiffAt ℝ ∞ Θmap p)
    (hshift : ∀ p : Plane, p.2 ∈ Icc (π / |b|) (5 * π / |b|) →
      (Θmap (p.1 + 2 * π, p.2)).1 = (Θmap p).1 + 2 * π)
    (hclose : ∀ p : Plane, p.2 ∈ Icc (π / |b|) (5 * π / |b|) →
      ‖Θmap p - (p.1 + q * a + b * p.2, p.2)‖ +
      ‖fderiv ℝ Θmap p - fderiv ℝ (fun w : Plane ↦ (w.1 + q * a + b * w.2, w.2)) p‖ ≤ r) :
    ∃ h : ℝ → ℝ,
      ContDiff ℝ ∞ h ∧ Function.Periodic h (2 * π) ∧
      (∀ t : ℝ, h t ∈ Icc (π / |b|) (5 * π / |b|)) ∧
      ∀ t s : ℝ, s ∈ Icc (π / |b|) (5 * π / |b|) →
        ((Θmap (t, s)).1 = t + 2 * π * m ↔ s = h t) ∧
        0 < b * deriv (fun y ↦ (Θmap (t, y)).1) s := by
  let ann : Set ℝ := Icc (π / |b|) (5 * π / |b|)
  let σ : ℝ := b / |b|
  let f : Plane → ℝ := fun p ↦ σ * ((Θmap p).1 - p.1 - 2 * π * m)
  have habs_pos : 0 < |b| := abs_pos.mpr hb
  have hσ_ne : σ ≠ 0 := div_ne_zero hb habs_pos.ne'
  have hest := signed_phase_estimates (a := a) (q := q) (m := m) hb hr_b hsmooth hclose
  have hf_smooth (p : Plane) (hp : p.2 ∈ ann) : ContDiffAt ℝ ∞ f p :=
    contDiffAt_const.mul
      (((contDiffAt_fst.comp p (hsmooth p hp)).sub contDiffAt_fst).sub contDiffAt_const)
  have hmono (t : ℝ) : StrictMonoOn (fun y : ℝ ↦ f (t, y)) ann := by
    refine strictMonoOn_of_deriv_pos (convex_Icc _ _) ?_ ?_
    · exact fun s hs ↦ ((hest t s hs).2.1.continuousAt).continuousWithinAt
    · intro s hs
      have := (hest t s (interior_subset hs)).2.2.1
      linarith
  have hexists (t : ℝ) : ∃ s₀ ∈ Ioo (π / |b|) (5 * π / |b|), f (t, s₀) = 0 := by
    have hlt_end : π / |b| < 5 * π / |b| :=
      div_lt_div_of_pos_right (by linarith [Real.pi_pos]) habs_pos
    have hlow_neg : f (t, π / |b|) < 0 := by
      have h1 : f (t, π / |b|) - (|b| * (π / |b|) - (b / |b|) * (2 * π * m - q * a)) ≤ r :=
        (abs_le.mp (hest t (π / |b|) ⟨le_rfl, hlt_end.le⟩).1).2
      have h2 : |b| * (π / |b|) = π := mul_div_cancel₀ π habs_pos.ne'
      linarith [hd_mem.1, Real.pi_pos]
    have hhigh_pos : 0 < f (t, 5 * π / |b|) := by
      have h1 : -r ≤ f (t, 5 * π / |b|) - (|b| * (5 * π / |b|) - (b / |b|) * (2 * π * m - q * a)) :=
        (abs_le.mp (hest t (5 * π / |b|) ⟨hlt_end.le, le_rfl⟩).1).1
      have h2 : |b| * (5 * π / |b|) = 5 * π := mul_div_cancel₀ (5 * π) habs_pos.ne'
      linarith [hd_mem.2, Real.pi_pos]
    have hcont : ContinuousOn (fun y : ℝ ↦ f (t, y)) ann :=
      fun s hs ↦ ((hest t s hs).2.1.continuousAt).continuousWithinAt
    exact intermediate_value_Ioo hlt_end.le hcont ⟨hlow_neg, hhigh_pos⟩
  let h : ℝ → ℝ := fun t ↦ Classical.choose (hexists t)
  have hh_mem (t : ℝ) : h t ∈ Ioo (π / |b|) (5 * π / |b|) := (Classical.choose_spec (hexists t)).1
  have hh_zero (t : ℝ) : f (t, h t) = 0 := (Classical.choose_spec (hexists t)).2
  have huniq (t s : ℝ) (hs : s ∈ ann) : f (t, s) = 0 ↔ s = h t := by
    constructor
    · intro hfs
      exact (hmono t).injOn hs (Ioo_subset_Icc_self (hh_mem t)) (hfs.trans (hh_zero t).symm)
    · rintro rfl; exact hh_zero t
  have hsmooth_h : ContDiff ℝ ∞ h := by
    rw [contDiff_iff_contDiffAt]
    intro t
    have hht_ann : h t ∈ ann := Ioo_subset_Icc_self (hh_mem t)
    have hBne : deriv (fun y : ℝ ↦ f (t, y)) (h t) ≠ 0 := by
      have := (hest t (h t) hht_ann).2.2.1; linarith
    exact contDiffAt_implicit_root (hf_smooth (t, h t) hht_ann) (hh_mem t) hBne huniq
  have hper_h : Function.Periodic h (2 * π) := by
    intro t
    have hht_ann : h t ∈ ann := Ioo_subset_Icc_self (hh_mem t)
    have hsh : f (t + 2 * π, h t) = f (t, h t) := by
      simp only [f, hshift (t, h t) hht_ann]; ring
    exact ((huniq (t + 2 * π) (h t) hht_ann).mp (hsh.trans (hh_zero t))).symm
  refine ⟨h, hsmooth_h, hper_h, fun t ↦ Ioo_subset_Icc_self (hh_mem t), fun t s hs ↦ ⟨?_, ?_⟩⟩
  · rw [← huniq t s hs]
    simp only [f, mul_eq_zero, hσ_ne, false_or]
    constructor <;> intro heq <;> linarith
  · exact (hest t s hs).2.2.2

end Helpers

/-- GE-S3-resonance. Signed phase error and unique angular closing graph. -/
theorem resonanceGraph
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
    let graph := fun (G : Plane → Plane) (m : ℤ) (h : ℝ → ℝ) ↦
      ContDiff ℝ ∞ h ∧ Function.Periodic h (2*π) ∧ (∀ t : ℝ, h t ∈ ann) ∧
      ∀ t s : ℝ, s ∈ ann → ((G (t,s)).1 = t + 2*π*m ↔ s = h t) ∧
        0 < b * deriv (fun y ↦ (G (t,y)).1) s
    ∀ᶠ q : ℕ in atTop, ∃ m : ℤ, (b/|b|)*(2*π*m-q*a) ∈ Icc (2*π) (4*π) ∧
      ∀ G : Plane → Plane, lift q large G → ∃ h : ℝ → ℝ, graph (G^[q]) m h := by
  obtain ⟨C, hC_pos, hq_iter⟩ :=
    GrassmannianYangyang.annularIteration F a b D hd hz hb ha hj hs
  let δ : ℝ := min (π / 2) (|b| / 2)
  have hδ_pos : 0 < δ := lt_min (by positivity) (by positivity)
  let Q₀ : ℕ := max 1 (Nat.ceil ((C / δ) ^ 2) + 1)
  filter_upwards [hq_iter, eventually_ge_atTop Q₀] with q hiter hqQ
  have hq_pos : 0 < q := lt_of_lt_of_le Nat.zero_lt_one ((le_max_left _ _).trans hqQ)
  have hq_gt : (C / δ) ^ 2 < (q : ℝ) := by
    have h1 : Nat.ceil ((C / δ) ^ 2) + 1 ≤ q := (le_max_right _ _).trans hqQ
    have h2 : (C / δ) ^ 2 ≤ (Nat.ceil ((C / δ) ^ 2) : ℝ) := Nat.le_ceil _
    have h3 : (Nat.ceil ((C / δ) ^ 2) : ℝ) + 1 ≤ (q : ℝ) := by exact_mod_cast h1
    linarith
  have hsqrt_gt : C / δ < √(q : ℝ) := by
    have hsq : √((C / δ) ^ 2) < √(q : ℝ) := Real.sqrt_lt_sqrt (sq_nonneg _) hq_gt
    rwa [Real.sqrt_sq (div_nonneg hC_pos.le hδ_pos.le)] at hsq
  have hr_lt : C / √(q : ℝ) < δ := by
    have hsqrt_pos : 0 < √(q : ℝ) := Real.sqrt_pos.mpr (Nat.cast_pos.mpr hq_pos)
    rw [div_lt_iff₀ hsqrt_pos]
    have hmul := (div_lt_iff₀ hδ_pos).mp hsqrt_gt
    linarith
  obtain ⟨m, hm_mem⟩ := exists_signed_resonance_int hb a q
  refine ⟨m, hm_mem, fun G hlift ↦ ?_⟩
  obtain ⟨hstay, hclose⟩ := hiter G hlift
  have hsmooth : ∀ p : Plane, p.2 ∈ Icc (π / |b|) (5 * π / |b|) → ContDiffAt ℝ ∞ (G^[q]) p :=
    fun p hp ↦ iterate_contDiffAt_of_stay (fun w hw ↦ (hlift w hw).2.2.2.2) (hstay p hp) q le_rfl
  have hshift : ∀ p : Plane, p.2 ∈ Icc (π / |b|) (5 * π / |b|) →
      (G^[q] (p.1 + 2 * π, p.2)).1 = (G^[q] p).1 + 2 * π := by
    intro p hp
    have h1 := iterate_shift_2pi (fun w hw ↦ lift_shift_2pi hq_pos hlift hw) (hstay p hp) q le_rfl
    exact congrArg Prod.fst h1
  exact build_closing_graph hb hm_mem (lt_of_lt_of_le hr_lt (min_le_left _ _))
    (lt_of_lt_of_le hr_lt (min_le_right _ _)) hsmooth hshift hclose

end GrassmannianYangyang.Provider
