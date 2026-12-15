module

public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.OrbitalMeasures.Orbital
public import Grassmannian.Paper.Definitions.Cumulative
public import Grassmannian.Paper.Definitions.ProjectedEquidistribution
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Geometry.Jacobi.NormalIndexPersistence

/-! The orbital indicator identity for an invariant set and its weighted averages. -/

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

end Grassmannian.Surfaces
