-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Oriented.lean (last changed d40ad8a47, sha256 0aba00a984c9a7c137a3ffa9202844e891dd2e275358f1e3892b047e54203a99).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Geometry.Manifold.Riemannian.VolumeForm
import TauCeti.Geometry.Manifold.VectorBundle.GramSchmidt
import TauCeti.Geometry.Manifold.DifferentialForm.Continuity

/-!
# Positive local orthonormal frames

Gram-Schmidt preserves regularity. A fixed permutation at the centre
followed by restriction to an open neighbourhood fixes the orientation
without differentiating a sign choice. In particular this works in the
analytic category, where a partition of unity is not available.
-/

@[expose] public section

noncomputable section

open Bundle Set Filter TauCeti
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  {n : ℕ∞ω} {s : Fin 2 → Π x : M, TangentSpace I x} {U : Set M}

/-- The signed area of an orthonormal frame is either 1 or −1. -/
theorem abs_area (o : Manifold.Orientation I M (Fin 2)) (hs : IsLocalFrameOn I B n s U)
    {x : M} (hx : x ∈ U) (ho : Orthonormal ℝ (fun i ↦ s i x)) :
    |riemannianVolumeForm o x (fun i ↦ s i x)| = 1 := by
  let b := hs.toBasisAt hx
  have he : (b : Fin 2 → TangentSpace I x) = fun i ↦ s i x := funext (hs.toBasisAt_coe hx)
  have hb : Orthonormal ℝ b := by rw [he]; exact ho
  have h := abs_riemannianVolumeForm_apply_orthonormal o x (b.toOrthonormalBasis hb)
  rw [b.coe_toOrthonormalBasis hb, he] at h
  exact h

/-- A positively oriented local frame with the regularity of the metric. -/
theorem exists_oriented_frame (n : ℕ∞ω) [IsManifold I (n + 1) M]
    [IsContMDiffRiemannianBundle I n B (fun x : M ↦ TangentSpace I x)]
    (o : Manifold.Orientation I M (Fin 2)) (x : M) :
    ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ ∃ s : Fin 2 → Π y : M, TangentSpace I y,
      IsLocalFrameOn I B n s U ∧ (∀ y ∈ U, Orthonormal ℝ (fun i ↦ s i y)) ∧
      ∀ y ∈ U, riemannianVolumeForm o y (fun i ↦ s i y) = 1 := by
  have hdim : Module.finrank ℝ B = 2 := by simpa using o.card_eq.symm
  have : ContMDiffVectorBundle n B (fun y : M ↦ TangentSpace I y) I :=
    TangentBundle.contMDiffVectorBundle
  have h := TauCeti.exists_isLocalFrameOn_orthonormal (I := I) (F := B)
    (V := fun y : M ↦ TangentSpace I y) (n := n) x
  rw [hdim] at h
  obtain ⟨U, hU, hx, s, hs, ho⟩ := h
  obtain ⟨σ, hσ⟩ : ∃ σ : Equiv.Perm (Fin 2),
      0 < riemannianVolumeForm o x (fun i ↦ s (σ i) x) := by
    rcases abs_eq (by norm_num : (0 : ℝ) ≤ 1) |>.mp (abs_area o hs hx (ho x hx)) with h | h
    · exact ⟨Equiv.refl _, h.symm ▸ (by norm_num : (0 : ℝ) < 1)⟩
    · refine ⟨Equiv.swap 0 1, ?_⟩
      have he := (riemannianVolumeForm o x).toAlternatingMap.map_swap
        (fun i ↦ s i x) (by decide : (0 : Fin 2) ≠ 1)
      change riemannianVolumeForm o x (fun i ↦ s (Equiv.swap 0 1 i) x) =
        -riemannianVolumeForm o x (fun i ↦ s i x) at he
      rw [he, h]
      norm_num
  let t := s ∘ σ
  have hot (y) (hy : y ∈ U) : Orthonormal ℝ (fun i ↦ t i y) :=
    (ho y hy).comp σ σ.injective
  have ht : IsLocalFrameOn I B n t U := by
    refine ⟨fun hy ↦ (hot _ hy).linearIndependent, fun hy ↦ ?_,
      fun i ↦ hs.contMDiffOn (σ i)⟩
    refine (hs.generating hy).trans (Submodule.span_mono ?_)
    rintro _ ⟨i, rfl⟩
    exact ⟨σ.symm i, by simp [t]⟩
  have : IsContMDiffRiemannianBundle I 0 B (fun y : M ↦ TangentSpace I y) :=
    .of_le (n := n) (by simp)
  have : IsManifold I (0 + 1) M := by rw [zero_add]; infer_instance
  have hc : ContinuousAt (fun y ↦ riemannianVolumeForm o y (fun i ↦ t i y)) x :=
    (isSmoothForm_riemannianVolumeForm (n := 0) o).tendsto_apply
      (x := id) (v := fun y i ↦ t i y) (v₀ := fun i ↦ t i x) tendsto_id
      (fun i ↦ (ht.contMDiffAt hU hx i).continuousAt)
  obtain ⟨V, hV, hVo, hxV⟩ := mem_nhds_iff.mp
    (hc.eventually (lt_mem_nhds (show 0 < riemannianVolumeForm o x (fun i ↦ t i x) from hσ)))
  refine ⟨U ∩ V, hU.inter hVo, ⟨hx, hxV⟩, t, ht.mono inter_subset_left,
    fun y hy ↦ hot y hy.1, fun y hy ↦ ?_⟩
  have hpos : 0 < riemannianVolumeForm o y (fun i ↦ t i y) := hV hy.2
  exact (abs_of_pos hpos).symm.trans (abs_area o ht hy.1 (hot _ hy.1))

end GrassmannianEquidistribution.Surface
