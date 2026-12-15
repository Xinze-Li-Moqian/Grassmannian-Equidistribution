# Continuation from rotated tests

The original Lean proof in `Proposition_4_2/Continuation.lean` at
`3499e9c5765ed95d7abbf65ac1c83bb6cc02406a` extended a distribution to an
algebraic linear functional on all functions, constructed chart laws,
subtracted an analytic Liouville density and invoked the connected
clause of `externalUniqueContinuation`. Its hypersurface clause was
unused. This approach addresses a more general class of distributions
than the positive angular part of an admissible probability.

## Comparison and hypothesis

The active manuscript's Section 4 already has an independent paper proof
using a Cauchy transform on the complement of the support of a circle
distribution, followed by full-fiber saturation. The prior
`minimal-research/RIGIDITY_REVIEW.md` in the local
`research/minimal-20261215` worktree proposed a Fejér polynomial
contracting away from the missing arc. That proof still has to approximate
in every fixed derivative norm near the distribution's support. Neither
paper argument establishes the general input in Lean.

The smaller target is uniqueness of a continuous scalar function. Rotate
a smooth test against the positive angular distribution. Its scalar
pairing has an absolutely convergent Fourier series by the project's test
expansion. With the bilinear pairing the resulting frequencies are
nonpositive, so multiplication by each strictly negative character gives
an integral of zero. Local constancy supplies a missing arc after
subtracting the constant contribution. This avoids restriction to
individual fibers, and uses no density of tensor products of tests.

## The rational multiplier

[ArcMoments.lean](../formalization/Grassmannian/Analysis/Fourier/ArcMoments.lean)
proves `Grassmannian.Surfaces.arc_unique`. The full proof is in
[arc.tex](arc.tex). For $z=e^{-it}$, the function
$q=(1-az)/(1-bz)$, with $0<a<b<1$ close to one, contracts on a compact set
missing the identity. Its recurrence preserves the zeroth moment and all
vanishing strictly positive moments in $z$. Iteration forces the average
to vanish. Repeating for the test multiplied by successive inverse powers
kills all remaining coefficients. The constant term is allowed.
Contraction need hold only where the function is nonzero.

A direct application of dominated convergence to a distribution would
be invalid. Applied to the continuous scalar pairing, the majorant
$|w|$ is integrable. The sign of the character comes from translating
the angular integration variable. These two points determine the scope
of the reduction.

## Checking the component

From the built experimental project run

```sh
cd formalization
lake env lean Grassmannian/Analysis/Fourier/ArcMoments.lean
```

The component compiled in module mode against the pinned dependencies.
The separate prototype's axiom report contained only `propext`,
`Classical.choice` and `Quot.sound`. This component alone does not
establish global propagation. One still needs the rotated-test bridge,
flow invariance, and accessibility by turns and geodesic segments.
The [final graph](optimized/metrics.json) confirms that these pieces displace the connected continuation call in all four results. The original application also follows from the weaker assumptions in [ContinuationComparison.lean](ContinuationComparison.lean).
