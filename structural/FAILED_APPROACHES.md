# Experiments and obstructions

## Smooth support

1. A weak Jacobi equation for time-indexed distributions requires differentiating tests and propagating a normalized two-column matrix through a parameter-dependent compact support. Scalar solutions at individual points do not justify this. The alternative in the historical weak Jacobi API is mathematically useful. The accepted proof never needs to apply it to the invariant distribution.
2. Treating a time-dependent covector as a fixed smooth function of the initial direction introduces a chart problem. Choosing two global tests with prescribed first jets at the marked point avoids this. Their smooth minors can degenerate elsewhere without spoiling the determinant identity.
3. Applying a nonconstant coefficient after taking a weak derivative introduces derivatives of the coefficient on transposition. Testing only the principal symbol would lose those terms. The square of the adjoint defect makes their sum vanish.
4. A normalized Jacobi column vanishes at the initial time. A global positivity hypothesis in the previous index identity therefore cannot be applied directly. Localizing the nonvanishing condition to the closed support of the variation fixes the division at zeros. Outside that closed support the numerator is locally zero.
5. The stronger zero-mass inequality with constant one compiled. Its 4,796 extra proof objects and stronger conclusion are unnecessary for support. It remains a separate verified theorem, suitable for the proposed revision.

## Phase and analytic regularity

A short change of variable on paper has formal costs. Bounds for general smooth composition inserted an extra factorial in the attempted estimate. The real jet induction uses one differentiation of the composition and a bilinear bound at fixed order. Local inverses from Mathlib alone supply neither uniform radii nor a global inverse on disconnected intervals. The verified prototype establishes compact uniform jet bounds and uses a convex interval with positive slope. Its amplitude is supported in the image of an interior compact set, including at endpoints of the zero extension.

The resulting five-module prototype proves independent scalar and integrated mode estimates. It requires 651 lines and 74,333 proof objects. Five older nonstationary-phase modules use 650 and 73,234 but serve a different goal. Substituting the new proof verbatim would neither supply the old change-of-chart theorem nor remove the wavefront chain. The missing bridge is recorded in [remaining obligations](REMAINING_OBLIGATIONS.md).

## Rigidity

The Schwarz zero-boundary argument compiles by splitting rectangles and applying Morera locally. It costs 9,963 local theorem objects in the prototype. Mathlib's Schwarz lemma does not implement reflection. The exponential cap prototype costs 6,529 for the parallel constancy statement. The active degree-one conclusion has a slightly larger cost of 7,006. The parallel finite product alternative reports an even smaller local body at 4,906. This worktree preserves an independently tested short analytical argument. The finite-product implementation and measurements are attributable to the parallel branch. The earlier rational multiplier handles broader moment hypotheses and was not required for smooth tests.

Rolle iteration remains useful for the transverse crossings. Factoring the analytic zero set directly would require a parameter-dependent analytic factorization or divisibility statement and control of a leading coefficient at an accumulating crossing. The current proof uses the available repeated one-variable derivative argument. No smaller verified factorization proof was obtained.

## Global limits

The sources explaining a large graph cut do not disappear by deleting that vertex. For example an invariant measure built from a single closed trajectory still needs uniform control of the other intersection tests. The closed-current approximation input cannot be replaced merely by approximation by convex combinations. The new Banach differentiation proof shortens the comparison of limits and leaves that geometric input intact.
