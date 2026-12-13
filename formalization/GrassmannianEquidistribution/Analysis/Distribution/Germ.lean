module

public import TauCeti.Analysis.Distribution.Restriction

/-!
# Equality of distribution germs along an orbit

The time maps have a common source point, but their domains in the
starting chart can shrink with time. Local equality of pullbacks is
therefore an equality of germs. Connectedness propagates it to all times.
-/

@[expose] public section

noncomputable section

open Filter Set TopologicalSpace Distribution
open scoped Distributions Topology ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {U V W : Opens E} {x : E} {u : 𝓓'(U, ℂ)} {v : 𝓓'(V, ℂ)} {w : 𝓓'(W, ℂ)}

/-- The two distributions have the same germ at x. -/
def AgreeNear (x : E) (u : 𝓓'(U, ℂ)) (v : 𝓓'(V, ℂ)) : Prop :=
  ∃ O : Opens E, x ∈ O ∧ O ≤ U ∧ O ≤ V ∧
    (restrictCLM u : 𝓓'(O, ℂ)) = restrictCLM v

theorem AgreeNear.symm (h : AgreeNear x u v) : AgreeNear x v u := by
  obtain ⟨O, hx, hu, hv, he⟩ := h
  exact ⟨O, hx, hv, hu, he.symm⟩

theorem AgreeNear.trans (h : AgreeNear x u v) (h' : AgreeNear x v w) :
    AgreeNear x u w := by
  obtain ⟨O, hx, hu, hv, he⟩ := h
  obtain ⟨P, hx', hv', hw, he'⟩ := h'
  have ho : O ⊓ P ≤ O := inf_le_left
  have hp : O ⊓ P ≤ P := inf_le_right
  refine ⟨O ⊓ P, ⟨hx, hx'⟩, ho.trans hu, hp.trans hw, ?_⟩
  rw [← restrictCLM_restrictCLM ho hu u, he, restrictCLM_restrictCLM ho hv v,
    ← restrictCLM_restrictCLM hp hv' v, he', restrictCLM_restrictCLM hp hw w]

/-- A locally constant germ is constant on the entire time axis. -/
theorem AgreeNear.all_times {D : ℝ → Opens E} {a : ∀ s, 𝓓'(D s, ℂ)}
    (h₀ : AgreeNear x u (a 0)) (hloc : ∀ t, ∀ᶠ s in 𝓝 t, AgreeNear x (a t) (a s))
    (t : ℝ) : AgreeNear x u (a t) := by
  let S := {s | AgreeNear x u (a s)}
  have hc : IsClopen S := by
    constructor
    · apply isOpen_compl_iff.mp
      refine isOpen_iff_mem_nhds.mpr fun r hr ↦ ?_
      filter_upwards [hloc r] with s hs
      exact fun h ↦ hr (AgreeNear.trans h hs.symm)
    · refine isOpen_iff_mem_nhds.mpr fun r hr ↦ ?_
      filter_upwards [hloc r] with s hs
      exact AgreeNear.trans hr hs
  have ht : t ∈ S := hc.eq_univ ⟨0, h₀⟩ ▸ mem_univ t
  exact ht

end GrassmannianEquidistribution.Microlocal
