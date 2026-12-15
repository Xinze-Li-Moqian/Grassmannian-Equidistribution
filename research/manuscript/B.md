# B. Analytic regularity at a conjugate direction

## What entered the proof

The baseline is `0980bccf`. I read the main working tree's Sections 2–4, including the new phase substitution in Section 4. The Lean conclusion used by the rest of the proof is `Grassmannian.Surfaces.clear`. Its input expansion, negative normal-index test, open neighborhood, representation with respect to normalized Liouville measure and analyticity in every angular chart are unchanged.

* In an angular chart the density used to convert a chart distribution into a scalar distribution is a function of the base variable only. In `angular_expansion_in_chart` (Cone.lean) the Fourier coefficients are multiplied directly by the product of the Liouville coordinate density and the reciprocal frame density. Both are continuous on the base domain. The proof gives local essential bounds on every compact subset and tests the original pairing on the reweighted smooth test. It never differentiates a measurable coefficient. The frame density is restored **after** the scalar representative has been obtained, by a real test-function identity on its compact support. This removes the general analytic multiplier theorem from the proof.
* The one-dimensional cutoff is an instance of `exists_nonstationary_cutoffs` with zero map, first frequency zero, second frequency t/(2π), separation constant one and excess order two. The factor 2π is accounted for explicitly. For every fixed order, the product of the angular cutoff with a fixed base cutoff has a uniform derivative bound. This gives the library's `CutoffSequence` directly. The conic estimate, with two spare powers to sum over the modes, yields `HasAnalyticCutoffs`. No separate proof of order-two distribution bounds, tempered localization, or custom mollification is needed.
* Only forward transport of singularities is used. The general theorem `IsAnalyticDirection.pullback_cutoffs` gives this direction by contraposition. The inverse needs smoothness. The inverse analytic germ is unused. The previous second implementation of the cone separation and lattice argument is gone.
* For each time it suffices to choose the frame at the terminal point. The transported vertical evaluation gives a scalar Jacobi solution. The cone estimate gives nonnegativity at every time. The characteristic equation, nonzero covector and `jacobiCotangentTransport` show the solution is nontrivial. A negative index test would give a scalar conjugate pair by `scalar_of_negative`. Then `Fundamental.positive_dependence` forces a strictly negative value at one of three times, a contradiction. The final integrated proof therefore needs neither strict positivity nor a positive-solution index identity at this step. The conversion of the derivative between the product and Euclidean chart models is carried out just once.
* The same analytic area density supplies the two chart measure formulas used in the Fourier expansion and in reconstructing the representative. `hasAnalyticRepresentative_of_no_waveFront` now supplies the representative directly. The separate `analyticLocal` proof was a duplicate.

This route still uses the verified analytic wavefront library, characteristic and scalar pullback theorems, and the index argument. It avoids a new family of inverse-chart estimates. It also avoids dependence on an external regularity assumption. The smooth support argument and the analytic argument share the scalar conjugacy and three-time lemmas. The latter does not assume the support conclusion.

## Scope and costs

The following line changes are relative to `0980bccf` and count only the named files. They exclude shared Jacobi infrastructure, the call sites in Proposition 4.2, and separate changes in FlowInvariance.

| Scope | Added | Removed | Net |
|---|---:|---:|---:|
| AnalyticLocal and AnalyticMap | 6 | 217 | −211 |
| Cone, AngularCutoffs and Multiplier | 166 | 896 | −730 |
| StrictPositive, AnalyticRepresentative and Proof | 312 | 598 | −286 |
| Total | 484 | 1711 | −1227 |

The original multiplier theorem, full analytic covariance, chart-independent positivity, angular cutoff construction and quantitative order-two bound remain recoverable at the baseline. Only their needed consequences are in the active proof. The line count includes the moved representative proof. The old front-end pairing `analyticBound` is gone. The public endpoint `clear` now lives in `Lemma_4_1/Proof.lean`. For transitive proof counts use the joint project graph, since the generic analytic transport estimates were already shared.

## Phase substitution experiment

`PhaseJet.lean` independently proves the Cauchy estimate for multilinear Taylor jets in an arbitrary complex normed space. If Q is the displacement of a holomorphic chart on a closed disk of radius R and a is the inverse derivative, with boundary bounds M and A, and the jth coefficient has norm at most B(BL)^j/j!, then the Lth derivative of the substituted jet at the center has norm at most

    L! A B (exp(BM)/R)^L.

The proof applies the multilinear operator norm, the exponential partial sum bound, and Mathlib's Cauchy estimate. The constants are explicit. No derivative of a Fourier coefficient or holomorphic extension of a smooth cutoff occurs. This theorem is a separate experiment. It does not supply a complexification of the real finite jet, the jet matching under composition, or the common inverse radius as the normalized parameters and real centers vary. The pointwise theorem `AnalyticAt.analyticAt_localInverse` alone gives no such uniform radius. Compactness requires local inverses on parameter neighborhoods and a finite cover. Even after this step one would need the flow-box pairing, changes of variables and Fourier inversion for the corresponding distributions. A direct call to Mathlib's `norm_iteratedFDeriv_comp_le` with the high-order derivative bounds loses an extra power growing with L in the factorial estimate. The active implementation avoids this loss by using the existing weighted transport estimates. There is no measured end-to-end comparison for an unimplemented route.

## A real-variable alternative

`B.tex` supplies an independent replacement for the phase substitution paragraph. Put the analytic Liouville density in the initial cutoff and work on the original flow box. Integrating in the transported angle transfers a derivative onto the test via the ordinary Euclidean divergence of its product with the transported vertical field divided by the normalized phase slope. In this form the operator agrees with the existing `transportStep`. Finite-order Leibniz bounds give a uniform geometric series, and L applications cost at most a constant to the power L times L factorial. This avoids a complex inverse, multivariate Taylor replacement and Cauchy estimation, at the expense of working with a divergence.

`RealPhase.lean` verifies the support and derivative iteration for a general coordinate density and vector coefficients with localized factorial bounds. This is a reusable estimate. The angular integration identity, construction of a common flow box and specialization to geodesic flow are in the mathematical argument only. No new premise has been imposed on the active proof.

## Verification

From `formalization/`, after building the library, run

    lake env lean ../research/manuscript/CheckB.lean
    lake env lean ../research/manuscript/PhaseJet.lean
    lake env lean ../research/manuscript/RealPhase.lean

Targeted compilation of the revised AnalyticMap, Cone, StrictPositive and Proof modules succeeded. For all checked declarations and both independent phase estimates, `#print axioms` returned exactly `[propext, Classical.choice, Quot.sound]`. This is a local audit. The joint clean-build and replay reports govern the integrated project.
