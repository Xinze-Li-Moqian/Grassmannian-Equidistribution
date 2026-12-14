module

public import GrassmannianYangyang.Library.Dynamics.SelectJetsContact
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.ParametricIntegral

/-!
# Smooth Darboux reparameterization and 3-jet symplectic realization for `GE-S3-selectJets`

Internal helper module providing the 2D smooth Darboux reparameterization (`smooth_darboux_reparam`)
and the smooth area-preserving 3-jet realization (`smooth_symplectic_threeJet_realization`) via
explicit 2D cubic Taylor generating polynomials.
-/

@[expose] public noncomputable section

open Filter Module Set
open scoped ContDiff Topology

namespace GrassmannianYangyang.Library.Dynamics

section SmoothSymplecticRealization

local notation "P2" => ℝ × ℝ

/-- Determinant formula for a linear endomorphism of `ℝ × ℝ`. -/
theorem det_prod_eq (L : P2 →ₗ[ℝ] P2) :
    LinearMap.det L = (L (1, 0)).1 * (L (0, 1)).2 - (L (0, 1)).1 * (L (1, 0)).2 := by
  rw [← LinearMap.det_toMatrix (Basis.finTwoProd ℝ), Matrix.det_fin_two]
  simp [LinearMap.toMatrix_apply, Basis.finTwoProd]

private theorem smooth_darboux_forward (a : P2 → ℝ)
    (ha_nhds : ∀ᶠ p in 𝓝 (0 : P2), ContDiffAt ℝ ∞ a p) :
    ∃ Φ : P2 → P2,
      (∀ᶠ p in 𝓝 (0 : P2), ContDiffAt ℝ ∞ Φ p) ∧ Φ 0 = 0 ∧
      ∀ᶠ p in 𝓝 (0 : P2), LinearMap.det (fderiv ℝ Φ p).toLinearMap = -a p := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp ha_nhds
  let u : Set P2 := Metric.ball (0 : P2) ε
  let k : Set ℝ := Set.Icc (0 : ℝ) 1
  let f : P2 → ℝ → ℝ := fun p t ↦ -a (p.1, p.2 * t)
  let Φ : P2 → P2 := fun p ↦ (p.1, p.2 * ∫ t in k, f p t)
  have hI_cd_nhds : ∀ᶠ p in 𝓝 (0 : P2), ContDiffAt ℝ ∞ (fun q : P2 ↦ ∫ t in k, f q t) p := by
    filter_upwards [Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hε)] with p hp
    rw [contDiffAt_infty]; intro m
    have ha_ball_m : ContDiffOn ℝ m a u := fun q hq ↦
      ((hball hq).of_le (by simp : (m : WithTop ℕ∞) ≤ ∞)).contDiffWithinAt
    have hf_cd : ContDiffOn ℝ m f.uncurry (u ×ˢ k) := by
      have hmap : MapsTo (fun q : P2 × ℝ ↦ (q.1.1, q.1.2 * q.2)) (u ×ˢ k) u := by
        rintro ⟨⟨x, y⟩, t⟩ ⟨hxy, ht0, ht1⟩
        rw [Metric.mem_ball, dist_zero_right] at hxy ⊢
        have ht : ‖t‖ ≤ 1 := by rw [Real.norm_eq_abs, abs_of_nonneg ht0]; exact ht1
        have hyt : ‖y * t‖ < ε := by
          rw [norm_mul]
          exact (mul_le_of_le_one_right (norm_nonneg y) ht).trans_lt
            ((le_max_right _ _).trans_lt hxy)
        exact max_lt ((le_max_left _ _).trans_lt hxy) hyt
      have harg : ContDiffOn ℝ m (fun q : P2 × ℝ ↦ (q.1.1, q.1.2 * q.2)) (u ×ˢ k) :=
        ((contDiff_fst.comp contDiff_fst).prodMk
          ((contDiff_snd.comp contDiff_fst).mul contDiff_snd)).contDiffOn
      exact (ha_ball_m.comp harg hmap).neg
    exact (hf_cd.parametric_integral Metric.isOpen_ball isCompact_Icc subset_rfl
      (by simp)).contDiffAt (Metric.isOpen_ball.mem_nhds hp)
  have hΦ_cd_nhds : ∀ᶠ p in 𝓝 (0 : P2), ContDiffAt ℝ ∞ Φ p :=
    hI_cd_nhds.mono fun p hp ↦ contDiffAt_fst.prodMk (contDiffAt_snd.mul hp)
  have hΦ_cd : ContDiffAt ℝ ∞ Φ 0 := hΦ_cd_nhds.self_of_nhds
  have ha_ball : ContDiffOn ℝ 1 a u := fun q hq ↦
    ((hball hq).of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)).contDiffWithinAt
  have hΦ2_eq : ∀ p ∈ u, (Φ p).2 = ∫ s in (0 : ℝ)..p.2, -a (p.1, s) := by
    rintro ⟨x, y⟩ _; dsimp only [Φ, f, k]
    by_cases hy : y = 0
    · simp [hy]
    · rw [MeasureTheory.integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]
      have hmul := intervalIntegral.integral_comp_mul_left (fun s ↦ -a (x, s))
        (a := (0 : ℝ)) (b := 1) hy
      simp only [mul_zero, mul_one, smul_eq_mul] at hmul
      rw [hmul, mul_inv_cancel_left₀ hy]
  refine ⟨Φ, hΦ_cd_nhds, by simp [Φ], ?_⟩
  have hΦ_nhds : ∀ᶠ p in 𝓝 (0 : P2), ContDiffAt ℝ 1 Φ p :=
    (hΦ_cd.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)).eventually (by simp)
  filter_upwards [Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hε), hΦ_nhds] with p hp hΦp
  rcases p with ⟨x, y⟩
  have hd1 : (fderiv ℝ Φ (x, y) (1, 0)).1 = 1 := by
    have hlin : HasDerivAt (fun r : ℝ ↦ (r, y)) (1, 0) x :=
      (hasDerivAt_id x).prodMk (hasDerivAt_const x y)
    have h1 := ((ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp (x, y)
      (hΦp.differentiableAt one_ne_zero).hasFDerivAt).comp_hasDerivAt x hlin
    exact h1.deriv.symm.trans (hasDerivAt_id x).deriv
  have hd2_1 : (fderiv ℝ Φ (x, y) (0, 1)).1 = 0 := by
    have hlin : HasDerivAt (fun r : ℝ ↦ (x, r)) (0, 1) y :=
      (hasDerivAt_const y x).prodMk (hasDerivAt_id y)
    exact (((ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp (x, y)
      (hΦp.differentiableAt one_ne_zero).hasFDerivAt).comp_hasDerivAt y hlin).unique
      (hasDerivAt_const y x)
  have hd2_2 : (fderiv ℝ Φ (x, y) (0, 1)).2 = -a (x, y) := by
    have hlin : HasDerivAt (fun r : ℝ ↦ (x, r)) (0, 1) y :=
      (hasDerivAt_const y x).prodMk (hasDerivAt_id y)
    have h1 := ((ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp (x, y)
      (hΦp.differentiableAt one_ne_zero).hasFDerivAt).comp_hasDerivAt y hlin
    have hev : (fun r ↦ (Φ (x, r)).2) =ᶠ[𝓝 y] fun r ↦ ∫ s in (0 : ℝ)..r, -a (x, s) := by
      filter_upwards [hlin.continuousAt.tendsto.eventually (Metric.isOpen_ball.mem_nhds hp)]
        with r hr; exact hΦ2_eq (x, r) hr
    have hcont_on : ContinuousOn (fun s ↦ -a (x, s)) (Set.uIcc 0 y) := by
      intro s hs
      have hs_mem : (x, s) ∈ Metric.ball (0 : P2) ε := by
        rw [Metric.mem_ball, dist_zero_right] at hp ⊢
        have hs_le : ‖s‖ ≤ ‖y‖ := by
          rw [Real.norm_eq_abs, Real.norm_eq_abs]
          rw [Set.mem_uIcc] at hs
          rcases hs with ⟨h0, h1⟩ | ⟨h0, h1⟩
          · rw [abs_of_nonneg h0, abs_of_nonneg (h0.trans h1)]; exact h1
          · rw [abs_of_nonpos h1, abs_of_nonpos (h0.trans h1)]; linarith
        exact max_lt ((le_max_left _ _).trans_lt hp)
          (hs_le.trans_lt ((le_max_right _ _).trans_lt hp))
      exact (((ha_ball.continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds hs_mem)).neg).comp
        (continuousAt_const.prodMk continuousAt_id)).continuousWithinAt
    let V : Set ℝ := (fun s : ℝ ↦ (x, s)) ⁻¹' Metric.ball (0 : P2) ε
    have hV_cont : ContinuousOn (fun s ↦ -a (x, s)) V := fun s hs ↦
      (((ha_ball.continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds hs)).neg).comp
        (continuousAt_const.prodMk continuousAt_id)).continuousWithinAt
    have hftc : HasDerivAt (fun r ↦ ∫ s in (0 : ℝ)..r, -a (x, s)) (-a (x, y)) y :=
      intervalIntegral.integral_hasDerivAt_right hcont_on.intervalIntegrable
        (hV_cont.stronglyMeasurableAtFilter (μ := MeasureTheory.volume)
          (Metric.isOpen_ball.preimage (continuous_const.prodMk continuous_id)) y hp)
        (((ha_ball.continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds hp)).neg).comp
          (continuousAt_const.prodMk continuousAt_id))
    exact (h1.congr_of_eventuallyEq hev.symm).unique hftc
  rw [det_prod_eq]
  change (fderiv ℝ Φ (x, y) (1, 0)).1 * (fderiv ℝ Φ (x, y) (0, 1)).2 -
    (fderiv ℝ Φ (x, y) (0, 1)).1 * (fderiv ℝ Φ (x, y) (1, 0)).2 = -a (x, y)
  rw [hd1, hd2_1, hd2_2]; ring

