module

public import GrassmannianEquidistribution.Analysis.Distribution.Germ
public import TauCeti.Analysis.Distribution.ChangeOfVariables

/-!
# Distribution pullbacks depend only on local maps

A change of chart and a pair of time maps need not have the same
domains. At points of their common domain the forward map determines
the test pushforward, including its absolute Jacobian.
-/

@[expose] public section

open Filter Set TopologicalSpace TestFunction Distribution
open scoped Topology ContDiff Distributions

namespace GrassmannianEquidistribution.Microlocal

section
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {U Ω : Opens E}
  {f g : OpenPartialHomeomorph E E}
  {hf : ContDiffOn ℝ ∞ f f.source} {hi : ContDiffOn ℝ ∞ f.symm f.target}
  {hg : ContDiffOn ℝ ∞ g g.source} {hj : ContDiffOn ℝ ∞ g.symm g.target}
  {hu : (U : Set E) ⊆ f.source} {hv : (U : Set E) ⊆ g.source}
  {hm : MapsTo f U Ω} {hn : MapsTo g U Ω}

theorem pushforward_eqOn (h : EqOn f g U) (φ : 𝓓(U, F)) :
    pushforwardCLM f hf hi hu hm φ = pushforwardCLM g hg hj hv hn φ := by
  ext y
  by_cases hy : y ∈ f '' (U : Set E)
  · obtain ⟨x, hx, rfl⟩ := hy
    have he : ⇑f =ᶠ[𝓝 x] g := (U.isOpen.eventually_mem hx).mono fun _ ha ↦ h ha
    rw [pushforwardCLM_apply_of_mem_source φ (hu hx), he.fderiv_eq, h hx,
      pushforwardCLM_apply_of_mem_source φ (hv hx)]
  · have hy' : y ∉ g '' (U : Set E) := by rwa [← image_congr fun _ hx ↦ h hx]
    have hn₁ : y ∉ tsupport (pushforwardCLM f hf hi hu hm φ) := fun he ↦
      hy (image_mono φ.tsupport_subset (tsupport_pushforwardCLM_subset φ he))
    have hn₂ : y ∉ tsupport (pushforwardCLM g hg hj hv hn φ) := fun he ↦
      hy' (image_mono φ.tsupport_subset (tsupport_pushforwardCLM_subset φ he))
    exact (image_eq_zero_of_notMem_tsupport hn₁).trans
      (image_eq_zero_of_notMem_tsupport hn₂).symm

theorem pullback_eqOn (h : EqOn f g U) (T : 𝓓'(Ω, ℂ)) :
    compCLMOfOpenPartialHomeomorph f hf hi hu hm T =
      compCLMOfOpenPartialHomeomorph g hg hj hv hn T := by
  ext φ
  rw [compCLMOfOpenPartialHomeomorph_apply, compCLMOfOpenPartialHomeomorph_apply]
  apply congrArg T
  exact pushforward_eqOn h φ

end

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {U W Ω Ψ V : Opens E} {x : E} {f g k : OpenPartialHomeomorph E E}
  {hf : ContDiffOn ℝ ∞ f f.source} {hi : ContDiffOn ℝ ∞ f.symm f.target}
  {hg : ContDiffOn ℝ ∞ g g.source} {hj : ContDiffOn ℝ ∞ g.symm g.target}
  {hk : ContDiffOn ℝ ∞ k k.source} {hl : ContDiffOn ℝ ∞ k.symm k.target}
  {hu : (U : Set E) ⊆ f.source} {hw : (W : Set E) ⊆ g.source}
  {hv : (V : Set E) ⊆ k.source} {hm : MapsTo f U Ω} {hn : MapsTo g W Ψ}
  {hr : MapsTo k V Ψ} {T : 𝓓'(Ω, ℂ)} {S : 𝓓'(Ψ, ℂ)}

theorem AgreeNear.of_pullbacks (hx : x ∈ U) (hx' : x ∈ W)
    (hV : V ≤ Ω) (hxV : f x ∈ V) (he : ⇑g =ᶠ[𝓝 x] k ∘ f)
    (ht : (restrictCLM T : 𝓓'(V, ℂ)) = compCLMOfOpenPartialHomeomorph k hk hl hv hr S) :
    AgreeNear x (compCLMOfOpenPartialHomeomorph f hf hi hu hm T)
      (compCLMOfOpenPartialHomeomorph g hg hj hw hn S) := by
  obtain ⟨A, ha, ho, hxa⟩ := mem_nhds_iff.mp
    (inter_mem (U.isOpen.mem_nhds hx) (inter_mem (W.isOpen.mem_nhds hx')
      (inter_mem ((f.continuousAt (hu hx)).preimage_mem_nhds (V.isOpen.mem_nhds hxV)) he)))
  let P : Opens E := ⟨A, ho⟩
  have hU : P ≤ U := fun _ h ↦ (ha h).1
  have hW : P ≤ W := fun _ h ↦ (ha h).2.1
  have hM : MapsTo f P V := fun _ h ↦ (ha h).2.2.1
  have hK : (P : Set E) ⊆ (f.trans k).source :=
    fun _ h ↦ ⟨hu (hU h), hv (hM h)⟩
  have hF : ContDiffOn ℝ ∞ (f.trans k) (f.trans k).source :=
    hk.comp (hf.mono inter_subset_left) (fun _ hy ↦ hy.2)
  have hI : ContDiffOn ℝ ∞ (f.trans k).symm (f.trans k).target :=
    hi.comp (hl.mono inter_subset_left) (fun _ hy ↦ hy.2)
  have hN : MapsTo (f.trans k) P Ψ := hr.comp hM
  have heq : EqOn (f.trans k) g P := fun _ h ↦ (ha h).2.2.2.symm
  refine ⟨P, hxa, hU, hW, ?_⟩
  rw [restrictCLM_compCLMOfOpenPartialHomeomorph hU hV
        (hU'' := fun _ h ↦ hu (hU h)) (hUΩ' := hM), ht,
    restrictCLM_compCLMOfOpenPartialHomeomorph hW (le_refl Ψ)
        (hU'' := fun _ h ↦ hw (hW h)) (hUΩ' := hn.mono_left hW),
    restrictCLM_self]
  exact (compCLMOfOpenPartialHomeomorph_trans (he := hF) (he' := hI)
    (hU' := hK) (hUΩ := hN) S).symm.trans (pullback_eqOn heq S)

end GrassmannianEquidistribution.Microlocal
