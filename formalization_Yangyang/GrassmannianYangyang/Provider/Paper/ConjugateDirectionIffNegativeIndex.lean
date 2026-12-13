module

public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.NormalIndex

import GrassmannianYangyang.Frozen.Paper.MorseIndex
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Segment

/-!
Adapted from the complete-line argument of the strict library's
`SmoothMetric.conjugateDirection_iff_negativeIndex` in Section02/Lemma_2_3/Proof.lean.
The segment criterion uses the frozen Morse index witness on this surface.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider

universe u v

/-- A complete unit-speed geodesic has conjugate times exactly when some
smooth compactly supported normal variation has strictly negative index. -/
theorem conjugateDirection_iff_negativeIndex
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (z : UnitSphere g) :
    HasConjugatePoints g (fun t : ℝ ↦ baseProjection g (geodesicFlow g t z)) ↔
      ∃ (b : ℝ → ℝ), ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let γ : ℝ → M := fun t ↦ baseProjection g (geodesicFlow g t z)
  have hγ : IsGeodesicCurve 𝓘(ℝ, B) γ := isGeodesicCurveOn_univ.mp
    (GrassmannianEquidistribution.UnitTangent.geodesic z).isGeodesicCurveOn
  have segment := GrassmannianEquidistribution.SmoothMetric.interior_conjugate_iff_negative_test
    g (morseIndex B M) z
  change GrassmannianEquidistribution.HasConjugatePoints 𝓘(ℝ, B) γ ↔ _
  rw [GrassmannianEquidistribution.hasConjugatePoints_iff_segment hγ]
  constructor
  · rintro ⟨a, t, hat, h⟩
    obtain ⟨f, hf⟩ := (segment a (t + 1) (hat.trans (lt_add_one t))).mp
      ⟨t, ⟨hat, lt_add_one t⟩, h⟩
    exact ⟨f, f.contDiff, f.hasCompactSupport, hf⟩
  · rintro ⟨f, hf, hs, hn⟩
    obtain ⟨a, ha⟩ := (show IsCompact (tsupport f) from hs).bddBelow
    obtain ⟨b, hb⟩ := (show IsCompact (tsupport f) from hs).bddAbove
    have hab : a - 1 < max a b + 1 :=
      ((sub_one_lt a).trans_le (le_max_left a b)).trans (lt_add_one _)
    have hsub : tsupport f ⊆ Ioo (a - 1) (max a b + 1) :=
      fun _ ht ↦ ⟨(sub_one_lt _).trans_le (ha ht),
        ((hb ht).trans (le_max_right a b)).trans_lt (lt_add_one _)⟩
    obtain ⟨t, ht, h⟩ := (segment _ _ hab).mpr ⟨⟨f, hf, hs, hsub⟩, hn⟩
    exact ⟨_, t, ht.1, h⟩

end GrassmannianYangyang.Provider
