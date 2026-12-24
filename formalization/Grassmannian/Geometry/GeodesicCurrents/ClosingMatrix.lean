module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Order.Filter.Prod
public import Mathlib.Topology.Algebra.Group.Matrix
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Tactic

@[expose] public section

open Filter Set
open scoped Topology Matrix
namespace Grassmannian.Surfaces.ClosingMatrix

noncomputable section

/-- The forward geodesic translation, in projective coordinates on the upper half-plane. -/
def translation (t : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![Real.exp t, 0; 0, 1]

theorem det_translation (t : ℝ) : (translation t).det = Real.exp t := by
  simp [translation, Matrix.det_fin_two]

/-- Diagonalize a long translation with a small error on its right. The
conjugator remains small when moved back along any portion of the segment. -/
theorem diagonalize_near_return {ι : Type*} {F : Filter ι} {T : ι → ℝ}
    {K : ι → Matrix (Fin 2) (Fin 2) ℝ}
    (hT : Tendsto T F atTop) (hK : Tendsto K F (𝓝 1)) :
    ∃ H : ι → Matrix (Fin 2) (Fin 2) ℝ, ∃ P s : ι → ℝ,
      (∀ᶠ i in F, 0 < (H i).det ∧ 0 < P i ∧ 0 < s i ∧
        translation (T i) * K i * H i = s i • (H i * translation (P i))) ∧
      Tendsto (fun i ↦ P i - T i) F (𝓝 0) ∧
      ∀ V ∈ 𝓝 (1 : Matrix (Fin 2) (Fin 2) ℝ),
        ∀ᶠ i in F, ∀ t ∈ Icc 0 (T i),
          translation (-t) * H i * translation t ∈ V := by
  let a (i : ι) : ℝ := K i 0 0
  let b i := K i 0 1
  let c i := K i 1 0
  let d i := K i 1 1
  have ha : Tendsto a F (𝓝 1) := by
    simpa [a, Matrix.one_apply] using (tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hK 0) 0)
  have hb : Tendsto b F (𝓝 0) := by
    simpa [b, Matrix.one_apply] using (tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hK 0) 1)
  have hc : Tendsto c F (𝓝 0) := by
    simpa [c, Matrix.one_apply] using (tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hK 1) 0)
  have hd : Tendsto d F (𝓝 1) := by
    simpa [d, Matrix.one_apply] using (tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hK 1) 1)
  let ρ i := Real.exp (-T i)
  have hρ : Tendsto ρ F (𝓝 0) := Real.tendsto_exp_atBot.comp (tendsto_neg_atTop_atBot.comp hT)
  let D i := a i * d i - b i * c i
  have hD : Tendsto D F (𝓝 1) := by simpa [D] using (ha.mul hd).sub (hb.mul hc)
  let tr i := a i + ρ i * d i
  have htr : Tendsto tr F (𝓝 1) := by simpa [tr] using ha.add (hρ.mul hd)
  let Δ i := tr i ^ 2 - 4 * ρ i * D i
  have hΔ : Tendsto Δ F (𝓝 1) := by
    simpa [Δ] using (htr.pow 2).sub ((tendsto_const_nhds.mul hρ).mul hD :
      Tendsto (fun i ↦ 4 * ρ i * D i) F (𝓝 (4 * 0 * 1)))
  let eig i := (tr i + Real.sqrt (Δ i)) / 2
  have heig : Tendsto eig F (𝓝 1) := by
    have hh : Tendsto (fun i ↦ Real.sqrt (Δ i)) F (𝓝 (Real.sqrt 1)) :=
      (Real.continuous_sqrt.continuousAt (x := 1)).tendsto.comp hΔ
    convert (htr.add hh).div_const 2 using 1
    norm_num
  let gap i := eig i - ρ i * d i
  have hgap : Tendsto gap F (𝓝 1) := by simpa [gap] using heig.sub (hρ.mul hd)
  let u i := -b i / gap i
  let v i := c i / gap i
  have hu : Tendsto u F (𝓝 0) := by
    simpa [u, Pi.div_def] using hb.neg.div hgap one_ne_zero
  have hv : Tendsto v F (𝓝 0) := by
    simpa [v, Pi.div_def] using hc.div hgap one_ne_zero
  let H i : Matrix (Fin 2) (Fin 2) ℝ := !![1, u i; ρ i * v i, 1]
  let P i := T i + Real.log (eig i ^ 2 / D i)
  let s i := D i / eig i
  have hratio : Tendsto (fun i ↦ eig i ^ 2 / D i) F (𝓝 1) := by
    simpa [Pi.div_def] using (heig.pow 2).div hD one_ne_zero
  have hP : Tendsto (fun i ↦ P i - T i) F (𝓝 0) := by
    simpa [P, Function.comp_def] using (Real.continuousAt_log one_ne_zero).tendsto.comp hratio
  have hdetH : Tendsto (fun i ↦ (H i).det) F (𝓝 1) := by
    have h := (tendsto_const_nhds (f := F) (x := (1 : ℝ))).sub (hu.mul (hρ.mul hv))
    simpa [H, Matrix.det_fin_two] using h
  have heP : Tendsto P F atTop := by
    have hBound : ∀ᶠ i in F, -1 < Real.log (eig i ^ 2 / D i) := by
      have hlog : Tendsto (fun i ↦ Real.log (eig i ^ 2 / D i)) F (𝓝 0) := by
        simpa [P] using hP
      exact hlog.eventually (lt_mem_nhds (show (-1 : ℝ) < 0 by norm_num))
    apply tendsto_atTop.2
    intro z
    filter_upwards [hT.eventually_ge_atTop (z + 1), hBound] with i hi hj
    dsimp [P]
    linarith
  refine ⟨H, P, s, ?_, hP, ?_⟩
  · have hpos {f : ι → ℝ} (h : Tendsto f F (𝓝 1)) : ∀ᶠ i in F, 0 < f i :=
      h.eventually (lt_mem_nhds zero_lt_one)
    filter_upwards [hpos hdetH, heP.eventually_gt_atTop 0, hpos hΔ, hpos hD, hpos heig,
      hpos hgap] with i hHi hPi hΔi hDi heigi hgi
    refine ⟨hHi, hPi, div_pos hDi heigi, ?_⟩
    have hpoly : eig i ^ 2 - tr i * eig i + ρ i * D i = 0 := by
      have hsqrt := Real.sq_sqrt hΔi.le
      dsimp [eig, Δ] at *
      nlinarith only [hsqrt]
    have hgap_eq : (eig i - a i) * gap i = ρ i * b i * c i := by
      dsimp [gap, tr, D] at *
      linear_combination hpoly
    have hs_mul : s i * eig i = D i := div_mul_cancel₀ _ heigi.ne'
    have hsmall : ρ i * s i = a i + ρ i * d i - eig i := by
      apply (mul_right_cancel₀ heigi.ne')
      rw [mul_assoc, hs_mul]
      dsimp [tr] at hpoly
      nlinarith only [hpoly]
    have hexp : Real.exp (T i) * ρ i = 1 := by
      rw [← Real.exp_add]
      simp
    have hperiod : s i * Real.exp (P i) = Real.exp (T i) * eig i := by
      dsimp [P, s]
      rw [Real.exp_add, Real.exp_log (div_pos (sq_pos_of_pos heigi) hDi)]
      field_simp
    have hv_eq : gap i * v i = c i := by
      dsimp [v]
      exact mul_div_cancel₀ _ hgi.ne'
    have hu_eq : gap i * u i = -b i := by
      dsimp [u]
      exact mul_div_cancel₀ _ hgi.ne'
    have hleft : translation (T i) * K i =
        !![Real.exp (T i) * a i, Real.exp (T i) * b i; c i, d i] := by
      ext j k
      fin_cases j <;> fin_cases k <;>
        simp [translation, Matrix.mul_apply, Fin.sum_univ_two, a, b, c, d]
    rw [hleft]
    ext j k
    fin_cases j <;> fin_cases k <;>
      simp [translation, H, Matrix.mul_apply, Fin.sum_univ_two, Matrix.smul_apply, smul_eq_mul]
    · rw [hperiod]
      apply mul_right_cancel₀ hgi.ne'
      linear_combination -Real.exp (T i) * hgap_eq +
        (Real.exp (T i) * b i * ρ i) * hv_eq
    · have hu' : (eig i - ρ i * d i) * u i = -b i := hu_eq
      linear_combination Real.exp (T i) * hu' -
        (Real.exp (T i) * u i) * hsmall + (s i * u i) * hexp
    · rw [mul_left_comm (s i), hperiod]
      have hv' : (eig i - ρ i * d i) * v i = c i := hv_eq
      linear_combination -hv' - (eig i * v i) * hexp
    · apply mul_right_cancel₀ (mul_ne_zero hgi.ne' (Real.exp_ne_zero _))
      have hgap' : (eig i - a i) * gap i = ρ i * b i * c i := hgap_eq
      have hsmall' : ρ i * s i = a i + ρ i * d i - eig i := hsmall
      have hgapeq : gap i = eig i - ρ i * d i := rfl
      linear_combination (ρ i * c i) * hu_eq + hgap' -
        gap i * hsmall' - gap i * hgapeq
  · intro V hV
    let J (p : ℝ × ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![1, p.1; p.2, 1]
    have hJ : Continuous J := by
      apply continuous_pi
      intro j
      apply continuous_pi
      intro k
      fin_cases j <;> fin_cases k <;> simp [J] <;> fun_prop
    have hJ0 : J (0, 0) = 1 := by
      ext j k
      fin_cases j <;> fin_cases k <;> simp [J]
    obtain ⟨r, hr, hBall⟩ := Metric.mem_nhds_iff.mp
      (hJ.continuousAt.preimage_mem_nhds (hJ0 ▸ hV))
    filter_upwards [hu.eventually (Metric.ball_mem_nhds _ hr), hv.eventually (Metric.ball_mem_nhds _ hr)]
      with i hui hvi t ht
    have hfst : Real.exp (-t) ≤ 1 := Real.exp_le_one_iff.mpr (neg_nonpos.mpr ht.1)
    have hsnd : Real.exp (t - T i) ≤ 1 := Real.exp_le_one_iff.mpr (sub_nonpos.mpr ht.2)
    have hclose : (Real.exp (-t) * u i, Real.exp (t - T i) * v i) ∈ Metric.ball (0, 0) r := by
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
      simp only [Real.dist_eq, sub_zero, abs_mul, abs_of_nonneg (Real.exp_nonneg _)] at hui hvi ⊢
      exact ⟨(mul_le_of_le_one_left (abs_nonneg _) hfst).trans_lt hui,
        (mul_le_of_le_one_left (abs_nonneg _) hsnd).trans_lt hvi⟩
    have hconj : translation (-t) * H i * translation t =
        J (Real.exp (-t) * u i, Real.exp (t - T i) * v i) := by
      ext j k
      have he : Real.exp (-t) * Real.exp t = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
      fin_cases j <;> fin_cases k <;>
        simp [translation, H, J, Matrix.mul_apply, Fin.sum_univ_two, he]
      dsimp [ρ]
      rw [sub_eq_add_neg, Real.exp_add]
      ring
    rw [hconj]
    exact hBall hclose

/-- Uniform form of the matrix estimate for near returns of sufficiently
long geodesic segments. -/
theorem diagonalize_near_return_uniform
    {V : Set (Matrix (Fin 2) (Fin 2) ℝ)} (hV : V ∈ 𝓝 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ (W : Set (Matrix (Fin 2) (Fin 2) ℝ)) (_ : W ∈ 𝓝 1) (T₀ : ℝ),
      ∀ T ≥ T₀, ∀ K ∈ W, ∃ (H : Matrix (Fin 2) (Fin 2) ℝ) (P s : ℝ),
        0 < H.det ∧ 0 < P ∧ 0 < s ∧ |P - T| < ε ∧
        translation T * K * H = s • (H * translation P) ∧
        ∀ t ∈ Icc 0 T, translation (-t) * H * translation t ∈ V := by
  obtain ⟨H, P, s, hdiag, hP, hshadow⟩ := diagonalize_near_return (T := Prod.fst)
    (K := Prod.snd) Filter.tendsto_fst Filter.tendsto_snd
  have hperiod : ∀ᶠ i in atTop ×ˢ 𝓝 1, |P i - i.1| < ε := by
    simpa [Metric.mem_ball, Real.dist_eq] using hP.eventually (Metric.ball_mem_nhds 0 hε)
  obtain ⟨S, hS, W, hW, hSW⟩ := Filter.mem_prod_iff.mp
    ((hdiag.and hperiod).and (hshadow V hV))
  obtain ⟨T₀, hT₀⟩ := eventually_atTop.mp hS
  exact ⟨W, hW, T₀, fun T hT K hK ↦ by
    obtain ⟨⟨⟨hH, hP, hs, hdiag⟩, hperiod⟩, hshadow⟩ := hSW
      (Set.mk_mem_prod (hT₀ _ hT) hK)
    exact ⟨H (T, K), P (T, K), s (T, K), hH, hP, hs, hperiod, hdiag, hshadow⟩⟩

/-- The determinant-one representative of a positive real projective matrix. -/
def normalize (M : Matrix (Fin 2) (Fin 2) ℝ) (hM : 0 < M.det) : Matrix.SpecialLinearGroup (Fin 2) ℝ :=
  ⟨(Real.sqrt M.det)⁻¹ • M, by
    rw [Matrix.det_smul, Fintype.card_fin, inv_pow, Real.sq_sqrt hM.le, inv_mul_cancel₀ hM.ne']⟩

theorem normalize_mul (M N : Matrix (Fin 2) (Fin 2) ℝ) (hM : 0 < M.det) (hN : 0 < N.det) :
    normalize (M * N) (by rw [Matrix.det_mul]; exact mul_pos hM hN) =
      normalize M hM * normalize N hN := by
  apply Subtype.ext
  change (Real.sqrt (M * N).det)⁻¹ • (M * N) =
    ((Real.sqrt M.det)⁻¹ • M) * ((Real.sqrt N.det)⁻¹ • N)
  rw [Matrix.det_mul, Real.sqrt_mul hM.le, mul_inv, Matrix.smul_mul, Matrix.mul_smul, mul_smul]

theorem normalize_smul (M : Matrix (Fin 2) (Fin 2) ℝ) (hM : 0 < M.det) {c : ℝ} (hc : 0 < c) :
    normalize (c • M) (by rw [Matrix.det_smul, Fintype.card_fin]; positivity) = normalize M hM := by
  apply Subtype.ext
  change (Real.sqrt (c • M).det)⁻¹ • (c • M) = (Real.sqrt M.det)⁻¹ • M
  rw [Matrix.det_smul, Fintype.card_fin, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq hc.le,
    smul_smul, mul_inv]
  congr 1
  field_simp

/-- The determinant-one geodesic translation. Right multiplication by this
one-parameter subgroup is the geodesic flow in frame coordinates. -/
def frameTranslation (t : ℝ) : Matrix.SpecialLinearGroup (Fin 2) ℝ :=
  normalize (translation t) (by rw [det_translation]; exact Real.exp_pos t)

theorem frameTranslation_mul (t s : ℝ) :
    frameTranslation (t + s) = frameTranslation t * frameTranslation s := by
  have h : translation (t + s) = translation t * translation s := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [translation, Real.exp_add]
  exact (Subtype.ext (by simp only [frameTranslation, normalize, h])).trans (normalize_mul _ _ _ _)

private theorem normalize_sl (g : Matrix.SpecialLinearGroup (Fin 2) ℝ) :
    normalize g.val (by rw [g.property]; norm_num) = g := by
  apply Subtype.ext
  simp [normalize, g.property]

theorem frameTranslation_zero : frameTranslation 0 = 1 := by
  apply Subtype.ext
  have h : translation 0 = 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [translation]
  simp [frameTranslation, normalize, h]

/-- Uniform closing for the right-translation flow on real determinant-one
frames. The pointwise correction remains in the prescribed identity
neighborhood for every time along the segment. -/
theorem frame_close_uniform
    {V : Set (Matrix.SpecialLinearGroup (Fin 2) ℝ)} (hV : V ∈ 𝓝 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ (W : Set (Matrix.SpecialLinearGroup (Fin 2) ℝ)) (_ : W ∈ 𝓝 1) (T₀ : ℝ),
      ∀ T ≥ T₀, ∀ K ∈ W, ∃ (H : Matrix.SpecialLinearGroup (Fin 2) ℝ) (P : ℝ),
        0 < P ∧ |P - T| < ε ∧
        frameTranslation T * K * H = H * frameTranslation P ∧
        ∀ t ∈ Icc 0 T, frameTranslation (-t) * H * frameTranslation t ∈ V := by
  change V ∈ @nhds (Matrix.SpecialLinearGroup (Fin 2) ℝ)
    (TopologicalSpace.induced (fun g : Matrix.SpecialLinearGroup (Fin 2) ℝ ↦ g.val) inferInstance)
    (1 : Matrix.SpecialLinearGroup (Fin 2) ℝ) at hV
  rw [nhds_induced] at hV
  obtain ⟨U, hU, hUV⟩ := Filter.mem_comap.mp hV
  let proj (M : Matrix (Fin 2) (Fin 2) ℝ) := (Real.sqrt M.det)⁻¹ • M
  have hproj1 : proj 1 = 1 := by simp [proj]
  have hproj : ContinuousAt proj 1 := by
    have hd : Continuous (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M.det) := by
      simp only [Matrix.det_fin_two]
      fun_prop
    have hd' : ContinuousAt (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ (Real.sqrt M.det)⁻¹) 1 :=
      (Real.continuous_sqrt.comp hd).continuousAt.inv₀ (by simp)
    exact hd'.smul (continuousAt_id (x := (1 : Matrix (Fin 2) (Fin 2) ℝ)))
  have hU' : U ∈ 𝓝 (proj 1) := by simpa [hproj1] using hU
  obtain ⟨W, hW, T₀, hclose⟩ := diagonalize_near_return_uniform
    (hproj.preimage_mem_nhds hU') hε
  have hW' : Subtype.val ⁻¹' W ∈ 𝓝 (1 : Matrix.SpecialLinearGroup (Fin 2) ℝ) :=
    continuous_subtypeVal.continuousAt.preimage_mem_nhds hW
  refine ⟨_, hW', T₀, fun T hT K hK ↦ ?_⟩
  obtain ⟨M, P, s, hM, hP, hs, hper, hdiag, hshadow⟩ := hclose T hT K.val hK
  refine ⟨normalize M hM, P, hP, hper, ?_, ?_⟩
  · have ht : 0 < (translation T).det := by rw [det_translation]; exact Real.exp_pos _
    have hKdet : 0 < K.val.det := by rw [K.property]; norm_num
    have htk : 0 < (translation T * K.val).det := by rw [Matrix.det_mul]; exact mul_pos ht hKdet
    have hpd : 0 < (translation P).det := by rw [det_translation]; exact Real.exp_pos _
    have hmp : 0 < (M * translation P).det := by rw [Matrix.det_mul]; exact mul_pos hM hpd
    calc
      _ = normalize (translation T * K.val * M) (by
        rw [Matrix.det_mul, Matrix.det_mul, K.property, det_translation]
        positivity) := by
          rw [normalize_mul _ _ htk hM, normalize_mul _ _ ht hKdet, normalize_sl]
          rfl
      _ = normalize (s • (M * translation P)) (by
        rw [Matrix.det_smul, Fintype.card_fin, Matrix.det_mul, det_translation]
        positivity) := Subtype.ext (by simp only [normalize, hdiag])
      _ = _ := by rw [normalize_smul _ hmp hs, normalize_mul _ _ hM hpd]; rfl
  · intro t ht
    have h := hshadow t ht
    apply hUV
    change proj (translation (-t) * M * translation t) ∈ U at h
    have he : normalize (translation (-t) * M * translation t) (by
        rw [Matrix.det_mul, Matrix.det_mul, det_translation, det_translation]
        positivity) = frameTranslation (-t) * normalize M hM * frameTranslation t := by
      have ht' : 0 < (translation t).det := by rw [det_translation]; exact Real.exp_pos _
      have hnt : 0 < (translation (-t)).det := by rw [det_translation]; exact Real.exp_pos _
      have hntM : 0 < (translation (-t) * M).det := by rw [Matrix.det_mul]; exact mul_pos hnt hM
      rw [normalize_mul _ _ hntM ht', normalize_mul _ _ hnt hM]
      rfl
    rw [← he]
    exact h

private theorem exists_open_mul_inv_mem {G : Type*} [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] {W : Set G} (hW : W ∈ 𝓝 1) (k : G) :
  ∃ S : Set G, IsOpen S ∧ k ∈ S ∧ ∀ y ∈ S, ∀ z ∈ S, y⁻¹ * z ∈ W := by
  have h : Continuous (fun p : G × G ↦ p.1⁻¹ * p.2) := continuous_fst.inv.mul continuous_snd
  have hh : (fun p : G × G ↦ p.1⁻¹ * p.2) ⁻¹' W ∈ 𝓝 (k, k) :=
    h.continuousAt.preimage_mem_nhds (by simpa using hW)
  rw [nhds_prod_eq] at hh
  obtain ⟨U₁, h₁, U₂, h₂, hsub⟩ := Filter.mem_prod_iff.mp hh
  obtain ⟨S₁, hS₁, hS₁o, hk₁⟩ := mem_nhds_iff.mp h₁
  obtain ⟨S₂, hS₂, hS₂o, hk₂⟩ := mem_nhds_iff.mp h₂
  refine ⟨S₁ ∩ S₂, hS₁o.inter hS₂o, ⟨hk₁, hk₂⟩, ?_⟩
  intro y hy z hz
  change y ∈ S₁ ∧ y ∈ S₂ at hy
  change z ∈ S₁ ∧ z ∈ S₂ at hz
  have hmem : (y,z) ∈ U₁ ×ˢ U₂ := ⟨hS₁ hy.1, hS₂ hz.2⟩
  exact hsub hmem

set_option maxHeartbeats 1200000 in
/-- A finite cover of compact frame representatives gives a finite partition
of the quotient whose long returns can be closed. -/
theorem close_returns_of_compact_frame_representatives {X : Type*}
    {Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ)}
    (π : Matrix.SpecialLinearGroup (Fin 2) ℝ → X) (φ : ℝ → X → X)
    (hφ : ∀ g t, φ t (π g) = π (g * frameTranslation t))
    (hπ : ∀ g h, π g = π h ↔ ∃ γ : Γ, g = γ.val * h)
    {B : Set (Matrix.SpecialLinearGroup (Fin 2) ℝ)} (hB : IsCompact B)
    (hcover : ∀ x, ∃ g ∈ B, π g = x)
    {V : Set (Matrix.SpecialLinearGroup (Fin 2) ℝ)} (hV : V ∈ 𝓝 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ (T₀ : ℝ) (n : ℕ) (cell : X → Fin n),
      ∀ x T, T₀ ≤ T → cell (φ T x) = cell x →
        ∃ (g H : Matrix.SpecialLinearGroup (Fin 2) ℝ) (P : ℝ),
          π g = x ∧ 0 < P ∧ |P - T| < ε ∧ φ P (π (g * H)) = π (g * H) ∧
          ∀ t ∈ Icc 0 T, frameTranslation (-t) * H * frameTranslation t ∈ V := by
  classical
  obtain ⟨W, hW, T₀, hclose⟩ := frame_close_uniform hV hε
  let G := Matrix.SpecialLinearGroup (Fin 2) ℝ
  have hlocal (k : B) := exists_open_mul_inv_mem hW k.val
  choose U hUo hUk hUW using hlocal
  have hBU : B ⊆ ⋃ k : B, U k := fun k hk ↦ Set.mem_iUnion.mpr ⟨⟨k, hk⟩, hUk _⟩
  obtain ⟨E, hE⟩ := hB.elim_finite_subcover U hUo hBU
  choose g hg hπg using hcover
  have hlabel (x : X) : ∃ k : E, g x ∈ U k.val := by
    have hx := hE (hg x)
    simp only [mem_iUnion] at hx
    obtain ⟨i, hi, hxi⟩ := hx
    exact ⟨⟨i, hi⟩, hxi⟩
  choose label hlabel using hlabel
  let e := Fintype.equivFin E
  refine ⟨T₀, Fintype.card E, e ∘ label, ?_⟩
  intro x T hT hcell
  have heq : label (φ T x) = label x := e.injective hcell
  have hx : π (g x * frameTranslation T) = π (g (φ T x)) := by rw [← hφ, hπg, hπg]
  obtain ⟨γ, hγ⟩ := (hπ _ _).mp hx
  let k := (g (φ T x))⁻¹ * g x
  have hk : k ∈ W := hUW (label x) _ (heq ▸ hlabel (φ T x)) _ (hlabel x)
  obtain ⟨H, P, hP, hPT, hclose_eq, hshadow⟩ := hclose T hT k hk
  refine ⟨g x, H, P, hπg x, hP, hPT, ?_, hshadow⟩
  rw [hφ]
  apply (hπ _ _).mpr
  refine ⟨γ, ?_⟩
  calc
    _ = g x * (H * frameTranslation P) := by rw [mul_assoc]
    _ = (g x * frameTranslation T) * (k * H) := by rw [← hclose_eq]; simp only [mul_assoc]
    _ = γ.val * (g x * H) := by rw [hγ]; simp [k, mul_assoc]

/-- Continuity on compact quotient representatives controls the effect of a
small right multiplication uniformly on all representatives. -/
theorem uniform_right_multiplication_of_compact_representatives
    {G X : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {Γ : Subgroup G}
    (π : G → X) (F : X → ℝ) (hF : Continuous (F ∘ π))
    (hπ : ∀ g h, π g = π h ↔ ∃ γ : Γ, g = γ.val * h)
    {B : Set G} (hB : IsCompact B) (hcover : ∀ x, ∃ g ∈ B, π g = x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ W ∈ 𝓝 (1 : G), ∀ (g : G), ∀ w ∈ W, |F (π (g * w)) - F (π g)| < ε := by
  classical
  let h (p : G × G) := F (π (p.1 * p.2)) - F (π p.1)
  have hh : Continuous h := (hF.comp continuous_mul).sub (hF.comp continuous_fst)
  have hlocal (k : B) : ∃ (U W : Set G), IsOpen U ∧ k.val ∈ U ∧ W ∈ 𝓝 1 ∧
      ∀ g ∈ U, ∀ w ∈ W, |F (π (g * w)) - F (π g)| < ε := by
    have hk : h (k.val, 1) = 0 := by simp [h]
    have hball : Metric.ball (0 : ℝ) ε ∈ 𝓝 (h (k.val, 1)) := by rw [hk]; exact Metric.ball_mem_nhds _ hε
    have hin := hh.continuousAt.preimage_mem_nhds hball
    rw [nhds_prod_eq] at hin
    obtain ⟨U, hU, W, hW, hsub⟩ := Filter.mem_prod_iff.mp hin
    obtain ⟨U', hU', hU'o, hk'⟩ := mem_nhds_iff.mp hU
    exact ⟨U', W, hU'o, hk', hW, fun g hg w hw ↦ by
      simpa [h, Metric.mem_ball, Real.dist_eq] using hsub (Set.mk_mem_prod (hU' hg) hw)⟩
  choose U W hUo hUk hWk hUW using hlocal
  have hBU : B ⊆ ⋃ k : B, U k := fun k hk ↦ Set.mem_iUnion.mpr ⟨⟨k, hk⟩, hUk _⟩
  obtain ⟨E, hE⟩ := hB.elim_finite_subcover U hUo hBU
  refine ⟨⋂ k ∈ E, W k, (Filter.biInter_mem E.finite_toSet).mpr (fun k _ ↦ hWk k), ?_⟩
  intro g w hw
  obtain ⟨k, hk, hkg⟩ := hcover (π g)
  have hkU := hE hk
  simp only [mem_iUnion] at hkU
  simp only [mem_iInter] at hw
  obtain ⟨i, hi, hki⟩ := hkU
  obtain ⟨γ, hγ⟩ := (hπ _ _).mp hkg
  have he : π (k * w) = π (g * w) := (hπ _ _).mpr ⟨γ, by rw [hγ, mul_assoc]⟩
  simpa only [hkg, he] using hUW i k hki w (hw i hi)

/-- Periodic-orbit integral lower bounds transfer to sufficiently long
returns to a common member of a finite partition of the quotient. -/
theorem long_return_lower_bound_of_periodic_integrals {X : Type*}
    [TopologicalSpace X] [CompactSpace X]
    {Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ)}
    (π : Matrix.SpecialLinearGroup (Fin 2) ℝ → X) (φ : ℝ → X → X)
    (hφ : ∀ g t, φ t (π g) = π (g * frameTranslation t))
    (hφc : Continuous (Function.uncurry φ))
    (hπ : ∀ g h, π g = π h ↔ ∃ γ : Γ, g = γ.val * h)
    {B : Set (Matrix.SpecialLinearGroup (Fin 2) ℝ)} (hB : IsCompact B)
    (hcover : ∀ x, ∃ g ∈ B, π g = x) (F : X → ℝ) (hF : Continuous F)
    (hFπ : Continuous (F ∘ π))
    (hper : ∀ x P, 0 < P → φ P x = x → 0 ≤ ∫ t in (0 : ℝ)..P, F (φ t x))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (L : ℝ) (_ : 0 < L) (n : ℕ) (cell : X → Fin n), ∀ x T,
      L ≤ T → cell (φ T x) = cell x → -ε * T ≤ ∫ t in (0 : ℝ)..T, F (φ t x) := by
  obtain ⟨M, hM⟩ := (isCompact_univ.image hF.abs).bddAbove
  let C := max M 1
  have hC : 0 < C := zero_lt_one.trans_le (le_max_right _ _)
  have hFC (x : X) : |F x| ≤ C := (hM (Set.mem_image_of_mem _ (Set.mem_univ x))).trans (le_max_left _ _)
  obtain ⟨V, hV, hsmall⟩ := uniform_right_multiplication_of_compact_representatives π F hFπ
    hπ hB hcover (show 0 < ε / 2 by positivity)
  obtain ⟨T₀, n, cell, hclose⟩ := close_returns_of_compact_frame_representatives π φ hφ hπ hB hcover
    hV (show 0 < ε / (2 * C) by positivity)
  refine ⟨max T₀ 1, zero_lt_one.trans_le (le_max_right _ _), n, cell, ?_⟩
  intro x T hT hcell
  obtain ⟨g, H, P, hg, hP, hPerr, hperiod, hshadow⟩ :=
    hclose x T ((le_max_left _ _).trans hT) hcell
  let y := π (g * H)
  have hT1 : 1 ≤ T := (le_max_right _ _).trans hT
  have hy0 (t : ℝ) :
      (g * frameTranslation t) * (frameTranslation (-t) * H * frameTranslation t) =
        (g * H) * frameTranslation t := by
    have h := frameTranslation_mul t (-t)
    rw [add_neg_cancel, frameTranslation_zero] at h
    simp only [mul_assoc, ← mul_assoc (frameTranslation t), ← h, one_mul]
  have hpoint (t : ℝ) (ht : t ∈ Icc 0 T) : F (φ t y) - ε / 2 ≤ F (φ t x) := by
    have h := hsmall (g * frameTranslation t) _ (hshadow t ht)
    rw [hy0, ← hφ, ← hφ, hg] at h
    have hp := (abs_lt.mp h).2
    change F (φ t y) - ε / 2 ≤ F (φ t x)
    linarith
  have hcont (x : X) : Continuous (fun t ↦ F (φ t x)) :=
    hF.comp (hφc.comp (continuous_id.prodMk continuous_const))
  have hInt := intervalIntegral.integral_mono_on (zero_le_one.trans hT1)
    (((hcont y).sub continuous_const).intervalIntegrable (μ := MeasureTheory.volume) _ _) ((hcont x).intervalIntegrable _ _) hpoint
  change (∫ t in (0 : ℝ)..T, F (φ t y) - ε / 2) ≤ _ at hInt
  rw [intervalIntegral.integral_sub ((hcont y).intervalIntegrable _ _) intervalIntegrable_const,
    intervalIntegral.integral_const, sub_zero, smul_eq_mul] at hInt
  have hEnd := intervalIntegral.norm_integral_le_of_norm_le_const (a := P) (b := T)
    (C := C) (f := fun t ↦ F (φ t y)) (fun t _ ↦ by simpa [Real.norm_eq_abs] using hFC (φ t y))
  rw [abs_sub_comm T P] at hEnd
  have hEnd' : -(ε / 2) ≤ ∫ t in P..T, F (φ t y) := by
    have hEP := mul_lt_mul_of_pos_left hPerr hC
    have hC0 : 2 * C ≠ 0 := by positivity
    rw [show C * (ε / (2 * C)) = ε / 2 by field_simp] at hEP
    have := (neg_abs_le (∫ t in P..T, F (φ t y)))
    rw [Real.norm_eq_abs] at hEnd
    linarith
  have hsum := intervalIntegral.integral_add_adjacent_intervals
    ((hcont y).intervalIntegrable (μ := MeasureTheory.volume) 0 P) ((hcont y).intervalIntegrable P T)
  have hn := hper y P hP hperiod
  nlinarith only [hInt, hsum, hn, hEnd', mul_nonneg hε.le (sub_nonneg.mpr hT1)]

end

end Grassmannian.Surfaces.ClosingMatrix
