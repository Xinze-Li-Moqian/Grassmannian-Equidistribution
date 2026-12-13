module

public import TauCeti.Geometry.Manifold.VectorBundle.Cotangent.Basic
public import TauCeti.Geometry.Manifold.MFDeriv.ModelChart

/-!
# Covectors and real Fourier frequencies
-/

@[expose] public noncomputable section

open TauCeti InnerProductSpace
open scoped Manifold ContDiff InnerProduct RealInnerProductSpace

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  [TopologicalSpace N] [ChartedSpace E N]

local notation "IE" => 𝓘(ℝ, E)

def chartFrequency (c : OpenPartialHomeomorph N E) (q : CotangentBundle IE N) : E :=
  (toDual ℝ E).symm (q.snd.comp (mfderiv IE IE c.symm (c q.proj)))

variable {c d : OpenPartialHomeomorph N E} {q : CotangentBundle 𝓘(ℝ, E) N}
  (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ N) (hx : q.proj ∈ c.source)

include hc hx

theorem chartFrequency_pair (v : TangentSpace IE q.proj) :
    ⟪mvfderiv IE c q.proj v, chartFrequency c q⟫ = q.snd v := by
  rw [real_inner_comm]
  exact DFunLike.congr_fun (c.toDual_toDual_symm_comp_mfderiv_symm_comp_mfderiv
    (contMDiffOn_of_mem_maximalAtlas hc) (contMDiffOn_symm_of_mem_maximalAtlas hc)
    hx q.snd) v

theorem chartFrequency_eq_zero :
    chartFrequency c q = 0 ↔ q.snd = 0 :=
  c.toDual_symm_comp_mfderiv_symm_eq_zero_iff (contMDiffOn_of_mem_maximalAtlas hc)
    (contMDiffOn_symm_of_mem_maximalAtlas hc) hx

/-- The inverse transpose acts on covectors when one changes coordinates from c to d. -/
theorem chartFrequency_change (hd : d ∈ IsManifold.maximalAtlas IE ∞ N)
    (hy : q.proj ∈ d.source) :
    ((fderiv ℝ (c.symm.trans d).symm (d q.proj))†) (chartFrequency c q) =
      chartFrequency d q := by
  have h₁ := IsManifold.maximalAtlas_subset_of_le (by simp : 1 ≤ (∞ : ℕ∞ω)) hc
  have h₂ := IsManifold.maximalAtlas_subset_of_le (by simp : 1 ≤ (∞ : ℕ∞ω)) hd
  have h := OpenPartialHomeomorph.adjoint_fderiv_toDual_symm_comp_mfderiv_symm
    (IV := IE) (IW := IE) (f := id) (c := d) (c' := c) hy hx
    (mdifferentiableAt_symm_of_mem_maximalAtlas h₂ (d.map_source hy)) mdifferentiableAt_id
    (mdifferentiableAt_of_mem_maximalAtlas h₁ hx)
    (mdifferentiableAt_symm_of_mem_maximalAtlas h₁ (c.map_source hx)) q.snd
  rw [mfderiv_id, ContinuousLinearMap.comp_id] at h
  exact h

omit hx in
theorem chartFrequency_realize {x : N} (hx : x ∈ c.source) (v : E) :
    chartFrequency c ⟨x, (toDual ℝ E v).comp (mvfderiv IE c x)⟩ = v :=
  c.toDual_symm_comp_mfderiv_symm_toDual_comp_mfderiv (contMDiffOn_of_mem_maximalAtlas hc)
    (contMDiffOn_symm_of_mem_maximalAtlas hc) hx v

end GrassmannianEquidistribution
