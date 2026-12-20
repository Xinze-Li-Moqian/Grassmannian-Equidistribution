module

public import Grassmannian.Geometry.OrientationCover.TwoSheeted
public import Mathlib.Dynamics.Flow

/-!
# Local first integrals across a two-sheeted covering

A return near a point downstairs can exchange the two sheets upstairs.
If an invariant continuous function separates the sheets anywhere, use a
neighbourhood of that point. Otherwise either branch gives the same value.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace Grassmannian.TwoSheeted

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [T2Space Z] {p : C(X,Y)} {d : C(X,X)} {U : Set Y}

theorem invariant_branch (h : TwoSheeted p d) (hU : IsOpen U) (hne : U.Nonempty)
    (ψ : Flow ℝ X) (φ : Flow ℝ Y) (hπ : ∀ t x, p (ψ t x) = φ t (p x))
    (f : X → Z) (hf : ∀ x, p x ∈ U → ContinuousAt f x)
    (hi : ∀ x, p x ∈ U → ∀ t, f (ψ t x) = f x) :
    ∃ w : X, p w ∈ U ∧ ∀ (σ : Y → X), Tendsto σ (𝓝 (p w)) (𝓝 w) →
      (∀ᶠ y in 𝓝 (p w), p (σ y) = y) →
      ∃ V ∈ 𝓝 (p w), V ⊆ U ∧
        ∀ y ∈ V, ∀ t, φ t y ∈ V → f (σ (φ t y)) = f (σ y) := by
  have hpatch : ∃ w : X, p w ∈ U ∧ ∃ W ∈ 𝓝 w,
      ∀ x ∈ W, ∀ y ∈ W, f x = f (d y) → f y = f x := by
    by_cases he : ∀ x : X, p x ∈ U → f x = f (d x)
    · obtain ⟨y,hy⟩ := hne
      obtain ⟨x,rfl⟩ := h.surjective y
      exact ⟨x,hy,p ⁻¹' U,(hU.preimage p.continuous).mem_nhds hy,
        fun _ _ b hb hab ↦ (he b hb).trans hab.symm⟩
    push Not at he
    obtain ⟨w, hw, hsep⟩ := he
    obtain ⟨A,B,hA,hB,ha,hb,hd⟩ := t2_separation hsep
    have h₁ := (hf w hw).preimage_mem_nhds (hA.mem_nhds ha)
    have h₂ := ((hf (d w) (by rwa [h.proj_deck])).comp d.continuous.continuousAt).preimage_mem_nhds
      (hB.mem_nhds hb)
    exact ⟨w,hw,_,inter_mem h₁ h₂,
      fun _ hx _ hy hxy ↦ (hd.ne_of_mem hx.1 hy.2 hxy).elim⟩
  obtain ⟨w,hw,W,hW,hs⟩ := hpatch
  refine ⟨w,hw,fun σ hσ he ↦ ?_⟩
  let V := U ∩ (σ ⁻¹' W ∩ {y | p (σ y) = y})
  refine ⟨V,inter_mem (hU.mem_nhds hw) (inter_mem (hσ hW) he),inter_subset_left,?_⟩
  intro y hy t ht
  have hp : p (ψ t (σ y)) = p (σ (φ t y)) := by
    rw [hπ, show p (σ y) = y from hy.2.2, show p (σ (φ t y)) = φ t y from ht.2.2]
  have hf' := hi (σ y) (by rw [show p (σ y) = y from hy.2.2]; exact hy.1) t
  rcases (h.fiber _ _).mp hp with hfix|hswap
  · exact (congrArg f hfix.symm).trans hf'
  · exact hs _ hy.2.1 _ ht.2.1 (hf'.symm.trans (congrArg f hswap))

end Grassmannian.TwoSheeted
