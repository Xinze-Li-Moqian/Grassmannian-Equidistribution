module

public import GrassmannianEquidistribution.Paper.Examples.FlatWaveFront

/-!
# A concrete three-dimensional angular chart

There are no geometric hypotheses in this example. Its input consists of
the two spatial frequency components and the angular frequency.
-/

@[expose] public section

noncomputable section

open MeasureTheory TopologicalSpace
open scoped Distributions RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal.FlatModel

abbrev Plane := EuclideanSpace ℝ (Fin 2)
abbrev Phase := WithLp 2 (Plane × ℝ)

def coordinates : (Plane × ℝ) ≃L[ℝ] Phase :=
  (WithLp.prodContinuousLinearEquiv 2 ℝ Plane ℝ).symm

def boundarySeries : 𝓓'((⊤ : Opens Phase), ℂ) := hardySeries ⊤ coordinates

private theorem standard_span (w : Plane) :
    ∃ r s : ℝ, w = r • EuclideanSpace.single (0 : Fin 2) (1 : ℝ) +
      s • EuclideanSpace.single (1 : Fin 2) (1 : ℝ) := by
  refine ⟨w 0, w 1, PiLp.ext ?_⟩
  simp [Fin.forall_fin_two, PiLp.single_apply]

/-- At angle zero the two wave front fibers of the distribution
∑_{k≥1} exp(ikθ) are exactly the strictly positive angular ray. -/
theorem boundarySeries_origin (w : Plane) (s : ℝ) :
    ((0, coordinates (w, s)) ∈ chartAnalyticWaveFrontSet boundarySeries ↔ w = 0 ∧ 0 < s) ∧
    ((0, coordinates (w, s)) ∈ boundarySeries.waveFrontSet ↔ w = 0 ∧ 0 < s) := by
  have he : MeasurePreserving coordinates volume volume := WithLp.volume_preserving_toLp _ _
  have h := waveFront_fiber he standard_span (coordinates (w, s))
  have hp : ((∀ v : Plane, ⟪coordinates (v, 0), coordinates (w, s)⟫ = 0) ∧
      0 < ⟪coordinates (0, 1), coordinates (w, s)⟫) ↔ w = 0 ∧ 0 < s := by
    simp only [coordinates, WithLp.prodContinuousLinearEquiv_symm_apply, WithLp.prod_inner_apply,
      inner_zero_left, zero_add, add_zero, Real.inner_apply, one_mul]
    constructor
    · rintro ⟨hh, hs⟩
      exact ⟨inner_self_eq_zero.mp (hh w), hs⟩
    · rintro ⟨rfl, hs⟩
      exact ⟨fun _ ↦ inner_zero_right _, hs⟩
  exact ⟨h.1.trans hp, h.2.trans hp⟩

end GrassmannianEquidistribution.Microlocal.FlatModel