/-- Smooth local Darboux rectification: for a function `a : ℝ × ℝ → ℝ` that is `C^∞` on a
neighborhood of `0` with `a 0 ≠ 0`, there exists a `C^∞` local diffeomorphism `Ψ` fixing `0`
with `det(D Ψ u) * a (Ψ u) = -1` near `0`. -/
theorem smooth_darboux_reparam (a : P2 → ℝ)
    (ha_nhds : ∀ᶠ p in 𝓝 (0 : P2), ContDiffAt ℝ ∞ a p) (ha0 : a 0 ≠ 0) :
    ∃ Ψ : P2 → P2,
      (∀ᶠ u in 𝓝 (0 : P2), ContDiffAt ℝ ∞ Ψ u) ∧ Ψ 0 = 0 ∧
      ∀ᶠ u in 𝓝 (0 : P2), LinearMap.det (fderiv ℝ Ψ u).toLinearMap * a (Ψ u) = -1 := by
  obtain ⟨Φ, hΦ_cd_nhds, hΦ0, hdet_Φ⟩ := smooth_darboux_forward a ha_nhds
  have hΦ_cd : ContDiffAt ℝ ∞ Φ 0 := hΦ_cd_nhds.self_of_nhds
  have hdet0 : LinearMap.det (fderiv ℝ Φ 0).toLinearMap ≠ 0 := by
    rw [hdet_Φ.self_of_nhds]; exact neg_ne_zero.mpr ha0
  let eΦ : P2 ≃L[ℝ] P2 :=
    (LinearEquiv.ofIsUnitDet (by
      rw [LinearMap.det_toMatrix (Basis.finTwoProd ℝ)]
      exact isUnit_iff_ne_zero.mpr hdet0)).toContinuousLinearEquiv
  have heΦ_eq : eΦ.toContinuousLinearMap = fderiv ℝ Φ 0 := by
    apply ContinuousLinearMap.ext
    intro v
    change (LinearEquiv.ofIsUnitDet (by
      rw [LinearMap.det_toMatrix (Basis.finTwoProd ℝ)]
      exact isUnit_iff_ne_zero.mpr hdet0)).toLinearMap v = fderiv ℝ Φ 0 v
    simp [LinearEquiv.ofIsUnitDet]
  have hfderiv0 : HasFDerivAt Φ eΦ.toContinuousLinearMap 0 := by
    rw [heΦ_eq]
    exact (hΦ_cd.differentiableAt (by simp)).hasFDerivAt
  have hstrict : HasStrictFDerivAt Φ eΦ.toContinuousLinearMap 0 :=
    hΦ_cd.hasStrictFDerivAt hfderiv0 (by norm_num)
  let Ψ : P2 → P2 := hΦ_cd.localInverse hfderiv0 (by norm_num)
  have hΨ_cd_nhds : ∀ᶠ w in 𝓝 (0 : P2), ContDiffAt ℝ ∞ Ψ w := by
    simpa [Ψ, hΦ0, ContDiffAt.localInverse] using
      eventually_contDiffAt_infty_localInverse hΦ_cd_nhds hstrict
  have hΨ_cd : ContDiffAt ℝ ∞ Ψ 0 := hΨ_cd_nhds.self_of_nhds
  have hΨ0 : Ψ 0 = 0 := by
    simpa [Ψ, hΦ0, ContDiffAt.localInverse] using hstrict.localInverse_apply_image
  have hright : ∀ᶠ w in 𝓝 (0 : P2), Φ (Ψ w) = w := by
    simpa [Ψ, hΦ0, ContDiffAt.localInverse] using hstrict.eventually_right_inverse
  refine ⟨Ψ, hΨ_cd_nhds, hΨ0, ?_⟩
  have hΨ_t : Tendsto Ψ (𝓝 (0 : P2)) (𝓝 (0 : P2)) := by
    simpa [hΨ0] using hΨ_cd.continuousAt.tendsto
  have hΦ_nhds : ∀ᶠ p in 𝓝 (0 : P2), ContDiffAt ℝ 1 Φ p :=
    (hΦ_cd.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)).eventually (by simp)
  have hΨ_nhds : ∀ᶠ w in 𝓝 (0 : P2), ContDiffAt ℝ 1 Ψ w :=
    (hΨ_cd.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)).eventually (by simp)
  filter_upwards [hright.eventually_nhds, hΨ_t.eventually hdet_Φ, hΨ_t.eventually hΦ_nhds,
    hΨ_nhds] with w hrw hdet_w hΦw hΨw
  have hcomp : HasFDerivAt (Φ ∘ Ψ) ((fderiv ℝ Φ (Ψ w)).comp (fderiv ℝ Ψ w)) w :=
    (hΦw.differentiableAt one_ne_zero).hasFDerivAt.comp w
      (hΨw.differentiableAt one_ne_zero).hasFDerivAt
  have hid : (fderiv ℝ Φ (Ψ w)).comp (fderiv ℝ Ψ w) = ContinuousLinearMap.id ℝ P2 :=
    hcomp.unique ((hasFDerivAt_id w).congr_of_eventuallyEq hrw)
  have hdet_mul : LinearMap.det (fderiv ℝ Φ (Ψ w)).toLinearMap *
      LinearMap.det (fderiv ℝ Ψ w).toLinearMap = 1 := by
    rw [← LinearMap.det_comp]
    have h1 : (fderiv ℝ Φ (Ψ w)).toLinearMap.comp (fderiv ℝ Ψ w).toLinearMap = LinearMap.id :=
      LinearMap.ext fun v ↦ congrArg (fun L : P2 →L[ℝ] P2 ↦ L v) hid
    rw [h1, LinearMap.det_id]
  rw [hdet_w] at hdet_mul
  linarith

private def d1 (g : P2 → ℝ) (u : P2) : ℝ := fderiv ℝ g u (1, 0)
private def d2 (g : P2 → ℝ) (u : P2) : ℝ := fderiv ℝ g u (0, 1)

private def cubic2D (c0 c10 c01 c20 c11 c02 c30 c21 c12 c03 : ℝ) (u : P2) : ℝ :=
  c0 + c10 * u.1 + c01 * u.2 +
    c20 * u.1 ^ 2 / 2 + c11 * u.1 * u.2 + c02 * u.2 ^ 2 / 2 +
    c30 * u.1 ^ 3 / 6 + c21 * u.1 ^ 2 * u.2 / 2 + c12 * u.1 * u.2 ^ 2 / 2 + c03 * u.2 ^ 3 / 6

private theorem contDiff_cubic2D (c0 c10 c01 c20 c11 c02 c30 c21 c12 c03 : ℝ) :
    ContDiff ℝ ∞ (cubic2D c0 c10 c01 c20 c11 c02 c30 c21 c12 c03) := by
  unfold cubic2D
  fun_prop

private theorem d1_cubic2D (c0 c10 c01 c20 c11 c02 c30 c21 c12 c03 : ℝ) :
    d1 (cubic2D c0 c10 c01 c20 c11 c02 c30 c21 c12 c03) =
      cubic2D c10 c20 c11 c30 c21 c12 0 0 0 0 := by
  funext ⟨x, y⟩
  have hlin : HasDerivAt (fun r : ℝ ↦ (r, y)) (1, 0) x :=
    (hasDerivAt_id x).prodMk (hasDerivAt_const x y)
  have hcomp := ((contDiff_cubic2D c0 c10 c01 c20 c11 c02 c30 c21 c12 c03).differentiable
    (by simp) (x, y)).hasFDerivAt.comp_hasDerivAt x hlin
  have hval : HasDerivAt (fun r : ℝ ↦ cubic2D c0 c10 c01 c20 c11 c02 c30 c21 c12 c03 (r, y))
      (cubic2D c10 c20 c11 c30 c21 c12 0 0 0 0 (x, y)) x := by
    unfold cubic2D
    have h1 := hasDerivAt_const x c0
    have h2 := (hasDerivAt_id x).const_mul c10
    have h3 := hasDerivAt_const x (c01 * y)
    have h4 := (((hasDerivAt_id x).pow 2).const_mul c20).div_const 2
    have h5 := ((hasDerivAt_id x).const_mul c11).mul_const y
    have h6 := hasDerivAt_const x (c02 * y ^ 2 / 2)
    have h7 := (((hasDerivAt_id x).pow 3).const_mul c30).div_const 6
    have h8 := ((((hasDerivAt_id x).pow 2).const_mul c21).mul_const y).div_const 2
    have h9 := (((hasDerivAt_id x).const_mul c12).mul_const (y ^ 2)).div_const 2
    have h10 := hasDerivAt_const x (c03 * y ^ 3 / 6)
    convert ((((((((h1.add h2).add h3).add h4).add h5).add h6).add h7).add h8).add h9).add h10
      using 1
    · funext r; simp only [Pi.add_apply, Pi.pow_apply, id_eq]
    · simp only [id_eq, Nat.cast_ofNat]; norm_num; ring
  exact hcomp.unique hval

