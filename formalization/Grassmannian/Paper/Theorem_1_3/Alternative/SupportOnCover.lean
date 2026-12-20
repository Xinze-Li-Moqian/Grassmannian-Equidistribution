module

public import Grassmannian.Paper.Theorem_1_3.Alternative.OrientationCover
public import Grassmannian.Paper.Theorem_1_3.Alternative.PeriodicLift
public import Grassmannian.Paper.Theorem_1_3.Alternative.SupportBridge
public import Grassmannian.Geometry.OrientationCover.DoubleCover
public import Grassmannian.Dynamics.Flow.TwoBranches
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.LiftSupport

/-! # Support inclusion by lifting the admissible probability -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M)

local notation "S" => UnitSphere g
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)

open scoped Grassmannian.OrientationLift
open Grassmannian.OrientationLift

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M
local notation "k" => OrientationLift.metric g

/-- Any admissible probability has all conjugate directions in its support.
The regularity step for this proof is internal to the alternative route. -/
theorem supportInclusion (μ : ProbabilityMeasure S) (hμ : μ ∈ g.admissible) :
    K ⊆ μ.toMeasure.support := by
  by_cases ho : TauCeti.Orientable IB M
  · have hor : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    exact support_oriented g hor.some μ hμ
  · let _ : ConnectedSpace Mc := OrientationLift.connected ho
    have hν := ((orientationDoubleCover g).1 μ hμ).1
    intro z hz
    obtain ⟨w,rfl⟩ := (sphereTwoSheeted g).surjective z
    have hw := (conjugateDirection_lift_iff g ho w).mpr hz
    have hs := support_oriented (k) (canonical B M) _ hν hw
    exact (liftSupport g μ ho hμ).2 ⟨w,hs,rfl⟩

end Grassmannian.Surfaces.Alternative
