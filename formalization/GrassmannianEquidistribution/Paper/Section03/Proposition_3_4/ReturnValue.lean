module

public import GrassmannianEquidistribution.Analysis.Distribution.AnalyticValue
public import GrassmannianEquidistribution.Paper.ConjugatePoints.FlowAtlas

/-! # Proposition 3.4. Equality of regular values at the ends of a flow segment -/

@[expose] public noncomputable section

open Filter Set TopologicalSpace MeasureTheory Distribution TestFunction
open scoped Distributions ContDiff Topology

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

theorem TimeMap.value_eq {c d : AngularData B E} (τ : TimeMap c d)
    (hc : HasAnalyticRepresentative c.u c.z)
    (hd : HasAnalyticRepresentative d.u d.z) :
    analyticValue c.u c.z = analyticValue d.u d.z := by
  obtain ⟨V,ho,hz,_,f,hf,he,hv⟩ := hd.value_spec
  have ht := τ.f.continuousOn.mono τ.source
  rw [hv,← τ.image]
  apply hc.value_eq (ht.isOpen_inter_preimage τ.U.isOpen ho)
    ⟨τ.mem,show τ.f c.z ∈ V from τ.image.symm ▸ hz⟩
    (hf.comp (ht.mono inter_subset_left) (fun _ hw ↦ hw.2))
  intro φ hφ
  obtain ⟨ψ,hψ⟩ := TestFunction.exists_monoCLM_eq_of_tsupport_subset ℝ
    τ.subset (hφ.trans inter_subset_left)
  rw [← hψ, ← restrictCLM_apply, τ.invariant,compCLMOfOpenPartialHomeomorph_apply]
  have ht' : tsupport ψ ⊆ τ.f ⁻¹' V := by
    have hs : (φ : E → ℝ) = ψ := by
      rw [← hψ]
      ext x
      simp [TestFunction.monoCLM_apply,τ.subset]
    exact hs ▸ hφ.trans inter_subset_right
  rw [he _ ((tsupport_pushforwardCLM_subset ψ).trans (image_subset_iff.mpr ht')),
    integral_pushforwardCLM_smul]
  simp [Function.comp_apply, TestFunction.monoCLM_apply, τ.subset]

/-- The marked point of each motion is specified. Pullback equality is
proved from the weak equation by the existing time-map argument. -/
theorem FlowAtlas.value_eq (a : FlowAtlas B E)
    (he : ∀ t, SolvesSmoothTransport (a.c t).u (a.c t).X)
    (ha : ∀ t, HasAnalyticRepresentative (a.c t).u (a.c t).z) (t : ℝ) :
    analyticValue (a.c 0).u (a.c 0).z = analyticValue (a.c t).u (a.c t).z :=
  (TimeMap.ofGerm (a.motion t) t (a.image t) (a.invariant he t)).value_eq (ha 0) (ha t)

end GrassmannianEquidistribution.Microlocal

