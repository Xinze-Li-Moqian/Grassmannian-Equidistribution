module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import GrassmannianYangyang.Frozen.Paper.AnnularScaling
import GrassmannianYangyang.Frozen.Paper.AnnularIteration
import GrassmannianYangyang.Frozen.Paper.ResonanceGraph
import GrassmannianYangyang.Frozen.Paper.ZeroMeanDisplacement
import GrassmannianEquidistribution.Analysis.Calculus.PeriodicMinimum
import GrassmannianEquidistribution.LinearAlgebra.Planar.Crossing
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

/-! # The signed crossing of an elliptic resonance graph -/

@[expose] public noncomputable section

open Filter Set Real Function
open scoped Topology ContDiff
namespace GrassmannianYangyang.Provider

local notation "Plane" => ℝ × ℝ

private def traceChart (q : ℕ) (p : Plane) : ℂ :=
  (√(2*p.2/q) : ℂ) * Complex.exp (Complex.I*p.1)

private theorem traceChart_norm (q : ℕ) (p : Plane) :
    ‖traceChart q p‖ = √(2*p.2/q) := by
  simp [traceChart, Real.norm_of_nonneg (Real.sqrt_nonneg _), Complex.norm_exp]

private theorem phase_shift (t : ℝ) (m : ℤ) :
    Complex.exp (Complex.I * ((t + 2*π*m : ℝ) : ℂ)) =
      Complex.exp (Complex.I * (t : ℂ)) := by
  rw [show Complex.I * ((t + 2*π*m : ℝ) : ℂ) =
      Complex.I * (t : ℂ) + (m : ℂ) * (2 * (π : ℂ) * Complex.I) by push_cast; ring,
    Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]

private theorem traceChart_shift (q : ℕ) (p : Plane) (m : ℤ) :
    traceChart q (p.1 + 2*π*m, p.2) = traceChart q p := by
  simp only [traceChart, phase_shift]

private theorem traceChart_derivative {q : ℕ} (hq : 0 < q)
    {p : Plane} (hp : 0 < p.2) :
    DifferentiableAt ℝ (traceChart q) p ∧
      ∀ v : Plane, fderiv ℝ (traceChart q) p v =
        ((1 / (2 * √(2*p.2/q)) * (2*v.2/q) : ℝ) : ℂ) *
          Complex.exp (Complex.I*p.1) +
        (√(2*p.2/q) : ℂ) * (Complex.exp (Complex.I*p.1) * (Complex.I*v.1)) := by
  have hrad : 0 < 2*p.2/(q : ℝ) := by positivity
  have hs := ((hasFDerivAt_snd (𝕜 := ℝ) (p := p)).const_mul (2 : ℝ)).mul_const ((q : ℝ)⁻¹)
  have hs' := hs.sqrt (by simpa only [div_eq_mul_inv] using hrad.ne')
  have hr := Complex.ofRealCLM.hasFDerivAt.comp p hs'
  have he := ((Complex.ofRealCLM.hasFDerivAt.comp p
    (hasFDerivAt_fst (𝕜 := ℝ) (p := p))).const_mul Complex.I).cexp
  have hd := hr.mul he
  have hfun : (fun x : Plane ↦ (√(2*x.2 * (q : ℝ)⁻¹) : ℂ) *
      Complex.exp (Complex.I*x.1)) = traceChart q := by
    funext x
    simp only [traceChart, div_eq_mul_inv]
  rw [← hfun]
  refine ⟨hd.differentiableAt, fun v ↦ ?_⟩
  rw [show fderiv ℝ (fun x : Plane ↦ (√(2*x.2 * (q : ℝ)⁻¹) : ℂ) *
    Complex.exp (Complex.I*x.1)) p = _ from hd.fderiv]
  simp [div_eq_mul_inv, mul_comm, mul_left_comm, mul_assoc, add_comm]

