module

public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnReversal
public import Grassmannian.Paper.Definitions.ProjectedEquidistribution
public import Grassmannian.Geometry.Liouville.Probability
public import Grassmannian.MeasureTheory.InvariantMeasures.SupportedLimits
import Mathlib.MeasureTheory.Measure.Prokhorov

/-! # Projected mixtures of marked nondegenerate geodesics

Each approximation is a finite positive linear combination of arclength
measures, divided by its total mass. The families may vary freely, and the
chosen marked periods alone must be nondegenerate. Symmetrizing the lifts
preserves their base projections. Compactness then gives one admissible
probability carried by the closure of the nondegenerate vectors.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set Module
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

section Block

variable (g : SmoothMetric B M) {k : ℕ} (γ : Fin (k + 1) → g.flow.PeriodicTrajectory)
  (w : Fin (k + 1) → ℝ) (hw : ∀ i, 0 < w i)

/-- On the unit bundle the normalized orbital probabilities receive weights
equal to the arclength coefficients times the full marked periods. -/
def orbitBlock : ProbabilityMeasure g.Sphere :=
  weightedProbability Finset.univ (fun i ↦ w i * (γ i).period)
    (fun i _ ↦ (mul_pos (hw i) (γ i).period_pos).le)
    (Finset.sum_pos (fun i _ ↦ mul_pos (hw i) (γ i).period_pos) Finset.univ_nonempty)
    (fun i ↦ symmetrizedOrbit g.reverse (γ i))

variable [SecondCountableTopology M]

/-- Translation along the orbit and reversal preserve the given nondegenerate
return. In particular symmetrization introduces no unsupported direction. -/
theorem orbitBlock_supported
    (hnd : ∀ i, g.NondegenerateReturn (γ i).point (γ i).period) :
    orbitBlock g γ w hw ∈ invariantSupported g.flow g.reverse (closure (NondegenerateVectors g)) := by
  refine ⟨fun t ↦ ?_, ?_, ?_⟩
  · unfold orbitBlock
    rw [map_weightedProbability _ _ _ _ _ (g.flow.continuous_toFun t).measurable]
    simp only [symmetrizedOrbit_flow g.reverse _ g.flow_reverse t]
  · unfold orbitBlock
    rw [map_weightedProbability _ _ _ _ _ g.reverse.continuous.measurable]
    simp only [symmetrizedOrbit_reversal g.reverse _ g.reverse_involutive]
  · apply (support_subset_iff_integrals_vanish isClosed_closure _).mpr
    intro F hF
    have hmem (i) (t : ℝ) : g.flow t (γ i).point ∈ NondegenerateVectors g :=
      nondegenerateVectors_flow g t ⟨(γ i).period, (γ i).period_pos, (γ i).apply_period, hnd i⟩
    have h₁ (i) (t : ℝ) : F (g.flow t (γ i).point) = 0 :=
      hF (subset_closure (hmem i t))
    have h₂ (i) (t : ℝ) : F (g.reverse (g.flow t (γ i).point)) = 0 :=
      hF (subset_closure (nondegenerateVectors_reverse g (hmem i t)))
    simp only [orbitBlock, integral_weightedProbability, integral_symmetrizedOrbit, h₁, h₂,
      intervalIntegral.integral_zero, add_zero, zero_div, mul_zero, Finset.sum_const_zero]

variable [MeasurableSpace M] [BorelSpace M]

omit [SecondCountableTopology M] in
/-- Exactly the arclength formula on the base, counting every traversal. -/
theorem orbitBlock_integral_base (H : C(M, ℝ)) :
    (∫ x, H x ∂((orbitBlock g γ w hw).map g.base).toMeasure) =
      (∑ i, w i * ∫ t in (0 : ℝ)..(γ i).period, H (g.base (g.flow t (γ i).point))) /
        (∑ i, w i * (γ i).period) := by
  unfold orbitBlock
  rw [map_weightedProbability _ _ _ _ _ g.base.continuous.measurable, integral_weightedProbability]
  simp_rw [mul_assoc, period_mul_integral_projection g.reverse _ g.base g.base_reverse]

end Block

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]

