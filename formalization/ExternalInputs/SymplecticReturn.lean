module

public import GrassmannianEquidistribution.Paper.External.SymplecticReturn

/-!
# Linearized geodesic return

G. Contreras, *Geodesic flows with positive topological entropy, twist
maps and hyperbolicity*, Ann. of Math. 172 (2010), 761–808,
https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf,
§2, pp. 766–767, definition of the return with differentiable hitting
time and the symplectic linearization on the contact plane. Smooth
metric, closed surface, arbitrary positive period, including iterates.
Use one transverse disk in local flow coordinates. We only retain
differentiability at its center and symplecticity there.
-/

@[expose] public section

open GrassmannianEquidistribution
open scoped ContDiff Manifold

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [Fact (Module.finrank ℝ B = 2)]

variable (B M) in
theorem symplecticReturn : External.SymplecticReturn B M := by sorry

end ExternalInputs

