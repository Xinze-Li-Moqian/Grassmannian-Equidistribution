# External mathematical inputs

Each heading links to the exact Lean statement, including ambient instances, chart conventions and quantifiers. The files in that directory are byte-identical across all three revisions. The compiled signatures are in [independent.json](optimized/independent.json). The graph records the actual consumers including private declarations in `analysis.directUsers`, with the principal ones separately in `analysis.usedConsumers`. An input is an individual theorem that directly uses `sorryAx`. One occurrence of the declaration `externalBonahon` counts once even when multiple conclusions are used.

| Inputs | 1.1 | 1.2 | 1.3 | 1.4 | Full library |
|---|---:|---:|---:|---:|---:|
| Main | 9 | 9 | 8 | 1 | 9 |
| First alternative | 8 | 8 | 7 | 1 | 9 |
| Second alternative | 7 | 7 | 6 | 1 | 9 |

Here “sufficient” means the narrowest requirement identified along the studied route. No logical minimality is asserted. I checked the project's proved interfaces, prior obligation audit and pinned Mathlib and TauCeti sources. For the seven remaining inputs I found no verified replacement that meets the indicated hypotheses. This is a repository-level assessment, with no claim of exhaustive literature search.

## [externalSingularSupport](../formalization/Grassmannian/External/SingularSupport.lean) · bypassed

For an invariant distribution with smooth representatives of modes 0 and 1, its singular support is closed, flow invariant and avoids conjugate geodesics. Only the last property for the completion with modes 1 and 0 respectively is used by `regular`. The general smooth theorem and the length-fraction consequence retain this dependence. Elliptic regularity for a differential operator alone gives no such result for the flow generator.

The density argument needs one direction in every admissible support at a single metric in a prescribed open set. At an analytic metric the already verified positive-part regularity supplies a local representative. The gap estimate and Jacobi argument prove `analyticSupportInclusion` with no external inputs. Excluding the closed set of laws missing a bump transfers an open hit. This avoids any regularity claim at the nearby generic metric. The manuscript may retain its stronger smooth three-time argument as an independent result or use this shorter route for the four targets.

## [externalUniqueContinuation](../formalization/Grassmannian/External/UniqueContinuation.lean) · bypassed

The hypothesis excludes opposite analytic wavefront covectors for every chart distribution of a linear functional. It gives local continuation through a regular hypersurface and global vanishing on a connected manifold from vanishing on a nonempty open set. The old `continuation` projects the global clause after subtracting a constant multiple of Liouville measure. The local clause was unused.

The needed special case is a weak first integral arising from a positive angular series, constant on a patch. Its pairing with a rotating smooth test is continuous and one-sided. The rational multiplier in `arc_unique` forces all moments to vanish after subtraction. Flow invariance and accessibility propagate the patch. [ContinuationComparison.lean](ContinuationComparison.lean) separately proves even the original application's conclusion using only convergence on smooth tests and the patch representation for an admissible law. The general chart theorem remains open. This gives a replacement for the draft's Cauchy-transform step.

## [externalBonahon](../formalization/Grassmannian/External/Bonahon.lean) · sole input to 1.4

The countable group acts freely and properly by orientation-preserving disk isometries with compatible line action. The convex core has nonempty interior and compact quotient. For invariant regular line measures supported on the core, the two conclusions give vague density of positive multiples of **individual** closed-leaf counting currents, and the finite symmetric continuous bilinear crossing pairing including a counting formula on closed leaves.

* `bonahon_density_and_pairing` proves the core is the full disk, takes density at the comparison current and projects joint continuity. It has a separate finiteness and transversal comparison.
* `bonahon_of_holomorphic_cocompact` uses density on the orientation cover. Descent must retain the multiplicity of a single class.
* `upstairs_pairing_properties` takes finiteness, symmetry and continuity. The doubled transversal realizes the factor of two downstairs. The full algebra and counting clauses are excessive for these calls.

For the length argument it suffices to have a single positive weighted class sequence approximating the chosen current, with convergence against each fixed comparison Liouville current. The same sequence must work for the parameter family. A finite sum of leaves gives no such single orbit. [Diffuse.lean](Diffuse.lean) proves fixed-slot continuity for compactly supported bounded kernels continuous away from the diagonal against a diffuse measure. Section 5 of the note supplies the geometric argument on paper, including the separate diagonal limit in the manuscript. Connecting that kernel to the formal crossing transversal and proving diffuseness in the exact endpoint model remain to be done. Density would still need periodic approximation, for example by a closing and concatenation argument. Thus the kernel proof earns no reduction in the input count.

