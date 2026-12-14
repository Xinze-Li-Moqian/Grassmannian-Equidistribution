-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Pullback.lean (last changed d40ad8a47, sha256 5231b0fa1cb3ee711d109003dd9684f91554998b288bd433281067d4abe5c2b7).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.LatticeExpansion
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.NonstationaryPhase
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.Witness
public import GrassmannianYangyang.Ported.Analysis.Fourier.ConicSummation
import TauCeti.Analysis.Calculus.FDeriv.Equiv
import TauCeti.Analysis.Normed.Module.Cone

/-!
# Pulling back an analytic direction

Start with arbitrary compactly supported distributions agreeing with
the given one near e(p). On a smaller source chart a single lattice
computes the pullback of each witness. The estimates give actual cutoff
products on the source. No smooth-invariance axiom is imposed on analytic
regularity.
-/

public section

open Set Filter TopologicalSpace TestFunction Distribution
open scoped Distributions ContDiff Topology InnerProduct

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω U : Opens E} {u : 𝓓'(Ω, ℂ)} {p ξ : E}

theorem HasAnalyticCutoffs.of_restrict (hU : U ≤ Ω)
    (h : HasAnalyticCutoffs (restrictCLM u : 𝓓'(U, ℂ)) p ξ) :
    HasAnalyticCutoffs u p ξ := by
  obtain ⟨s, Γ, ho, hξ, hc, D, hD, hd⟩ := h
  let r : CutoffSequence Ω p :=
    ⟨s.K, s.subset.trans hU,
      fun n ↦ ⟨s.φ n, (s.φ n).contDiff, (s.φ n).hasCompactSupport,
        (s.φ n).tsupport_subset.trans hU⟩, s.support, s.plateau, s.bounded⟩
  refine ⟨r, Γ, ho, hξ, hc, D, hD, fun n hn η hη ↦ ?_⟩
  have he : (monoCLM ℝ (s.φ n) : 𝓓(Ω, ℂ)) = r.φ n := by
    ext x
    simp [r, hU]
  simpa only [cutoffFourier, localFourier_restrictCLM, he] using hd n hn η hη

variable [FiniteDimensional ℝ E] {e : OpenPartialHomeomorph E E}
  {he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source} {he' : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target}
  {hU : (U : Set E) ⊆ e.source} {hUΩ : MapsTo e U Ω}

private theorem separated_cone (he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source)
    (he' : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target) (hp : p ∈ e.source)
    {Γ : Set E} (ho : IsOpen Γ) (hc : ∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ)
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

/-- The smaller cone and spatial neighborhood can be chosen before the
cutoff family. This order of the quantifiers permits a finite cone cover. -/
theorem IsAnalyticDirection.pullback_estimate (he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source)
    (he' : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target) (hU : (U : Set E) ⊆ e.source)
    (hUΩ : MapsTo e U Ω) (hp : p ∈ U) (ha : AnalyticAt ℝ e p)
    (h : IsAnalyticDirection u (e p) (((fderiv ℝ e.symm (e p))†) ξ)) :
    ∃ W ∈ 𝓝 p, ∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧
      (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) ∧
      ∀ s : CutoffSequence U p, (s.K : Set E) ⊆ W → s.Weighted →
      ∃ C : ℝ, 0 < C ∧ ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ, (1 + ‖η‖) ^ N *
        ‖(compCLMOfOpenPartialHomeomorph e he he' hU hUΩ u).localFourier (s.φ N) η‖ ≤
          C * (C * N) ^ N := by
  borelize E
  let q := Module.finrank ℝ E + 1
  obtain ⟨W, v, χ, hW, hep, hχ, hr, ⟨A, k, hA, hb⟩, Γ, ho, hξ, hc, F, hF, hd⟩ :=
    h.exists_shifted_witness q
  obtain ⟨Γ', ho', hξ', hc', c, hc₀, hsep⟩ := separated_cone he he' (hU hp) ho hc hξ
  -- Shrink once, independently of the order and both frequency variables.
  have ht := e.continuousAt (hU hp)
  obtain ⟨V₀, hv, hVo, hpV⟩ := mem_nhds_iff.mp
    (inter_mem (U.isOpen.mem_nhds hp) (ht.preimage_mem_nhds (inter_mem (W.isOpen.mem_nhds hep) hχ)))
  let V : Opens E := ⟨V₀, hVo⟩
  have hV : V ≤ U := fun _ hx ↦ (hv hx).1
  have hVs : (V : Set E) ⊆ e.source := fun _ hx ↦ hU (hV hx)
  have hVW : MapsTo e V W := fun _ hx ↦ (hv hx).2.1
  have hVΩ : MapsTo e V Ω := fun _ hx ↦ hUΩ (hV hx)
  let T := compCLMOfOpenPartialHomeomorph e he he' hU hUΩ u
  have hres (n : ℕ) : compCLMOfOpenPartialHomeomorph e he he' hVs hVΩ (v n) =
      (restrictCLM T : 𝓓'(V, ℂ)) := by
    unfold T
    rw [restrictCLM_compCLMOfOpenPartialHomeomorph hV hW (hU'' := hVs) (hUΩ' := hVW),
      ← hr n, ← restrictCLM_compCLMOfOpenPartialHomeomorph le_rfl hW
        (hU := hVs) (hUΩ := hVΩ), restrictCLM_self]
  obtain ⟨ι, w, κ, hw, hex⟩ := exists_lattice_expansion (he := he) (he' := he')
    (hU := hVs) (hUΩ := hVΩ) χ (fun _ hx ↦ (hv hx).2.2)
  obtain ⟨W', hW', hphase⟩ := exists_nonstationary_neighborhood (he.mono hVs) ha
    (show p ∈ V from hpV) hc₀
  refine ⟨_, inter_mem (hVo.mem_nhds hpV) hW', Γ', ho', hξ', hc', fun r hrK hrw ↦ ?_⟩
  have hK : (r.K : Set E) ⊆ V := fun _ hx ↦ (hrK hx).1
  let s : CutoffSequence V p :=
    ⟨r.K, hK, fun n ↦ ⟨r.φ n, (r.φ n).contDiff, (r.φ n).hasCompactSupport,
      (r.support n).trans hK⟩, r.support, r.plateau, r.bounded⟩
  have hext (n : ℕ) : (monoCLM ℝ (s.φ n) : 𝓓(U, ℂ)) = r.φ n := by
    ext x
    simp [s, hV]
  obtain ⟨B, hB, hs⟩ := hphase s (fun _ hx ↦ (hrK hx).2) hrw (q + k)
  obtain ⟨M, hM, hm⟩ := s.uniform_phase_bound
  let a := fun (N : ℕ) ↦ phaseIntegral e (s.φ N)
  let b := fun (N : ℕ) ↦ (v (N + q)).localFourier χ
  obtain ⟨D, hD, hh⟩ := conic_product_estimate (a := a) (b := b) (Γ := Γ) (Γ' := Γ')
    (q := q) hc₀ hA (zero_le_one.trans hB) hM (zero_le_one.trans hF)
    (fun N ↦ hb (N + q)) (fun N ↦ hm N e) hd
    (fun N hN η hη ζ hz ↦ hs N hN ζ η (hsep η hη ζ hz))
  have hsum (N : ℕ) (_ : 1 ≤ N) (η : E) (_ : η ∈ Γ') :
      HasSum (fun i ↦ (κ * a N (w i) η) • b N (w i))
        ((restrictCLM T : 𝓓'(V, ℂ)).localFourier (s.φ N) η) := by
    have hh' := hex (v (N + q)) (s.φ N) η
    rw [hres] at hh'
    exact hh'
  obtain ⟨C, hC, hfinal⟩ := analytic_bound_of_hasSum w hw hD hh hsum
  refine ⟨C, hC, fun N hN η hη ↦ ?_⟩
  simpa only [localFourier_restrictCLM, hext] using hfinal N hN η hη

/-- Only e needs to have an analytic germ for this direction of the
pullback estimate. Both e and its inverse are smooth in their charts. -/
theorem IsAnalyticDirection.pullback_cutoffs (he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source)
    (he' : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target) (hU : (U : Set E) ⊆ e.source)
    (hUΩ : MapsTo e U Ω) (hp : p ∈ U) (ha : AnalyticAt ℝ e p)
    (h : IsAnalyticDirection u (e p) (((fderiv ℝ e.symm (e p))†) ξ)) :
    HasAnalyticCutoffs (compCLMOfOpenPartialHomeomorph e he he' hU hUΩ u) p ξ := by
  obtain ⟨W, hW, Γ, ho, hξ, hc, hbound⟩ := h.pullback_estimate he he' hU hUΩ hp ha
  obtain ⟨s, hs, hw⟩ := exists_weighted_cutoffs hp hW
  obtain ⟨C, hC, hd⟩ := hbound s hs hw
  exact hasAnalyticCutoffs_of_localFourier s ho hξ hc hC hd

end GrassmannianEquidistribution.Microlocal
