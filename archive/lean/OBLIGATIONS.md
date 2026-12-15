# Open mathematical inputs

The nine linked declarations give the exact Lean statements, including their ambient instances. Each ends in an admission. Every main result is therefore conditional. The count is by distinct declarations that use `sorryAx` directly. A single inherited statement can have several substantive parts. For example, proving current density alone would leave the intersection problem open.

The statements come from Yangyang Li's `formalize-thm11` at `49ca464f`. The literature references below identify the intended sources. The coordinate translations, normalizations and any extensions of their scope remain part of the work. A source citation cannot discharge a Lean obligation.

| Open declaration | Main results | Mathematical prerequisites | First application |
|---|---|---|---|
| [externalBonahon](../../formalization/Grassmannian/External/Bonahon.lean) | 1.1, 1.2, 1.4 | Current topology, closed-curve currents and ordered crossings in a fundamental domain | Closed curves approximating currents, intersection on the orientation cover ([FixedCurveCurrentSequence](../../formalization/Grassmannian/Paper/Theorem_1_4/Proposition_6_2/FixedCurveCurrentSequence.lean), [OrientationCoverIntersection](../../formalization/Grassmannian/Paper/Theorem_1_4/Proposition_6_2/OrientationCoverIntersection.lean), [OrientationCoverCurveDensity](../../formalization/Grassmannian/Paper/Theorem_1_4/Proposition_6_2/OrientationCoverCurveDensity.lean)) |
| [externalLiStaffa](../../formalization/Grassmannian/External/LiStaffa.lean) | 1.1, 1.2, 1.3 | Smooth metric topology, the geodesic flow, marked periods and normalized area | Generic equidistribution on the base and selection of a periodic mark ([GenericBase](../../formalization/Grassmannian/Paper/Preliminaries/GenericBase.lean)) |
| [externalSingularSupport](../../formalization/Grassmannian/External/SingularSupport.lean) | 1.1, 1.2, 1.3 | Distributional transport, vertical Fourier modes, singular support and complete Jacobi fields | Regularity of the positive Fourier completion on the conjugate locus ([Regularity](../../formalization/Grassmannian/Paper/Theorem_1_3/Lemma_3_1/Regularity.lean)) |
| [externalGenericJets](../../formalization/Grassmannian/External/GenericJets.lean) | 1.1, 1.2, 1.3 | Smooth metric topology, jets of local returns, multipliers and transversality | Generic return jets and transversality ([SelectGenericJets](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_4/GenericMetrics/SelectGenericJets.lean)) |
| [externalHomoclinics](../../formalization/Grassmannian/External/Homoclinics.lean) | 1.1, 1.2, 1.3 | Kupka–Smale condition, hyperbolic multipliers and the weak branch predicates | A homoclinic point off the marked orbit ([Point](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_4/Homoclinics/Point.lean)) |
| [externalStableGraph](../../formalization/Grassmannian/External/StableGraph.lean) | 1.1, 1.2, 1.3 | Banach space calculus, the product maximum norm and invertible linear maps | Local stable and unstable curves ([StableChart](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/StableChart.lean), [SmoothBox](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/SmoothBox.lean)) |
| [externalWhitneyEmbedding](../../formalization/Grassmannian/External/WhitneyEmbedding.lean) | 1.1, 1.2, 1.3 | Compatible manifold charts, analytic embeddings and injectivity of the manifold derivative | A compatible analytic surface model ([AnalyticModel](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_4/AnalyticModel.lean)) |
| [externalWhitneyApproximation](../../formalization/Grassmannian/External/WhitneyApproximation.lean) | 1.1, 1.2, 1.3 | Embedded analytic manifolds, locally finite chart covers and uniform chart derivative bounds | Analytic approximation of metric coefficients ([AnalyticApproximation](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_4/AnalyticApproximation.lean)) |
| [externalUniqueContinuation](../../formalization/Grassmannian/External/UniqueContinuation.lean) | 1.1, 1.2, 1.3 | Analytic wavefront directions, chart changes and conormals of level sets | Extending constancy from a nonempty open set ([Continuation](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/Continuation.lean)) |

The [contact argument](CONTACT_ARGUMENT.md) supplies the symplectic return needed in the dynamics. Analytic transport uses the local regularity and coordinate-change results directly, so the general analytic differential-operator theorem is also absent.

These are separate statements. The dependencies below describe the mathematics needed to prove or bypass each statement. The two genericity arguments must be applied on a common residual set. The proof of 1.3 needs Li–Staffa already at the periodic mark selection step, before the final use of base equidistribution in 1.1. The proof of 1.4 uses only the first row. Theorem 1.1 combines both branches and Theorem 1.2 uses 1.1.

## Currents

**Bonahon, §IV, Propositions 4.4–4.5.** The input concerns a countable group acting freely and properly by orientation-preserving Klein isometries, with nonempty convex-core interior and compact core quotient. It asks for vague density of positive multiples of individual closed-leaf currents. It also asks for a finite, symmetric, jointly continuous pairing, additive and homogeneous in both entries, with the correct counting formula on closed leaves.

