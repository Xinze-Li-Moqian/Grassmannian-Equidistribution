module

public import Grassmannian.Paper.Preliminaries.OrbitHull
import Mathlib.MeasureTheory.Measure.Prokhorov

public noncomputable section

open MeasureTheory Set
open scoped ContDiff Manifold Topology

namespace Grassmannian.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] (g : SmoothMetric B M)

private theorem orbitMixtures_midpoint
    (permitted : g.flow.PeriodicTrajectory → Prop)
    {p q : ProbabilityMeasure g.Sphere}
    (hp : p ∈ g.orbitMixtures permitted) (hq : q ∈ g.orbitMixtures permitted) :
    midpointProbability p q ∈ g.orbitMixtures permitted := by
  obtain ⟨n, γ, a, ha, hγ, rfl⟩ := hp
  obtain ⟨m, η, b, hb, hη, rfl⟩ := hq
  let A := ∑ i, a i
  let B := ∑ j, b j
  have hA : 0 < A := Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty
  have hB : 0 < B := Finset.sum_pos (fun i _ ↦ hb i) Finset.univ_nonempty
  let c : Fin (n + 1 + (m + 1)) → ℝ := Fin.addCases (fun i ↦ a i / A) (fun j ↦ b j / B)
  let θ : Fin (n + 1 + (m + 1)) → g.flow.PeriodicTrajectory := Fin.addCases γ η
  have hc (i) : 0 < c i := by
    refine Fin.addCases ?_ ?_ i
    · intro j
      simpa only [c, Fin.addCases_left] using div_pos (ha j) hA
    · intro j
      simpa only [c, Fin.addCases_right] using div_pos (hb j) hB
  have hθ (i) : permitted (θ i) := by
    refine Fin.addCases ?_ ?_ i
    · intro j
      simpa only [θ, Fin.addCases_left] using hγ j
    · intro j
      simpa only [θ, Fin.addCases_right] using hη j
  have hsum : ∑ i, c i = 2 := by
    rw [Fin.sum_univ_add]
    simp only [c, Fin.addCases_left, Fin.addCases_right, ← Finset.sum_div,
      show ∑ i, a i = A from rfl, show ∑ i, b i = B from rfl,
      div_self hA.ne', div_self hB.ne']
    norm_num
  refine ⟨n + 1 + m, θ, c, hc, hθ, ?_⟩
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro F
  change (∫ x, F.toContinuousMap x ∂_) = ∫ x, F.toContinuousMap x ∂_
  rw [integral_midpointProbability, integral_weightedProbability, integral_weightedProbability,
    integral_weightedProbability]
  let I (δ : g.flow.PeriodicTrajectory) := ∫ z, F.toContinuousMap z ∂(symmetrizedOrbit g.reverse δ : Measure g.Sphere)
  change ((∑ i, a i * I (γ i)) / A + (∑ j, b j * I (η j)) / B) / 2 =
    (∑ i : Fin (n + 1 + (m + 1)), c i * I (θ i)) / (∑ i, c i)
  rw [hsum, Fin.sum_univ_add (fun i : Fin (n + 1 + (m + 1)) ↦ c i * I (θ i))]
  simp only [c, θ, Fin.addCases_left, Fin.addCases_right, div_mul_eq_mul_div, Finset.sum_div]

/-- The orbital hull is closed under equal-weight mixtures. -/
theorem orbitHull_midpoint {p q : ProbabilityMeasure g.Sphere}
    (hp : p ∈ g.orbitHull) (hq : q ∈ g.orbitHull) :
    midpointProbability p q ∈ g.orbitHull := by
  let S := g.orbitMixtures (fun γ ↦ γ.period = γ.primitive.period)
  have hcont : Continuous (fun r : ProbabilityMeasure g.Sphere × ProbabilityMeasure g.Sphere ↦
      midpointProbability r.1 r.2) := by
    apply ProbabilityMeasure.continuous_iff_forall_continuous_integral.mpr
    intro F
    change Continuous (fun r : ProbabilityMeasure g.Sphere × ProbabilityMeasure g.Sphere ↦
      ∫ z, F.toContinuousMap z ∂(midpointProbability r.1 r.2 : Measure g.Sphere))
    simp_rw [integral_midpointProbability]
    exact (((ProbabilityMeasure.continuous_integral_continuousMap F.toContinuousMap).comp
      continuous_fst).add ((ProbabilityMeasure.continuous_integral_continuousMap
        F.toContinuousMap).comp continuous_snd)).div_const _
  have hclosed : IsClosed {r : ProbabilityMeasure g.Sphere × ProbabilityMeasure g.Sphere |
      midpointProbability r.1 r.2 ∈ g.orbitHull} := isClosed_closure.preimage hcont
  have hsubset : S ×ˢ S ⊆ {r | midpointProbability r.1 r.2 ∈ g.orbitHull} :=
    fun _ hr ↦ subset_closure (g.orbitMixtures_midpoint _ hr.1 hr.2)
  have hpair : (p, q) ∈ closure (S ×ˢ S) := by
    rw [closure_prod_eq]
    exact ⟨show p ∈ closure S from hp, show q ∈ closure S from hq⟩
  exact closure_minimal hsubset hclosed hpair

private theorem orbitHull_map_eq (f : C(g.Sphere, g.Sphere))
    (h : ∀ γ : g.flow.PeriodicTrajectory, (symmetrizedOrbit g.reverse γ).map f =
      symmetrizedOrbit g.reverse γ)
    {p : ProbabilityMeasure g.Sphere} (hp : p ∈ g.orbitHull) : p.map f = p := by
  apply closure_minimal _ (isClosed_eq (ProbabilityMeasure.continuous_map f.continuous) continuous_id) hp
  intro q hq
  obtain ⟨n, γ, a, ha, _, rfl⟩ := hq
  change (weightedProbability _ a _ _ _).map f = _
  rw [map_weightedProbability _ _ _ _ _ f.continuous.measurable]
  simp only [h, id_eq]

/-- Every probability in the orbital hull is flow- and reversal-invariant. -/
theorem orbitHull_invariant {p : ProbabilityMeasure g.Sphere} (hp : p ∈ g.orbitHull) :
    p.map g.reverse = p ∧ ∀ t : ℝ, p.map (g.flow t) = p :=
  ⟨g.orbitHull_map_eq g.reverse (fun γ ↦ symmetrizedOrbit_reversal _ γ g.reverse_involutive) hp,
    fun t ↦ g.orbitHull_map_eq ⟨g.flow t, g.flow.continuous_toFun t⟩
      (fun γ ↦ symmetrizedOrbit_flow _ γ g.flow_reverse t) hp⟩

end Grassmannian.SmoothMetric
