module

public import GrassmannianEquidistribution.Paper.External.Whitney

/-!
# Analytic model and approximation, Whitney (1936)

H. Whitney, *Differentiable manifolds*, Ann. of Math. (2) 37 (1936),
645–680. https://people.math.osu.edu/davis.12/courses/6701/whitney36.pdf

* §8, Theorem 1, p. 654. Apply with m = 2 and r = ∞. The
  C^r-homeomorphism is regular with C^r inverse (§1, p. 648).
* §8, Theorem 2(a),(d), p. 654. Use each finite r separately with
  Euclidean target (a finite dimensional real vector space in linear
  coordinates). On the compact embedded source, §6 on p. 652 gives
  approximation in the chart tests of orders through r, since every
  compact jet test containing the original jets has positive margin.
  No positivity, tensor or infinite order approximation is assumed.
-/

@[expose] public section

open Bundle Set TauCeti Module Function
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty TauCeti.ManifoldWeakWhitney

open GrassmannianEquidistribution

namespace ExternalInputs

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]

local notation "IB" => 𝓘(ℝ,B)
local notation "H₅" => EuclideanSpace ℝ (Fin 5)
local notation "I₅" => 𝓘(ℝ,H₅)

variable [CompactSpace M] [T2Space M] [SecondCountableTopology M]

variable (B M) [IsManifold 𝓘(ℝ,B) ∞ M] in
theorem whitneyEmbedding : External.WhitneyEmbedding B M := by sorry

variable (B M) [IsManifold 𝓘(ℝ,B) ω M] in
theorem whitneyApproximation : External.WhitneyApproximation B M := by sorry

end ExternalInputs