private theorem d2_cubic2D (c0 c10 c01 c20 c11 c02 c30 c21 c12 c03 : ℝ) :
    d2 (cubic2D c0 c10 c01 c20 c11 c02 c30 c21 c12 c03) =
      cubic2D c01 c11 c02 c21 c12 c03 0 0 0 0 := by
  funext ⟨x, y⟩
  have hlin : HasDerivAt (fun r : ℝ ↦ (x, r)) (0, 1) y :=
    (hasDerivAt_const y x).prodMk (hasDerivAt_id y)
  have hcomp := ((contDiff_cubic2D c0 c10 c01 c20 c11 c02 c30 c21 c12 c03).differentiable
    (by simp) (x, y)).hasFDerivAt.comp_hasDerivAt y hlin
  have hval : HasDerivAt (fun r : ℝ ↦ cubic2D c0 c10 c01 c20 c11 c02 c30 c21 c12 c03 (x, r))
      (cubic2D c01 c11 c02 c21 c12 c03 0 0 0 0 (x, y)) y := by
    unfold cubic2D
    have h1 := hasDerivAt_const y c0
    have h2 := hasDerivAt_const y (c10 * x)
    have h3 := (hasDerivAt_id y).const_mul c01
    have h4 := hasDerivAt_const y (c20 * x ^ 2 / 2)
    have h5 := (hasDerivAt_id y).const_mul (c11 * x)
    have h6 := (((hasDerivAt_id y).pow 2).const_mul c02).div_const 2
    have h7 := hasDerivAt_const y (c30 * x ^ 3 / 6)
    have h8 := ((hasDerivAt_id y).const_mul (c21 * x ^ 2)).div_const 2
    have h9 := (((hasDerivAt_id y).pow 2).const_mul (c12 * x)).div_const 2
    have h10 := (((hasDerivAt_id y).pow 3).const_mul c03).div_const 6
    convert ((((((((h1.add h2).add h3).add h4).add h5).add h6).add h7).add h8).add h9).add h10
      using 1
    · funext r; simp only [Pi.add_apply, Pi.pow_apply, id_eq]
    · simp only [id_eq, Nat.cast_ofNat]; norm_num; ring
  exact hcomp.unique hval

private theorem fderiv_apply_eq_d (g : P2 → ℝ) (u : P2) (v : P2) :
    fderiv ℝ g u v = v.1 * d1 g u + v.2 * d2 g u := by
  have hv : v = v.1 • ((1, 0) : P2) + v.2 • ((0, 1) : P2) := by ext <;> simp
  rw [hv, map_add, map_smul, map_smul]
  simp [d1, d2]

private theorem fderiv2_apply_eq_d (g : P2 → ℝ) (hg : ContDiffAt ℝ 2 g 0) (v₁ v₂ : P2) :
    fderiv ℝ (fderiv ℝ g) 0 v₁ v₂ =
      v₁.1 * v₂.1 * d1 (d1 g) 0 + v₁.1 * v₂.2 * d1 (d2 g) 0 +
      v₁.2 * v₂.1 * d2 (d1 g) 0 + v₁.2 * v₂.2 * d2 (d2 g) 0 := by
  have hfd : DifferentiableAt ℝ (fderiv ℝ g) 0 :=
    (hg.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have happ : ∀ e₁ e₂ : P2,
      fderiv ℝ (fderiv ℝ g) 0 e₁ e₂ = fderiv ℝ (fun u ↦ fderiv ℝ g u e₂) 0 e₁ := by
    intro e₁ e₂
    have h := (ContinuousLinearMap.apply ℝ ℝ e₂).hasFDerivAt.comp 0 hfd.hasFDerivAt
    exact congrArg (fun L : P2 →L[ℝ] ℝ ↦ L e₁) h.fderiv.symm
  have hv₁ : v₁ = v₁.1 • ((1, 0) : P2) + v₁.2 • ((0, 1) : P2) := by ext <;> simp
  have hv₂ : v₂ = v₂.1 • ((1, 0) : P2) + v₂.2 • ((0, 1) : P2) := by ext <;> simp
  conv_lhs => rw [hv₁]
  rw [map_add, map_smul, map_smul]
  change v₁.1 * fderiv ℝ (fderiv ℝ g) 0 (1, 0) v₂ + v₁.2 * fderiv ℝ (fderiv ℝ g) 0 (0, 1) v₂ = _
  conv_lhs => rw [hv₂]
  rw [map_add, map_smul, map_smul, map_add, map_smul, map_smul]
  simp only [smul_eq_mul, happ]
  change v₁.1 * (v₂.1 * d1 (d1 g) 0 + v₂.2 * d1 (d2 g) 0) +
    v₁.2 * (v₂.1 * d2 (d1 g) 0 + v₂.2 * d2 (d2 g) 0) = _
  ring

private theorem d2_d1_eq_d1_d2 (g : P2 → ℝ) (hg : ContDiffAt ℝ 2 g 0) :
    d2 (d1 g) 0 = d1 (d2 g) 0 := by
  have hfd : DifferentiableAt ℝ (fderiv ℝ g) 0 :=
    (hg.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have h1 : d2 (d1 g) 0 = fderiv ℝ (fderiv ℝ g) 0 (0, 1) (1, 0) := by
    have h := (ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).hasFDerivAt.comp 0 hfd.hasFDerivAt
    exact congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1)) h.fderiv
  have h2 : d1 (d2 g) 0 = fderiv ℝ (fderiv ℝ g) 0 (1, 0) (0, 1) := by
    have h := (ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P2)).hasFDerivAt.comp 0 hfd.hasFDerivAt
    exact congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0)) h.fderiv
  rw [h1, h2]
  exact (hg.isSymmSndFDerivAt (by norm_num)).eq (0, 1) (1, 0)

