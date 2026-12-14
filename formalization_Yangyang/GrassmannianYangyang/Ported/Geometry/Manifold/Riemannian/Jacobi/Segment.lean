-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Segment.lean (last changed 7f9e95840, sha256 db791f81c60f686d146348a77e0e1b8fd8804589f7b8556d008207fb8de6d0b4).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Jacobi.ConjugatePoints
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Existence

/-!
# Conjugate parameters on a segment and on the complete line

Use uniqueness twice. A nontrivial global field cannot vanish on the
whole segment. Conversely the initial jet of a segment field extends
along the given geodesic and agrees with that field at both endpoints.
-/

@[expose] public section

open Bundle CovariantDerivative Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold InnerProductSpace

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
  [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]
  {γ : ℝ → M}

theorem conjugate_segment_iff {a b : ℝ} (hab : a < b) (hγ : IsGeodesicCurve I γ) :
    IsConjugateOn I γ (Icc a b) a b ↔ IsConjugateOn I γ univ a b := by
  rw [isConjugateOn_iff, isConjugateOn_iff]
  have ha := left_mem_Icc.mpr hab.le
  have hb := right_mem_Icc.mpr hab.le
  constructor
  · rintro ⟨_, _, hne, V, hV, hva, hvb, t, ht, ht'⟩
    obtain ⟨W, hW, haW, hdW⟩ := (isGeodesicCurveOn_univ.mpr hγ).exists_isJacobiFieldOn
      isPreconnected_univ (mem_univ a) (V a)
      (alongCurveWithin (leviCivitaConnection I M) γ V (Icc a b) a)
    have he (s) (hs : s ∈ Icc a b) : W s = V s :=
      hW.eq_of_eq_of_alongCurveWithin_eq_inter hV
        (by simpa only [univ_inter] using (isPreconnected_Icc (a := a) (b := b)))
        ⟨mem_univ a, ha⟩ haW hdW ⟨mem_univ s, hs⟩
    exact ⟨mem_univ _, mem_univ _, hne, W, hW, haW.trans hva, (he b hb).trans hvb,
      t, mem_univ _, by rw [he t ht]; exact ht'⟩
  · rintro ⟨_, _, hne, V, hV, hva, hvb, t, ht, ht'⟩
    refine ⟨ha, hb, hne, V, hV.mono (uniqueDiffOn_Icc hab) (subset_univ _), hva, hvb, ?_⟩
    by_contra! h
    exact ht' (hV.eq_zero_of_forall_mem_Icc_eq_zero isPreconnected_univ hab
      (subset_univ _) h ht)

theorem hasConjugatePoints_iff_segment (hγ : IsGeodesicCurve I γ) :
    HasConjugatePoints I γ ↔ ∃ a b : ℝ, a < b ∧ IsConjugateOn I γ (Icc a b) a b := by
  constructor
  · rintro ⟨a,b,h⟩
    rcases lt_or_gt_of_ne (isConjugateOn_iff.mp h).2.2.1 with hab | hba
    · exact ⟨a,b,hab,(conjugate_segment_iff hab hγ).mpr h⟩
    · exact ⟨b,a,hba,(conjugate_segment_iff hba hγ).mpr (isConjugateOn_comm.mp h)⟩
  · rintro ⟨a,b,hab,h⟩
    exact ⟨a,b,(conjugate_segment_iff hab hγ).mp h⟩

end GrassmannianEquidistribution
