import Decay
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-! The analytic angular phase on an interval. Construct the compactly supported
transformed amplitude and identify its Fourier integral with the original integral. -/

open Filter Set MeasureTheory
open scoped Topology FourierTransform ContDiff

namespace PhasePrototype
noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y]

def slope (p : E × ℝ → ℝ) (z : E × ℝ) := fderiv ℝ p z (0,1)

omit [CompleteSpace E] in
private theorem jac_inv {p : E × ℝ → ℝ} {I : E × ℝ → E × ℝ} {w : E × ℝ}
    (hp : AnalyticAt ℝ p (I w)) (hi : AnalyticAt ℝ I w)
    (hr : ∀ᶠ y in 𝓝 w, change p (I y) = y) :
    jac I w = (slope p (I w))⁻¹ := by
  let L := (ContinuousLinearMap.fst ℝ E ℝ).prod (fderiv ℝ p (I w))
  have hd : HasFDerivAt (change p) L (I w) :=
    hasFDerivAt_fst.prodMk hp.differentiableAt.hasFDerivAt
  have he : ((L.comp (fderiv ℝ I w)) : E × ℝ →L[ℝ] E × ℝ) = ContinuousLinearMap.id ℝ _ :=
    ((hd.comp w hi.differentiableAt.hasFDerivAt).congr_of_eventuallyEq
      (show id =ᶠ[𝓝 w] change p ∘ I from hr.mono fun _ h ↦ h.symm)).unique (hasFDerivAt_id _)
  let v := fderiv ℝ I w (0,1)
  have h : (v.1, fderiv ℝ p (I w) v) = (0,1) := DFunLike.congr_fun he (0,1)
  obtain ⟨hv,hp'⟩ := Prod.mk.inj h
  have hj : jac I w = v.2 := by
    unfold jac
    rw [fderiv_comp w differentiableAt_snd hi.differentiableAt, hasFDerivAt_snd.fderiv]
    rfl
  have hv' : v = v.2 • ((0,1) : E × ℝ) := by ext <;> simp [hv]
  apply eq_inv_of_mul_eq_one_left
  rw [hj, slope, ← smul_eq_mul, ← map_smul, ← hv']
  exact hp'

def amplitude (p : E × ℝ → ℝ) (u : E) (J : Set ℝ) (A : ℝ → ℂ) (t : ℝ) :=
  let P := fun θ ↦ p (u,θ)
  let θ := Function.invFunOn P J t
  (P '' J).indicator (fun _ ↦ (slope p (u,θ))⁻¹ • A θ) t

omit [CompleteSpace E] in
private theorem amplitude_at {p : E × ℝ → ℝ} {u : E} {J : Set ℝ} {A : ℝ → ℂ}
    (hinj : InjOn (fun θ ↦ p (u,θ)) J) {θ : ℝ} (hθ : θ ∈ J) :
    amplitude p u J A (p (u,θ)) = (slope p (u,θ))⁻¹ • A θ := by
  unfold amplitude
  dsimp only
  rw [indicator_of_mem (mem_image_of_mem (fun θ ↦ p (u,θ)) hθ), hinj.leftInvOn_invFunOn hθ]

omit [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y] in
private theorem germ {p : E × ℝ → ℝ} {u : E} {J : Set ℝ} {R : E × ℝ → Y}
    {B : Y → ℂ} (ho : IsOpen J) (hinj : InjOn (fun θ ↦ p (u,θ)) J)
    {θ : ℝ} (hθ : θ ∈ J) (hp : AnalyticAt ℝ p (u,θ))
    {I : E × ℝ → E × ℝ} (hi : AnalyticAt ℝ I (u,p (u,θ))) (hl : I (u,p (u,θ)) = (u,θ))
    (hr : ∀ᶠ w in 𝓝 (u,p (u,θ)), change p (I w) = w) :
    amplitude p u J (fun s ↦ B (R (u,s))) =ᶠ[𝓝 (p (u,θ))]
      fun t ↦ jac I (u,t) • B (R (I (u,t))) := by
  have ht : Tendsto (fun t : ℝ ↦ (u,t)) (𝓝 (p (u,θ))) (𝓝 (u,p (u,θ))) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  have hit : Tendsto (fun t ↦ I (u,t)) (𝓝 (p (u,θ))) (𝓝 (u,θ)) :=
    by
      have ht' := hi.continuousAt.tendsto.comp ht
      rw [hl] at ht'
      exact ht'
  filter_upwards [hit.eventually hp.eventually_analyticAt, ht.eventually hi.eventually_analyticAt,
    ht.eventually hr.eventually_nhds, hit.snd_nhds.eventually (ho.eventually_mem hθ)] with t ha hb hc hd
  have he : ((I (u,t)).1, p (I (u,t))) = (u,t) := hc.self_of_nhds
  obtain ⟨h1,h2⟩ := Prod.mk.inj he
  have heq : (u, (I (u,t)).2) = I (u,t) := Prod.ext h1.symm rfl
  have hval := amplitude_at (A := fun s ↦ B (R (u,s))) hinj hd
  rw [heq, h2] at hval
  rw [hval, jac_inv ha hb hc]

omit [CompleteSpace E] in
private theorem supported {p : E × ℝ → ℝ} {u : E} {J : Set ℝ} {A : ℝ → ℂ}
    (hinj : InjOn (fun θ ↦ p (u,θ)) J) (hp : ContinuousOn (fun θ ↦ p (u,θ)) J)
    {L : Set ℝ} (hc : IsCompact L) (hs : L ⊆ J) (ha : ∀ θ ∈ J, A θ ≠ 0 → θ ∈ L) :
    tsupport (amplitude p u J A) ⊆ (fun θ ↦ p (u,θ)) '' L := by
  apply closure_minimal _ (hc.image_of_continuousOn
    (hp.mono hs)).isClosed
  intro t ht
  by_cases h : t ∈ (fun θ ↦ p (u,θ)) '' J
  · obtain ⟨θ,hθ,rfl⟩ := h
    refine ⟨θ, ha θ hθ ?_, rfl⟩
    intro hz
    apply ht
    rw [amplitude_at hinj hθ, hz, smul_zero]
  · apply False.elim
    apply ht
    unfold amplitude
    dsimp only
    rw [indicator_of_notMem h]

omit [CompleteSpace E] in
private theorem phase_deriv {p : E × ℝ → ℝ} {u : E} {θ : ℝ} (hp : AnalyticAt ℝ p (u,θ)) :
    HasDerivAt (fun t ↦ p (u,t)) (slope p (u,θ)) θ := by
  have h : HasDerivAt (fun s : ℝ ↦ (u,s)) ((0,1) : E × ℝ) θ :=
    (hasDerivAt_const θ u).prodMk (hasDerivAt_id θ)
  exact hp.differentiableAt.hasFDerivAt.comp_hasDerivAt θ h

omit [CompleteSpace E] in
theorem substitute {p : E × ℝ → ℝ} {u : E} {J : Set ℝ} (A : ℝ → ℂ)
    (ho : IsOpen J) (hinj : InjOn (fun θ ↦ p (u,θ)) J)
    (hp : ∀ θ ∈ J, AnalyticAt ℝ p (u,θ)) (hpos : ∀ θ ∈ J, 0 < slope p (u,θ))
    (ξ : ℝ) :
    𝓕 (amplitude p u J A) ξ =
      ∫ θ in J, Complex.exp (↑(-2 * Real.pi * p (u,θ) * ξ) * Complex.I) * A θ := by
  let P := fun θ ↦ p (u,θ)
  rw [Real.fourier_real_eq_integral_exp_smul,
    ← setIntegral_eq_integral_of_forall_compl_eq_zero (s := P '' J) ?_]
  · rw [integral_image_eq_integral_abs_deriv_smul (f' := fun θ ↦ slope p (u,θ))
      ho.measurableSet (fun θ hθ ↦ (phase_deriv (hp θ hθ)).hasDerivWithinAt) hinj]
    apply setIntegral_congr_fun ho.measurableSet
    intro θ hθ
    dsimp only [P]
    rw [abs_of_pos (hpos θ hθ), amplitude_at hinj hθ, smul_comm,
      smul_inv_smul₀ (hpos θ hθ).ne', smul_eq_mul]
  · intro t ht
    have hz : amplitude p u J A t = 0 := by
      unfold amplitude
      dsimp only
      rw [indicator_of_notMem ht]
    rw [hz, smul_zero]

variable [FiniteDimensional ℝ E]

/-- The smooth extension is a conclusion, including at boundary points of the image. -/
theorem phase_integral {p : E × ℝ → ℝ} {R : E × ℝ → Y} {K : Set (E × ℝ)}
    (hK : IsCompact K) (hp : AnalyticOnNhd ℝ p K) (hR : AnalyticOnNhd ℝ R K)
    (hpos : ∀ z ∈ K, 0 < slope p z) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (B : Y → ℂ), ContDiff ℝ ∞ B →
      ∀ M D : ℝ, 0 ≤ M → 1 ≤ D → ∀ n : ℕ,
      (∀ z ∈ K, ∀ j ≤ n, ‖iteratedFDeriv ℝ j B (R z)‖ ≤ M * (D*n) ^ j) →
      ∀ (u : E) (J : Set ℝ), IsOpen J → Convex ℝ J → (∀ θ ∈ J, (u,θ) ∈ K) →
      ∀ L : Set ℝ, IsCompact L → L ⊆ J → (∀ θ ∈ J, B (R (u,θ)) ≠ 0 → θ ∈ L) →
      ∀ freq : ℝ, |freq|^n *
        ‖∫ θ in J, Complex.exp (↑(freq * p (u,θ)) * Complex.I) * B (R (u,θ))‖ ≤
        2 * (C * M * ((2 * C * D * Real.exp 1) ^ n * n.factorial)) *
          volume.real (p '' K) := by
  have hn : ∀ z ∈ K, fderiv ℝ p z (0,1) ≠ 0 := fun z hz ↦ (hpos z hz).ne'
  obtain ⟨C,hc,h⟩ := phase_decay hK hp hR hn
  obtain ⟨_,_,hi⟩ := compact_phase hK hp hR hn
  refine ⟨C,hc,fun B hB M D hM hD n hjet u J ho hconv hj L hcomp hs hsrc freq ↦ ?_⟩
  let P := fun θ ↦ p (u,θ)
  let A := fun θ ↦ B (R (u,θ))
  let G := amplitude p u J A
  have hder (θ : ℝ) (hθ : θ ∈ J) : HasDerivAt P (slope p (u,θ)) θ :=
    phase_deriv (hp _ (hj θ hθ))
  have hp' : ContinuousOn P J := fun θ hθ ↦ (hder θ hθ).continuousAt.continuousWithinAt
  have hinj : InjOn P J := (strictMonoOn_of_deriv_pos hconv hp' (fun θ hθ ↦ by
    rw [(hder θ (interior_subset hθ)).deriv]
    exact hpos _ (hj θ (interior_subset hθ)))).injOn
  have hsub : tsupport G ⊆ P '' L := supported hinj hp' hcomp hs hsrc
  have him : tsupport G ⊆ p '' K := by
    intro t ht
    obtain ⟨θ,hθ,rfl⟩ := hsub ht
    exact ⟨(u,θ),hj θ (hs hθ),rfl⟩
  have hk := hK.image_of_continuousOn hp.continuousOn
  have hg : HasCompactSupport G := hk.of_isClosed_subset (isClosed_tsupport _) him
  have hsm : ContDiff ℝ ∞ G := by
    apply contDiff_iff_contDiffAt.mpr
    intro t
    by_cases ht : t ∈ tsupport G
    · obtain ⟨θ,hθ,rfl⟩ := hsub ht
      have hz := hj θ (hs hθ)
      obtain ⟨I,ha,hl,hr,-⟩ := hi _ hz
      let ev := ContinuousLinearMap.apply ℝ ℝ ((0,1) : E × ℝ)
      have hja : AnalyticAt ℝ (jac I) (change p (u,θ)) :=
        (ev.analyticAt _).comp (analyticAt_snd.comp ha).fderiv
      have hQ := (hR _ hz).comp_of_eq ha hl
      have hf : ContDiffAt ℝ ∞ (fun w ↦ jac I w • B (R (I w))) (u,P θ) :=
        hja.contDiffAt.smul (hB.contDiffAt.comp _ hQ.contDiffAt)
      have hslice : ContDiffAt ℝ ∞ (fun s ↦ jac I (u,s) • B (R (I (u,s)))) (P θ) :=
        hf.comp (f := fun s ↦ (u,s)) (P θ) (contDiffAt_const.prodMk contDiffAt_id)
      exact hslice.congr_of_eventuallyEq (germ ho hinj (hs hθ) (hp _ hz) ha hl hr)
    · apply (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq
      filter_upwards [(isClosed_tsupport G).isOpen_compl.mem_nhds ht] with x hx
      exact image_eq_zero_of_notMem_tsupport hx
  let ξ := -freq / (2 * Real.pi)
  have hξ : 2 * Real.pi * |ξ| = |freq| := by
    unfold ξ
    rw [abs_div, abs_neg, abs_of_pos (by positivity : 0 < 2 * Real.pi)]
    field_simp
  have hphase (θ : ℝ) : freq * p (u,θ) = -2 * Real.pi * p (u,θ) * ξ := by
    unfold ξ
    field_simp
  simp_rw [hphase]
  rw [← hξ, ← substitute A ho hinj (fun θ hθ ↦ hp _ (hj θ hθ)) (fun θ hθ ↦ hpos _ (hj θ hθ)) ξ]
  refine (h B hB M D hM hD n hjet G hsm hg ?_ ξ).trans ?_
  · intro t ht
    obtain ⟨θ,hθ,rfl⟩ := hsub ht
    have hz := hj θ (hs hθ)
    exact ⟨(u,θ),hz,rfl,fun I ha hl hr ↦ germ ho hinj (hs hθ) (hp _ hz) ha hl hr⟩
  · have := zero_le_one.trans hc
    have := zero_le_one.trans hD
    exact mul_le_mul_of_nonneg_left (measureReal_mono him hk.measure_lt_top.ne) (by positivity)

end
end PhasePrototype
#print axioms PhasePrototype.phase_integral