/-- Vanishing of the 10 symmetric partial derivatives up to order 3 at `0` implies
`FlatJetThree`. -/
private theorem flatJetThree_real_of_partials (g : P2 → ℝ) (hg : ContDiffAt ℝ 3 g 0)
    (h0 : g 0 = 0)
    (h10 : d1 g 0 = 0) (h01 : d2 g 0 = 0)
    (h20 : d1 (d1 g) 0 = 0) (h11 : d1 (d2 g) 0 = 0) (h02 : d2 (d2 g) 0 = 0)
    (h30 : d1 (d1 (d1 g)) 0 = 0) (h21 : d1 (d1 (d2 g)) 0 = 0)
    (h12 : d1 (d2 (d2 g)) 0 = 0) (h03 : d2 (d2 (d2 g)) 0 = 0) :
    GrassmannianEquidistribution.FlatJetThree g := by
  have hg2 : ContDiffAt ℝ 2 g 0 := hg.of_le (by norm_num)
  have hd1_c2 : ContDiffAt ℝ 2 (d1 g) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).contDiff.contDiffAt.comp 0
      (hg.fderiv_right (m := 2) (by norm_num))
  have hd2_c2 : ContDiffAt ℝ 2 (d2 g) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P2)).contDiff.contDiffAt.comp 0
      (hg.fderiv_right (m := 2) (by norm_num))
  have hfd1 : fderiv ℝ g 0 = 0 := by
    apply ContinuousLinearMap.ext; intro v
    rw [fderiv_apply_eq_d, h10, h01]; simp
  have hfd2 : fderiv ℝ (fderiv ℝ g) 0 = 0 := by
    apply ContinuousLinearMap.ext; intro v₁
    apply ContinuousLinearMap.ext; intro v₂
    rw [fderiv2_apply_eq_d g hg2, d2_d1_eq_d1_d2 g hg2, h20, h11, h02]; simp
  have hfd3 : fderiv ℝ (fderiv ℝ (fderiv ℝ g)) 0 = 0 := by
    let _ : NormedAddCommGroup (P2 →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
    let _ : NormedSpace ℝ (P2 →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
    let _ : NormedAddCommGroup (P2 →L[ℝ] P2 →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
    let _ : NormedSpace ℝ (P2 →L[ℝ] P2 →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
    -- Express `fderiv³ g 0 v₁ v₂ v₃` via `fderiv² (d1 g) 0` and `fderiv² (d2 g) 0`.
    have hfd_c2 : ContDiffAt ℝ 2 (fderiv ℝ g) 0 := hg.fderiv_right (m := 2) (by norm_num)
    have hfd2_diff : DifferentiableAt ℝ (fderiv ℝ (fderiv ℝ g)) 0 :=
      (hfd_c2.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
    have happ3 : ∀ e : P2, ∀ v₁ v₂ : P2,
        fderiv ℝ (fderiv ℝ (fderiv ℝ g)) 0 v₁ v₂ e =
          fderiv ℝ (fderiv ℝ (fun u ↦ fderiv ℝ g u e)) 0 v₁ v₂ := by
      intro e v₁ v₂
      have hL_ev : (fun u ↦ fderiv ℝ (fun x ↦ fderiv ℝ g x e) u) =ᶠ[𝓝 (0 : P2)]
          fun u ↦ (ContinuousLinearMap.apply ℝ ℝ e).comp (fderiv ℝ (fderiv ℝ g) u) := by
        filter_upwards [(hfd_c2.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2)).eventually (by simp)]
          with u hu
        exact ((ContinuousLinearMap.apply ℝ ℝ e).hasFDerivAt.comp u
          (hu.differentiableAt one_ne_zero).hasFDerivAt).fderiv
      have hpost :
          HasFDerivAt (fun u ↦ (ContinuousLinearMap.apply ℝ ℝ e).comp (fderiv ℝ (fderiv ℝ g) u))
            ((ContinuousLinearMap.compL ℝ P2 (P2 →L[ℝ] ℝ) ℝ (ContinuousLinearMap.apply ℝ ℝ e)).comp
              (fderiv ℝ (fderiv ℝ (fderiv ℝ g)) 0)) 0 :=
        (ContinuousLinearMap.compL ℝ P2 (P2 →L[ℝ] ℝ) ℝ
          (ContinuousLinearMap.apply ℝ ℝ e)).hasFDerivAt.comp
          0 hfd2_diff.hasFDerivAt
      have heq := (hpost.congr_of_eventuallyEq hL_ev).fderiv
      have heq' := congrArg (fun M : P2 →L[ℝ] P2 →L[ℝ] ℝ ↦ M v₁ v₂) heq
      exact heq'.symm
    have hsym_ev : d2 (d1 g) =ᶠ[𝓝 (0 : P2)] d1 (d2 g) := by
      filter_upwards [hg2.eventually (by simp)] with u hu
      have hfd_u : DifferentiableAt ℝ (fderiv ℝ g) u :=
        (hu.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
      have h1 : d2 (d1 g) u = fderiv ℝ (fderiv ℝ g) u (0, 1) (1, 0) :=
        congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1))
          ((ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).hasFDerivAt.comp u
            hfd_u.hasFDerivAt).fderiv
      have h2 : d1 (d2 g) u = fderiv ℝ (fderiv ℝ g) u (1, 0) (0, 1) :=
        congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0))
          ((ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P2)).hasFDerivAt.comp u
            hfd_u.hasFDerivAt).fderiv
      rw [h1, h2]
      exact (hu.isSymmSndFDerivAt (by norm_num)).eq (0, 1) (1, 0)
    have h21_a : d1 (d2 (d1 g)) 0 = 0 := by
      rw [show d1 (d2 (d1 g)) 0 = d1 (d1 (d2 g)) 0 from
        congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0)) hsym_ev.fderiv_eq]
      exact h21
    have h21_b : d2 (d1 (d1 g)) 0 = 0 := by
      rw [d2_d1_eq_d1_d2 (d1 g) hd1_c2]; exact h21_a
    have h12_a : d2 (d2 (d1 g)) 0 = 0 := by
      rw [show d2 (d2 (d1 g)) 0 = d2 (d1 (d2 g)) 0 from
        congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1)) hsym_ev.fderiv_eq,
        d2_d1_eq_d1_d2 (d2 g) hd2_c2]
      exact h12
    have h12_b : d2 (d1 (d2 g)) 0 = 0 := by
      rw [d2_d1_eq_d1_d2 (d2 g) hd2_c2]; exact h12
    apply ContinuousLinearMap.ext; intro v₁
    apply ContinuousLinearMap.ext; intro v₂
    apply ContinuousLinearMap.ext; intro v₃
    have hv₃ : v₃ = v₃.1 • ((1, 0) : P2) + v₃.2 • ((0, 1) : P2) := by ext <;> simp
    rw [hv₃, map_add, map_smul, map_smul]
    simp only [smul_eq_mul, happ3]
    change v₃.1 * fderiv ℝ (fderiv ℝ (d1 g)) 0 v₁ v₂ + v₃.2 * fderiv ℝ (fderiv ℝ (d2 g)) 0 v₁ v₂ = 0
    rw [fderiv2_apply_eq_d (d1 g) hd1_c2, fderiv2_apply_eq_d (d2 g) hd2_c2,
      h30, h21_a, h21_b, h12_a, h21, h12, h12_b, h03]
    simp
  exact ⟨h0, hfd1, hfd2, hfd3⟩

/-- The degree-3 Taylor polynomial of `f : ℝ × ℝ → ℝ` at `0`. -/
private def taylorCubic2D (f : P2 → ℝ) : P2 → ℝ :=
  cubic2D (f 0) (d1 f 0) (d2 f 0)
    (d1 (d1 f) 0) (d1 (d2 f) 0) (d2 (d2 f) 0)
    (d1 (d1 (d1 f)) 0) (d1 (d1 (d2 f)) 0) (d1 (d2 (d2 f)) 0) (d2 (d2 (d2 f)) 0)

private theorem taylorCubic2D_flatJetThree (f : P2 → ℝ) (hf : ContDiffAt ℝ 3 f 0) :
    GrassmannianEquidistribution.FlatJetThree (taylorCubic2D f - f) := by
  let P := taylorCubic2D f
  have hP_cd : ContDiffAt ℝ 3 P 0 := (contDiff_cubic2D ..).contDiffAt.of_le (by norm_num)
  have hd_sub : ∀ (a b : P2 → ℝ), ContDiffAt ℝ 1 a 0 → ContDiffAt ℝ 1 b 0 →
      (d1 (a - b) =ᶠ[𝓝 (0 : P2)] d1 a - d1 b) ∧ (d2 (a - b) =ᶠ[𝓝 (0 : P2)] d2 a - d2 b) := by
    intro a b ha hb
    constructor <;>
    · filter_upwards [ha.eventually (by simp), hb.eventually (by simp)] with u hau hbu
      simp only [d1, d2, Pi.sub_apply]
      rw [fderiv_sub (hau.differentiableAt one_ne_zero) (hbu.differentiableAt one_ne_zero)]
      simp
  have hP1 : ContDiffAt ℝ 2 (d1 P) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).contDiff.contDiffAt.comp 0
      (hP_cd.fderiv_right (m := 2) (by norm_num))
  have hP2 : ContDiffAt ℝ 2 (d2 P) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P2)).contDiff.contDiffAt.comp 0
      (hP_cd.fderiv_right (m := 2) (by norm_num))
  have hf1 : ContDiffAt ℝ 2 (d1 f) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).contDiff.contDiffAt.comp 0
      (hf.fderiv_right (m := 2) (by norm_num))
  have hf2 : ContDiffAt ℝ 2 (d2 f) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P2)).contDiff.contDiffAt.comp 0
      (hf.fderiv_right (m := 2) (by norm_num))
  have h1 := hd_sub P f (hP_cd.of_le (by norm_num)) (hf.of_le (by norm_num))
  have h11 := hd_sub (d1 P) (d1 f) (hP1.of_le (by norm_num)) (hf1.of_le (by norm_num))
  have h12 := hd_sub (d2 P) (d2 f) (hP2.of_le (by norm_num)) (hf2.of_le (by norm_num))
  have hd1_eq : ∀ {a b : P2 → ℝ}, a =ᶠ[𝓝 (0 : P2)] b → d1 a =ᶠ[𝓝 (0 : P2)] d1 b := fun h ↦
    h.eventually_nhds.mono fun u hu ↦
      congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0)) (Filter.EventuallyEq.fderiv_eq hu)
  have hd2_eq : ∀ {a b : P2 → ℝ}, a =ᶠ[𝓝 (0 : P2)] b → d2 a =ᶠ[𝓝 (0 : P2)] d2 b := fun h ↦
    h.eventually_nhds.mono fun u hu ↦
      congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1)) (Filter.EventuallyEq.fderiv_eq hu)
  have hP11 : ContDiffAt ℝ 1 (d1 (d1 P)) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).contDiff.contDiffAt.comp 0
      (hP1.fderiv_right (m := 1) (by norm_num))
  have hP12 : ContDiffAt ℝ 1 (d1 (d2 P)) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).contDiff.contDiffAt.comp 0
      (hP2.fderiv_right (m := 1) (by norm_num))
  have hP22 : ContDiffAt ℝ 1 (d2 (d2 P)) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P2)).contDiff.contDiffAt.comp 0
      (hP2.fderiv_right (m := 1) (by norm_num))
  have hf11 : ContDiffAt ℝ 1 (d1 (d1 f)) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).contDiff.contDiffAt.comp 0
      (hf1.fderiv_right (m := 1) (by norm_num))
  have hf12 : ContDiffAt ℝ 1 (d1 (d2 f)) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).contDiff.contDiffAt.comp 0
      (hf2.fderiv_right (m := 1) (by norm_num))
  have hf22 : ContDiffAt ℝ 1 (d2 (d2 f)) 0 :=
    (ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P2)).contDiff.contDiffAt.comp 0
      (hf2.fderiv_right (m := 1) (by norm_num))
  have h20_ev : d1 (d1 (P - f)) =ᶠ[𝓝 (0 : P2)] d1 (d1 P) - d1 (d1 f) := (hd1_eq h1.1).trans h11.1
  have h11_ev : d1 (d2 (P - f)) =ᶠ[𝓝 (0 : P2)] d1 (d2 P) - d1 (d2 f) := (hd1_eq h1.2).trans h12.1
  have h02_ev : d2 (d2 (P - f)) =ᶠ[𝓝 (0 : P2)] d2 (d2 P) - d2 (d2 f) := (hd2_eq h1.2).trans h12.2
  have h30_ev : d1 (d1 (d1 (P - f))) =ᶠ[𝓝 (0 : P2)] d1 (d1 (d1 P)) - d1 (d1 (d1 f)) :=
    (hd1_eq h20_ev).trans (hd_sub _ _ hP11 hf11).1
  have h21_ev : d1 (d1 (d2 (P - f))) =ᶠ[𝓝 (0 : P2)] d1 (d1 (d2 P)) - d1 (d1 (d2 f)) :=
    (hd1_eq h11_ev).trans (hd_sub _ _ hP12 hf12).1
  have h12_ev : d1 (d2 (d2 (P - f))) =ᶠ[𝓝 (0 : P2)] d1 (d2 (d2 P)) - d1 (d2 (d2 f)) :=
    (hd1_eq h02_ev).trans (hd_sub _ _ hP22 hf22).1
  have h03_ev : d2 (d2 (d2 (P - f))) =ᶠ[𝓝 (0 : P2)] d2 (d2 (d2 P)) - d2 (d2 (d2 f)) :=
    (hd2_eq h02_ev).trans (hd_sub _ _ hP22 hf22).2
  refine flatJetThree_real_of_partials (P - f) (hP_cd.sub hf) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp [P, taylorCubic2D, cubic2D]
  · rw [h1.1.self_of_nhds]; simp [P, taylorCubic2D, d1_cubic2D, cubic2D]
  · rw [h1.2.self_of_nhds]; simp [P, taylorCubic2D, d2_cubic2D, cubic2D]
  · rw [h20_ev.self_of_nhds]; simp [P, taylorCubic2D, d1_cubic2D, cubic2D]
  · rw [h11_ev.self_of_nhds]; simp [P, taylorCubic2D, d1_cubic2D, d2_cubic2D, cubic2D]
  · rw [h02_ev.self_of_nhds]; simp [P, taylorCubic2D, d2_cubic2D, cubic2D]
  · rw [h30_ev.self_of_nhds]; simp [P, taylorCubic2D, d1_cubic2D, cubic2D]
  · rw [h21_ev.self_of_nhds]; simp [P, taylorCubic2D, d1_cubic2D, d2_cubic2D, cubic2D]
  · rw [h12_ev.self_of_nhds]; simp [P, taylorCubic2D, d1_cubic2D, d2_cubic2D, cubic2D]
  · rw [h03_ev.self_of_nhds]; simp [P, taylorCubic2D, d2_cubic2D, cubic2D]

