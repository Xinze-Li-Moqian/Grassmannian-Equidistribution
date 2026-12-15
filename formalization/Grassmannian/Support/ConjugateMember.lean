module
public import Grassmannian.Support.UniformMass
public import Grassmannian.Geometry.UnitBundle
public import Grassmannian.Foundations.Measures.Orbital
public import Grassmannian.Foundations.Measures.Projected
public import Grassmannian.Measures.SurfaceLaws
import Grassmannian.Jacobi.IndexCriterion
import Grassmannian.Support.SupportInclusion
import Grassmannian.Jacobi.NormalIndexPersistence

/-!
# Conjugate directions in length-weighted orbit averages

A flow- and reversal-invariant set records a fraction of the total length.
For the open set of conjugate directions, the support lemma bounds this
fraction away from zero uniformly over all sequences equidistributed on the base.
-/

@[expose] public noncomputable section
open MeasureTheory Filter Set Module TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open Grassmannian (cumulative weightedProbability_apply midpointProbability
  orbitProbability)
namespace Grassmannian.Surfaces

section Orbit

variable {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  {φ : Flow ℝ Y} {R : C(Y,Y)} {U : Set Y}

/-- The mass of an invariant set under one symmetrized orbital probability. -/
theorem symmetrizedOrbit_indicator (hU : MeasurableSet U)
    (hf : ∀ z t, φ t z ∈ U ↔ z ∈ U) (hr : ∀ z, R z ∈ U ↔ z ∈ U)
    (γ : φ.PeriodicTrajectory) :
    (symmetrizedOrbit R γ : Measure Y) U = U.indicator (fun _ ↦ (1 : ENNReal)) γ.point := by
  have hR : R ⁻¹' U = U := Set.ext hr
  have hm : (orbitProbability γ : Measure Y) U =
      U.indicator (fun _ ↦ (1 : ENNReal)) γ.point := by
    rw [orbitProbability, ProbabilityMeasure.map_apply' _ γ.continuous_circleMap.measurable.aemeasurable hU]
    have he (θ : AddCircle γ.period) : γ.circleMap θ ∈ U ↔ γ.point ∈ U := by
      obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective θ
      rw [γ.circleMap_coe]; exact hf _ _
    by_cases h : γ.point ∈ U
    · have hu : γ.circleMap ⁻¹' U = univ := eq_univ_of_forall fun θ ↦ (he θ).mpr h
      rw [hu, measure_univ, indicator_of_mem h]
    · have hu : γ.circleMap ⁻¹' U = ∅ := eq_empty_of_forall_notMem fun θ hθ ↦ h ((he θ).mp hθ)
      rw [hu, measure_empty, indicator_of_notMem h]
  simp only [symmetrizedOrbit, midpointProbability,
    ProbabilityMeasure.coe_mk, smul_apply, add_apply,
    ProbabilityMeasure.map_apply' _ R.continuous.measurable.aemeasurable hU, hR, hm, smul_eq_mul]
  rw [← two_mul, ← mul_assoc, ENNReal.inv_mul_cancel (by norm_num) (by simp), one_mul]

/-- Count the full marked period whenever its initial point belongs to the set. -/
theorem cumulative_fraction (hU : MeasurableSet U)
    (hf : ∀ z t, φ t z ∈ U ↔ z ∈ U) (hr : ∀ z, R z ∈ U ↔ z ∈ U)
    (γ : ℕ → φ.PeriodicTrajectory) (n : ℕ) :
    (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit R (γ j)) n :
      Measure Y).real U =
    (∑ j ∈ Finset.range (n + 1), U.indicator (fun _ ↦ (γ j).period) (γ j).point) /
      ∑ j ∈ Finset.range (n + 1), (γ j).period := by
  have htotal := Finset.sum_pos (s := Finset.range (n+1)) (fun j _ ↦ (γ j).period_pos)
    (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n))
  rw [measureReal_def, cumulative, weightedProbability_apply, ENNReal.toReal_sum, Finset.sum_div]
  · refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [symmetrizedOrbit_indicator hU hf hr, ENNReal.toReal_mul,
      ENNReal.toReal_ofReal (div_nonneg (γ j).period_pos.le htotal.le)]
    by_cases h : (γ j).point ∈ U <;> simp [h]
  · exact fun j _ ↦ ENNReal.mul_ne_top ENNReal.ofReal_ne_top (measure_ne_top _ _)

end Orbit

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "K" => Set.ofPred (fun z : S ↦ HasConjugatePoints g (fun t ↦ g.base (g.flow t z)))

/-- Reversing a complete geodesic preserves the existence of conjugate points. -/
theorem conjugate_reverse (z : S) : g.reverse z ∈ K ↔ z ∈ K := by
  have hc := (indexCriterion (B := B) (M := M)).1 g
  exact (hc (g.reverse z)).trans (((normalIndexPersistence g).2.2 z).trans (hc z).symm)

/-- The lower bound depends on the metric alone. The first index at which it
holds may depend on the sequence. -/
theorem conjugate_mass (hg : ¬ g.noConjugatePoints) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.base g.areaProbability → ∀ᶠ n in atTop,
        ε ≤ (cumulative (fun j ↦ (γ j).period_pos)
          (fun j ↦ symmetrizedOrbit g.reverse (γ j)) n : Measure g.Sphere).real K := by
  obtain ⟨z,hz⟩ := not_forall.mp hg
  have h := not_not.mp hz
  exact Grassmannian.cumulative_support_bound
    (fun μ hμ ↦ Grassmannian.Surfaces.supportInclusion g μ hμ h)
    ((Grassmannian.Surfaces.indexCriterion (B := B) (M := M)).2.2.1 g).1
    h g.reverse_involutive g.flow_reverse g.base_reverse

/-- Quantitative Corollary 3.2. The fraction of total length contributed by
closed geodesics with conjugate points is eventually bounded below. -/
theorem conjugate_fraction (hg : ¬ g.noConjugatePoints) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.base g.areaProbability → ∀ᶠ n in atTop,
        ε ≤ (∑ j ∈ Finset.range (n + 1), Set.indicator K (fun _ ↦ (γ j).period) (γ j).point) /
          ∑ j ∈ Finset.range (n + 1), (γ j).period := by
  obtain ⟨ε,hε,h⟩ := conjugate_mass g hg
  obtain ⟨ho,hf⟩ := (Grassmannian.Surfaces.indexCriterion (B := B) (M := M)).2.2.1 g
  refine ⟨ε,hε,fun γ he ↦ ?_⟩
  filter_upwards [h γ he] with n hn
  exact hn.trans_eq (cumulative_fraction ho.measurableSet hf (conjugate_reverse g) γ n)

/-- Corollary 3.2. Some marked orbit has conjugate points. -/
theorem conjugateMember (γ : ℕ → MarkedOrbit g)
    (hg : ¬ NoConjugatePoints g)
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)) :
    ∃ n : ℕ, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point)) := by
  obtain ⟨ε,hε,h⟩ := conjugate_fraction g hg
  obtain ⟨n,hn⟩ := (h γ he).exists
  by_contra! hnone
  have hz (j : ℕ) : (γ j).point ∉ K := hnone j
  simp only [indicator_of_notMem (hz _), Finset.sum_const_zero, zero_div] at hn
  exact hε.not_ge hn

end Grassmannian.Surfaces
