-- Ported from formalization/GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean (last changed 7f9e95840c, sha256 2ec258029082e3a730d008a0a17fc800d7eb86e376030ead05e23f9535857dfc).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.MeasureTheory.Measure.Mixture
public import GrassmannianYangyang.Ported.MeasureTheory.Measure.WeightedProbability
public import Mathlib.MeasureTheory.Measure.DiracProba

/-! # Equal-weight lifts through a double covering

A probability upstairs is the lift exactly when it is deck-invariant
and has the correct pushforward. Compactness gives the quotient topology.
-/

@[expose] public noncomputable section

open MeasureTheory Function Set

namespace GrassmannianEquidistribution

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The two points of each fiber are exchanged by `d`. -/
structure TwoSheeted (p : C(X, Y)) (d : C(X, X)) : Prop where
  surjective : Surjective p
  involutive : Involutive d
  free : ∀ x, d x ≠ x
  fiber : ∀ x x', p x' = p x ↔ x' = x ∨ x' = d x

namespace TwoSheeted

variable {p : C(X, Y)} {d : C(X, X)} (h : TwoSheeted p d)

include h in
theorem proj_deck (x : X) : p (d x) = p x :=
  (h.fiber x _).mpr (.inr rfl)

variable [MeasurableSpace X] [BorelSpace X] [T2Space X] [CompactSpace X] [T2Space Y]

def conditional (h : TwoSheeted p d) : C(Y, ProbabilityMeasure X) := by
  let K (x : X) := midpointProbability (diracProba x) (diracProba (d x))
  refine ⟨K ∘ surjInv h.surjective, ?_⟩
  rw [(p.continuous.isClosedMap.isQuotientMap p.continuous h.surjective).continuous_iff]
  have hk : (K ∘ surjInv h.surjective) ∘ p = K := by
    funext x
    change K (surjInv h.surjective (p x)) = K x
    rcases (h.fiber x _).mp (surjInv_eq h.surjective (p x)) with hx|hx
    · rw [hx]
    · simp only [hx, K, h.involutive x, midpointProbability_comm (diracProba (d x))]
  rw [hk]
  refine ProbabilityMeasure.continuous_iff_forall_continuous_integral.mpr fun f ↦ ?_
  change Continuous (fun x ↦ ∫ a, f.toContinuousMap a ∂(K x : Measure X))
  have hK (x : X) : (∫ a, f.toContinuousMap a ∂(K x : Measure X)) = (f x + f (d x)) / 2 := by
    unfold K
    rw [integral_midpointProbability]
    simp [diracProba]
  simp_rw [hK]
  exact (f.continuous.add (f.continuous.comp d.continuous)).div_const _

theorem conditional_proj (x : X) :
    h.conditional (p x) = midpointProbability (diracProba x) (diracProba (d x)) := by
  let y := surjInv h.surjective (p x)
  change midpointProbability (diracProba y) (diracProba (d y)) = _
  rcases (h.fiber x y).mp (surjInv_eq h.surjective (p x)) with hx|hx
  · rw [hx]
  · rw [hx, h.involutive, midpointProbability_comm]

variable [MeasurableSpace Y] [BorelSpace Y] [HasOuterApproxClosed X]

def lift (h : TwoSheeted p d) (μ : ProbabilityMeasure Y) : ProbabilityMeasure X :=
  mixture μ h.conditional

theorem integral_lift (μ : ProbabilityMeasure Y) (f : C(X, ℝ))
    (s : Y → X) (hs : RightInverse s p) :
    ∫ x, f x ∂(h.lift μ : Measure X) =
      ∫ y, (f (s y) + f (d (s y))) / 2 ∂(μ : Measure Y) := by
  rw [lift, integral_mixture]
  apply integral_congr_ae
  filter_upwards with y
  rw [← hs y, h.conditional_proj, hs y, integral_midpointProbability]
  simp [diracProba]

