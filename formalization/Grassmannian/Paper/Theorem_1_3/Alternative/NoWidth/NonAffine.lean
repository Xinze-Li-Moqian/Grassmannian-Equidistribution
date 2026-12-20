module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.AffineSlice
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.BandDensity

/-! The common interface between the submersion estimate and the rank obstruction. -/

open MeasureTheory Module Set
open scoped ContDiff Manifold
@[expose] public noncomputable section

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- At least one smooth test has a non-affine mean on every prescribed closed
subband of positive width centred at the conjugate torus. -/
theorem Band.exists_nonaffine {g : SmoothMetric B M} (b : Band g) {δ : ℝ}
    (hδ : 0 < δ) (hd : δ < b.r) :
    ∃ f : C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯, ¬ ∃ a c : ℝ, ∀ i ∈ Icc (-δ) δ,
      (∫ x, f (g.base (b.F (x,i))) ∂DiscreteDrift.phaseLaw) = a + i * c := by
  by_contra! h
  exact b.no_bounded_density (b.center_density hδ hd h)

end Grassmannian.NoWidth
