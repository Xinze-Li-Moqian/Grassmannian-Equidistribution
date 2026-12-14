-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Transport.lean (last changed 7f9e95840, sha256 cd10064c5f5a4aa602ea8baeae1bcf696b091684278cc282ba4abd67cf2a09cf).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Admissible
public import GrassmannianYangyang.Ported.MeasureTheory.Measure.WeightedProbability

/-!
# Transport of the three identities in `def:admissible`

The phase and base maps need only intertwine the specified dynamics and
projections. This also applies to maps that are many-to-one.
-/

@[expose] public section

open MeasureTheory Function

namespace GrassmannianEquidistribution

variable {Y Z M N : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
  [TopologicalSpace M] [TopologicalSpace N] [MeasurableSpace Y] [MeasurableSpace Z]
  [MeasurableSpace M] [MeasurableSpace N] [BorelSpace Y] [BorelSpace Z] [BorelSpace M]
  [BorelSpace N]

theorem probability_map_inverse {f : Y → Z} {h : Z → Y} (hf : Continuous f)
    (hh : Continuous h) (hi : LeftInverse h f) (μ : ProbabilityMeasure Y) :
    (μ.map f).map h = μ := by
  rw [map_probability_comp μ hf.measurable hh.measurable, hi.id]
  exact ProbabilityMeasure.toMeasure_injective Measure.map_id

theorem IsAdmissible.push {φ : Flow ℝ Y} {ψ : Flow ℝ Z} {R : C(Y, Y)} {S : C(Z, Z)}
    {π : C(Y, M)} {ρ : C(Z, N)} {a : ProbabilityMeasure M} {μ : ProbabilityMeasure Y}
    (h : IsAdmissible φ R π a μ) {F : Y → Z} {f : M → N}
    (hF : Continuous F) (hf : Continuous f)
    (hφ : ∀ t, Semiconj F (φ t) (ψ t)) (hR : Semiconj F R S)
    (hπ : ∀ y, f (π y) = ρ (F y)) : IsAdmissible ψ S ρ (a.map f) (μ.map F) := by
  constructor
  · intro t
    rw [map_probability_comp μ hF.measurable (ψ.continuous_toFun t).measurable,
      ← (hφ t).comp_eq, ← map_probability_comp μ (φ.continuous_toFun t).measurable
        hF.measurable, h.flowInvariant]
  · rw [map_probability_comp μ hF.measurable S.continuous.measurable,
      ← hR.comp_eq, ← map_probability_comp μ R.continuous.measurable hF.measurable,
      h.reversalInvariant]
  · rw [map_probability_comp μ hF.measurable ρ.continuous.measurable,
      ← show f ∘ π = ρ ∘ F from funext hπ,
      ← map_probability_comp μ π.continuous.measurable hf.measurable, h.areaProjection]

end GrassmannianEquidistribution
