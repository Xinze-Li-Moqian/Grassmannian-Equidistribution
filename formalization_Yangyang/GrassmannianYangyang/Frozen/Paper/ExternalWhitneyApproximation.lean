module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v
variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type v} [TopologicalSpace M] [ChartedSpace E M] [T2Space M] [SecondCountableTopology M]
local notation "IE" => 𝓘(ℝ,E)
local notation "Space" => fun m : ℕ ↦ EuclideanSpace ℝ (Fin m)

/-- GE-X-whitneyApproximation. All partial derivatives through order r including order zero. -/
theorem externalWhitneyApproximation
    {m n a b : ℕ} [IsManifold IE ω M] (hm : finrank ℝ E = m)
    {N : Type*} [TopologicalSpace N] [ChartedSpace (Space n) N] [IsManifold 𝓘(ℝ,Space n) ω N]
    [T2Space N] [SecondCountableTopology N] (i : M → Space a) (j : N → Space b)
    (hi : Topology.IsEmbedding i ∧ ContMDiff IE 𝓘(ℝ,Space a) ω i ∧
      ∀ x : M, Function.Injective (mfderiv IE 𝓘(ℝ,Space a) i x))
    (hj : Topology.IsEmbedding j ∧ ContMDiff 𝓘(ℝ,Space n) 𝓘(ℝ,Space b) ω j ∧
      ∀ x : N, Function.Injective (mfderiv 𝓘(ℝ,Space n) 𝓘(ℝ,Space b) j x))
    {I J : Type}
    (A : I → OpenPartialHomeomorph M E) (rA : I → ℝ)
    (hA : ∀ i : I, 0 < rA i ∧ A i ∈ IsManifold.maximalAtlas 𝓘(ℝ,E) ω M ∧
      Metric.closedBall 0 (rA i) ⊆ (A i).target)
    (hcA : ∀ p : M, ∃ i : I, p ∈ (A i).source ∧ ‖A i p‖ < rA i)
    (hfA : ∀ K : Set M, IsCompact K →
      {i | ∃ p : M, p ∈ K ∧ p ∈ (A i).source ∧ ‖A i p‖ < rA i}.Finite)
    (B : J → OpenPartialHomeomorph N (Space n)) (rB : J → ℝ)
    (hB : ∀ i : J, 0 < rB i ∧ B i ∈ IsManifold.maximalAtlas 𝓘(ℝ,(Space n)) ω N ∧
      Metric.closedBall 0 (rB i) ⊆ (B i).target)
    (hcB : ∀ p : N, ∃ i : J, p ∈ (B i).source ∧ ‖B i p‖ < rB i)
    (hfB : ∀ K : Set N, IsCompact K →
      {i | ∃ p : N, p ∈ K ∧ p ∈ (B i).source ∧ ‖B i p‖ < rB i}.Finite) (r : ℕ)
    (f : M → N) (hf : ContMDiff IE 𝓘(ℝ,Space n) r f) (η : C(M,ℝ)) (hp : ∀ p : M, 0 < η p) :
    ∃ F : M → N, ContMDiff IE 𝓘(ℝ,Space n) ω F ∧ ∀ l : I, ∀ x : E, x ∈ Metric.ball 0 (rA l) →
      let p := (A l).symm x
      ∃ k : J, (∀ y : N, y ∈ ({f p,F p} : Set N) → y ∈ (B k).source ∧ ‖B k y‖ < rB k) ∧
        ∀ d : ℕ, d ≤ r → ∀ v : Fin d → Fin (finrank ℝ E),
          ‖iteratedFDeriv ℝ d (B k ∘ F ∘ (A l).symm) x (fun z ↦ stdOrthonormalBasis ℝ E (v z)) -
           iteratedFDeriv ℝ d (B k ∘ f ∘ (A l).symm) x (fun z ↦ stdOrthonormalBasis ℝ E (v z))‖ <
             η p := by sorry

end GrassmannianYangyang
