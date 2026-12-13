module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Return

/-!
# Two surface return facts used in Lemma 5.2

* G. Contreras and M. Mazzucchelli, *Closed geodesics and the first Betti
  number*, Appendix A.1, pp. 15–16, (A.1)–(A.2) and the invariant Green
  graphs immediately before Theorem A.2.
  https://perso.ens-lyon.fr/marco.mazzucchelli/preprints/betti.pdf
  The graph over the normal space has real dimension one on a surface.
  At a return, invariance gives a real eigenvalue in the transverse
  space, also for a one-sided geodesic.
* G. Contreras-Barandiarán and G. P. Paternain, *Genericity of geodesic
  flows with positive topological entropy on S²*, §4, pp. 14–25,
  Corollary 4.2 and the local submersion in the proof of Theorem 4.1,
  especially (24)–(26) and the family (31) and the following metric formula.
  https://www.dpmms.cam.ac.uk/~gpp24/gpe_jdg.pdf
  We use the fixed-orbit specialization of the proof. Fix a prime
  orbit, one embedded subarc, the tube and all cutoffs avoiding the
  other arcs. For a smooth metric the family defined just after (31)
  is jointly smooth in parameter and position, hence continuous in every
  smooth seminorm on the compact surface. The segment derivative has
  full rank at parameter zero. Multiplication by the unchanged segment
  maps on either side preserves local openness, including a possible
  frame change by −Id. Restrict the image to small left rotations of
  the original matrix and take traces. This uses no uniform radius
  as the orbit varies. The uniform C² statement alone would not give
  the smooth neighbourhood assertion.
-/

@[expose] public section

open GrassmannianEquidistribution
open scoped ContDiff Manifold

namespace ExternalInputs

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [ConnectedSpace M] [Fact (Module.finrank ℝ B = 2)]

variable (B M) in
/-- Contreras–Mazzucchelli, Appendix A.1, specialized to a surface. -/
theorem greenLine : External.GreenLine B M := by sorry

variable (B M) in
/-- Contreras–Paternain, §4, local submersion restricted to rotations. -/
theorem primeReturnPerturbation : External.PrimeReturnPerturbation B M := by sorry

end ExternalInputs
