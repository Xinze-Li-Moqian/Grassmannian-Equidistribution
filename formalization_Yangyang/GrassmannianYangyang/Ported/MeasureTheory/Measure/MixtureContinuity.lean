-- Ported from formalization/GrassmannianEquidistribution/MeasureTheory/Measure/MixtureContinuity.lean (last changed 7f9e95840, sha256 799647d25cacc5f1971790e611e6457d7beec74a8af56f5948c23118a11ac97c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.MeasureTheory.Measure.Mixture
import GrassmannianYangyang.Ported.MeasureTheory.Measure.Parametric

/-!
# Weak continuity of mixtures with a variable kernel on compact spaces
-/

@[expose] public section

open MeasureTheory Filter
open scoped Topology

namespace GrassmannianEquidistribution

variable {P X Y : Type*} [TopologicalSpace P] [TopologicalSpace X] [MeasurableSpace X]
  [BorelSpace X] [CompactSpace X] [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  [CompactSpace Y] [HasOuterApproxClosed Y]

theorem continuous_mixture {a : P → ProbabilityMeasure X} {K : P → C(X, ProbabilityMeasure Y)}
    (ha : Continuous a) (hK : Continuous (fun p : P × X ↦ K p.1 p.2)) :
    Continuous (fun p ↦ mixture (a p) (K p)) := by
  refine ProbabilityMeasure.continuous_iff_forall_continuous_integral.mpr fun F ↦ ?_
  have h : Continuous (fun p : P × X ↦ ∫ y, F y ∂(K p.1 p.2 : Measure Y)) :=
    ProbabilityMeasure.continuous_iff_forall_continuous_integral.mp hK F
  change Continuous (fun p ↦ ∫ y, F.toContinuousMap y ∂(mixture (a p) (K p) : Measure Y))
  simp_rw [integral_mixture]
  apply continuous_iff_continuousAt.mpr
  intro p
  exact tendsto_integral_parametric (continuous_id.tendsto p)
    (((ProbabilityMeasure.toFiniteMeasure_isEmbedding X).continuous.comp ha).tendsto p) ⟨_, h⟩

end GrassmannianEquidistribution
