# Mathematical discoveries

[English proofs in LaTeX](PAPER_SIMPLIFICATIONS.tex) · [Typeset note](PAPER_SIMPLIFICATIONS.pdf) · [Cost tables](COMPLEXITY_COMPARISON.md)

These are improvements relative to the inspected formalization. The working manuscript already has independent arguments for smooth support and angular continuation. No claim of priority is intended. Numbers below count local theorem-body expression objects, with the scope specified in each case.

## 1. Two visits to analytic metrics

The former argument selected a generic metric first and applied the full smooth support theorem there. Its mark theorem also returned primitivity and persistence of the same test on a whole rectangle. The later hyperbolic approximation only requires a tested orbit and the generic conditions.

Pick an analytic metric inside the open set of interest. The existing angular regularity proof already produces a representative of the positive series. Its affine normalization gives the representative needed in the support-gap proof. At one tested direction in the common support, a bump has positive integral against **every** admissible law. By compact projection of the closed graph of transported laws, missing the bump stays impossible nearby. The negative index persists on a rectangle. Now choose a smooth generic metric, extract one orbit from an admissible cluster point, and obtain an open marked configuration. A second analytic approximation gives rigidity. The argument never intersects a residual set with a merely dense analytic locus.

* [Analytic support](../formalization/Grassmannian/Paper/Theorem_1_3/Lemma_3_1/AnalyticSupport.lean), [open hit and selection](../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_4/GenericMetrics/SupportedMark.lean), [density](../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_4/Proof.lean).
* The first build removes externalSingularSupport from all principal closures. The denseRigidity closure falls from 6,925,368 to 6,446,869, including the simultaneous changes to the analytic rigidity argument. These savings cannot all be assigned to the first approximation.
* [UniformNearby.lean](UniformNearby.lean) strengthens the hit. Project the closed sublevel graph with a variable real threshold. A rectangle about (metric, zero) supplies one positive lower bound on the measure of a fixed transported neighborhood for all nearby metrics and all admissible probabilities. The corresponding uniform asymptotic length fraction follows on paper by passing to a subsequence realizing the lower limit. See §1.2. Only the mass bound was separately formalized. This does not give a uniform onset index across sequences.

## 2. A local germ suffices at a homoclinic

The earlier proof used differentiable crossings and an extended representative on a flow saturation. Equality at endpoints of an orbit segment inside the patch follows by transporting tests, even when the segment leaves the patch. A continuous backward-asymptotic germ separated from the forward stable branch must escape each sufficiently small stable trapping region near the returning marks. One analytic stable chart works at every small radius. This gives off-axis zeros approaching a sequence of nonzero axis marks without constructing unstable crossing arcs. The analytic stable graph input remains, while both smooth graph applications disappear from the principal closures.

The next step used a least nonzero Taylor coefficient and division with remainder. For a complex-valued analytic function take its squared modulus. Starting from the off-axis zeros, apply the one-dimensional identity principle on the axis and Rolle's theorem on vertical intervals. The same crossings persist for each successive vertical derivative. All jets then vanish along the axis. Even the initial axis-zero assumption is redundant.

* [Separation](../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/Homoclinic.lean), [return identity](../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/Saturation.lean), [Rolle induction](../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/ZeroGerm.lean).
* The zeroGerm closure drops from 29,862 to 4,077. The analyticRigidity closure drops from 4,052,013 to 3,573,927 before changing continuation. The local argument and the stronger crossing lemma can replace the last analytic step of Proposition 4.2.

## 3. Continuation by a rational multiplier

Rotate a smooth test first. Pairing with the positive part produces a continuous scalar series whose exponents have just one sign. Write z for exp(−it). For a function w missing a neighborhood of 1, choose 0 < a < b < 1 above the maximum real part of z on the support. The multiplier q = (1−az)/(1−bz) contracts there. If all strictly positive z-moments vanish, q = 1 + bzq − az implies that multiplication preserves these zeros and the mean. Iterating proves the mean is zero. Successive inverse shifts now kill every remaining moment. Fourier uniqueness applies. Rotation spreads a constant patch over fibers, and one geodesic segment between two turns reaches any target. The general propagation of singularities across hypersurfaces is never invoked.

* [Scalar proof](../formalization/Grassmannian/Analysis/Fourier/ArcMoments.lean), [rotated tests](../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/ArcBridge.lean), [accessibility](../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/Propagate.lean), [recovery](../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/Recovery.lean).
* Adding this argument to the first build removes externalUniqueContinuation and reduces the union by 69,171 proof objects. It adds 15 reachable declarations. The draft can omit the Cauchy transform in this step. The auxiliary [comparison](ContinuationComparison.lean) drops even the wavefront and distribution assumptions on the supplied functional by identifying its smooth-test limits with those of the invariant distribution. The analytic metric and admissibility assumptions remain.

## 4. Projective area without coordinate expansion

Recentering the Klein map eliminates the conjugate term. The map on centered coordinates is radial with affine reciprocal scale. The nonconstant part of the cyclic numerator vanishes by alternation in dimension two. The same homogeneous determinant argument gives the simplex formula in all dimensions on paper. [KleinModel.lean](../formalization/Grassmannian/Geometry/GeodesicCurrents/KleinModel.lean) proves the planar formula and allows arbitrary denominator signs in its auxiliary lemma. This replaces the most expensive individual theorem on the original graph. Its closure drops from 112,249 to 17,345 and its direct depth from 386 to 50. The extra source lines pay for reusable algebra. No external input changes.

## 5. Compactness in conformal selection

Multiplicative comparison squeezes the joint limit as the parameter varies and the index tends to infinity. Compactness upgrades this to uniform convergence, even at zero limiting length. A compact product bound dominates the derivative of the exponential integrand, giving all needed moments without a quadratic remainder. The same continuity lemma serves the penalty and moment steps. Reuse of the doubled crossing transversal consolidates two proofs of the orientation-cover calculation. See [Proposition 6.2](../formalization/Grassmannian/Paper/Theorem_1_4/Proposition_6_2/).

UniformLengthConvergence, PenaltyMaximizers and SimultaneousMoments together fall from 90,323 to 53,760 module objects. The main gain here is in the formal implementation. The draft already has a short maximizing argument. Section 5 of the note gives a separate, conditional weakening of the continuity component of Bonahon. The [verified measure lemma](Diffuse.lean) alone cannot eliminate the input.

## 6. Reuse of probabilities and Baire structure

The cumulative projected orbit measure is already a probability. One uniform norm estimate handles both it and normalized area. A single admissible cluster point suffices for existence of a conjugate member. Reuse complete metrizability and the smooth Baire theorem directly. These are formal simplifications. ExtendTests shrinks by 5,951 module objects, but its standalone closure grows by 2,029. The existence proof saves 2,600 closure objects despite having a larger direct term. Neither change is credited as a new external-input reduction.
