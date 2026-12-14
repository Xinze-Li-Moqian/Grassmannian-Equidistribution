-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/LengthLift.lean (last changed 7f9e95840c, sha256 b02e1a48df9c929601bf7f33fffa0f4e40041d05921f42291560b3ebcb1498cc).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Topology.Covering.Loop
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Length
public import TauCeti.Geometry.Manifold.PiecewisePath
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Composition
import TauCeti.Geometry.Manifold.Riemannian.Distance

/-! # Length comparison for broken competitors on a Riemannian covering -/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold Topology ENNReal

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]

variable {X : Type*} [MetricSpace X] [ChartedSpace H X] [IsManifold I ∞ X]
  [RiemannianBundle (fun x : X ↦ TangentSpace I x)]
  [IsRiemannianManifold I X] {q : X → M}

open Manifold

theorem lift_edist_le_length (hi : IsLocalRiemannianIsometry I I q)
    {a b : ℝ} {c : ℝ → M} (hc : IsPiecewiseContMDiffOn I 1 c a b)
    {l : ℝ → X} (hl : Continuous l) (he : EqOn (q ∘ l) c (Icc a b)) :
    edist (l a) (l b) ≤ pathELength I c a b := by
  refine IsPiecewiseContMDiffOn.induction_on
    (P := fun s t ↦ EqOn (q ∘ l) c (Icc s t) →
      edist (l s) (l t) ≤ pathELength I c s t) hc ?_ ?_ he
  · intro s t hst hct h
    have hl' : ContMDiffOn 𝓘(ℝ) I 1 l (Icc s t) :=
      ((hi.isLocalDiffeomorph (n := 1) (by norm_num) (by simp)).comp_contMDiffOn_iff
        hl.continuousOn).mp (hct.congr h)
    rw [← pathELength_congr h,hi.pathELength_comp hl']
    exact TauCeti.IsRiemannianManifold.edist_le_pathELength hl' hst.le
  · intro s t u hst htu hs ht h
    rw [← pathELength_add hst.le htu.le]
    exact (edist_triangle _ (l t) _).trans (add_le_add
      (hs (h.mono (Icc_subset_Icc_right htu.le))) (ht (h.mono (Icc_subset_Icc_left hst.le))))

theorem exists_displacement_le_length {G : Type*} [Group G] [MulAction G X] {δ : G}
    (hi : IsLocalRiemannianIsometry I I q)
    {c : ℝ → M} (hc : IsPiecewiseContMDiffOn I 1 c 0 1)
    (hm : HasMonodromy q δ (fun t ↦ c t.val)) :
    ∃ x : X, edist x (δ • x) ≤ pathELength I c 0 1 := by
  obtain ⟨s,hs,he⟩ := hm
  let l := s ∘ projIcc (0 : ℝ) 1 zero_le_one
  have h (t : unitInterval) : l t.val = s t := by simp [l]
  have he' : EqOn (q ∘ l) c (Icc 0 1) := by
    intro t ht
    change q (l (⟨t,ht⟩ : unitInterval).val) = c t
    rw [h]
    exact congrFun hs ⟨t,ht⟩
  refine ⟨l 0,?_⟩
  rw [show δ • l 0 = l 1 from (congrArg (δ • ·) (h 0)).trans (he.symm.trans (h 1).symm)]
  exact lift_edist_le_length hi hc (s.continuous.comp continuous_projIcc) he'

end GrassmannianEquidistribution
