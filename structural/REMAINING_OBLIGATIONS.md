# Remaining obligations

## What has closed

* Lemma 3.1 for arbitrary smooth metrics, including the nonorientable case, now has a proof using the standard Lean axioms alone. No analytic metric typeclass occurs in its statement. The proof is used by Corollary 3.2, Proposition 4.4, Theorem 1.3 and the two downstream results.
* An analytic-only support theorem is no longer needed. The old first approximation and the compactness step moving an open support hit across metrics have disappeared. Analytic approximation after marking the hyperbolic orbit is still needed for the analytic rigidity proof.
* No active declaration uses externalSingularSupport or externalUniqueContinuation. The specialized smooth support and analytic patch results have been proved. The two historical general theorems have not.
* The isolated strengthened weak gap inequality and the full one-dimensional change of variables with uniform estimates, base integration and summation compile. None of the experimental modules is imported by the four results.

## Remaining mathematical work

Seven external theorems remain admitted. Exact declarations and uses are listed in [the input audit](EXTERNAL_DEPENDENCY_AUDIT.md). No logical impossibility of eliminating them was shown.

For Lemma 4.1 the principal proof still uses analytic wavefront exclusion. In the direct route one must construct the analytic flow box and its transverse distribution, identify the normalized transverse Fourier cutoff pairing after transportation in the bilinear convention, and supply the compact parameter families for the chosen three times. In particular, integrability of the base modes and equality of the chart integral with the distributional expansion have to follow from the geometric hypotheses. The integrated estimate does not contain those hypotheses implicitly. To finish, obtain analytic local representatives from the two-dimensional inversion bounds on a common interior disk and identify them with the original distribution, including the analytic density. Existing pullback and inversion lemmas concern different domains and different test families.

The 90,000 and 80,000 targets remain open. Even deleting every extra active extension and the entry file leaves 98,845 core lines. The next productive targets are the flow-box bridge, which may bypass the general wavefront transport proof, and the geometry connecting current approximations to nearby orbit selection. No improvement of the maximum expression depth or the longest theorem chain was found. There is no minimum certificate.