## [externalLiStaffa](../formalization/Grassmannian/External/LiStaffa.lean)

The residual statement supplies one sequence of marked orbits per metric with length-weighted convergence for every smooth real base test. The input allows disconnected nonempty surfaces. `genericBase` only needs the connected case. The proof of 1.3 uses one admissible cluster in an open set with a tested direction. For 1.1 the same residual metric must support full projected convergence. A countable uniformly dense family of tests on the compact base suffices by the probability estimate. Existence of many periodic points alone does not prescribe the projected measure. The verified selection for 1.4 applies to a different metric locus and cannot supply the generic assertion. Keep the existence theorem and reduce the extension argument to one estimate.

## [externalGenericJets](../formalization/Grassmannian/External/GenericJets.lean)

The statement concerns dimension n+1, positive n and regularity from 4 through smooth. It gives generic transversality, simple multipliers at all positive periods and a symplectic center condition with low-order nonresonance and a nonsingular twist. `selectGenericJets` uses n=1 and smooth metrics. The downstream need is simultaneous access to a Kupka–Smale metric and to hyperbolic or sufficiently twisting elliptic returns at the chosen orbit. The new mark need not be primitive. The subsequent argument handles period reduction. A residual condition at one preset period would miss a mark selected later. Contact area and the elliptic cycle construction are proved, but do not perturb jets or force transversality. A surface-only perturbation theorem on bounded periods followed by Baire intersection could shrink the imported statement and the exposition.

## [externalHomoclinics](../formalization/Grassmannian/External/Homoclinics.lean)

For a hyperbolic marked orbit of a Kupka–Smale metric the assertion includes equality of the weak stable and unstable closures and a homoclinic in every punctured branch, with uniform half-orbit control. `homoclinicPoint` only needs one off-orbit point in both weak sets. Transversality is supplied separately. The argument uses the oriented case, passing to a cover when needed. Closure equality gives approximation, not membership in the intersection. Local hyperbolicity alone gives no returning branch. A surface recurrence argument creating one intersection is the unresolved part. The paper can state precisely the one-point consequence used.

## [externalStableGraph](../formalization/Grassmannian/External/StableGraph.lean)

A local C^k diffeomorphism on a Banach product fixing zero with diagonal contracting and expanding blocks has a tangent graph characterizing convergence while trapped in each sufficiently small closed ball. The baseline applied it to two C² return germs and one analytic return. Only `stable_graph_of_diagonal` remains in the principal closure. The other applications survive in the independent smooth crossing construction. For the analytic planar saddle one graph with a trapping characterization suffices. After straightening, contraction along the axis gives the same germ at all smaller radii. A null-sequence implicit equation has an invertible linearization by geometric sums. A direct proof would still need analyticity of the substitution operator and uniform control guaranteeing the closed-ball characterization. Mere smoothness does not support the identity theorem. The manuscript can omit the second graph in this rigidity step.

## [externalWhitneyEmbedding](../formalization/Grassmannian/External/WhitneyEmbedding.lean)

A C^r manifold for 1 ≤ r ≤ ∞ has a C^r diffeomorphism to an analytic model with an analytic embedding and injective differential in dimension 2m+1. `analyticModel` uses compact smooth surfaces only. Any finite-dimensional analytic embedding of a compatible model suffices. A smooth embedding does not by itself give analytic transition maps. A direct route would approximate the embedded surface by an analytic submanifold with a diffeomorphic normal projection. No verified construction was found. One may use a fixed model for both approximations.

## [externalWhitneyApproximation](../formalization/Grassmannian/External/WhitneyApproximation.lean)

The conclusion controls a finite number of derivatives of a map into an analytically embedded target in locally finite charts with a positive continuous tolerance. `approximate_tests` needs compact source, Euclidean target and constant tolerance on finitely many tests. This yields density of analytic metrics by approximating coefficients and retaining positivity. Smooth partitions alone do not create analytic coefficients. Gaussian smoothing after extension to the ambient Euclidean space is a possible direct route. The unresolved estimates are simultaneous chart derivatives after restriction and their control in the strong metric topology. The same density theorem is now used twice without an additional assumption.
