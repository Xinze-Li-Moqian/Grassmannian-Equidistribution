# From the 27-page manuscript to Lean

The source for this study was the uncommitted overleaf directory of the main working directory. [Source fingerprints](manuscript.json) identify the version without bundling or altering the paper. The Lean baseline is 0980bccf. The inherited formal statements in Paper/Definitions and the four compiled targets govern equality checks. In particular the tests for a negative normal index and the geometric conjugacy predicate are linked by a proved equivalence. A change to the manuscript is not a change of target.

## Sections 1 and 2

The four targets are the generic length-weighted equidistribution theorem, its closing consequence, rigidity on the open conjugate locus and individual equidistribution on the other generic region. The corresponding Lean roots are theorem11, corollary12, theorem13 and theorem14. Theorem 1.1 combines the last two and 1.2 uses 1.1.

| Manuscript | Implementation under formalization/Grassmannian | Status |
|---|---|---|
| §2, sign criterion | Geometry/IndexForm/Scalar.scalarReturn and Paper/Preliminaries/NegativeIndex | Negative variation yields a scalar return. Start the normalized solution before the compact support and use the square identity only on that support. |
| §2, three times | Geometry/Jacobi/ThreeTimes.Fundamental.three_times | The same scalar equation controls all test trajectories. The branch uses only the four signs for Lemma 3.1. |
| §2, cotangent transport | Analysis/Microlocal/CovectorTransport and Geometry/Jacobi/CotangentTransport | Reused through the differential of a real test, with the minus sign from the bracket. |
| §2, positive modes | Paper/Preliminaries/PositiveModes | Reality, completion and weak flow invariance of the doubled positive series. |
| §2, Herglotz | Paper/Theorem_1_3/Lemma_3_1/WeakGap | Replaced by an integrated finite trigonometric inequality. |
| §3, Lemma 3.1 | JacobiProbe, Minors, WeakTransport, WeakGap and Proof | Full smooth statement. LiftSupport handles descent. |
| §3, Corollary 3.2 | Corollary_3_2/Proof | One cluster point and one open-set hit suffice. A uniform fraction estimate is still available independently. |
| §4, Lemma 4.1 | Lemma_4_1/Proof.clear | Direct local analytic representative from absence of analytic wavefront in the selected chart. The abstract positive cone theorem is no longer bundled into this conclusion. |
| §4, analytic substitution | structural/phase/Phase, Decay, Substitution, Summation, Integrated | Independently checked scalar estimate on the original interval with base integration and summation. Application to the full distribution remains separate. |
| §4, Proposition 4.2 | Analysis/Fourier/ArcMoments and Proposition_4_2/ArcBridge, Propagate, Saturation, Recovery | Positive angular degrees force the rotated test to vanish. Geodesic flow propagates the rotation-saturated patch. |
| §4, Proposition 4.4 | Proposition_4_4/Proof.densityOnModel | First select smooth generic data, then approximate the persistent marked orbit by analytic data. |

## The weak transpose

Yₜ acts on f by evaluating V(f ∘ φ₋ₜ) at φₜ. Product tests are smooth. Invariance of Liouville probability makes its integral zero. Given the smooth operator relation ∑aₜYₜ = 0, set D = ∑Yₜaₜ. Then ∑Yₜ(aₜD) = D². Integrating gives D = 0 everywhere by continuity and full support. The proof tests this last identity against the invariant completion. Thus the transpose differentiates coefficients. No multiplication of an already differentiated distribution is silently commuted with a derivative. The cutoff precedes the transpose and has compact support in the common positivity region. Support of each precomposed weight lies in the invariant gap. The change of time is by −t on the weight and +t on its output. No orbit restriction of an almost everywhere bound occurs.

## Analytic bottleneck

The active proof still transports analytic wavefront by an analytic time map and proves that its covectors annihilate X. Nonnegativity of the vertical component at every time and nonvanishing of Cauchy data force a positive Jacobi solution. The index inequality excludes such a covector. On the smooth side only three times are needed. Both sides reuse the scalar cotangent calculation and the support-sensitive index identity. A change of phase cannot remove the characteristic equation for a general covector without a transverse reduction. For example a multiple of the contact form pairs to zero with all transported vertical vectors. The manuscript first removes the flow variable, which excludes this degeneracy.
