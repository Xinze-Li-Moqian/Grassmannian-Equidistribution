module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.LatticeExpansion
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.NonstationaryPhase
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Witness
public import GrassmannianEquidistribution.Analysis.Fourier.ConicSummation
import TauCeti.Analysis.Calculus.FDeriv.Equiv
import TauCeti.Analysis.Normed.Module.Cone

/-!
# Analytic pullback covariance

Provider for `GE-S2-WF-map` (`GrassmannianYangyang.analyticMap`).
Establishes chart covariance of the analytic wavefront set under local real-analytic
diffeomorphisms by adapting the separated-cone, lattice-expansion, nonstationary-phase,
and inverse-chart pullback argument directly to `analyticWaveFront`.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace TestFunction Distribution MeasureTheory
open scoped Distributions ContDiff Topology InnerProduct RealInnerProductSpace
open GrassmannianEquidistribution.Microlocal

namespace GrassmannianYangyang.Provider

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- Separating a source cone around `ξ` from the exterior of a target cone `Γ` containing
`(D(e⁻¹)_{e p})† ξ` via the adjoint linear equivalence. -/
private theorem separatedCone {e : OpenPartialHomeomorph E E} {p ξ : E} {Γ : Set E}
    (he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source) (he' : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target)
    (hp : p ∈ e.source) (ho : IsOpen Γ) (hc : ∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ)
    (hξ : ((fderiv ℝ e.symm (e p))†) ξ ∈ Γ) :
    ∃ Γ' : Set E, IsOpen Γ' ∧ ξ ∈ Γ' ∧
      (∀ t : ℝ, 0 < t → ∀ η ∈ Γ', t • η ∈ Γ') ∧
      ∃ c > 0, ∀ η ∈ Γ', ∀ ζ, (ζ ∉ Γ ∨ ‖ζ‖ < c * ‖η‖) →
        c * (‖η‖ + ‖ζ‖) ≤ ‖((fderiv ℝ e p)†) ζ - η‖ := by
  have hr := e.adjoint_fderiv_apply_adjoint_fderiv_symm_apply_of_contDiffOn he he' (by simp) hp
  have hl := e.adjoint_fderiv_symm_apply_adjoint_fderiv_apply_of_contDiffOn he he' (by simp) hp
  let B : E ≃L[ℝ] E := .ofContinuousLinearMap ((fderiv ℝ e p)†) ((fderiv ℝ e.symm (e p))†)
    (by ext z; exact hr z) (by ext z; exact hl z)
  obtain ⟨Γ', ho', hξ', hc', hsep⟩ := ho.exists_cone_mul_add_le_norm_sub hc hξ B
  exact ⟨Γ', ho', (show B (((fderiv ℝ e.symm (e p))†) ξ) = ξ from hr ξ) ▸ hξ', hc', hsep⟩

omit [FiniteDimensional ℝ E] in
/-- Extending analytic cutoffs from an open subset `U ≤ Ω` back to the ambient domain `Ω`. -/
private theorem hasAnalyticCutoffs_of_restrict {Ω U : Opens E} {u : 𝓓'(Ω, ℂ)} {p ξ : E}
    (hU : U ≤ Ω) (h : HasAnalyticCutoffs (restrictCLM u : 𝓓'(U, ℂ)) p ξ) :
    HasAnalyticCutoffs u p ξ := by
  obtain ⟨s, Γ, ho, hξ, hc, D, hD, hd⟩ := h
  let r : CutoffSequence Ω p :=
    ⟨s.K, s.subset.trans hU,
      fun n ↦ ⟨s.φ n, (s.φ n).contDiff, (s.φ n).hasCompactSupport,
        (s.φ n).tsupport_subset.trans hU⟩, s.support, s.plateau, s.bounded⟩
  refine ⟨r, Γ, ho, hξ, hc, D, hD, fun n hn η hη ↦ ?_⟩
  have he : (monoCLM ℝ (s.φ n) : 𝓓(Ω, ℂ)) = r.φ n := by ext x; simp [r, hU]
  simpa only [cutoffFourier, localFourier_restrictCLM, he] using hd n hn η hη

/-- Steps 1–3: Pull back an analytic direction `(e p, (D(e⁻¹)_{e p})† ξ)` of `w` through an
analytic germ `e` at `p`, obtaining weighted analytic cutoffs for `e^* w` at `(p, ξ)`. -/
private theorem pullbackAnalyticCutoffs {U Ω' : Opens E} {w : 𝓓'(Ω', ℂ)}
    {e : OpenPartialHomeomorph E E} {he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source}
    {he' : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target} {hs : (U : Set E) ⊆ e.source}
    {hm : MapsTo e U Ω'} {p ξ : E} (hp : p ∈ U) (ha : AnalyticAt ℝ e p)
    (h : IsAnalyticDirection w (e p) (((fderiv ℝ e.symm (e p))†) ξ)) :
    HasAnalyticCutoffs (compCLMOfOpenPartialHomeomorph e he he' hs hm w) p ξ := by
  borelize E
  let q := Module.finrank ℝ E + 1
  obtain ⟨W, v, χ, hW, hep, hχ, hr, ⟨A, k, hA, hb⟩, Γ, ho, hξ, hc, F, hF, hd⟩ :=
    h.exists_shifted_witness q
  obtain ⟨Γ', ho', hξ', hc', c, hc₀, hsep⟩ := separatedCone he he' (hs hp) ho hc hξ
  have ht := e.continuousAt (hs hp)
  obtain ⟨V₀, hv, hVo, hpV⟩ := mem_nhds_iff.mp
    (inter_mem (U.isOpen.mem_nhds hp) (ht.preimage_mem_nhds (inter_mem (W.isOpen.mem_nhds hep) hχ)))
  let V : Opens E := ⟨V₀, hVo⟩
  have hV : V ≤ U := fun _ hx ↦ (hv hx).1
  have hVs : (V : Set E) ⊆ e.source := fun _ hx ↦ hs (hV hx)
  have hVW : MapsTo e V W := fun _ hx ↦ (hv hx).2.1
  have hVΩ : MapsTo e V Ω' := fun _ hx ↦ hm (hV hx)
  let T := compCLMOfOpenPartialHomeomorph e he he' hs hm w
  have hres (n : ℕ) : compCLMOfOpenPartialHomeomorph e he he' hVs hVΩ (v n) =
      (restrictCLM T : 𝓓'(V, ℂ)) := by
    unfold T
    rw [restrictCLM_compCLMOfOpenPartialHomeomorph hV hW (hU'' := hVs) (hUΩ' := hVW),
      ← hr n, ← restrictCLM_compCLMOfOpenPartialHomeomorph le_rfl hW
        (hU := hVs) (hUΩ := hVΩ), restrictCLM_self]
  obtain ⟨ι, l, κ, hl, hex⟩ := exists_lattice_expansion (he := he) (he' := he')
    (hU := hVs) (hUΩ := hVΩ) χ (fun _ hx ↦ (hv hx).2.2)
  obtain ⟨W', hW', hphase⟩ := exists_nonstationary_neighborhood (he.mono hVs) ha
    (show p ∈ V from hpV) hc₀
  obtain ⟨r, hrK, hrw⟩ := exists_weighted_cutoffs hp (inter_mem (hVo.mem_nhds hpV) hW')
  have hK : (r.K : Set E) ⊆ V := fun _ hx ↦ (hrK hx).1
  let s : CutoffSequence V p :=
    ⟨r.K, hK, fun n ↦ ⟨r.φ n, (r.φ n).contDiff, (r.φ n).hasCompactSupport,
      (r.support n).trans hK⟩, r.support, r.plateau, r.bounded⟩
  have hext (n : ℕ) : (monoCLM ℝ (s.φ n) : 𝓓(U, ℂ)) = r.φ n := by ext x; simp [s, hV]
  obtain ⟨B, hB, hns⟩ := hphase s (fun _ hx ↦ (hrK hx).2) hrw (q + k)
  obtain ⟨M, hM, hmb⟩ := s.uniform_phase_bound
  let a := fun (N : ℕ) ↦ phaseIntegral e (s.φ N)
  let b := fun (N : ℕ) ↦ (v (N + q)).localFourier χ
  obtain ⟨D, hD, hcp⟩ := conic_product_estimate (a := a) (b := b) (Γ := Γ) (Γ' := Γ')
    (q := q) hc₀ hA (zero_le_one.trans hB) hM (zero_le_one.trans hF)
    (fun N ↦ hb (N + q)) (fun N ↦ hmb N e) hd
    (fun N hN η hη ζ hz ↦ hns N hN ζ η (hsep η hη ζ hz))
  have hsum (N : ℕ) (_ : 1 ≤ N) (η : E) (_ : η ∈ Γ') :
      HasSum (fun i ↦ (κ * a N (l i) η) • b N (l i))
        ((restrictCLM T : 𝓓'(V, ℂ)).localFourier (s.φ N) η) := by
    have hh' := hex (v (N + q)) (s.φ N) η
    rwa [hres] at hh'
  obtain ⟨C, hC, hfinal⟩ := analytic_bound_of_hasSum l hl hD hcp hsum
  exact hasAnalyticCutoffs_of_localFourier r ho' hξ' hc' hC fun N hN η hη ↦ by
    simpa only [localFourier_restrictCLM, hext] using hfinal N hN η hη

/-- Forward covariance of `analyticWaveFront` under a local pullback identity. -/
private theorem mem_analyticWaveFront_of_pullback {Ω U Ω' : Opens E} {u : 𝓓'(Ω, ℂ)} {w : 𝓓'(Ω', ℂ)}
    {e : OpenPartialHomeomorph E E} {he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source}
    {hi : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target} {hs : (U : Set E) ⊆ e.source}
    {hm : MapsTo e U Ω'} (hU : U ≤ Ω) {p ξ : E} (hp : p ∈ U) (ha : AnalyticAt ℝ e p)
    (h : (restrictCLM u : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he hi hs hm w)
    (hu : (p, ξ) ∈ analyticWaveFront u) :
    (e p, ((fderiv ℝ e.symm (e p))†) ξ) ∈ analyticWaveFront w := by
  refine ⟨hm hp, fun hz ↦ hu.2.1 ?_, fun hr ↦ hu.2.2 ?_⟩
  · have hinv := e.adjoint_fderiv_apply_adjoint_fderiv_symm_apply_of_contDiffOn
      he hi (by simp) (hs hp) ξ
    change ((fderiv ℝ e.symm (e p))†) ξ = 0 at hz
    rw [hz, map_zero] at hinv
    exact hinv.symm
  · have hcut := pullbackAnalyticCutoffs (he := he) (he' := hi) (hs := hs) (hm := hm) hp ha hr
    rw [← h] at hcut
    exact (hasAnalyticCutoffs_of_restrict hU hcut).isAnalyticDirection hu.1

/-- Restriction to an open subset preserves analytic directions at interior points. -/
private theorem isAnalyticDirection_of_restrict_domain {Ω U : Opens E} {u : 𝓓'(Ω, ℂ)} {p ξ : E}
    (hU : U ≤ Ω) (hp : p ∈ U) (h : IsAnalyticDirection u p ξ) :
    IsAnalyticDirection (restrictCLM u : 𝓓'(U, ℂ)) p ξ := by
  let e := OpenPartialHomeomorph.refl E
  have he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source := contDiff_id.contDiffOn
  have hi : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target := contDiff_id.contDiffOn
  have hm : MapsTo e U Ω := fun _ hx ↦ hU hx
  have h' : IsAnalyticDirection u (e p) (((fderiv ℝ e.symm (e p))†) ξ) := by
    change IsAnalyticDirection u p (((fderiv ℝ id p)†) ξ)
    simpa using h
  have hcut := pullbackAnalyticCutoffs (he := he) (he' := hi) (hs := subset_univ _)
    (hm := hm) hp (show AnalyticAt ℝ e p from analyticAt_id) h'
  erw [compCLMOfOpenPartialHomeomorph_refl] at hcut
  exact hcut.isAnalyticDirection hp

/-- GE-S2-WF-map provider: analytic pullback covariance on a pair of local diffeomorphism charts. -/
theorem analyticMap {Ω : Opens E} (u : 𝓓'(Ω, ℂ)) :
    ∀ (U Ω' : Opens E) (w : 𝓓'(Ω', ℂ)) (e : OpenPartialHomeomorph E E)
      (he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source) (hi : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target)
      (hs : (U : Set E) ⊆ e.source) (hm : MapsTo e U Ω'), U ≤ Ω →
      (restrictCLM u : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he hi hs hm w →
      ∀ p ξ : E, p ∈ U → AnalyticAt ℝ e p → AnalyticAt ℝ e.symm (e p) →
        ((p, ξ) ∈ analyticWaveFront u ↔
          (e p, ((fderiv ℝ e.symm (e p))†) ξ) ∈ analyticWaveFront w) := by
  intro U Ω' w e he hi hs hm hU h p ξ hp ha hai
  refine ⟨mem_analyticWaveFront_of_pullback hU hp ha h, fun hw ↦ ?_⟩
  let V : Opens E := ⟨e '' U, e.isOpen_image_of_subset_source U.isOpen hs⟩
  have hV : V ≤ Ω' := image_subset_iff.mpr hm
  have hps : e p ∈ V := ⟨p, hp, rfl⟩
  have ht : (V : Set E) ⊆ e.symm.source := by
    rintro _ ⟨x, hx, rfl⟩
    exact e.map_source (hs hx)
  have hVU : MapsTo e.symm V U := by
    rintro _ ⟨x, hx, rfl⟩
    rwa [e.left_inv (hs hx)]
  have hUV : MapsTo e U V := fun x hx ↦ ⟨x, hx, rfl⟩
  have he'' : ContDiffOn ℝ (⊤ : ℕ∞) e.symm.symm e.symm.target := he
  have heq : (restrictCLM w : 𝓓'(V, ℂ)) = compCLMOfOpenPartialHomeomorph e.symm
      hi he'' ht hVU (restrictCLM u) := by
    rw [h, ← restrictCLM_self (compCLMOfOpenPartialHomeomorph e he hi hs hm w),
      restrictCLM_compCLMOfOpenPartialHomeomorph le_rfl hV (hU'' := hs) (hUΩ' := hUV)]
    exact (compCLMOfOpenPartialHomeomorph_symm_apply_apply
      (he := he) (he' := hi) (he₁ := hi) (he₁' := he'') (hU := hs)
      (hV := ht) (hVU := hVU) (hUV := hUV) (restrictCLM w : 𝓓'(V, ℂ))).symm
  have h' := mem_analyticWaveFront_of_pullback hV hps hai heq hw
  rw [e.left_inv (hs hp), OpenPartialHomeomorph.symm_symm,
    e.adjoint_fderiv_apply_adjoint_fderiv_symm_apply_of_contDiffOn he hi (by simp) (hs hp)] at h'
  exact ⟨hU hp, h'.2.1, fun hr ↦ h'.2.2 (isAnalyticDirection_of_restrict_domain hU hp hr)⟩

end GrassmannianYangyang.Provider