/-- Weak convergence on the surface alone. No nesting, distinctness or
nondegeneracy of any further iterate is required. -/
def ProjectedRegularMixtures (g : SmoothMetric B M) : Prop :=
  ∃ (N : ℕ → ℕ) (γ : ∀ n, Fin (N n + 1) → g.flow.PeriodicTrajectory)
      (w : ∀ n, Fin (N n + 1) → ℝ),
    (∀ n i, 0 < w n i) ∧
    (∀ n i, g.NondegenerateReturn (γ n i).point (γ n i).period) ∧
    ∀ H : C(M, ℝ), Tendsto (fun n ↦
      (∑ i, w n i * ∫ t in (0 : ℝ)..(γ n i).period,
        H (g.base (g.flow t (γ n i).point))) / (∑ i, w n i * (γ n i).period))
      atTop (𝓝 (∫ x, H x ∂(g.areaProbability : Measure M)))

/-- A weaker sufficient condition involving only a closed set of directions. -/
def ProjectedRegularClosure (g : SmoothMetric B M) : Prop :=
  g.areaProbability ∈ closure ((fun μ : ProbabilityMeasure g.Sphere ↦ μ.map g.base) ''
    invariantSupported g.flow g.reverse (closure (NondegenerateVectors g)))

theorem ProjectedRegularMixtures.projectedRegularClosure {g : SmoothMetric B M}
    (h : ProjectedRegularMixtures g) : ProjectedRegularClosure g := by
  obtain ⟨N, γ, w, hw, hnd, he⟩ := h
  let η := fun n ↦ orbitBlock g (γ n) (w n) (hw n)
  have ht : Tendsto (fun n ↦ (η n).map g.base) atTop (𝓝 g.areaProbability) := by
    apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
    intro H
    exact (he H.toContinuousMap).congr fun n ↦
      (orbitBlock_integral_base g (γ n) (w n) (hw n) H.toContinuousMap).symm
  exact mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦
    ⟨η n, orbitBlock_supported g (γ n) (w n) (hw n) (hnd n), rfl⟩)

omit [SecondCountableTopology M] in
/-- The unweighted finite blocks are allowed to vary with n. -/
theorem projectedRegularMixtures_of_unitBlocks (g : SmoothMetric B M) (N : ℕ → ℕ)
    (γ : ∀ n, Fin (N n + 1) → g.flow.PeriodicTrajectory)
    (hnd : ∀ n i, g.NondegenerateReturn (γ n i).point (γ n i).period)
    (hb : ∀ H : C(M, ℝ), Tendsto (fun n ↦
      (∑ i, ∫ t in (0 : ℝ)..(γ n i).period, H (g.base (g.flow t (γ n i).point))) /
        (∑ i, (γ n i).period)) atTop (𝓝 (∫ x, H x ∂(g.areaProbability : Measure M)))) :
    ProjectedRegularMixtures g := by
  exact ⟨N, γ, fun _ _ ↦ 1, fun _ _ ↦ zero_lt_one, hnd, fun H ↦ by simpa only [one_mul] using hb H⟩

omit [SecondCountableTopology M] in
/-- Cumulative equidistribution of a sequence with nondegenerate marks is a
special case, taking the first n+1 terms with unit arclength coefficients. -/
theorem projectedRegularMixtures_of_projectedEquidistributed (g : SmoothMetric B M)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (hnd : ∀ j, g.NondegenerateReturn (γ j).point (γ j).period)
    (hb : ProjectedEquidistributed γ g.base g.areaProbability) :
    ProjectedRegularMixtures g := by
  refine projectedRegularMixtures_of_unitBlocks g id (fun _ i ↦ γ i.val)
    (fun _ i ↦ hnd i.val) (fun H ↦ ?_)
  simpa only [id_eq, ← Fin.sum_univ_eq_sum_range] using hb H

theorem ProjectedRegularClosure.exists_admissible {g : SmoothMetric B M}
    (h : ProjectedRegularClosure g) :
    ∃ μ ∈ g.admissible, μ.toMeasure.support ⊆ closure (NondegenerateVectors g) :=
  exists_admissible_of_mem_closure_projections (φ := g.flow) (R := g.reverse) (π := g.base)
    isClosed_closure h

theorem ProjectedRegularMixtures.exists_admissible {g : SmoothMetric B M}
    (h : ProjectedRegularMixtures g) :
    ∃ μ ∈ g.admissible, μ.toMeasure.support ⊆ closure (NondegenerateVectors g) :=
  h.projectedRegularClosure.exists_admissible

end Grassmannian.Surfaces.Alternative