private theorem symplectic_generating_symmetry (Φ K : P2 → P2)
    (hΦ : ContDiffAt ℝ 3 Φ 0) (hK_cd : ContDiffAt ℝ 3 K 0) (hK0 : K 0 = 0)
    (hHK : ∀ᶠ v in 𝓝 (0 : P2), ((K v).1, (Φ (K v)).2) = v)
    (hdet : ∀ᶠ u in 𝓝 (0 : P2), LinearMap.det (fderiv ℝ Φ u).toLinearMap = 1) :
    d2 (taylorCubic2D (fun v ↦ (K v).2)) = d1 (taylorCubic2D (fun v ↦ (Φ (K v)).1)) := by
  let y : P2 → ℝ := fun v ↦ (K v).2
  let X : P2 → ℝ := fun v ↦ (Φ (K v)).1
  have hΦK_cd : ContDiffAt ℝ 3 (fun v ↦ Φ (K v)) 0 := (hK0.symm ▸ hΦ).comp 0 hK_cd
  have hX_cd : ContDiffAt ℝ 3 X 0 := contDiffAt_fst.comp 0 hΦK_cd
  have hsym : d2 y =ᶠ[𝓝 (0 : P2)] d1 X := by
    have hKt : Tendsto K (𝓝 (0 : P2)) (𝓝 (0 : P2)) := by
      simpa [hK0] using hK_cd.continuousAt.tendsto
    filter_upwards [hHK.eventually_nhds, hKt.eventually hdet,
      (hK_cd.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 3)).eventually (by simp),
      (hΦK_cd.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 3)).eventually (by simp),
      hKt.eventually ((hΦ.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 3)).eventually (by simp))] with
      v hHKv hdetv hKv hΦKv hΦv
    have hdet_K : LinearMap.det (fderiv ℝ K v).toLinearMap = d2 y v := by
      have hK_fst : (fun w ↦ (K w).1) =ᶠ[𝓝 v] Prod.fst :=
        hHKv.mono fun w hw ↦ by simpa using congrArg Prod.fst hw
      have hf1 : HasFDerivAt (fun w ↦ (K w).1) (ContinuousLinearMap.fst ℝ ℝ ℝ) v :=
        (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.congr_of_eventuallyEq hK_fst
      have hf2 := (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp v
        (hKv.differentiableAt one_ne_zero).hasFDerivAt
      have heq1 := hf2.unique hf1
      have h10 : (fderiv ℝ K v (1, 0)).1 = 1 := congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0)) heq1
      have h01 : (fderiv ℝ K v (0, 1)).1 = 0 := congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1)) heq1
      have hy01 : (fderiv ℝ K v (0, 1)).2 = d2 y v :=
        (congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1)) ((ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp
          v (hKv.differentiableAt one_ne_zero).hasFDerivAt).fderiv).symm
      rw [det_prod_eq]; change (fderiv ℝ K v (1, 0)).1 * (fderiv ℝ K v (0, 1)).2 -
        (fderiv ℝ K v (0, 1)).1 * (fderiv ℝ K v (1, 0)).2 = d2 y v
      rw [h10, h01, hy01]; ring
    have hdet_ΦK : LinearMap.det (fderiv ℝ (fun w ↦ Φ (K w)) v).toLinearMap = d1 X v := by
      have hΦK_snd : (fun w ↦ (Φ (K w)).2) =ᶠ[𝓝 v] Prod.snd :=
        hHKv.mono fun w hw ↦ by simpa using congrArg Prod.snd hw
      have hf1 : HasFDerivAt (fun w ↦ (Φ (K w)).2) (ContinuousLinearMap.snd ℝ ℝ ℝ) v :=
        (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.congr_of_eventuallyEq hΦK_snd
      have hf2 := (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp v
        (hΦKv.differentiableAt one_ne_zero).hasFDerivAt
      have heq2 := hf2.unique hf1
      have h10 : (fderiv ℝ (fun w ↦ Φ (K w)) v (1, 0)).2 = 0 :=
        congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0)) heq2
      have h01 : (fderiv ℝ (fun w ↦ Φ (K w)) v (0, 1)).2 = 1 :=
        congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1)) heq2
      have hX10 : (fderiv ℝ (fun w ↦ Φ (K w)) v (1, 0)).1 = d1 X v :=
        (congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0)) ((ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp
          v (hΦKv.differentiableAt one_ne_zero).hasFDerivAt).fderiv).symm
      rw [det_prod_eq]; change (fderiv ℝ (fun w ↦ Φ (K w)) v (1, 0)).1 *
        (fderiv ℝ (fun w ↦ Φ (K w)) v (0, 1)).2 -
        (fderiv ℝ (fun w ↦ Φ (K w)) v (0, 1)).1 *
        (fderiv ℝ (fun w ↦ Φ (K w)) v (1, 0)).2 = d1 X v
      rw [h10, h01, hX10]; ring
    have hchain : fderiv ℝ (fun w ↦ Φ (K w)) v = (fderiv ℝ Φ (K v)).comp (fderiv ℝ K v) :=
      ((hΦv.differentiableAt one_ne_zero).hasFDerivAt.comp v
        (hKv.differentiableAt one_ne_zero).hasFDerivAt).fderiv
    have hmul : LinearMap.det (fderiv ℝ (fun w ↦ Φ (K w)) v).toLinearMap =
        LinearMap.det (fderiv ℝ Φ (K v)).toLinearMap *
          LinearMap.det (fderiv ℝ K v).toLinearMap := by
      rw [hchain, ← LinearMap.det_comp]; rfl
    rw [hdet_ΦK, hdetv, hdet_K, one_mul] at hmul; exact hmul.symm
  have hd1_ev : ∀ {a b : P2 → ℝ}, a =ᶠ[𝓝 (0 : P2)] b → d1 a =ᶠ[𝓝 (0 : P2)] d1 b := fun h ↦
    h.eventually_nhds.mono fun u hu ↦
      congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0)) (Filter.EventuallyEq.fderiv_eq hu)
  have hd2_ev : ∀ {a b : P2 → ℝ}, a =ᶠ[𝓝 (0 : P2)] b → d2 a =ᶠ[𝓝 (0 : P2)] d2 b := fun h ↦
    h.eventually_nhds.mono fun u hu ↦
      congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1)) (Filter.EventuallyEq.fderiv_eq hu)
  have c0 : d2 y 0 = d1 X 0 := hsym.self_of_nhds
  have c10 : d1 (d2 y) 0 = d1 (d1 X) 0 := (hd1_ev hsym).self_of_nhds
  have c01 : d2 (d2 y) 0 = d1 (d2 X) 0 :=
    (hd2_ev hsym).self_of_nhds.trans (d2_d1_eq_d1_d2 X (hX_cd.of_le (by norm_num)))
  have c20 : d1 (d1 (d2 y)) 0 = d1 (d1 (d1 X)) 0 := (hd1_ev (hd1_ev hsym)).self_of_nhds
  have hX12_ev : d2 (d1 X) =ᶠ[𝓝 (0 : P2)] d1 (d2 X) := by
    filter_upwards [(hX_cd.of_le (by norm_num : (2 : WithTop ℕ∞) ≤ 3)).eventually (by simp)]
      with u hu
    have hfd_u : DifferentiableAt ℝ (fderiv ℝ X) u :=
      (hu.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
    have h1 : d2 (d1 X) u = fderiv ℝ (fderiv ℝ X) u (0, 1) (1, 0) :=
      congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1))
        ((ContinuousLinearMap.apply ℝ ℝ ((1, 0) : P2)).hasFDerivAt.comp u hfd_u.hasFDerivAt).fderiv
    have h2 : d1 (d2 X) u = fderiv ℝ (fderiv ℝ X) u (1, 0) (0, 1) :=
      congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0))
        ((ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P2)).hasFDerivAt.comp u hfd_u.hasFDerivAt).fderiv
    rw [h1, h2]; exact (hu.isSymmSndFDerivAt (by norm_num)).eq (0, 1) (1, 0)
  have c11 : d1 (d2 (d2 y)) 0 = d1 (d1 (d2 X)) 0 :=
    ((hd1_ev (hd2_ev hsym)).trans (hd1_ev hX12_ev)).self_of_nhds
  have c02 : d2 (d2 (d2 y)) 0 = d1 (d2 (d2 X)) 0 :=
    ((hd2_ev (hd2_ev hsym)).trans (hd2_ev hX12_ev)).self_of_nhds.trans
      (d2_d1_eq_d1_d2 (d2 X)
        ((ContinuousLinearMap.apply ℝ ℝ ((0, 1) : P2)).contDiff.contDiffAt.comp 0
          (hX_cd.fderiv_right (m := 2) (by norm_num))))
  change d2 (taylorCubic2D y) = d1 (taylorCubic2D X)
  simp only [taylorCubic2D, d2_cubic2D, d1_cubic2D, c0, c10, c01, c20, c11, c02]

