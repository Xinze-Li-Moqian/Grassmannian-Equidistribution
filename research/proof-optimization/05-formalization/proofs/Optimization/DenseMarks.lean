module
public import Optimization.CountableTraces
public import Optimization.FrozenNearby
import Optimization.Direct
public import Grassmannian.Paper.Preliminaries.EquidistributionUpgrade
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
public import Optimization.Frozen

import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.Liouville.RadialFlow
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.MeasureTheory.Probability.Borel
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Common set for powers, nondegenerate marks and probability rigidity
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Common
open Surfaces Surfaces.Alternative Greedy Away

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (r : SmoothMetric B M)
local notation "G" => SmoothMetric B M

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]


include r in
omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem dense_marks_Gδ : IsGδ {g : G | Dense (NondegenerateVectors g)} := by
  let _ := r.sphereSecondCountable
  obtain ⟨b,hb,he,hbasis⟩ := exists_countable_basis r.Sphere
  let H := fun U : Set r.Sphere ↦ {g : G | ∃ (z : g.Sphere) (T : ℝ),
     0 < T ∧ g.flow T z = z ∧ g.NondegenerateReturn z T ∧ g.radial r z ∈ U}
  have ho : ∀ U ∈ b, IsOpen (H U) :=
    fun _ h ↦ isOpen_nondegenerateMarked r ((hbasis.isOpen h).preimage continuous_fst)
  have heq : {g : G | Dense (NondegenerateVectors g)} = ⋂ U ∈ b, H U := by
    ext g
    simp only [mem_ofPred_eq,mem_iInter]
    constructor
    · intro h U hU
      have hn : U.Nonempty := ne_empty_iff_nonempty.mp (fun hu ↦ he (hu ▸ hU))
      have hnh : (g.radial r ⁻¹' U).Nonempty := hn.preimage (g.radial r).surjective
      obtain ⟨z,⟨T,ht,hf,hnd⟩,hz⟩ :=
        h.exists_mem_open ((hbasis.isOpen hU).preimage (g.radial r).continuous) hnh
      exact ⟨z,T,ht,hf,hnd,hz⟩
    · intro h z
      rw [mem_closure_iff]
      intro V hv hz
      have hz' : g.radial r z ∈ r.radial g ⁻¹' V := by
        change r.radial g (g.radial r z) ∈ V
        exact (show r.radial g (g.radial r z) = z from g.radialMap_inverse r z).symm ▸ hz
      obtain ⟨U,hU,_,hsub⟩ := hbasis.mem_nhds_iff.mp
        ((hv.preimage (r.radial g).continuous).mem_nhds hz')
      obtain ⟨w,T,hT,hw,hnd,hwU⟩ := h U hU
      have hwV : r.radial g (g.radial r w) ∈ V := hsub hwU
      rw [show r.radial g (g.radial r w) = w from g.radialMap_inverse r w] at hwV
      exact ⟨w,hwV,T,hT,hw,hnd⟩
  rw [heq]
  exact IsGδ.biInter hb fun _ h ↦ (ho _ h).isGδ

/-- This only compares to the area projection. This is deliberately
weaker than injectivity for all distributions with arbitrary projection. -/
def ConjugateProbability (g : G) : Prop :=
  ¬g.noConjugatePoints → g.admissible = {g.liouville} ∧
    ∀ η : ℕ → ProbabilityMeasure g.Sphere, (∀ t j, (η j).map (g.flow t) = η j) →
      (∀ j, (η j).map g.reverse = η j) →
      Tendsto (fun j ↦ (η j).map g.base) atTop (𝓝 g.areaProbability) →
      Tendsto η atTop (𝓝 g.liouville)

theorem conjugate_probability {g : SmoothMetric B M} (h : Dense (NondegenerateVectors g)) :
    ConjugateProbability g := by
  intro hg
  let _ := g.sphereSecondCountable
  have hu := fixedMetric_wr g hg (fun z _ ↦ h z)
  exact ⟨hu,fun _ ↦ tendsto_of_unique_admissible hu⟩

end Grassmannian.Optimization.Common
