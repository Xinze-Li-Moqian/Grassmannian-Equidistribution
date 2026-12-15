module

public import GrassmannianYangyang.Library.Hyperbolic.TightSpanAssembly
public import GrassmannianYangyang.Frozen.Hyperbolic.TightFourPoint
public import GrassmannianYangyang.Frozen.Hyperbolic.TightGeodesic

/-!
# Same-parameter geodesic extension

Use the tight-span extension from Lang, Proposition 1.3, for the ambient-space
step of Gouëzel's AFP theory `Morse_Gromov_Theorem` and the quantitative
Morse lemma of Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

universe u

namespace GrassmannianYangyang.Hyperbolic.Provider

/-- Embed a nonempty hyperbolic space isometrically in a geodesic space
with the same Gromov product parameter. -/
theorem sameDeltaGeodesicExtension (X : Type u) [MetricSpace X] [Nonempty X]
    {δ : ℝ} (hδ : ProductBound X δ) :
    ∃ Y : Type u, ∃ m : MetricSpace Y,
      letI : MetricSpace Y := m
      ∃ i : X → Y, Isometry i ∧ ProductBound Y δ ∧ HasSegments Y :=
  sameDeltaExtensionOfTightSpan X hδ.1 tightGeodesic
    (tightFourPoint ((productBound_iff_fourPoint δ hδ.1).mp hδ))

end GrassmannianYangyang.Hyperbolic.Provider
