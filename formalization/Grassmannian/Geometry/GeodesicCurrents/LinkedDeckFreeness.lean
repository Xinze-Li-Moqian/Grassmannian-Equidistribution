module

import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection

import Grassmannian.Geometry.GeodesicCurrents.MixedIntersectionBound.DeckFreeness

public import Grassmannian.Geometry.GeodesicCurrents.CurrentIntersection
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

/-!
# Linked ideal pairs and deck freeness on the Poincaré disk

The diagonal action is free because distinct linked Klein chords
determine a unique point in the disk.
-/

@[expose] public noncomputable section

open Bundle Filter Function Module Set TauCeti
open scoped ContDiff ENNReal Manifold Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.LinkedDeck

universe u v

/-- Open unit disk in `ℂ`. -/
abbrev ADisk : Set ℂ := Metric.ball 0 1
/-- Closed unit disk in `ℂ`. -/
abbrev AClosedDisk : Set ℂ := Metric.closedBall 0 1
/-- Ideal boundary circle in `ℂ`. -/
abbrev ACircle : Set ℂ := Metric.sphere 0 1
/-- Unordered pairs of distinct ideal endpoints encoded by elementary symmetric polynomials. -/
abbrev AEndPairs : Type :=
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
/-- Space of continuous paths from `ℝ` to the open unit disk. -/
abbrev APaths : Type := C(ℝ, ADisk)

/-- Two-dimensional determinant on `ℂ` viewed as `ℝ²`. -/
def aDet (z w : ℂ) : ℝ := z.re * w.im - z.im * w.re

/-- Every point of `ADisk` has norm strictly less than `1`. -/
lemma adisk_norm_lt (z : ADisk) : ‖z.val‖ < 1 :=
  mem_ball_zero_iff.mp z.property

/-- Every point of `ADisk` has squared norm strictly less than `1`. -/
lemma adisk_normSq_lt (z : ADisk) : Complex.normSq z.val < 1 := by
  have hz := adisk_norm_lt z
  rw [Complex.normSq_eq_norm_sq]
  nlinarith [norm_nonneg z.val]

/-- Every point of `ACircle` has norm equal to `1`. -/
lemma acircle_norm (a : ACircle) : ‖a.val‖ = 1 :=
  mem_sphere_zero_iff_norm.mp a.property

/-- A unit-modulus complex number multiplied by its conjugate equals `1`. -/
lemma circle_mul_conj_eq_one {a : ℂ} (ha : ‖a‖ = 1) : a * starRingEnd ℂ a = 1 := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, ha]; norm_num

/-- Equal sum and product determine an unordered pair of complex numbers uniquely. -/
lemma unit_roots_eq_of_sum_mul {a b c d : ℂ}
    (hs : a + b = c + d) (hm : a * b = c * d) : (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  have hfac : (a - c) * (a - d) = 0 := by
    calc (a - c) * (a - d) = a * a - (c + d) * a + c * d := by ring
      _ = a * a - (a + b) * a + a * b := by rw [hs, hm]
      _ = 0 := by ring
  rcases mul_eq_zero.mp hfac with hac | had
  · left
    have h1 : a = c := sub_eq_zero.mp hac
    exact ⟨h1, by linear_combination hs - h1⟩
  · right
    have h1 : a = d := sub_eq_zero.mp had
    exact ⟨h1, by linear_combination hs - h1⟩

/-- The linked endpoint-pair relation is open in `AEndPairs × AEndPairs`. -/
lemma isOpen_linked {Γ : Type u} [Group Γ] (action : Γ →* (AEndPairs ≃ₜ AEndPairs)) :
    IsOpen (currentIntersection action).1 :=
  KleinCover.linked_open action

/-- No unordered endpoint pair is linked with itself. -/
lemma self_not_linked {Γ : Type u} [Group Γ]
    (action : Γ →* (AEndPairs ≃ₜ AEndPairs)) (q : AEndPairs) :
    (q, q) ∉ (currentIntersection action).1 :=
  fun hq ↦ ((KleinCover.linked_iff_chords_cross action (q,q)).mp hq).1 rfl

/-- The diagonal deck action on linked unordered ideal endpoint pairs is free. -/
lemma action_free_on_linked
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ ADisk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))))
    (deck : FundamentalGroup M o →* (AClosedDisk ≃ₜ AClosedDisk))
    (boundary : FundamentalGroup M o →* (ACircle ≃ₜ ACircle))
    (action : FundamentalGroup M o →* (AEndPairs ≃ₜ AEndPairs))
    (hdeck_disk : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
        (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val = (e (δ • x)).val)
    (hdeck_circle : ∀ (δ : FundamentalGroup M o) (z : ACircle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (haction : ∀ (δ : FundamentalGroup M o) (a b : ACircle) (q : AEndPairs),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    {γ : FundamentalGroup M o} {q₁ q₂ : AEndPairs}
    (hlink : (q₁, q₂) ∈ (currentIntersection action).1)
    (h1 : action γ q₁ = q₁) (h2 : action γ q₂ = q₂) : γ = 1 := by
  exact MixedIntersectionBound.action_free_on_linked h o e hdist deck boundary action
    hdeck_disk hdeck_circle haction (q₁, q₂) hlink γ 1 (by
      simp only [map_one, Homeomorph.one_apply, h1, h2])

/-- A universal cover homeomorphic to the unit disk has countable fundamental group. -/
lemma countable_fundamentalGroup
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [ConnectedSpace M]
    (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ ADisk) :
    Countable (FundamentalGroup M o) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : SecondCountableTopology (UniversalCover o) := e.secondCountableTopology
  have hcov := UniversalCover.isQuotientCoveringMap (x₀ := o)
  have _ := hcov.isCancelSMul
  obtain ⟨x₀, _⟩ := hcov.surjective o
  exact MixedIntersectionBound.countable_deck_of_cover (UniversalCover.isCoveringMap o)
    (fun γ x ↦ hcov.map_smul γ) x₀

end Grassmannian.Surfaces.LinkedDeck