theorem map_lift (μ : ProbabilityMeasure Y) : (h.lift μ).map p = μ := by
  apply mixture_projection
  intro y
  obtain ⟨x,rfl⟩ := h.surjective y
  have hm (a : X) : (diracProba a).map p = diracProba (p a) :=
    ProbabilityMeasure.toMeasure_injective (Measure.map_dirac _)
  rw [h.conditional_proj, map_midpointProbability _ _ p.continuous.measurable,
    hm, hm, h.proj_deck, midpointProbability_self]
  rfl

theorem deck_lift (μ : ProbabilityMeasure Y) : (h.lift μ).map d = h.lift μ := by
  apply mixture_invariant
  intro y
  obtain ⟨x,rfl⟩ := h.surjective y
  have hm (a : X) : (diracProba a).map d = diracProba (d a) :=
    ProbabilityMeasure.toMeasure_injective (Measure.map_dirac _)
  rw [h.conditional_proj, map_midpointProbability _ _ d.continuous.measurable,
    hm, hm, h.involutive, midpointProbability_comm]

theorem lift_map (ν : ProbabilityMeasure X) :
    h.lift (ν.map p) = midpointProbability ν (ν.map d) := by
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  change (∫ x, f.toContinuousMap x ∂(h.lift (ν.map p) : Measure X)) =
    ∫ x, f.toContinuousMap x ∂(midpointProbability ν (ν.map d) : Measure X)
  have hK := ProbabilityMeasure.continuous_iff_forall_continuous_integral.mp
    h.conditional.continuous f
  change Continuous (fun y ↦ ∫ x, f.toContinuousMap x ∂(h.conditional y : Measure X)) at hK
  rw [lift, integral_mixture, ProbabilityMeasure.toMeasure_map,
    integral_map p.continuous.measurable.aemeasurable hK.aestronglyMeasurable,
    integral_midpointProbability, integral_map_probability]
  have hi : Integrable f.toContinuousMap (ν : Measure X) :=
    f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hd : Integrable (fun x ↦ f.toContinuousMap (d x)) (ν : Measure X) :=
    (f.continuous.comp d.continuous).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  rw [← integral_add hi hd, ← integral_div]
  apply integral_congr_ae
  filter_upwards with x
  rw [h.conditional_proj, integral_midpointProbability]
  simp [diracProba]

theorem lift_unique {μ : ProbabilityMeasure Y} {ν : ProbabilityMeasure X}
    (hp : ν.map p = μ) (hd : ν.map d = ν) : h.lift μ = ν := by
  rw [← hp, h.lift_map, hd, midpointProbability_self]

variable {Z : Type*} [TopologicalSpace Z] [MeasurableSpace Z] [BorelSpace Z]
  [T2Space Z] [CompactSpace Z] [HasOuterApproxClosed Z] {W : Type*} [TopologicalSpace W]
  [T2Space W] [MeasurableSpace W] [BorelSpace W] {q : C(Z, W)} {e : C(Z, Z)}

/-- Naturality for maps of covers, in particular for a change of time
and the bundle projection. -/
theorem lift_natural (k : TwoSheeted q e) (μ : ProbabilityMeasure Y)
    (F : X → Z) (f : Y → W) (hF : Continuous F) (hf : Continuous f)
    (hp : ∀ x, q (F x) = f (p x)) (hd : ∀ x, F (d x) = e (F x)) :
    (h.lift μ).map F = k.lift (μ.map f) := by
  symm
  apply k.lift_unique
  · rw [map_probability_comp _ hF.measurable q.continuous.measurable,
      show q ∘ F = f ∘ p from funext hp,
      ← map_probability_comp _ p.continuous.measurable hf.measurable, h.map_lift]
  · rw [map_probability_comp _ hF.measurable e.continuous.measurable,
      show e ∘ F = F ∘ d from (funext hd).symm,
      ← map_probability_comp _ d.continuous.measurable hF.measurable, h.deck_lift]

end TwoSheeted

end GrassmannianEquidistribution
