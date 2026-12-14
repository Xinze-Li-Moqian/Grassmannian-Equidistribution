-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean (last changed d40ad8a47, sha256 2f5c01a76c633ad318ea0e94d11ac44f0323436ee347d91dd170d2044f856944).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.Pullback
import TauCeti.Analysis.Calculus.FDeriv.Equiv

/-!
# Chart covariance of the analytic Fourier criterion

We use the pullback estimate in the two relevant analytic germs. Ordinary
smooth coordinate changes and arbitrary smooth multipliers would be too
general for analytic regularity.
-/

public section

open Set TopologicalSpace Distribution
open scoped Distributions ContDiff Topology InnerProduct

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω U Ω' : Opens E} {u : 𝓓'(Ω, ℂ)} {w : 𝓓'(Ω', ℂ)} {p ξ : E}

/-- Apply the estimate to the inclusion. The original witnesses may be
arbitrary bounded distributions. On U we can choose products with cutoffs. -/
theorem IsAnalyticDirection.restrict_cutoffs (h : IsAnalyticDirection u p ξ)
    (hU : U ≤ Ω) (hp : p ∈ U) :
    HasAnalyticCutoffs (restrictCLM u : 𝓓'(U, ℂ)) p ξ := by
  let e := OpenPartialHomeomorph.refl E
  have he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source := contDiff_id.contDiffOn
  have hi : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target := contDiff_id.contDiffOn
  have hm : MapsTo e U Ω := fun _ hx ↦ hU hx
  have h' : IsAnalyticDirection u (e p) (((fderiv ℝ e.symm (e p))†) ξ) := by
    change IsAnalyticDirection u p (((fderiv ℝ id p)†) ξ)
    simpa using h
  have hh := h'.pullback_cutoffs he hi (subset_univ _) hm hp (show AnalyticAt ℝ e p from
    analyticAt_id)
  erw [compCLMOfOpenPartialHomeomorph_refl] at hh
  exact hh

theorem isAnalyticDirection_iff_hasAnalyticCutoffs (hp : p ∈ Ω) :
    IsAnalyticDirection u p ξ ↔ HasAnalyticCutoffs u p ξ := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.isAnalyticDirection hp⟩
  simpa only [restrictCLM_self] using h.restrict_cutoffs le_rfl hp

theorem isAnalyticDirection_restrict_iff (hU : U ≤ Ω) (hp : p ∈ U) :
    IsAnalyticDirection (restrictCLM u : 𝓓'(U, ℂ)) p ξ ↔ IsAnalyticDirection u p ξ := by
  rw [isAnalyticDirection_iff_hasAnalyticCutoffs hp]
  exact ⟨fun h ↦ (h.of_restrict hU).isAnalyticDirection (hU hp), fun h ↦ h.restrict_cutoffs hU hp⟩

variable {e : OpenPartialHomeomorph E E}
  {he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source} {he' : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target}
  {hs : (U : Set E) ⊆ e.source} {hm : MapsTo e U Ω'}

/-- Transport a singular direction forward through a local identity
u = e* w, with the transpose of the inverse derivative. -/
theorem mem_chartAnalyticWaveFrontSet_of_pullback (hU : U ≤ Ω) (hp : p ∈ U)
    (ha : AnalyticAt ℝ e p)
    (h : (restrictCLM u : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he he' hs hm w)
    (hw : (p, ξ) ∈ chartAnalyticWaveFrontSet u) :
    (e p, ((fderiv ℝ e.symm (e p))†) ξ) ∈ chartAnalyticWaveFrontSet w := by
  refine ⟨hm hp, fun hz ↦ hw.2.1 ?_, fun hr ↦ hw.2.2 ?_⟩
  · have hi := e.adjoint_fderiv_apply_adjoint_fderiv_symm_apply_of_contDiffOn
      he he' (by simp) (hs hp) ξ
    change ((fderiv ℝ e.symm (e p))†) ξ = 0 at hz
    rw [hz, map_zero] at hi
    exact hi.symm
  · have ht := hr.pullback_cutoffs he he' hs hm hp ha
    rw [← h] at ht
    exact (ht.of_restrict hU).isAnalyticDirection hw.1

/-- Full local transformation rule, including restriction to an open
part of the source. Only the two germs have to be real analytic. -/
theorem mem_chartAnalyticWaveFrontSet_iff_of_pullback (hU : U ≤ Ω) (hp : p ∈ U)
    (ha : AnalyticAt ℝ e p) (hi : AnalyticAt ℝ e.symm (e p))
    (h : (restrictCLM u : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he he' hs hm w) :
    (p, ξ) ∈ chartAnalyticWaveFrontSet u ↔
      (e p, ((fderiv ℝ e.symm (e p))†) ξ) ∈ chartAnalyticWaveFrontSet w := by
  refine ⟨mem_chartAnalyticWaveFrontSet_of_pullback hU hp ha h, fun hw ↦ ?_⟩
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
      he' he'' ht hVU (restrictCLM u) := by
    rw [h, ← restrictCLM_self (compCLMOfOpenPartialHomeomorph e he he' hs hm w),
      restrictCLM_compCLMOfOpenPartialHomeomorph le_rfl hV (hU'' := hs) (hUΩ' := hUV)]
    exact (compCLMOfOpenPartialHomeomorph_symm_apply_apply
      (he := he) (he' := he') (he₁ := he') (he₁' := he'') (hU := hs)
      (hV := ht) (hVU := hVU) (hUV := hUV) (restrictCLM w : 𝓓'(V, ℂ))).symm
  have h' := mem_chartAnalyticWaveFrontSet_of_pullback hV hps hi heq hw
  rw [e.left_inv (hs hp), OpenPartialHomeomorph.symm_symm,
    e.adjoint_fderiv_apply_adjoint_fderiv_symm_apply_of_contDiffOn he he' (by simp) (hs hp)] at h'
  exact ⟨hU hp, h'.2.1, fun hr ↦ h'.2.2 ((isAnalyticDirection_restrict_iff hU hp).mpr hr)⟩

end GrassmannianEquidistribution.Microlocal