-- Multiplication by the unit phase rotates the two independent polar derivative directions.
private theorem traceChart_equiv {q : ℕ} (hq : 0 < q) {p : Plane} (hp : 0 < p.2) :
    ∃ e : Plane ≃ₗ[ℝ] ℂ, e.toLinearMap = (fderiv ℝ (traceChart q) p).toLinearMap := by
  let J := (fderiv ℝ (traceChart q) p).toLinearMap
  let r : ℝ := √(2*p.2/q)
  let u := Complex.exp (Complex.I*p.1)
  have hr : 0 < r := Real.sqrt_pos.2 (by positivity)
  have hu : u ≠ 0 := Complex.exp_ne_zero _
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hker : ∀ v : Plane, J v = 0 → v = 0 := by
    intro v hv
    change fderiv ℝ (traceChart q) p v = 0 at hv
    rw [(traceChart_derivative hq hp).2] at hv
    change ((1 / (2*r) * (2*v.2/q) : ℝ) : ℂ)*u +
      (r : ℂ)*(u*(Complex.I*v.1)) = 0 at hv
    have he : (((1 / (2*r) * (2*v.2/q) : ℝ) : ℂ) +
        (↑(r*v.1) : ℂ)*Complex.I)*u = 0 := by
      calc
        _ = _ := by push_cast; ring
        _ = 0 := hv
    have he' := (mul_eq_zero.mp he).resolve_right hu
    have h1 : r * v.1 = 0 := by simpa [Complex.mul_im] using congrArg Complex.im he'
    have h2 : (1 / (2*r)) * (2*v.2/q) = 0 := by
      simpa [Complex.mul_re] using congrArg Complex.re he'
    have hcoeff : 0 < 1 / (2*r) := by positivity
    have hv2 := (mul_eq_zero.mp h2).resolve_left hcoeff.ne'
    have hv2' : 2*v.2 = 0 := (div_eq_zero_iff.mp hv2).resolve_right hq'.ne'
    exact Prod.ext ((mul_eq_zero.mp h1).resolve_left hr.ne') (show v.2 = 0 by linarith)
  have hi := (LinearMap.ker_eq_bot).mp (LinearMap.ker_eq_bot'.mpr hker)
  have hn : Module.finrank ℝ Plane = Module.finrank ℝ ℂ := by
    simp [Module.finrank_prod, Complex.finrank_real_complex]
  exact ⟨LinearEquiv.ofBijective J
    ⟨hi, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hn).mp hi⟩, rfl⟩

private theorem traceChart_derivative_shift {q : ℕ} (hq : 0 < q) {p : Plane}
    (hp : 0 < p.2) (m : ℤ) :
    fderiv ℝ (traceChart q) (p.1 + 2*π*m, p.2) = fderiv ℝ (traceChart q) p := by
  apply ContinuousLinearMap.ext
  intro v
  rw [(traceChart_derivative hq (p := (p.1 + 2*π*m, p.2)) hp).2,
    (traceChart_derivative hq hp).2]
  simp only [phase_shift]

-- Every prefix with radial coordinate interior to the wide strip has a smooth
-- lift on a neighborhood of the initial point.
private theorem lift_iterate {F : ℂ → ℂ} {q : ℕ} {G : Plane → Plane} {l r : ℝ}
    (hlift : ∀ p : Plane, p.2 ∈ Icc l r →
      traceChart q (G p) = F (traceChart q p) ∧ ContDiffAt ℝ ∞ G p)
    (p : Plane) (n : ℕ) (hstay : ∀ j < n, (G^[j] p).2 ∈ Ioo l r) :
    ContDiffAt ℝ ∞ (G^[n]) p ∧
      (fun y ↦ traceChart q (G^[n] y)) =ᶠ[𝓝 p] fun y ↦ F^[n] (traceChart q y) := by
  induction n with
  | zero => simp [contDiffAt_id]
  | succ n ih =>
    obtain ⟨hg, he⟩ := ih (fun j hj ↦ hstay j (Nat.lt_succ_of_lt hj))
    have hp := hstay n (Nat.lt_succ_self n)
    have hg' := (hlift _ (Ioo_subset_Icc_self hp)).2
    have hs : ∀ᶠ y in 𝓝 p, (G^[n] y).2 ∈ Ioo l r :=
      hg.continuousAt.snd.preimage_mem_nhds (isOpen_Ioo.mem_nhds hp)
    rw [iterate_succ', iterate_succ']
    refine ⟨hg'.comp p hg, ?_⟩
    filter_upwards [hs, he] with y hy hy'
    exact ((hlift _ (Ioo_subset_Icc_self hy)).1).trans (congrArg F hy')

private theorem iterate_det_one {F : ℂ → ℂ} {D : Set ℂ}
    (hs : ∀ x ∈ D, ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1)
    {x : ℂ} (n : ℕ) (hstay : ∀ j < n, F^[j] x ∈ D) :
    DifferentiableAt ℝ (F^[n]) x ∧ (fderiv ℝ (F^[n]) x).det = 1 := by
  induction n with
  | zero => simp [fderiv_id, ContinuousLinearMap.det]
  | succ n ih =>
    obtain ⟨hg, hd⟩ := ih (fun j hj ↦ hstay j (Nat.lt_succ_of_lt hj))
    obtain ⟨hf, he⟩ := hs _ (hstay n (Nat.lt_succ_self n))
    have hf' := hf.differentiableAt (by simp)
    rw [iterate_succ']
    refine ⟨hf'.comp x hg, ?_⟩
    rw [fderiv_comp x hf' hg]
    change LinearMap.det ((fderiv ℝ F (F^[n] x)).toLinearMap.comp
      (fderiv ℝ (F^[n]) x).toLinearMap) = 1
    rw [LinearMap.det_comp]
    change (fderiv ℝ F (F^[n] x)).det * (fderiv ℝ (F^[n]) x).det = 1
    rw [he, hd, mul_one]

-- On the resonance graph, periodicity of the chart image and positivity of the
-- radius imply periodicity of the final radial coordinate itself.
private theorem periodic_displacement {q : ℕ} (hq : 0 < q) {H : Plane → Plane}
    {h : ℝ → ℝ} {F : ℂ → ℂ} (hh : Periodic h (2*π))
    (hconj : ∀ t, traceChart q (H (t, h t)) = F (traceChart q (t, h t)))
    (hpos : ∀ t, 0 < (H (t, h t)).2) :
    Periodic (fun t ↦ (H (t, h t)).2 - h t) (2*π) := by
  intro t
  have hstart : traceChart q (t + 2*π, h (t+2*π)) = traceChart q (t, h t) := by
    simpa [hh t] using traceChart_shift q (t, h t) 1
  have hend : traceChart q (H (t+2*π, h (t+2*π))) = traceChart q (H (t, h t)) := by
    rw [hconj, hconj, hstart]
  have hn := congrArg (fun z : ℂ ↦ ‖z‖) hend
  simp only [traceChart_norm] at hn
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hp₁ := hpos t
  have hp₂ := hpos (t+2*π)
  have hsq := congrArg (fun y : ℝ ↦ y^2) hn
  rw [Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)] at hsq
  have he : (H (t+2*π, h (t+2*π))).2 = (H (t, h t)).2 := by
    field_simp at hsq
    linarith
  change (H (t+2*π, h (t+2*π))).2 - h (t+2*π) = (H (t, h t)).2 - h t
  rw [he, hh t]

private theorem signed_crossing {δ : ℝ → ℝ} (hc : Differentiable ℝ δ)
    (hp : Periodic δ (2*π)) (h0 : (∫ t in (0:ℝ)..2*π, δ t) = 0)
    {b : ℝ} (hb : b ≠ 0) :
    ∃ t, δ t = 0 ∧ 0 ≤ b * deriv δ t := by
  let A := fun t : ℝ ↦ b * ∫ s in (0:ℝ)..t, δ s
  have hA : Periodic A (2*π) := by
    intro t
    have ht := hp.intervalIntegral_add_eq t 0
    rw [zero_add, h0] at ht
    have hadd := intervalIntegral.integral_add_adjacent_intervals (μ := MeasureTheory.volume)
      (hc.continuous.intervalIntegrable 0 t) (hc.continuous.intervalIntegrable t (t + 2*π))
    rw [ht, add_zero] at hadd
    change b * (∫ s in (0:ℝ)..t + 2*π, δ s) = b * (∫ s in (0:ℝ)..t, δ s)
    rw [← hadd]
  have hAd (t : ℝ) : HasDerivAt A (b * δ t) t :=
    (intervalIntegral.integral_hasDerivAt_right (hc.continuous.intervalIntegrable 0 t)
      hc.continuous.stronglyMeasurable.stronglyMeasurableAtFilter
      hc.continuous.continuousAt).const_mul b
  obtain ⟨t, ht, hmin⟩ := GrassmannianEquidistribution.periodic_minimum two_pi_pos hA hAd
  exact ⟨t, (mul_eq_zero.mp ht).resolve_left hb,
    hmin _ ((hc t).hasDerivAt.const_mul b)⟩

private theorem plane_det (A : Plane →ₗ[ℝ] Plane) :
    LinearMap.det A =
      (A (1, 0)).1 * (A (0, 1)).2 - (A (0, 1)).1 * (A (1, 0)).2 := by
  let e := Complex.equivRealProdCLM.toLinearEquiv
  let B := Complex.basisOneI.map e
  have h0 : B 0 = (1, 0) := by simp [B, e, Complex.coe_basisOneI]
  have h1 : B 1 = (0, 1) := by simp [B, e, Complex.coe_basisOneI]
  have hrepr (v : Plane) : B.repr v 0 = v.1 ∧ B.repr v 1 = v.2 := by
    simp [B, e, Complex.coe_basisOneI_repr, Complex.equivRealProdCLM_symm_apply]
  rw [← LinearMap.det_toMatrix B A, Matrix.det_fin_two]
  simp only [LinearMap.toMatrix_apply, h0, h1, (hrepr _).1, (hrepr _).2]

private theorem crossing_det {H : Plane → Plane} {h δ : ℝ → ℝ} {t k : ℝ}
    (hH : DifferentiableAt ℝ H (t, h t)) (hh : DifferentiableAt ℝ h t)
    (hδ : DifferentiableAt ℝ δ t) (hgraph : ∀ y, H (y, h y) = (y + k, δ y + h y)) :
    LinearMap.det (1 - (fderiv ℝ H (t,h t)).toLinearMap) =
      -deriv (fun y ↦ (H (t,y)).1) (h t) * deriv δ t := by
  let M := fderiv ℝ H (t,h t)
  have hp := (hasDerivAt_id' t).prodMk hh.hasDerivAt
  have hm := hH.hasFDerivAt.comp_hasDerivAt t hp
  have hm' := ((hasDerivAt_id' t).add_const k).prodMk (hδ.hasDerivAt.add hh.hasDerivAt)
  have he : M (1, deriv h t) = (1, deriv δ t + deriv h t) := by
    rw [← hm.deriv, ← hm'.deriv]
    exact congrArg (fun f : ℝ → Plane ↦ deriv f t) (funext hgraph)
  have hv := (hasDerivAt_const (h t) t).prodMk (hasDerivAt_id' (h t))
  have hsec := hH.hasFDerivAt.comp_hasDerivAt (h t) hv
  have hangle := (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt (h t) hsec
  have hd : deriv (fun y ↦ (H (t,y)).1) (h t) = (M (0,1)).1 := hangle.deriv
  have he' : M (1, deriv h t) = M (1,0) + deriv h t • M (0,1) := by
    rw [← map_smul, ← map_add]
    congr 1
    simp
  rw [he'] at he
  have hx := congrArg Prod.fst he
  have hy := congrArg Prod.snd he
  change (M (1,0)).1 + deriv h t * (M (0,1)).1 = 1 at hx
  change (M (1,0)).2 + deriv h t * (M (0,1)).2 = deriv δ t + deriv h t at hy
  rw [hd, plane_det]
  change (1 - (M (1,0)).1) * (1 - (M (0,1)).2) -
    (0 - (M (0,1)).1) * (0 - (M (1,0)).2) = _
  linear_combination -(M (0,1)).1 * hy - (1 - (M (0,1)).2) * hx

private theorem trace_from_crossing {F : ℂ → ℂ} {H : Plane → Plane} {q : ℕ}
    (hq : 0 < q) {p : Plane} (hp : 0 < p.2) {m : ℤ}
    (hclose : H p = (p.1 + 2*π*m, p.2))
    (hG : DifferentiableAt ℝ H p) (hF : DifferentiableAt ℝ F (traceChart q p))
    (hconj : traceChart q ∘ H =ᶠ[𝓝 p] F ∘ traceChart q)
    (hdet : (fderiv ℝ F (traceChart q p)).det = 1)
    (hne : ((fderiv ℝ F (traceChart q p)) - 1).det ≠ 0)
    (hsign : LinearMap.det (1 - (fderiv ℝ H p).toLinearMap) ≤ 0) :
    2 < LinearMap.trace ℝ ℂ (fderiv ℝ F (traceChart q p)).toLinearMap := by
  obtain ⟨e, he⟩ := traceChart_equiv hq hp
  let M := (fderiv ℝ H p).toLinearMap
  let N := (fderiv ℝ F (traceChart q p)).toLinearMap
  have hc := (traceChart_derivative hq hp).1
  have hc' : DifferentiableAt ℝ (traceChart q) (H p) :=
    (traceChart_derivative hq (by rw [hclose]; exact hp)).1
  have hchain := hconj.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp p hc' hG, fderiv_comp p hF hc, hclose,
    traceChart_derivative_shift hq hp] at hchain
  have hsimilar : N = e.conj M := by
    apply LinearMap.ext
    intro v
    obtain ⟨w, rfl⟩ := e.surjective v
    rw [LinearEquiv.conj_apply_apply, e.symm_apply_apply]
    change N (e.toLinearMap w) = e.toLinearMap (M w)
    rw [he]
    exact (congrArg (fun A : Plane →L[ℝ] ℂ ↦ A w) hchain).symm
  have hdetM : LinearMap.det M = 1 := by
    calc
      LinearMap.det M = LinearMap.det (e.conj M) := (LinearMap.det_conj M e).symm
      _ = 1 := hsimilar ▸ hdet
  have hdisp : LinearMap.det (1 - M) ≠ 0 := by
    intro hz
    have hswap : LinearMap.det (M - 1) = LinearMap.det (1 - M) := by
      rw [plane_det, plane_det]
      simp only [LinearMap.sub_apply, one_apply_eq_self, Prod.fst_sub, Prod.snd_sub]
      ring
    have hz' := hswap.trans hz
    apply hne
    change LinearMap.det (N - 1) = 0
    have hone : e.conj (1 : Plane →ₗ[ℝ] Plane) = 1 := by
      ext v
      simp [LinearEquiv.conj_apply_apply]
    rw [hsimilar, ← hone, ← map_sub]
    exact (LinearMap.det_conj (M - 1) e).trans hz'
  have hstrict := lt_of_le_of_ne hsign hdisp
  rw [GrassmannianEquidistribution.Planar.displacement_det, hdetM] at hstrict
  change 2 < LinearMap.trace ℝ ℂ N
  rw [hsimilar, LinearMap.trace_conj']
  linarith

/-- Large closing iterates of an irrational elliptic twist with trace strictly above two. -/
theorem positiveTrace (F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) (hd : IsOpen D) (hz : 0 ∈ D)
    (hb : b ≠ 0) (ha : ∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n*a : ℝ)) ≠ 1)
    (hj : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j
      (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b*‖z‖^2/2 : ℝ)) * z) (0 : ℂ) = 0)
    (hs : ∀ x : ℂ, x ∈ D → ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1) :
    let closes := fun (n : ℕ) (x : ℂ) ↦
      0 < n ∧ F^[n] x = x ∧ ∀ j : ℕ, j < n → F^[j] x ∈ D
    (∀ (n : ℕ) (x : ℂ), closes n x → ((fderiv ℝ (F^[n]) x) - 1).det ≠ 0) →
      ∃ C : ℝ, 0 < C ∧ ∀ᶠ q : ℕ in atTop, ∃ x : ℂ, x ≠ 0 ∧ closes q x ∧
        2 < LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap ∧
        ∀ j : ℕ, j < q → ‖F^[j] x‖ ≤ C/√q := by
  dsimp only
  intro hnd
  have hb' := abs_pos.mpr hb
  let l := π/(4*|b|)
  let r := 7*π/|b|
  let L := π/(2*|b|)
  let R := 6*π/|b|
  have hl : 0 < l := by dsimp [l]; positivity
  have hL : 0 < L := by dsimp [L]; positivity
  have hlL : l < L := by
    dsimp [l,L]
    apply div_lt_div_of_pos_left pi_pos (by positivity)
    linarith
  have hRr : R < r := by
    apply div_lt_div_of_pos_right _ hb'
    linarith [Real.pi_pos]
  have hlr : l ≤ r := by
    dsimp [l,r]
    rw [div_le_iff₀ (by positivity)]
    field_simp
    linarith [Real.pi_pos]
  have hwide {s : ℝ} (h : s ∈ Icc L R) : s ∈ Ioo l r :=
    ⟨hlL.trans_le h.1, h.2.trans_lt hRr⟩
  obtain ⟨_, _, hscale⟩ := annularScaling F a b D hd hz hb ha hj hs l r hl hlr
  obtain ⟨_, _, hiterate⟩ := annularIteration F a b D hd hz hb ha hj hs
  have hres := resonanceGraph F a b D hd hz hb ha hj hs
  have hact := zeroMeanDisplacement F a b D hd hz hb ha hj hs
  refine ⟨√(2*R), Real.sqrt_pos.2 (by dsimp [R]; positivity), ?_⟩
  filter_upwards [eventually_gt_atTop (0 : ℕ), hscale, hiterate, hres, hact] with
    q hq hsc hit hre hac
  obtain ⟨G, hG, _⟩ := hsc
  have hrestrict p (hp : p.2 ∈ Icc L R) := hG p (Ioo_subset_Icc_self (hwide hp))
  obtain ⟨hstay, _⟩ := hit G hrestrict
  obtain ⟨m, _, hm⟩ := hre
  obtain ⟨h, hh⟩ := hm G hrestrict
  let p := fun t : ℝ ↦ (t, h t)
  let H := G^[q]
  let δ := fun t : ℝ ↦ (H (p t)).2 - h t
  have hstay' t j (hj : j ≤ q) : (G^[j] (p t)).2 ∈ Icc L R := hstay _ (hh.2.2.1 t) j hj
  have horbit t j (hj : j ≤ q) := lift_iterate
    (fun w hw ↦ ⟨(hG w hw).2.1, (hG w hw).2.2.2.2⟩) (p t) j
    (fun i hi ↦ hwide (hstay' t i (hi.le.trans hj)))
  have hchart t j (hj : j ≤ q) :
      traceChart q (G^[j] (p t)) = F^[j] (traceChart q (p t)) :=
    (horbit t j hj).2.eq_of_nhds
  have hδ : Differentiable ℝ δ := by
    intro t
    have hpt := ((hasDerivAt_id' t).prodMk (hh.1.differentiable (by simp) t).hasDerivAt)
    exact (((horbit t q le_rfl).1.differentiableAt (by simp)).comp t
      hpt.differentiableAt).snd.sub (hh.1.differentiable (by simp) t)
  have hper : Periodic δ (2*π) := periodic_displacement hq hh.2.1 (fun t ↦ hchart t q le_rfl)
    (fun t ↦ hL.trans_le (hstay' t q le_rfl).1)
  obtain ⟨t, ht, hsign⟩ := signed_crossing hδ hper (hac G hrestrict m h hh) hb
  have hgraph y : H (p y) = (y + 2*π*m, δ y + h y) :=
    Prod.ext ((hh.2.2.2 y _ (hh.2.2.1 y)).1.mpr rfl) (by simp [δ])
  have hclose : H (p t) = (t + 2*π*m, h t) := by rw [hgraph, ht, zero_add]
  let x := traceChart q (p t)
  have hx : F^[q] x = x := by
    rw [← hchart t q le_rfl]
    change traceChart q (H (p t)) = x
    rw [hclose]
    exact traceChart_shift q (p t) m
  have hD j (hj : j < q) : F^[j] x ∈ D := by
    rw [← hchart t j hj.le]
    exact (hrestrict _ (hstay' t j hj.le)).1
  have hp : 0 < (p t).2 := (div_pos pi_pos hb').trans_le (hh.2.2.1 t).1
  have hx0 : x ≠ 0 := by
    apply norm_ne_zero_iff.mp
    rw [traceChart_norm]
    exact (Real.sqrt_pos.2 (by positivity)).ne'
  have hdiff := (horbit t q le_rfl).1.differentiableAt (by simp)
  have hsec := (hh.2.2.2 t _ (hh.2.2.1 t)).2
  have hsign' : 0 ≤ deriv (fun y ↦ (H (t,y)).1) (h t) * deriv δ t := by
    have hm := mul_nonneg hsec.le hsign
    rw [show (b * deriv (fun y ↦ (H (t,y)).1) (h t)) * (b * deriv δ t) =
      b^2 * (deriv (fun y ↦ (H (t,y)).1) (h t) * deriv δ t) by ring] at hm
    exact nonneg_of_mul_nonneg_right hm (sq_pos_of_ne_zero hb)
  have hcross := crossing_det hdiff (hh.1.differentiable (by simp) t) (hδ t) hgraph
  have hdle : LinearMap.det (1 - (fderiv ℝ H (p t)).toLinearMap) ≤ 0 := by
    rw [hcross, neg_mul]
    exact neg_nonpos.mpr hsign'
  obtain ⟨hf, hdet⟩ := iterate_det_one hs q hD
  refine ⟨x, hx0, ⟨hq, hx, hD⟩,
    trace_from_crossing hq hp hclose hdiff hf (horbit t q le_rfl).2 hdet
      (hnd q x ⟨hq, hx, hD⟩) hdle, ?_⟩
  intro j hj
  rw [← hchart t j hj.le, traceChart_norm, ← Real.sqrt_div (by dsimp [R]; positivity)]
  gcongr
  exact (hstay' t j hj.le).2

end GrassmannianYangyang.Provider
