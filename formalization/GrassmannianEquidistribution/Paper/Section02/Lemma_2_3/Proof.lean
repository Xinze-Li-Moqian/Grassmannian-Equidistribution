module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Segment
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Invariance
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Persistence

/-!
# `lem:index-criterion`

The strict index counts only interior conjugate times. Extend past a
conjugate endpoint before applying it. Conversely put the entire
topological support of the given test inside the open segment.
-/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open TopologicalSpace MeasureTheory BoundedContinuousFunction CovariantDerivative
open scoped InnerProductSpace Distributions

namespace SmoothMetric

variable [T2Space M] [CompactSpace M] [Fact (Module.finrank ℝ B = 2)] (g : SmoothMetric B M)

theorem conjugateDirection_iff_negativeIndex (hm : External.MorseIndex B M) (z : g.Sphere) :
    g.conjugateDirection z ↔ g.negativeIndex z := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let γ : ℝ → M := fun t ↦ g.base (g.flow t z)
  have hγ : IsGeodesicCurve IB γ :=
    isGeodesicCurveOn_univ.mp (UnitTangent.geodesic z).isGeodesicCurveOn
  change HasConjugatePoints IB γ ↔ _
  rw [hasConjugatePoints_iff_segment hγ]
  constructor
  · rintro ⟨a,t,hat,h⟩
    have ht : t < t+1 := by linarith
    obtain ⟨f,hf⟩ := (g.interior_conjugate_iff_negative_test hm z a (t+1)
      (hat.trans ht)).mp ⟨t, ⟨hat, ht⟩, h⟩
    exact ⟨f, f.contDiff, f.hasCompactSupport, hf⟩
  · rintro ⟨f,hf,hs,hn⟩
    obtain ⟨a,ha⟩ := (show IsCompact (tsupport f) from hs).bddBelow
    obtain ⟨b,hb⟩ := (show IsCompact (tsupport f) from hs).bddAbove
    have hab : a-1 < max a b + 1 := by linarith [le_max_left a b]
    have hsub : tsupport f ⊆ Ioo (a-1) (max a b+1) :=
      fun t ht ↦ ⟨sub_one_lt _ |>.trans_le (ha ht),
        ((hb ht).trans (le_max_right a b)).trans_lt (lt_add_one _)⟩
    obtain ⟨t,ht,h⟩ := (g.interior_conjugate_iff_negative_test hm z _ _ hab).mpr
      ⟨⟨f,hf,hs,hsub⟩, hn⟩
    exact ⟨_, t, ht.1, h⟩

theorem isOpen_conjugateDirection (hm : External.MorseIndex B M) :
    IsOpen {z : g.Sphere | g.conjugateDirection z} := by
  simp_rw [g.conjugateDirection_iff_negativeIndex hm]
  exact g.isOpen_negativeIndex

theorem conjugateDirection_flow (hm : External.MorseIndex B M) (t : ℝ) (z : g.Sphere) :
    g.conjugateDirection (g.flow t z) ↔ g.conjugateDirection z := by
  simp_rw [g.conjugateDirection_iff_negativeIndex hm, g.negativeIndex_flow]

theorem conjugateDirection_reverse (hm : External.MorseIndex B M) (z : g.Sphere) :
    g.conjugateDirection (g.reverse z) ↔ g.conjugateDirection z := by
  simp_rw [g.conjugateDirection_iff_negativeIndex hm, g.negativeIndex_reverse]

theorem noConjugatePoints_iff_no_negative (hm : External.MorseIndex B M) :
    g.noConjugatePoints ↔ ∀ z : g.Sphere, ¬g.negativeIndex z := by
  simp_rw [g.noConjugatePoints_iff, g.conjugateDirection_iff_negativeIndex hm]

theorem isClosed_noConjugatePoints (hm : External.MorseIndex B M) :
    IsClosed {h : SmoothMetric B M | h.noConjugatePoints} := by
  convert (isOpen_exists_negativeIndex (B := B) (M := M)).isClosed_compl using 1
  ext h
  change h.noConjugatePoints ↔ ¬ ∃ z : h.Sphere, h.negativeIndex z
  rw [not_exists]
  exact h.noConjugatePoints_iff_no_negative hm

end SmoothMetric
end GrassmannianEquidistribution