Start with the disk model and the correspondence between endpoint pairs and lines. Prove independence of the measurable fundamental set by partitioning it according to deck translations. Prove the counting identity for ordered crossings, distinguishing the stabilizer of a lift from the traversal multiplicity. Treat near-coincident lines separately in the continuity proof. For density, convert invariant currents to flow measures and prove periodic approximation in the compact nonwandering set. A short-segment estimate on a closed surface could replace specific uses of continuity, but would still require periodic approximation and a check of the degree-two descent.

## Base equidistribution and support

**Li–Staffa, Theorem 1.1.** For a residual set of smooth metrics on a nonempty closed surface, one sequence of marked orbits works for every smooth real base test. Integrate each test over a full period and normalize the sum by the total period. The statement permits iterates and disconnected surfaces.

Formalize the geometric existence and variation estimates for the widths used in the base theorem, then perform simultaneous finite-test selection and diagonalization. For the disconnected case, combine finite blocks on the finitely many components with length shares tending to their normalized areas. Control incomplete prefixes by repeating the preceding block until the next block is negligible. Continuous tests are handled in the application.

**Bohr–Lefeuvre–Paternain, Corollary 4.2.** For an invariant complex distribution on an oriented unit tangent bundle with smooth modes zero and one, the singular support is closed, invariant and disjoint from all geodesics with a conjugate pair. The application uses only this last conclusion for low modes equal to the functions one and zero. The bilinear distribution pairing tests the opposite Fourier mode.

A shorter route to the support theorem would use the smooth transported vertical field, the three-time Jacobi identity and the Herglotz bound in a support gap. Construct the weak pairings on a common neighborhood, then apply them to a single nonnegative test multiplied by the three positive coefficients. This requires smooth dependence of those coefficients and the geometric frame calculation. Restricting a distribution to a chosen trajectory would be unjustified. The quantitative length bound also inherits this obligation through support inclusion.

## Periodic dynamics

**Contreras, third jets and transversality.** The statement quantifies over dimensions $n+1$ with $n>0$ and metric regularities $4≤r≤∞$. It requires a countable intersection of open dense sets, transversality of weak branches, simple multipliers at every positive period, and a symplectic center parametrization with nonresonance through degree four and nonsingular twist at the level of third jets.

Begin with the smooth surface case actually used. Identify the chart topology and weak manifold tangents, including uniform control on half-orbits. Prove the jet perturbation and transversality theorems on bounded period ranges, handle all multiples, and intersect the open dense sets. The lowest regularity in the broader statement supplies only three return derivatives.

**Contreras–Oliveira, Theorem A.** For a hyperbolic periodic orbit of a Kupka–Smale metric on a closed connected surface, the stated result gives equality of the closures of the weak stable and unstable sets and a homoclinic orbit in each punctured immersed branch. The branch predicate uses phase shifts and uniform closeness of half-orbits.

Prove the identification of branch paths with local plaques transported by the flow. Establish recurrence and homoclinic intersection on the oriented surface, then check the orientation lift, including a doubled prime period. The application uses only a point off the original orbit. Closure equality alone does not supply it.

**Abbondandolo–Majer, Theorem 3.1.** In a product of Banach spaces with the maximum norm, assume a local $C^k$ diffeomorphism fixing zero with diagonal derivative, contracting stable block and contracting inverse unstable block. At every sufficiently small radius the graph tangent to the stable axis describes precisely the orbits remaining in the closed ball and tending to zero.

Apply the implicit function theorem on null sequences to the initial stable coordinate and the recurrence defects. The inverse at the linearization uses forward and backward geometric sums. Prove the closed-ball characterization by uniform contraction estimates. Both $C^2$ and analytic regularity are used. Dependence on a varying return requires a separate argument.

## Analytic models and continuation

**Whitney, §8, Theorem 1.** The input requires a $C^r$ diffeomorphism to an analytic model and an analytic embedding with injective differential in dimension $2m+1$, for $1≤r≤∞$. The application uses a smooth compact surface. Mathlib's compact smooth embedding alone provides no analytic atlas.

For surfaces, start with a smooth embedding, construct an analytic submanifold close enough to admit a diffeomorphic normal projection, then transfer the atlas. Check both directions of the diffeomorphism and the ambient dimension. The broader input also allows noncompact manifolds.

**Whitney, §8, Theorem 2(a),(d).** The statement assumes analytic embeddings of source and target and locally finite chart systems. It asks to approximate a $C^r$ map for finite $r$ by an analytic map with a positive continuous tolerance, including every partial derivative through order $r$ and the values in a common target chart.

The metric application needs only a compact source, Euclidean target and constant tolerance. Extend the smooth scalar coefficients from the embedded surface, convolve with Gaussians, and restrict back. Prove uniform control of the finitely many required chart derivatives, then retain symmetry and positive definiteness. This specialized route would replace the application without settling the general approximation theorem.

**Strohmaier–Witten, Proposition D.2.** The chart distributions of a linear functional on an analytic manifold have no opposite pair of analytic wavefront covectors. The input asserts continuation through a regular hypersurface and global continuation on a connected manifold. Both conclusions concern smooth compactly supported tests. The global clause suffices here.

Prove the local support theorem at an exterior tangent ball and propagate through charts by connectedness. An alternative specific to the positive angular modes is to localize on a product where the distribution is constant, use one-variable Cauchy uniqueness in the angular variable after testing in the base, and saturate the resulting full fibers by the flow. The support of a narrow angular product alone need not meet every orbit.
