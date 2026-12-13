module

public import GrassmannianEquidistribution.Paper.External.BLP

/-!
# Fourier decomposition, the Szegő commutator and singular support

J. Bohr, T. Lefeuvre and G. P. Paternain, *Invariant distributions and
the transport twistor space of closed surfaces*, arXiv:2301.07391v3,
https://arxiv.org/pdf/2301.07391v3 . Closed oriented Riemannian surfaces.

* §2.1.2, p. 8, (2.4) and the paragraph after (2.5), smooth projections
  and the Fourier expansion of a distribution evaluated on a test.
* Definition 2.3 and (2.8), p. 9, and their use for distributions in
  (4.1), p. 16. We only need the unattenuated invariant case of (4.1)
  with smooth modes 0, −1 and 1. The signs are those of (2.1)–(2.2), p. 7.
* Corollary 4.2, p. 17, for modes 0 and 1.

We pair bilinearly, so the test for mode k has degree −k. Densities are
expressed relative to Liouville probability throughout. Multiplication of
the reference density by a constant does not affect the differential
operators. The proof that the probability is invariant is separate.
-/

@[expose] public section

open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] [Fact (finrank ℝ B = 2)]

variable (B M) in
theorem blpSmoothProjection : External.BLPSmoothProjection B M := by sorry

variable (B M) in
theorem blpExpansion : External.BLPExpansion B M := by sorry

variable (B M) in
theorem blpSzego : External.BLPSzego B M := by sorry

variable (B M) in
theorem blpSingularSupport : External.BLPSingularSupport B M := by sorry

end ExternalInputs
