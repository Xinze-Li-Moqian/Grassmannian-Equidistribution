module

public import Grassmannian.Paper.Theorem_1_3.Alternative.FixedMetricRigidity
public import Grassmannian.Paper.Theorem_1_3.Alternative.PeriodicLift
public import Grassmannian.Geometry.OrientationCover.DoubleCover
public import Grassmannian.Dynamics.Flow.TwoBranches

/-!
# Unoriented surfaces and the orientation double cover

The weak criterion uses the return map downstairs, even when the Fourier
part is defined upstairs. In this way a marked period which interchanges
the sheets never has to be replaced by a nondegenerate double iterate.
-/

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

/-- It is enough to find a nonempty open patch of conjugate directions
approximated by nondegenerate periodic vectors. No generic hypothesis on
the pullback metric is made. -/
theorem fixedMetric_on_patch (U : Set S) (hU : IsOpen U) (hne : U.Nonempty)
    (hK : U ⊆ K) (hd : U ⊆ closure (NondegenerateVectors g)) :
    g.admissible = {g.liouville} := by
  by_cases ho : TauCeti.Orientable IB M
  · have hor : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    exact oriented_on_patch g hor.some U hU hne hK hd
  let _ : ConnectedSpace Mc := OrientationLift.connected ho
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(k).toRiemannianMetric⟩
  apply (orientationDoubleCover g).2.2.2.2
  apply oriented_of_germ (k) (canonical B M)
  intro f hf hi
  have hconj (w : (k).Sphere) (hw : sphereProjection g w ∈ U) :
      (k).conjugateDirection w :=
    (conjugateDirection_lift_iff g ho w).mpr (hK hw)
  obtain ⟨w,hw,hbranch⟩ := (sphereTwoSheeted g).invariant_branch hU hne
    (k).flow g.flow (sphereProjection_flow g) f
    (fun w hw ↦ (hf w (hconj w hw)).continuousAt) (fun w hw ↦ hi w (hconj w hw))
  obtain ⟨σ,hσ,ht,hr,hl,hs⟩ := localLift g w
  obtain ⟨V,hV,hVU,hinv⟩ := hbranch σ ht hr
  have hconst : ∀ᶠ y in 𝓝 (sphereProjection g w), f (σ y) = f (σ (sphereProjection g w)) := by
    refine constant_on_section g V (sphereProjection g w) (f ∘ σ) hV (hVU.trans hd) ?_ hinv
    intro e he
    exact SmoothAtDirection.comp_param (σ := σ ∘ e.slice) (by simp)
      (by rw [Function.comp_apply, e.slice_zero, hσ]; exact hf w (hconj w hw)) (hs e he)
  refine ⟨w,hconj w hw,?_⟩
  filter_upwards [hl, ((sphereProjection g).continuous.tendsto w).eventually hconst]
    with z hz he
  rwa [hz,hσ] at he

/-- Fixed metric version used for both generic inputs. -/
theorem fixedMetric (hg : ¬ g.noConjugatePoints)
    (hd : K ⊆ closure (NondegenerateVectors g)) :
    g.admissible = {g.liouville} := by
  have hK : IsOpen K := ((indexCriterion (B := B) (M := M)).2.2.1 g).1
  have hne : (K).Nonempty := by
    by_contra h
    exact hg (g.noConjugatePoints_iff.mpr (fun z hz ↦ h ⟨z,hz⟩))
  exact fixedMetric_on_patch g K hK hne Subset.rfl hd

end Grassmannian.Surfaces.Alternative
