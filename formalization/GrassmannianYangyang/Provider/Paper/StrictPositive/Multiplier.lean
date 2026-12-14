module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Paper.AnalyticRules
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Pullback
import TauCeti.Analysis.Distribution.SmulLeft
import TauCeti.Analysis.Distribution.TestFunction.SmulLeft
import TauCeti.Analysis.Normed.Module.Cone

/-!
# Analytic multiplier invariance of `analyticWaveFront`

Proves Step 2 of `GE-S3-positive`: if `a : E → ℝ` is smooth on `Ω` and real-analytic at `p ∈ Ω`,
then multiplying `u : 𝓓'(Ω, ℂ)` by `a` preserves `IsAnalyticDirection u p ξ`. Consequently, if `a`
is real-analytic and nowhere zero on `Ω`, then
`analyticWaveFront (Distribution.smulLeftCLMOfContDiffOn ha u) = analyticWaveFront u`.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace TestFunction Distribution MeasureTheory
open scoped Distributions ContDiff Topology InnerProduct RealInnerProductSpace

namespace GrassmannianYangyang.Provider.StrictPositive

open GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- `compCLMOfOpenPartialHomeomorph` along `OpenPartialHomeomorph.refl E` equals `restrictCLM`. -/
private theorem compCLM_refl_eq_restrict {U Ω : Opens E} (_hU : U ≤ Ω)
    (he : ContDiffOn ℝ (⊤ : ℕ∞) (OpenPartialHomeomorph.refl E)
      (OpenPartialHomeomorph.refl E).source)
    (he' : ContDiffOn ℝ (⊤ : ℕ∞) (OpenPartialHomeomorph.refl E).symm
      (OpenPartialHomeomorph.refl E).target)
    (hUs : (U : Set E) ⊆ (OpenPartialHomeomorph.refl E).source)
    (hUΩ : MapsTo (OpenPartialHomeomorph.refl E) U Ω)
    (T : 𝓓'(Ω, ℂ)) :
    compCLMOfOpenPartialHomeomorph (OpenPartialHomeomorph.refl E)
      he he' hUs hUΩ T =
      (restrictCLM T : 𝓓'(U, ℂ)) := by
  ext φ
  rw [compCLMOfOpenPartialHomeomorph_apply, restrictCLM_apply]
  congr 1
  ext x
  rw [TestFunction.pushforwardCLM_refl]

/-- `localFourier` of `smulLeftCLMOfContDiffOn ha T` at `φ` equals `localFourier` of `T` at
`smulLeftCLMOfContDiffOn ha φ`. -/
private theorem localFourier_smulLeftCLMOfContDiffOn {Ω : Opens E} {a : E → ℝ}
    (ha : ContDiffOn ℝ (⊤ : ℕ∞) a Ω) (T : 𝓓'(Ω, ℂ)) (φ : 𝓓(Ω, ℂ)) (η : E) :
    (Distribution.smulLeftCLMOfContDiffOn ha T).localFourier φ η =
      T.localFourier (TestFunction.smulLeftCLMOfContDiffOn ha φ) η := by
  simp only [Distribution.localFourier_def, Distribution.complexPairing_smulLeftCLMOfContDiffOn]
  congr 1
  ext x
  simp [TestFunction.smulLeftCLMOfContDiffOn_apply, Complex.real_smul]
  ring

/-- `restrictCLM` commutes with `smulLeftCLMOfContDiffOn`. -/
private theorem restrictCLM_smulLeftCLMOfContDiffOn {U Ω : Opens E} (hU : U ≤ Ω)
    {a : E → ℝ} (ha : ContDiffOn ℝ (⊤ : ℕ∞) a Ω) (T : 𝓓'(Ω, ℂ)) :
    (restrictCLM (Distribution.smulLeftCLMOfContDiffOn ha T) : 𝓓'(U, ℂ)) =
      Distribution.smulLeftCLMOfContDiffOn (ha.mono hU) (restrictCLM T) := by
  ext φ
  rw [restrictCLM_apply, Distribution.smulLeftCLMOfContDiffOn_apply,
    Distribution.smulLeftCLMOfContDiffOn_apply, restrictCLM_apply]
  congr 1
  ext x
  simp [TestFunction.smulLeftCLMOfContDiffOn_apply, TestFunction.monoCLM_apply, hU]

/-- Off-cone nonstationary phase bound for `phaseIntegral id (a • φ) ζ η` using a constant
reciprocal amplitude `g = ‖(ζ, η)‖ / ‖ζ - η‖`. -/
private theorem phaseIntegral_id_smul_bound [MeasurableSpace E] [BorelSpace E]
    {V : Opens E} {a : E → ℝ} (ha : ContDiffOn ℝ ∞ a V)
    {K : Compacts E} (hKV : (K : Set E) ⊆ V)
    {Ca : ℝ} (hCa : 1 ≤ Ca)
    (ha_b : ∀ x ∈ V, ∀ j : ℕ, ‖iteratedFDeriv ℝ j a x‖ ≤ Ca * Ca ^ j * j.factorial)
    {φ : 𝓓(V, ℂ)} (hφK : tsupport φ ⊆ K)
    {c : ℝ} (hc : 0 < c) {M R : ℝ} (hM : 0 ≤ M) (hR : 1 ≤ R)
    {q : ℕ} (hq : 2 * max Ca (max 1 (2 / c)) * q ≤ R)
    (hφ : ∀ j ≤ q, ∀ x, ‖iteratedFDeriv ℝ j (φ : E → ℂ) x‖ ≤ M * R ^ j)
    {ζ η : E} (hsep : c * (‖η‖ + ‖ζ‖) ≤ ‖ζ - η‖) :
    (1 + ‖(ζ, η)‖) ^ q *
      ‖phaseIntegral id (TestFunction.smulLeftCLMOfContDiffOn ha φ) ζ η‖ ≤
      (2 * Ca * M) * volume.real (K : Set E) *
        (2 * (1 + max 1 (2 / c) * (2 * max 1 (2 / c))) * R) ^ q := by
  let ψ : 𝓓(V, ℂ) := TestFunction.smulLeftCLMOfContDiffOn ha φ
  have hψ_eq : (ψ : E → ℂ) = fun y ↦ a y • φ y := by
    ext y
    exact TestFunction.smulLeftCLMOfContDiffOn_apply ha φ y
  have hψK : tsupport ψ ⊆ K := by
    refine Subset.trans ?_ hφK
    rw [hψ_eq]
    exact tsupport_smul_subset_right (f := a) (g := (φ : E → ℂ))
  have hCg : 0 ≤ max 1 (2 / c) := by positivity
  have hCa_le : Ca ≤ max Ca (max 1 (2 / c)) := le_max_left _ _
  have hCg_le : max 1 (2 / c) ≤ max Ca (max 1 (2 / c)) := le_max_right _ _
  have hψ_deriv : ∀ n ≤ q, ∀ x, ‖iteratedFDeriv ℝ n (ψ : E → ℂ) x‖ ≤ (2 * Ca * M) * R ^ n := by
    intro n hn x
    by_cases hx : x ∈ V
    · rw [hψ_eq]
      have hn' : 2 * Ca * n ≤ R := by
        have h1 : (n : ℝ) ≤ (q : ℝ) := by exact_mod_cast hn
        nlinarith [mul_le_mul_of_nonneg_right hCa_le (Nat.cast_nonneg (α := ℝ) q)]
      have hw := weighted_smul V.isOpen ha φ (zero_le_one.trans hCa) hM
        (zero_le_one.trans hR) hx (ha_b x hx) hn' (fun j hj ↦ hφ j (hj.trans hn) x)
      linarith
    · have hnot : x ∉ tsupport (ψ : E → ℂ) := fun h ↦ hx (hKV (hψK h))
      have hzero : iteratedFDeriv ℝ n (ψ : E → ℂ) x = 0 :=
        image_eq_zero_of_notMem_tsupport (fun h ↦ hnot (tsupport_iteratedFDeriv_subset n h))
      rw [hzero, norm_zero]
      positivity
  by_cases hdiff : ζ - η = 0
  · have hnorm0 : ‖η‖ + ‖ζ‖ = 0 := by
      rw [hdiff, norm_zero] at hsep
      nlinarith [norm_nonneg η, norm_nonneg ζ]
    have hη0 : η = 0 := norm_eq_zero.mp (by linarith [norm_nonneg η, norm_nonneg ζ])
    have hζ0 : ζ = 0 := norm_eq_zero.mp (by linarith [norm_nonneg η, norm_nonneg ζ])
    have hpair0 : ‖(ζ, η)‖ = 0 := by simp [hζ0, hη0]
    rw [hpair0, add_zero, one_pow, one_mul]
    have hle := phaseIntegral_le id hψK (B := 2 * Ca * M) (fun x ↦ by
      simpa [norm_iteratedFDeriv_zero] using hψ_deriv 0 (Nat.zero_le q) x) ζ η
    refine hle.trans ?_
    have hbase : 1 ≤ 2 * (1 + max 1 (2 / c) * (2 * max 1 (2 / c))) * R := by
      have h1 : 1 ≤ 2 * (1 + max 1 (2 / c) * (2 * max 1 (2 / c))) := by
        nlinarith [le_max_left (1 : ℝ) (2 / c)]
      exact one_le_mul_of_one_le_of_one_le h1 hR
    exact le_mul_of_one_le_right (mul_nonneg (by positivity) measureReal_nonneg)
      (one_le_pow₀ hbase)
  · have hpos : 0 < ‖ζ - η‖ := norm_pos_iff.mpr hdiff
    let v : E := ‖ζ - η‖⁻¹ • (ζ - η)
    let g_val : ℝ := ‖(ζ, η)‖ / ‖ζ - η‖
    let g : E → ℝ := fun _ ↦ g_val
    have hv_norm : ‖v‖ = 1 := by
      simp [v, norm_smul, inv_mul_cancel₀ hpos.ne']
    have hg_le : g_val ≤ max 1 (2 / c) := by
      refine le_trans ?_ (le_max_right 1 (2 / c))
      rw [div_le_div_iff₀ hpos hc]
      have hpair_le : ‖(ζ, η)‖ ≤ ‖η‖ + ‖ζ‖ := by
        rw [Prod.norm_def]
        exact max_le (le_add_of_nonneg_left (norm_nonneg η))
          (le_add_of_nonneg_right (norm_nonneg ζ))
      nlinarith [norm_nonneg η, norm_nonneg ζ]
    have hg_nonneg : 0 ≤ g_val := by positivity
    have hslope (x : E) : phaseSlope id v (x, ζ, η) * g x = ‖(ζ, η)‖ := by
      simp only [phaseSlope, fderiv_id, ContinuousLinearMap.id_apply, ← inner_sub_right, v, g,
        g_val]
      rw [inner_smul_left, RCLike.conj_to_real, real_inner_self_eq_norm_sq, sq]
      field_simp [hpos.ne']
    have hq_g : 2 * max 1 (2 / c) * q ≤ R := by
      nlinarith [mul_le_mul_of_nonneg_right hCg_le (Nat.cast_nonneg (α := ℝ) q)]
    refine phase_bound_of_scaled_cutoff contDiff_id contDiff_const hCg (by positivity) hR
      (hv_norm.le.trans (le_max_left 1 (2 / c))) hψK (fun x _ ↦ ⟨hslope x, fun j ↦ ?_⟩)
      hq_g hψ_deriv
    cases j with
    | zero =>
      simp only [norm_iteratedFDeriv_zero, pow_zero, mul_one, Nat.factorial_zero, Nat.cast_one,
        Real.norm_eq_abs]
      change |g_val| ≤ max 1 (2 / c)
      rwa [abs_of_nonneg hg_nonneg]
    | succ k =>
      simp only [iteratedFDeriv_const_of_ne (Nat.succ_ne_zero k), Pi.zero_apply, norm_zero]
      positivity

/-- Uniform bound on `phaseIntegral id (a • φ)` from pointwise bounds on `a` and `φ`. -/
private theorem phaseIntegral_id_smul_unif_bound [MeasurableSpace E] [BorelSpace E]
    {V : Opens E} {a : E → ℝ} (ha : ContDiffOn ℝ ∞ a V)
    {K : Compacts E} (hKV : (K : Set E) ⊆ V) {Ca M₀ : ℝ} (hCa : 1 ≤ Ca)
    (hVa : ∀ x ∈ V, ∀ j : ℕ, ‖iteratedFDeriv ℝ j a x‖ ≤ Ca * Ca ^ j * j.factorial)
    {φ : 𝓓(V, ℂ)} (hφK : tsupport φ ⊆ K) (hM₀ : 0 ≤ M₀)
    (hφ0 : ∀ x, ‖iteratedFDeriv ℝ 0 (φ : E → ℂ) x‖ ≤ M₀) (ζ η : E) :
    ‖phaseIntegral id (TestFunction.smulLeftCLMOfContDiffOn ha φ) ζ η‖ ≤
      (Ca * M₀) * volume.real (K : Set E) := by
  refine phaseIntegral_le id (K := K) ?_ (fun x ↦ ?_) ζ η
  · refine Subset.trans ?_ hφK
    have hψ_eq : (TestFunction.smulLeftCLMOfContDiffOn ha φ : E → ℂ) = fun y ↦ a y • φ y := by
      ext y; exact TestFunction.smulLeftCLMOfContDiffOn_apply ha φ y
    rw [hψ_eq]
    exact tsupport_smul_subset_right (f := a) (g := (φ : E → ℂ))
  · by_cases hx : x ∈ V
    · rw [TestFunction.smulLeftCLMOfContDiffOn_apply, norm_smul]
      have ha0 : ‖a x‖ ≤ Ca := by simpa [norm_iteratedFDeriv_zero] using hVa x hx 0
      have hφx : ‖φ x‖ ≤ M₀ := by simpa [norm_iteratedFDeriv_zero] using hφ0 x
      exact mul_le_mul ha0 hφx (norm_nonneg _) (zero_le_one.trans hCa)
    · have h0 : φ x = 0 := image_eq_zero_of_notMem_tsupport (fun h ↦ hx (hKV (hφK h)))
      rw [TestFunction.smulLeftCLMOfContDiffOn_apply, h0, smul_zero, norm_zero]
      positivity

/-- Multiplying a distribution by a smooth function that is real-analytic at `p` preserves
`IsAnalyticDirection u p ξ`. -/
theorem isAnalyticDirection_smulLeft [MeasurableSpace E] [BorelSpace E]
    {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {a : E → ℝ} (ha : ContDiffOn ℝ ∞ a Ω)
    {p ξ : E} (hp : p ∈ Ω) (ha_an : AnalyticAt ℝ a p)
    (h : IsAnalyticDirection u p ξ) :
    IsAnalyticDirection (Distribution.smulLeftCLMOfContDiffOn ha u) p ξ := by
  let q := Module.finrank ℝ E + 1
  obtain ⟨W, v, χ, hW, hpW, hχ, hr, ⟨A, k, hA, hb⟩, Γ, ho, hξ, hc, F, hF, hd⟩ :=
    h.exists_shifted_witness q
  obtain ⟨Γ', ho', hξ', hc', c, hc₀, hsep⟩ :=
    IsOpen.exists_cone_mul_add_le_norm_sub ho hc hξ (ContinuousLinearEquiv.refl ℝ E)
  obtain ⟨Ca, hCa, hCa_ev⟩ := factorial_bound_of_analyticAt ha_an
  obtain ⟨V₀, hV₀, hVo, hpV⟩ := mem_nhds_iff.mp
    (inter_mem (inter_mem (Ω.isOpen.mem_nhds hp) (W.isOpen.mem_nhds hpW))
      (inter_mem hχ hCa_ev))
  let V : Opens E := ⟨V₀, hVo⟩
  have hVΩ : V ≤ Ω := fun _ hx ↦ (hV₀ hx).1.1
  have hVW : V ≤ W := fun _ hx ↦ (hV₀ hx).1.2
  have hVχ : ∀ x ∈ V, χ x = 1 := fun _ hx ↦ (hV₀ hx).2.1
  have hVa : ∀ x ∈ V, ∀ j : ℕ, ‖iteratedFDeriv ℝ j a x‖ ≤ Ca * Ca ^ j * j.factorial :=
    fun _ hx ↦ (hV₀ hx).2.2
  let T : 𝓓'(Ω, ℂ) := Distribution.smulLeftCLMOfContDiffOn ha u
  have hres (n : ℕ) : (restrictCLM (v n) : 𝓓'(V, ℂ)) = restrictCLM u := by
    ext φ
    have h1 := congrArg (fun S : 𝓓'(W, ℂ) ↦ S (monoCLM ℝ φ : 𝓓(W, ℝ))) (hr n)
    simp only [restrictCLM_apply] at h1 ⊢
    have hmono : (monoCLM ℝ (monoCLM ℝ φ : 𝓓(W, ℝ)) : 𝓓(Ω, ℝ)) = (monoCLM ℝ φ : 𝓓(Ω, ℝ)) := by
      ext x
      simp [TestFunction.monoCLM_apply, hVΩ, hVW, hW]
    rwa [hmono] at h1
  have he_id : ContDiffOn ℝ (⊤ : ℕ∞) (OpenPartialHomeomorph.refl E)
      (OpenPartialHomeomorph.refl E).source := contDiffOn_id
  have he'_id : ContDiffOn ℝ (⊤ : ℕ∞) (OpenPartialHomeomorph.refl E).symm
      (OpenPartialHomeomorph.refl E).target := contDiffOn_id
  have hVs_id : (V : Set E) ⊆ (OpenPartialHomeomorph.refl E).source := subset_univ _
  have hVΩ_id : MapsTo (OpenPartialHomeomorph.refl E) V Ω := fun _ hx ↦ hVΩ hx
  obtain ⟨ι, w, κ, hw, hex⟩ := exists_lattice_expansion (e := OpenPartialHomeomorph.refl E)
    (he := he_id) (he' := he'_id) (hU := hVs_id) (hUΩ := hVΩ_id) χ hVχ
  obtain ⟨s, hsK, hsw⟩ := exists_weighted_cutoffs (Ω := V) hpV (V.isOpen.mem_nhds hpV)
  let ψ (N : ℕ) : 𝓓(V, ℂ) := TestFunction.smulLeftCLMOfContDiffOn (ha.mono hVΩ) (s.φ N)
  obtain ⟨M₀, hM₀, hM₀_b⟩ := s.bounded 0
  have hm_unif (N : ℕ) (ζ η : E) :
      ‖phaseIntegral id (ψ N) ζ η‖ ≤ (Ca * M₀) * volume.real (s.K : Set E) :=
    phaseIntegral_id_smul_unif_bound (ha.mono hVΩ) hsK hCa hVa (s.support N) hM₀
      (hM₀_b N 0 le_rfl) ζ η
  let Cmax := max Ca (max 1 (2 / c))
  obtain ⟨D₀, hD₀, hD₀_s⟩ := CutoffSequence.Weighted.scaled hsw (by positivity : 0 ≤ Cmax) (q + k)
  let P₀ := 2 * (1 + max 1 (2 / c) * (2 * max 1 (2 / c))) * D₀
  obtain ⟨B, hB, hB_shift⟩ := analytic_growth_shift (q + k)
    (mul_nonneg (by positivity : 0 ≤ 2 * Ca * D₀)
      (measureReal_nonneg (μ := volume) (s := (s.K : Set E)))) (by positivity : 0 ≤ P₀)
  have hphase_sep : ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ', ∀ ζ : E, (ζ ∉ Γ ∨ ‖ζ‖ < c * ‖η‖) →
      (1 + ‖(ζ, η)‖) ^ (N + (q + k)) * ‖phaseIntegral id (ψ N) ζ η‖ ≤ B * (B * N) ^ N := by
    intro N hN η hη ζ hζ
    have hDN : 1 ≤ D₀ * N := one_le_mul_of_one_le_of_one_le hD₀ (by exact_mod_cast hN)
    have hbd := phaseIntegral_id_smul_bound (ha.mono hVΩ) hsK hCa hVa (s.support N) hc₀
      (zero_le_one.trans hD₀) hDN (hD₀_s N hN).1 (hD₀_s N hN).2 (by simpa using hsep η hη ζ hζ)
    refine hbd.trans (le_trans ?_ (hB_shift N hN))
    have hmul_eq : 2 * (1 + max 1 (2 / c) * (2 * max 1 (2 / c))) * (D₀ * N) = P₀ * N := by
      simp only [P₀]; ring
    rw [hmul_eq]
    have hN_le : (N : ℝ) ≤ (N : ℝ) + (q + k : ℕ) := le_add_of_nonneg_right (Nat.cast_nonneg _)
    gcongr
  let afn := fun (N : ℕ) ↦ phaseIntegral id (ψ N)
  let bfn := fun (N : ℕ) ↦ (v (N + q)).localFourier χ
  obtain ⟨D, hD, hD_est⟩ := conic_product_estimate (a := afn) (b := bfn) (Γ := Γ) (Γ' := Γ')
    (q := q) hc₀ hA (zero_le_one.trans hB)
    (mul_nonneg (by positivity : 0 ≤ Ca * M₀) measureReal_nonneg)
    (zero_le_one.trans hF) (fun N ↦ hb (N + q)) hm_unif hd hphase_sep
  have hsum (N : ℕ) (_ : 1 ≤ N) (η : E) (_ : η ∈ Γ') :
      HasSum (fun i ↦ (κ * afn N (w i) η) • bfn N (w i))
        ((restrictCLM T : 𝓓'(V, ℂ)).localFourier (s.φ N) η) := by
    have hh := hex (v (N + q)) (ψ N) η
    rw [compCLM_refl_eq_restrict hVΩ he_id he'_id hVs_id hVΩ_id, hres (N + q)] at hh
    have hloc : (restrictCLM T : 𝓓'(V, ℂ)).localFourier (s.φ N) η =
        (restrictCLM u : 𝓓'(V, ℂ)).localFourier (ψ N) η := by
      rw [restrictCLM_smulLeftCLMOfContDiffOn hVΩ ha u, localFourier_smulLeftCLMOfContDiffOn]
    rwa [hloc]
  obtain ⟨C, hC, hfinal⟩ := analytic_bound_of_hasSum w hw hD hD_est hsum
  exact ((hasAnalyticCutoffs_of_localFourier s ho' hξ' hc' hC hfinal).of_restrict
    hVΩ).isAnalyticDirection hp

/-- Multiplying by a nowhere-vanishing real-analytic function leaves `analyticWaveFront`
unchanged. -/
theorem analyticWaveFront_smulLeft_eq [MeasurableSpace E] [BorelSpace E]
    {Ω : Opens E} (u : 𝓓'(Ω, ℂ)) {a : E → ℝ}
    (ha_an : AnalyticOnNhd ℝ a Ω) (ha_ne : ∀ x ∈ Ω, a x ≠ 0) :
    analyticWaveFront (Distribution.smulLeftCLMOfContDiffOn
      (ha_an.contDiffOn_of_completeSpace (n := ∞)) u) = analyticWaveFront u := by
  have ha_cd : ContDiffOn ℝ ∞ a Ω := ha_an.contDiffOn_of_completeSpace
  have hinv_an : AnalyticOnNhd ℝ (fun x ↦ (a x)⁻¹) Ω :=
    fun x hx ↦ (ha_an x hx).inv (ha_ne x hx)
  have hinv_cd : ContDiffOn ℝ ∞ (fun x ↦ (a x)⁻¹) Ω := hinv_an.contDiffOn_of_completeSpace
  have hcancel : Distribution.smulLeftCLMOfContDiffOn hinv_cd
      (Distribution.smulLeftCLMOfContDiffOn ha_cd u) = u := by
    ext φ
    rw [Distribution.smulLeftCLMOfContDiffOn_apply, Distribution.smulLeftCLMOfContDiffOn_apply]
    congr 1
    ext x
    by_cases hx : x ∈ Ω
    · simp only [TestFunction.smulLeftCLMOfContDiffOn_apply, smul_eq_mul, ← mul_assoc,
        mul_inv_cancel₀ (ha_ne x hx), one_mul]
    · have h0 : φ x = 0 :=
        image_eq_zero_of_notMem_tsupport (fun h ↦ hx (φ.tsupport_subset h))
      simp [TestFunction.smulLeftCLMOfContDiffOn_apply, h0]
  ext ⟨p, ξ⟩
  by_cases hp : p ∈ Ω
  · by_cases hξ : ξ = 0
    · subst hξ
      have h1 : (p, (0 : E)) ∉ analyticWaveFront
          (Distribution.smulLeftCLMOfContDiffOn ha_cd u) := fun h ↦ h.2.1 rfl
      have h2 : (p, (0 : E)) ∉ analyticWaveFront u := fun h ↦ h.2.1 rfl
      simp [h1, h2]
    · have hr1 := (GrassmannianYangyang.analyticRules
        (Distribution.smulLeftCLMOfContDiffOn ha_cd u)).1.1 p ξ hp hξ
      have hr2 := (GrassmannianYangyang.analyticRules u).1.1 p ξ hp hξ
      constructor
      · intro hmem
        by_contra hnot
        exact (hr1.mpr (isAnalyticDirection_smulLeft ha_cd hp (ha_an p hp) (hr2.mp hnot))) hmem
      · intro hmem
        by_contra hnot
        have hdir := isAnalyticDirection_smulLeft hinv_cd hp (hinv_an p hp) (hr1.mp hnot)
        rw [hcancel] at hdir
        exact (hr2.mpr hdir) hmem
  · have h1 : (p, ξ) ∉ analyticWaveFront (Distribution.smulLeftCLMOfContDiffOn ha_cd u) :=
      fun h ↦ hp h.1
    have h2 : (p, ξ) ∉ analyticWaveFront u := fun h ↦ hp h.1
    simp [h1, h2]

end GrassmannianYangyang.Provider.StrictPositive
