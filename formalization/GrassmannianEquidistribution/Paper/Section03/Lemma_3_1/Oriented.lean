module

public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.RegularLocus
public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.StrictSign
public import GrassmannianEquidistribution.Paper.Section02.Disintegration.Proof
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_4.Proof

/-!
# Lemma 3.1 (`lem:support`) on a closed connected oriented surface

The same representative is used at all points of the orbit.
Only its imaginary part enters the normal Jacobi equation.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric
local notation "IB" => 𝓘(ℝ, B)
open Finset Surface
open scoped ComplexConjugate
namespace SmoothMetric

variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  {μ : ProbabilityMeasure g.Sphere}

include o in
theorem lemma31_oriented (hp : External.BLPSmoothProjection B M)
    (he : External.BLPExpansion B M) (hs : External.BLPSzego B M)
    (hl : External.Liouville B M)
    (hb : External.BLPSingularSupport B M) (hm : External.MorseIndex B M)
    (h : μ ∈ g.admissible) (z : g.Sphere) (hz : g.conjugateDirection z) :
    z ∈ (μ : Measure g.Sphere).support := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have : SecondCountableTopology (UnitTangent IB M) := g.sphereSecondCountable
  let m := (g.liouville : Measure g.Sphere)
  have : Measure.IsOpenPosMeasure m := g.liouville_open_pos
  by_contra hout
  obtain ⟨u,_,hs,_,hX,_,_,hr⟩ := g.admissible_regular o hp he hs hl hb h
  obtain ⟨F,hF⟩ := exists_representative o m u
  have hreg (t : ℝ) := hF (g.flow t z)
    (hr _ ((g.conjugateDirection_flow hm t z).mpr hz))
  have hi : ∀ t, m.map (UnitTangent.flow IB M t) = m := by
    have ha := g.liouville_admissible_oriented hl o
    change IsAdmissible _ _ _ _ g.liouville at ha
    exact fun t ↦ congrArg ProbabilityMeasure.toMeasure (ha.flowInvariant t)
  let j : ℝ → ℝ := fun t ↦ -(verticalDerivative o F (g.flow t z)).im
  obtain ⟨hj,hj'⟩ := jacobi_on_regular_locus (z := z) (f := F) (m := m) hX hi hreg
  apply g.no_positive_jacobi hm hz (j := j) hj ?_
  · intro t
    obtain ⟨U,hU,ht,hrep⟩ := hreg t
    have hout' := mt (g.support_flow_iff h t z).mp hout
    change IsAdmissible _ _ _ _ μ at h
    have hsign := hrep.vertical_im_le (μ := (μ : Measure g.Sphere)) hU
      (fun _ hf ↦ g.pairing_average o h.areaProjection hf) hs ht hout'
    exact neg_pos.mpr (lt_of_le_of_lt hsign (by norm_num))
  · intro t
    rw [ContMDiffRiemannianMetric.scalarCurvature_def]
    exact hj' t

end SmoothMetric
end GrassmannianEquidistribution
