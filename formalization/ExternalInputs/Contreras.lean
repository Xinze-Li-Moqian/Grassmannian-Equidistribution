module

public import GrassmannianEquidistribution.Paper.External.Contreras

/-!
# Contreras, Theorem C(i) for smooth Riemannian metrics

G. Contreras, *Geodesic flows with positive topological entropy, twist
maps and hyperbolicity*, Ann. of Math. 172 (2010), 761–808,
https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf.
Theorem C(i), p. 764 includes k = ∞. Use the surface case of Q and
the definition of the same set G₀ on pp. 769–770, with §2 and §3,
(3)–(4), pp. 766–768. Simple spectrum is required at all positive
multiples. In the elliptic case the centre plane is the transverse
plane. The jet is stated in the symplectic coordinates of (4), with
the 1 × 1 determinant, turns, and dy ∧ dx. Pp. 763 and 767 include
coincident hyperbolic orbits in the transverse intersection convention.
No use is made of Theorem C(ii).
-/

@[expose] public section

open GrassmannianEquidistribution
open scoped ContDiff Manifold

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]

variable (B M) in
theorem contreras : External.Contreras B M := by sorry

end ExternalInputs
