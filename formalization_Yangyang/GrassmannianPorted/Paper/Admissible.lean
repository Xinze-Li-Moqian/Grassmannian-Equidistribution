-- Ported from formalization/GrassmannianEquidistribution/Paper/Admissible.lean (last changed d40ad8a472, sha256 60f05d2da1a412a54e1a33d47d2bc597c7d886dfed74eb02f8b8e4b246c13d36).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Dynamics.Flow
public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure

/-!
# Admissible probabilities

In the manuscript `Y` is the unit tangent bundle, `φ` the geodesic flow, `R` reversal,
and `π` the projection to the base `M`. The input `area` is already normalized.
The three conditions concern the measure alone. The geometry is supplied separately.
-/

@[expose] public section

open MeasureTheory

namespace GrassmannianEquidistribution

variable {Y M : Type*} [TopologicalSpace Y] [TopologicalSpace M]
  [MeasurableSpace Y] [MeasurableSpace M]

/-- The three pushforward identities of `def:admissible` in the working manuscript. -/
structure IsAdmissible [BorelSpace Y] [BorelSpace M]
    (φ : Flow ℝ Y) (R : C(Y, Y)) (π : C(Y, M))
    (area : ProbabilityMeasure M) (μ : ProbabilityMeasure Y) : Prop where
  /-- Geodesic flow invariance at every real time. -/
  flowInvariant (t : ℝ) : μ.map (φ t) = μ
  /-- Invariance under reversal of the velocity. -/
  reversalInvariant : μ.map R = μ
  /-- Projection to normalized Riemannian area. -/
  areaProjection : μ.map π = area

/-- The set denoted by `𝒫_g` once the geometric data of a metric are supplied. -/
def admissibleProbabilities [BorelSpace Y] [BorelSpace M]
    (φ : Flow ℝ Y) (R : C(Y, Y)) (π : C(Y, M))
    (area : ProbabilityMeasure M) : Set (ProbabilityMeasure Y) :=
  {μ | IsAdmissible φ R π area μ}

end GrassmannianEquidistribution
