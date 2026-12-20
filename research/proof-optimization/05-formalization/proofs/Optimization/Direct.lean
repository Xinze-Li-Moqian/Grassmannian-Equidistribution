module

public import Grassmannian.Paper.Theorem_1_3.Alternative.SmoothRegularity
public import Grassmannian.Paper.Theorem_1_3.Alternative.TransverseSection

public import Grassmannian.Paper.Theorem_1_3.Alternative.OrientationCover
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.LiftSupport
import Optimization.Cone
import Optimization.Gap

/-!
# Propagating the Wronskian argument through the alternative rigidity proof

The declaration bodies below adapt SmoothRegularity, FixedMetricRigidity
and OrientationCover of the captured alternative proof. The changes use
the Wronskian twice, at the microlocal and the missing support stages.
This module lets one check the resulting dependency graph at the final
statements, even for a nonorientable surface.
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
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "m₀" => pairing (liouville g)
local notation "Θ" => AddCircle (2 * π)
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)

open scoped ComplexConjugate Distributions

/-- The strictly positive part of a probability distribution. Its invariance
is a separate hypothesis, obtained from admissibility below. -/
theorem smooth_positive_wr (μ : ProbabilityMeasure S) (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o u → WeakFirstIntegral o u →
    (∀ f : S → ℂ, SmoothTest o f →
      HasSum (fun n : ℕ ↦ pairing μ.toMeasure (dualMode o ((n : ℤ) + 1) f)) (u f)) →
    ∃ f : S → ℂ, RepresentsOn o (liouville g) u f K := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hd hX hs
  exact smooth_of_cone_wr g o u hd hX fun c _ _ hw ↦
    smoothCone g o μ u hs c _ (chartDist_lawOn o u hd c) hw

/-- Reduction to a constant germ. The probability in this argument is
arbitrary, even when the density input comes from a particular limit. -/
theorem oriented_of_germ_wr :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, (∀ z ∈ K, SmoothAtDirection o f z) →
      (∀ z ∈ K, ∀ t, f (g.flow t z) = f z) →
      ∃ p ∈ K, ∀ᶠ z in 𝓝 p, f z = f p) →
    admissible g = {liouville g} := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hpatch
  ext μ
  rw [Set.mem_singleton_iff]
  constructor
  · intro hμ
    obtain ⟨F,_,hd,hX,hm,hs,hreal⟩ := positivePart_smooth g o μ hμ
    obtain ⟨f,hf⟩ := smooth_positive_wr g o μ _ hd hX hs
    obtain ⟨p,hp,hc⟩ := hpatch f hf.1 (invariant_on_conjugate g o _ f hX hf)
    have hu := zero_of_constant_germ g o _ f p hp hd hX
      (fun k hk ↦ hm k (hk.trans zero_le_one)) hf hc
    apply probability_eq_of_smooth_tests g o μ (liouville g)
    intro ψ hψ
    rw [hreal ψ hψ, hu ψ hψ, hu (fun z ↦ conj (ψ z)) hψ.conj, map_zero, add_zero, add_zero]
  · rintro rfl
    exact liouvilleMemAdmissible g

include o in
/-- No restriction is imposed on the dynamics outside the chosen patch. -/
theorem oriented_on_patch_wr (U : Set S) (hU : IsOpen U) (hne : U.Nonempty)
    (hK : U ⊆ K) (hd : U ⊆ closure (NondegenerateVectors g)) :
    admissible g = {liouville g} := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨p,hp⟩ := hne
  apply oriented_of_germ_wr g o
  intro f hf hi
  exact ⟨p,hK hp,constant_on_patch g o U p f (hU.mem_nhds hp) hd (hf p (hK hp))
    (fun z hz t _ ↦ hi z (hK hz) t)⟩

end Grassmannian.Surfaces.Alternative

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
theorem supportInclusion_wr (μ : ProbabilityMeasure S) (hμ : μ ∈ g.admissible) :
    K ⊆ μ.toMeasure.support := by
  by_cases ho : TauCeti.Orientable IB M
  · have hor : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    exact Grassmannian.Optimization.support_wronskian g hor.some μ hμ
  · let _ : ConnectedSpace Mc := OrientationLift.connected ho
    have hν := ((orientationDoubleCover g).1 μ hμ).1
    intro z hz
    obtain ⟨w,rfl⟩ := (sphereTwoSheeted g).surjective z
    have hw := (conjugateDirection_lift_iff g ho w).mpr hz
    have hs := Grassmannian.Optimization.support_wronskian (k) (canonical B M) _ hν hw
    exact (liftSupport g μ ho hμ).2 ⟨w,hs,rfl⟩

/-- It is enough to find a nonempty open patch of conjugate directions
approximated by nondegenerate periodic vectors. No generic hypothesis on
the pullback metric is made. -/
theorem fixedMetric_on_patch_wr (U : Set S) (hU : IsOpen U) (hne : U.Nonempty)
    (hK : U ⊆ K) (hd : U ⊆ closure (NondegenerateVectors g)) :
    g.admissible = {g.liouville} := by
  by_cases ho : TauCeti.Orientable IB M
  · have hor : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    exact oriented_on_patch_wr g hor.some U hU hne hK hd
  let _ : ConnectedSpace Mc := OrientationLift.connected ho
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(k).toRiemannianMetric⟩
  apply (orientationDoubleCover g).2.2.2.2
  apply oriented_of_germ_wr (k) (canonical B M)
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
theorem fixedMetric_wr (hg : ¬ g.noConjugatePoints)
    (hd : K ⊆ closure (NondegenerateVectors g)) :
    g.admissible = {g.liouville} := by
  have hK : IsOpen K := ((indexCriterion (B := B) (M := M)).2.2.1 g).1
  have hne : (K).Nonempty := by
    by_contra h
    exact hg (g.noConjugatePoints_iff.mpr (fun z hz ↦ h ⟨z,hz⟩))
  exact fixedMetric_on_patch_wr g K hK hne Subset.rfl hd

end Grassmannian.Surfaces.Alternative