private theorem symplectic_taylor_det_one {y X : P2 → ℝ} {J : P2 → P2}
    (hPy_eq_PX : d2 (taylorCubic2D y) = d1 (taylorCubic2D X)) (hd2y0 : d2 y 0 = 1)
    (hJ_cd : ContDiffAt ℝ ∞ J 0) (hJ0 : J 0 = 0)
    (hHTJ : ∀ᶠ u in 𝓝 (0 : P2), ((J u).1, taylorCubic2D y (J u)) = u)
    (hJHT : ∀ᶠ v in 𝓝 (0 : P2), J (v.1, taylorCubic2D y v) = v)
    (hΦinf_cd : ContDiffAt ℝ ∞ (fun u ↦ (taylorCubic2D X (J u), (J u).2)) 0) :
    ∀ᶠ u in 𝓝 (0 : P2),
      LinearMap.det (fderiv ℝ (fun u ↦ (taylorCubic2D X (J u), (J u).2)) u).toLinearMap = 1 := by
  let Py := taylorCubic2D y; let PX := taylorCubic2D X
  let HT : P2 → P2 := fun v ↦ (v.1, Py v)
  let Φinf : P2 → P2 := fun u ↦ (PX (J u), (J u).2)
  have hJt : Tendsto J (𝓝 (0 : P2)) (𝓝 (0 : P2)) := by
    simpa [hJ0] using hJ_cd.continuousAt.tendsto
  have hdet_HT_ne : ∀ᶠ v in 𝓝 (0 : P2), d2 Py v ≠ 0 := by
    have hcont : Continuous (d2 Py) := by
      change Continuous (d2 (cubic2D (y 0) (d1 y 0) (d2 y 0) (d1 (d1 y) 0) (d1 (d2 y) 0)
        (d2 (d2 y) 0) (d1 (d1 (d1 y)) 0) (d1 (d1 (d2 y)) 0) (d1 (d2 (d2 y)) 0) (d2 (d2 (d2 y)) 0)))
      rw [d2_cubic2D]; exact (contDiff_cubic2D ..).continuous
    have h0 : d2 Py 0 ≠ 0 := by simp [Py, taylorCubic2D, d2_cubic2D, cubic2D, hd2y0]
    exact hcont.continuousAt.eventually_ne h0
  filter_upwards [hHTJ.eventually_nhds, hJt.eventually hJHT.eventually_nhds,
    hJt.eventually hdet_HT_ne,
    (hΦinf_cd.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)).eventually (by simp)] with
    u hHTJu hJHTu hd2ne hΦu
  let v := J u
  have hcomp_ev : (Φinf ∘ HT) =ᶠ[𝓝 v] fun w ↦ (PX w, w.2) :=
    hJHTu.mono fun w hw ↦ by simp [Φinf, HT, Py, hw]
  have hHTv_eq : HT v = u := hHTJu.self_of_nhds
  have hchain : fderiv ℝ (fun w ↦ (PX w, w.2)) v = (fderiv ℝ Φinf u).comp (fderiv ℝ HT v) := by
    have h1 := ((hHTv_eq.symm ▸ (hΦu.differentiableAt one_ne_zero).hasFDerivAt).comp v
      (((contDiff_fst.prodMk (contDiff_cubic2D ..)).differentiable (by simp) v).hasFDerivAt))
    have h2 := (h1.congr_of_eventuallyEq hcomp_ev.symm).fderiv
    rwa [hHTv_eq] at h2
  have hdet_LHS : LinearMap.det (fderiv ℝ (fun w ↦ (PX w, w.2)) v).toLinearMap = d1 PX v := by
    have hf : HasFDerivAt (fun w : P2 ↦ (PX w, w.2))
        ((fderiv ℝ PX v).prod (ContinuousLinearMap.snd ℝ ℝ ℝ)) v :=
      (((contDiff_cubic2D ..).differentiable (by simp) v).hasFDerivAt).prodMk
        (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt
    rw [hf.fderiv, det_prod_eq]; change d1 PX v * 1 - d2 PX v * 0 = d1 PX v; ring
  have hdet_HT : LinearMap.det (fderiv ℝ HT v).toLinearMap = d2 Py v := by
    have hf : HasFDerivAt HT ((ContinuousLinearMap.fst ℝ ℝ ℝ).prod (fderiv ℝ Py v)) v :=
      (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.prodMk
        (((contDiff_cubic2D ..).differentiable (by simp) v).hasFDerivAt)
    rw [hf.fderiv, det_prod_eq]; change 1 * d2 Py v - 0 * d1 Py v = d2 Py v; ring
  have hmul : LinearMap.det (fderiv ℝ (fun w ↦ (PX w, w.2)) v).toLinearMap =
      LinearMap.det (fderiv ℝ Φinf u).toLinearMap *
        LinearMap.det (fderiv ℝ HT v).toLinearMap := by
    rw [hchain, ← LinearMap.det_comp]; rfl
  rw [hdet_LHS, hdet_HT, ← congrFun hPy_eq_PX v] at hmul
  exact mul_right_cancel₀ hd2ne (by linarith)

private theorem symplectic_taylor_flatJet {Φ K J : P2 → P2}
    (hΦ : ContDiffAt ℝ 3 Φ 0) (hK_cd : ContDiffAt ℝ 3 K 0) (hJ_cd : ContDiffAt ℝ ∞ J 0)
    (hΦ0 : Φ 0 = 0) (hK0 : K 0 = 0) (hJ0 : J 0 = 0)
    (hHK : ∀ᶠ v in 𝓝 (0 : P2), ((K v).1, (Φ (K v)).2) = v)
    (hKH : ∀ᶠ u in 𝓝 (0 : P2), K (u.1, (Φ u).2) = u)
    (hJHT : ∀ᶠ v in 𝓝 (0 : P2), J (v.1, taylorCubic2D (fun w ↦ (K w).2) v) = v) :
    GrassmannianEquidistribution.FlatJetThree
      ((fun u ↦ (taylorCubic2D (fun w ↦ (Φ (K w)).1) (J u), (J u).2)) - Φ) := by
  let H : P2 → P2 := fun u ↦ (u.1, (Φ u).2)
  let y : P2 → ℝ := fun v ↦ (K v).2
  let X : P2 → ℝ := fun v ↦ (Φ (K v)).1
  let Py := taylorCubic2D y; let PX := taylorCubic2D X
  let HT : P2 → P2 := fun v ↦ (v.1, Py v)
  let Φinf : P2 → P2 := fun u ↦ (PX (J u), (J u).2)
  have hH_cd : ContDiffAt ℝ 3 H 0 := contDiffAt_fst.prodMk (contDiffAt_snd.comp 0 hΦ)
  have hH0 : H 0 = 0 := by simp [H, hΦ0]
  have hy_cd : ContDiffAt ℝ 3 y 0 := contDiffAt_snd.comp 0 hK_cd
  have hX_cd : ContDiffAt ℝ 3 X 0 := contDiffAt_fst.comp 0 ((hK0.symm ▸ hΦ).comp 0 hK_cd)
  have hPy_cd : ContDiffAt ℝ 3 Py 0 := (contDiff_cubic2D ..).contDiffAt.of_le (by norm_num)
  have hPX_cd : ContDiffAt ℝ 3 PX 0 := (contDiff_cubic2D ..).contDiffAt.of_le (by norm_num)
  have hHT_cd : ContDiffAt ℝ 3 HT 0 := contDiffAt_fst.prodMk hPy_cd
  have hHT0 : HT 0 = 0 := by simp [HT, Py, taylorCubic2D, cubic2D, y, hK0]
  have hflat_HT_K : GrassmannianEquidistribution.FlatJetThree (HT - K) := by
    have h1 : (HT - K) =ᶠ[𝓝 (0 : P2)] fun v ↦ ((0 : ℝ), (Py - y) v) :=
      hHK.mono fun v hv ↦ by
        ext
        · have hfst : (K v).1 = v.1 := by simpa using congrArg Prod.fst hv
          simp [HT, hfst]
        · simp [HT, y]
    have hflat_y := taylorCubic2D_flatJetThree y hy_cd
    rw [← iteratedFDeriv_eq_zero_iff_flatJetThree] at hflat_y ⊢
    intro i hi
    rw [(h1.iteratedFDeriv ℝ i).self_of_nhds]
    have heq : (fun v : P2 ↦ ((0 : ℝ), (Py - y) v)) =
        (ContinuousLinearMap.inr ℝ ℝ ℝ) ∘ (Py - y) := rfl
    have hsub : ContDiffAt ℝ 3 (Py - y) 0 := hPy_cd.sub hy_cd
    rw [heq, ContinuousLinearMap.iteratedFDeriv_comp_left _ hsub (by exact_mod_cast hi),
      hflat_y i hi]
    exact ContinuousMultilinearMap.ext fun _ ↦ by simp
  have hflat_J_H : GrassmannianEquidistribution.FlatJetThree (J - H) :=
    flatJetThree_inv hHT_cd hK_cd (hJ_cd.of_le (by norm_num)) hH_cd
      hHT0 hK0 hJ0 hH0 hJHT hKH hflat_HT_K
  let Ainf : P2 → P2 := fun v ↦ (PX v, v.2); let A : P2 → P2 := fun v ↦ (X v, v.2)
  have hflat_A : GrassmannianEquidistribution.FlatJetThree (Ainf - A) := by
    have hflat_X := taylorCubic2D_flatJetThree X hX_cd
    rw [← iteratedFDeriv_eq_zero_iff_flatJetThree] at hflat_X ⊢
    intro i hi
    have heq : (Ainf - A) = (ContinuousLinearMap.inl ℝ ℝ ℝ) ∘ (PX - X) := by
      funext v; ext <;> simp [Ainf, A]
    have hsub : ContDiffAt ℝ 3 (PX - X) 0 := hPX_cd.sub hX_cd
    rw [heq, ContinuousLinearMap.iteratedFDeriv_comp_left _ hsub (by exact_mod_cast hi),
      hflat_X i hi]
    exact ContinuousMultilinearMap.ext fun _ ↦ by simp
  have hflat_comp : GrassmannianEquidistribution.FlatJetThree (Ainf ∘ J - A ∘ H) :=
    flatJetThree_comp (hPX_cd.prodMk contDiffAt_snd)
      (hX_cd.prodMk contDiffAt_snd) (hJ_cd.of_le (by norm_num)) hH_cd hJ0 hH0 hflat_A hflat_J_H
  have hΦ_eq : Φ =ᶠ[𝓝 (0 : P2)] A ∘ H :=
    hKH.mono fun u hu ↦ by ext <;> simp [A, X, H, hu]
  rw [← iteratedFDeriv_eq_zero_iff_flatJetThree] at hflat_comp ⊢
  intro i hi
  have hev : (Φinf - Φ) =ᶠ[𝓝 (0 : P2)] (Ainf ∘ J - A ∘ H) :=
    hΦ_eq.mono fun u hu ↦ by simp [Φinf, Ainf, hu]
  rw [(hev.iteratedFDeriv ℝ i).self_of_nhds]; exact hflat_comp i hi

/-- Realize any `C^3` area-preserving local diffeomorphism with `fderiv ℝ Φ 0 = id` by a `C^∞`
area-preserving local diffeomorphism with the same 3-jet at `0`. -/
private theorem smooth_symplectic_threeJet_realization_id (Φ : P2 → P2)
    (hΦ : ContDiffAt ℝ 3 Φ 0) (hΦ0 : Φ 0 = 0)
    (hΦ_id : fderiv ℝ Φ 0 = ContinuousLinearMap.id ℝ P2)
    (hdet : ∀ᶠ u in 𝓝 (0 : P2), LinearMap.det (fderiv ℝ Φ u).toLinearMap = 1) :
    ∃ Φinf : P2 → P2,
      (∀ᶠ u in 𝓝 (0 : P2), ContDiffAt ℝ ∞ Φinf u) ∧ Φinf 0 = 0 ∧
      (∀ᶠ u in 𝓝 (0 : P2), LinearMap.det (fderiv ℝ Φinf u).toLinearMap = 1) ∧
      GrassmannianEquidistribution.FlatJetThree (Φinf - Φ) := by
  let H : P2 → P2 := fun u ↦ (u.1, (Φ u).2)
  have hH_cd : ContDiffAt ℝ 3 H 0 := contDiffAt_fst.prodMk (contDiffAt_snd.comp 0 hΦ)
  have hH0 : H 0 = 0 := by simp [H, hΦ0]
  have hH_fd0 : HasFDerivAt H
      (ContinuousLinearEquiv.refl ℝ P2 : P2 ≃L[ℝ] P2).toContinuousLinearMap 0 := by
    have h1 : HasFDerivAt (fun u : P2 ↦ u.1) (ContinuousLinearMap.fst ℝ ℝ ℝ) 0 :=
      (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt
    have h2 : HasFDerivAt (fun u : P2 ↦ (Φ u).2) (ContinuousLinearMap.snd ℝ ℝ ℝ) 0 := by
      have h := (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp 0
        (hΦ.differentiableAt (by norm_num)).hasFDerivAt
      rwa [hΦ_id, ContinuousLinearMap.comp_id] at h
    convert h1.prodMk h2 using 1
    exact ContinuousLinearMap.ext fun _ ↦ rfl
  have hH_strict := hH_cd.hasStrictFDerivAt hH_fd0 (by norm_num)
  let K : P2 → P2 :=
    hH_cd.localInverse (f' := ContinuousLinearEquiv.refl ℝ P2) hH_fd0 (by norm_num)
  have hK_cd : ContDiffAt ℝ 3 K 0 := by
    simpa [K, hH0] using
      hH_cd.to_localInverse (f' := ContinuousLinearEquiv.refl ℝ P2) hH_fd0 (by norm_num)
  have hK0 : K 0 = 0 := by
    simpa [K, hH0, ContDiffAt.localInverse] using hH_strict.localInverse_apply_image
  have hHK : ∀ᶠ v in 𝓝 (0 : P2), H (K v) = v := by
    simpa [K, hH0, ContDiffAt.localInverse] using hH_strict.eventually_right_inverse
  have hKH : ∀ᶠ u in 𝓝 (0 : P2), K (H u) = u := by
    simpa [K, ContDiffAt.localInverse] using hH_strict.eventually_left_inverse
  let y : P2 → ℝ := fun v ↦ (K v).2; let X : P2 → ℝ := fun v ↦ (Φ (K v)).1
  let Py : P2 → ℝ := taylorCubic2D y; let PX : P2 → ℝ := taylorCubic2D X
  have hPy_eq_PX : d2 Py = d1 PX := symplectic_generating_symmetry Φ K hΦ hK_cd hK0 hHK hdet
  let HT : P2 → P2 := fun v ↦ (v.1, Py v)
  have hHT_cd : ContDiffAt ℝ ∞ HT 0 := contDiffAt_fst.prodMk (contDiff_cubic2D ..).contDiffAt
  have hK_fd0 : fderiv ℝ K 0 = ContinuousLinearMap.id ℝ P2 := by
    have h1 := ((hK0.symm ▸ (hH_cd.differentiableAt (by norm_num)).hasFDerivAt).comp 0
      (hK_cd.differentiableAt (by norm_num)).hasFDerivAt)
    have h2 : (fderiv ℝ H (K 0)).comp (fderiv ℝ K 0) = ContinuousLinearMap.id ℝ P2 :=
      h1.unique ((hasFDerivAt_id (0 : P2)).congr_of_eventuallyEq hHK)
    rw [hK0, hH_fd0.fderiv] at h2; exact (ContinuousLinearMap.id_comp _).symm.trans h2
  have hd1y : d1 y 0 = 0 := by
    have h := ((ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp 0
      (hK_cd.differentiableAt (by norm_num)).hasFDerivAt).fderiv
    rw [hK_fd0, ContinuousLinearMap.comp_id] at h; exact congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (1, 0)) h
  have hd2y : d2 y 0 = 1 := by
    have h := ((ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp 0
      (hK_cd.differentiableAt (by norm_num)).hasFDerivAt).fderiv
    rw [hK_fd0, ContinuousLinearMap.comp_id] at h; exact congrArg (fun L : P2 →L[ℝ] ℝ ↦ L (0, 1)) h
  have hHT0 : HT 0 = 0 := by simp [HT, Py, taylorCubic2D, cubic2D, y, hK0]
  have hHT_fd0 : HasFDerivAt HT
      (ContinuousLinearEquiv.refl ℝ P2 : P2 ≃L[ℝ] P2).toContinuousLinearMap 0 := by
    have hPy_fd0 : fderiv ℝ Py 0 = ContinuousLinearMap.snd ℝ ℝ ℝ := by
      apply ContinuousLinearMap.ext; intro v; rw [fderiv_apply_eq_d]
      simp [Py, taylorCubic2D, d1_cubic2D, d2_cubic2D, cubic2D, hd1y, hd2y]
    have h1 : HasFDerivAt (fun v : P2 ↦ v.1) (ContinuousLinearMap.fst ℝ ℝ ℝ) 0 :=
      (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt
    have h2 : HasFDerivAt Py (ContinuousLinearMap.snd ℝ ℝ ℝ) 0 := by
      rw [← hPy_fd0]; exact ((contDiff_cubic2D ..).differentiable (by simp) 0).hasFDerivAt
    convert h1.prodMk h2 using 1
    exact ContinuousLinearMap.ext fun _ ↦ rfl
  have hHT_strict := hHT_cd.hasStrictFDerivAt hHT_fd0 (by norm_num)
  let J : P2 → P2 :=
    hHT_cd.localInverse (f' := ContinuousLinearEquiv.refl ℝ P2) hHT_fd0 (by norm_num)
  have hJ_cd_nhds : ∀ᶠ u in 𝓝 (0 : P2), ContDiffAt ℝ ∞ J u := by
    have hHT_all : ∀ᶠ v in 𝓝 (0 : P2), ContDiffAt ℝ ∞ HT v :=
      Eventually.of_forall fun _ ↦ (contDiff_fst.prodMk (contDiff_cubic2D ..)).contDiffAt
    simpa [J, hHT0, ContDiffAt.localInverse] using
      eventually_contDiffAt_infty_localInverse hHT_all hHT_strict
  have hJ_cd : ContDiffAt ℝ ∞ J 0 := hJ_cd_nhds.self_of_nhds
  have hJ0 : J 0 = 0 := by
    simpa [J, hHT0, ContDiffAt.localInverse] using hHT_strict.localInverse_apply_image
  have hHTJ : ∀ᶠ u in 𝓝 (0 : P2), HT (J u) = u := by
    simpa [J, hHT0, ContDiffAt.localInverse] using hHT_strict.eventually_right_inverse
  have hJHT : ∀ᶠ v in 𝓝 (0 : P2), J (HT v) = v := by
    simpa [J, ContDiffAt.localInverse] using hHT_strict.eventually_left_inverse
  let Φinf : P2 → P2 := fun u ↦ (PX (J u), (J u).2)
  have hΦinf_cd_nhds : ∀ᶠ u in 𝓝 (0 : P2), ContDiffAt ℝ ∞ Φinf u :=
    hJ_cd_nhds.mono fun u hu ↦
      ((contDiff_cubic2D ..).contDiffAt.comp u hu).prodMk (contDiffAt_snd.comp u hu)
  have hΦinf0 : Φinf 0 = 0 := by
    simp [Φinf, hJ0, PX, taylorCubic2D, cubic2D, X, hK0, hΦ0]
  exact ⟨Φinf, hΦinf_cd_nhds, hΦinf0,
    symplectic_taylor_det_one hPy_eq_PX hd2y hJ_cd hJ0 hHTJ hJHT hΦinf_cd_nhds.self_of_nhds,
    symplectic_taylor_flatJet hΦ hK_cd hJ_cd hΦ0 hK0 hJ0 hHK hKH hJHT⟩

/-- Realize any `C^3` area-preserving local diffeomorphism fixing `0` by a `C^∞` area-preserving
local diffeomorphism fixing `0` with the same 3-jet at `0`. -/
theorem smooth_symplectic_threeJet_realization (T : P2 → P2)
    (hT : ContDiffAt ℝ 3 T 0) (hT0 : T 0 = 0)
    (hdet : ∀ᶠ u in 𝓝 (0 : P2), LinearMap.det (fderiv ℝ T u).toLinearMap = 1) :
    ∃ Tinf : P2 → P2,
      (∀ᶠ u in 𝓝 (0 : P2), ContDiffAt ℝ ∞ Tinf u) ∧ Tinf 0 = 0 ∧
      (∀ᶠ u in 𝓝 (0 : P2), LinearMap.det (fderiv ℝ Tinf u).toLinearMap = 1) ∧
      GrassmannianEquidistribution.FlatJetThree (Tinf - T) := by
  have hdet0 : LinearMap.det (fderiv ℝ T 0).toLinearMap = 1 := hdet.self_of_nhds
  let eL : P2 ≃L[ℝ] P2 :=
    (LinearEquiv.ofIsUnitDet (by
      rw [LinearMap.det_toMatrix (Basis.finTwoProd ℝ), hdet0]
      exact isUnit_one)).toContinuousLinearEquiv
  have heL_eq : eL.toContinuousLinearMap = fderiv ℝ T 0 := by
    apply ContinuousLinearMap.ext; intro v
    change (LinearEquiv.ofIsUnitDet (by
      rw [LinearMap.det_toMatrix (Basis.finTwoProd ℝ), hdet0]
      exact isUnit_one)).toLinearMap v = fderiv ℝ T 0 v
    simp [LinearEquiv.ofIsUnitDet]
  have hdet_eL : LinearMap.det eL.toLinearMap = 1 := by
    change LinearMap.det eL.toContinuousLinearMap.toLinearMap = 1
    rw [heL_eq, hdet0]
  have hdet_symm : LinearMap.det eL.symm.toLinearMap = 1 := by
    have h : LinearMap.det eL.symm.toLinearMap * LinearMap.det eL.toLinearMap = 1 := by
      rw [← LinearMap.det_comp]
      have h1 : eL.symm.toLinearMap.comp eL.toLinearMap = LinearMap.id := by
        apply LinearMap.ext; intro v; simp
      rw [h1, LinearMap.det_id]
    rw [hdet_eL, mul_one] at h; exact h
  let Φ : P2 → P2 := fun u ↦ eL.symm (T u)
  have hΦ_cd : ContDiffAt ℝ 3 Φ 0 := eL.symm.contDiff.contDiffAt.comp 0 hT
  have hΦ0 : Φ 0 = 0 := by simp [Φ, hT0]
  have hΦ_id : fderiv ℝ Φ 0 = ContinuousLinearMap.id ℝ P2 := by
    have h := (eL.symm.hasFDerivAt.comp 0 (hT.differentiableAt (by norm_num)).hasFDerivAt).fderiv
    change fderiv ℝ (⇑eL.symm ∘ T) 0 = _
    rw [h, ← heL_eq]
    apply ContinuousLinearMap.ext; intro v; simp
  have hdet_Φ : ∀ᶠ u in 𝓝 (0 : P2), LinearMap.det (fderiv ℝ Φ u).toLinearMap = 1 := by
    filter_upwards [hdet, (hT.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 3)).eventually (by simp)]
      with u hu hTu
    have h := (eL.symm.hasFDerivAt.comp u (hTu.differentiableAt one_ne_zero).hasFDerivAt).fderiv
    change LinearMap.det (fderiv ℝ (⇑eL.symm ∘ T) u).toLinearMap = 1
    rw [h]
    change LinearMap.det (eL.symm.toLinearMap.comp (fderiv ℝ T u).toLinearMap) = 1
    rw [LinearMap.det_comp, hdet_symm, hu, one_mul]
  obtain ⟨Φinf, hΦinf_cd_nhds, hΦinf0, hdet_inf, hflat_Φ⟩ :=
    smooth_symplectic_threeJet_realization_id Φ hΦ_cd hΦ0 hΦ_id hdet_Φ
  have hΦinf_cd : ContDiffAt ℝ ∞ Φinf 0 := hΦinf_cd_nhds.self_of_nhds
  let Tinf : P2 → P2 := fun u ↦ eL (Φinf u)
  refine ⟨Tinf, hΦinf_cd_nhds.mono fun u hu ↦ eL.contDiff.contDiffAt.comp u hu,
    by simp [Tinf, hΦinf0], ?_, ?_⟩
  · filter_upwards [hdet_inf,
      (hΦinf_cd.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)).eventually (by simp)] with u hu hFu
    have h := (eL.hasFDerivAt.comp u (hFu.differentiableAt one_ne_zero).hasFDerivAt).fderiv
    change LinearMap.det (fderiv ℝ (⇑eL ∘ Φinf) u).toLinearMap = 1
    rw [h]
    change LinearMap.det (eL.toLinearMap.comp (fderiv ℝ Φinf u).toLinearMap) = 1
    rw [LinearMap.det_comp, hdet_eL, hu, one_mul]
  · rw [← iteratedFDeriv_eq_zero_iff_flatJetThree] at hflat_Φ ⊢
    intro i hi
    have heq : (Tinf - T) = eL.toContinuousLinearMap ∘ (Φinf - Φ) := by
      funext u; simp [Tinf, Φ]
    have hsub : ContDiffAt ℝ 3 (Φinf - Φ) 0 := (hΦinf_cd.of_le (by norm_num)).sub hΦ_cd
    rw [heq, ContinuousLinearMap.iteratedFDeriv_comp_left _ hsub (by exact_mod_cast hi),
      hflat_Φ i hi]
    exact ContinuousMultilinearMap.ext fun _ ↦ by simp

end SmoothSymplecticRealization

end GrassmannianYangyang.Library.Dynamics
