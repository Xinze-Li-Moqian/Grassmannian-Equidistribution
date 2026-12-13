# Phase 3. Manuscript proof index

Numbering and labels follow `../overleaf/sections/`. The proofs are compared
by label with `../paper/sections/`. In particular the earlier Theorems 1.2
and 1.3 correspond to 1.3 and 1.4 here. The closing result uses the argument
in `../audit/CLOSING_LEMMA.md`. The smooth genericity and lifting requirements
are those of `../audit/G1_INDEPENDENT.md`.

Paths below are relative to [Paper](GrassmannianEquidistribution/Paper).
Except for the retained Phase 2 paths, use `SectionNN/Kind_n_m/File.lean`
with the indicated number, kind and file stem. Lean names omit the project
and, where appropriate, `SmoothMetric` or `OrientationLift` namespaces.
[The inventory](INVENTORY.md) and [declarations](declarations.tsv) locate
individual statements, including the analytic and geometric dependencies.

**Verified** means proved in the strict library. **Relative** means only the
named literature inputs remain. **Reduction** has open manuscript premises.
**Partial** identifies the actual proved subclaim. **Open** has no completed
proof. In particular neither a reduction nor its external instantiation is
a verified proof of the original theorem.

| Result and label | File and checked claim | Dependencies, status and gap |
|---|---|---|
| Theorem 1.1 `thm:main` | Surfaces, `surface_main_reduction`, `arclength_conclusion` | Reduction. §6 plus 1.3 and 1.4, closedness of the no-conjugate locus, Li–Staffa. `ExternalInputs.main_of_individual` now needs only the individual orbit conclusion on the interior in 1.4. |
| Corollary 1.2 `cor:smooth-closing` | Proof, `corollary12_of_main` | Reduction to 1.1 alone. Both orientations, exact first jet, pullback and equality of the tangent vectors in the total space, with positive periods. `ExternalInputs.closing_of_individual` substitutes the same reduction as 1.1. |
| Theorem 1.3 `thm:rigidity` | Rigidity, `theorem13`, Surfaces, `theorem13_of_density` | Relative. Uses 3.5. Lemma 2.1, compactness of probabilities, singleton Gδ and the cumulative convergence implication are proved. `ExternalInputs.theorem13` uses the same fourteen literature declarations as 3.5. |
| Theorem 1.4 `thm:individual` | `Section01/Theorem_1_4/{Residual,Distinct,Proof}`, `residual_individual_of_selection`, `SmoothMetric.distinct_subsequence`, `theorem14_of_selection` | Reduction. Given orbit persistence in weak neighborhoods and Proposition 5.3, proved the residual conclusion on the full interior, including distinct geometric traces via Tau Ceti Sard, full support and Portmanteau. No orientation hypothesis. |
| Lemma 2.1 `lem:closed-graph` | Proof, `weak_limits_invariant`, `admissible_closed_graph` | Verified for varying metrics in radial coordinates. Liouville membership uses PSU invariance and 2.2. |
| Lemma 2.2 `lem:orientation-lift` | `lift_integral`, `lift_admissible`, `map_admissible`, `uniqueness_descends`, `negativeIndex` | Verified for the pullback to the orientation cover, including the area factor, deck map and flow. |
| Lemmas 2.3–2.4 `lem:index-criterion`, `lem:positive-jacobi` | `conjugateDirection_iff_negativeIndex`, `normalIndex_persists`, `negativeIndex_flow`, `no_positive_jacobi` | Relative to PSU index theorem. The compact test, shift, reversal, curvature and openness arguments are strict. |
| Lemma 2.5 `lem:jacobi-transport` | FirstIntegral, `jacobi_of_first_integral`, also `ConjugatePoints/` | Verified transport needed for the smooth and microlocal arguments. |
| Lemma 2.6 `lem:positive-modes` | `negative_first_zero`, `positive_admissible` | Relative to BLP projections, expansion and Szegő relation. Endpoint equations proved. |
| Lemma 2.7 `lem:herglotz` | `angular_abel_eq`, `angular_abel_pairing`, `angular_abel_limit` | Verified. See also Section03/Lemma_3_1 for the pole and gap argument. |
| Theorems 2.8 and 2.10 `thm:singular-support`, `thm:unique-continuation` | External/BLP and External/StrohmaierWitten | External BLP Cor. 4.2 and SW Prop. D.2. The test-density application and subtraction of a constant are strict. |
| Lemma 2.9 `lem:analytic-wavefront` | Phase 2 and `ConjugatePoints/Analytic.lean` | Verified the microlocal implications used by 3.3, without assuming the general lemma. |
| Theorem 2.11 `thm:generic-dynamics` | External/Contreras, Definitions/Dynamics/Twist | External. Theorem C(i) at the smooth endpoint. The surface jet includes the 1 × 1 determinant and all iterates. |
| Lemma 2.12 `lem:kupka-smale` | Proof, `lemma212`, `return_dichotomy`, `nonresonant_of_simple` | Relative to symplecticity, for every metric satisfying the stated simple spectrum and intersection conditions. The return derivative power and two-dimensional spectral argument are strict. |
| Lemma 2.13 `lem:lifted-kupka-smale` | Periods, Returns, Proof, `period_deck`, `lifted_return`, `lemma213` | Relative to linear symplecticity. Includes the derivative conjugacy and transversality of branches between lifts of the same orbit. No genericity assumption upstairs. |
| Theorem 2.14 `thm:homoclinic` | Proof, `transverse_homoclinic` | Relative to Contreras–Oliveira Theorem A on the given smooth oriented surface. Strong phases imply approach to the compact orbit. The transverse crossing follows separately from the diagonal Kupka–Smale condition. |
| Lemma 3.1 `lem:support` | Proof, `lemma31` | Relative. 2.2–2.8, BLP (four inputs), PSU invariance and Morse index on the base or connected orientation cover. |
| Corollary 3.2 `cor:negative` | Proof, `corollary32` | Relative. Cluster measure, support and 3.1. Same inputs. |
| Lemma 3.3 `lem:analytic` | ConjugatePoints/Analytic, `GrassmannianEquidistribution.lemma33` | Verified. Original expanded regression and three-axiom check retained. `analytic_admissible` applies it to the actual density distribution using 2.6 and PSU invariance. |
| Proposition 3.4 `prop:analytic` | Proof, `proposition34`, also `analytic_obstruction`, `constant_at_transverse`, `hyperbolic_saddle` | Relative. 3.3, BLP (three inputs), PSU invariance, SW D.2, Abbondandolo–Majer and Contreras's linear symplecticity. No extra section, analytic first integral, diagonalization or return data required. |
| Local lemma `lem:hyperbolic-cycles` | HyperbolicCycles/Proof, `Elliptic.hyperbolic_cycles` | Verified in the symplectic normal coordinates defining the first Birkhoff coefficient. Flat third jet, area preservation and nondegeneracy of closing iterates suffice. Uniform estimates include every prefix. Exactness on the disk and a signed minimum of the periodic primitive give the crossing sign. |
| Proposition 3.5 `prop:density` | Selection, Cycles, Hyperbolic, Marked, Analytic, `smooth_marked_in_open`, `rigidity_of_marked`, Proof, `proposition35` | Relative. The smooth generic stage uses 3.2, Li–Staffa, 2.11–2.14 and the local lemma. `hyperbolic_with_test` keeps the same compact variation. The analytic stage applies 3.4 and descends for the specified lift. `AnalyticModel`, `Transfer`, `Approximation`, `Density` give `ExternalInputs.proposition35`. Whitney §8 Thms. 1 and 2(a),(d) supply the analytic model and finite-order function approximation. `finite_order_neighborhood`, `dense_analytic_sections`, `dense_analytic_metrics` and `ChangeAtlas.density` justify the adaptations. The same open property applies on the connected orientation cover of a nonorientable surface. |
| 3.5, persistence | `SmoothMetric.isOpen_of_smooth_families`, `smooth_ambientMotion`, `geodesic_section`, `EmbeddedFlow.SectionFamily.periodic_continuation`, `Periodic.hyperbolic`, `Periodic.flipped_saddle`, `Saddle.stable_graph` | Verified steps. Smooth interpolation with prescribed slices, a common section of the radial flows, the corrected period, continuity of the return derivative, backward return and a parameter-dependent stable graph with uniform control of tails. The graph uses Tau Ceti’s fixed-point implicit function theorem on the Banach space of convergent sequences. `Periodic.branch_graph`, `Periodic.coordinates`, `BranchCoordinates.tangent_arc`, `BranchCoordinates.crossing`, `Periodic.off_orbit` and `SectionFamily.persistence` prove continuation of a transverse homoclinic on the selected immersed branches. `RadialTransfer` and `Openness` give `isOpen_markedHomoclinic` on actual surfaces using the linear symplecticity input for the initial saddle. |
| Lemmas 4.1, 4.2 `lem:current-continuity`, `lem:length-bound` | §4 | Open. Current identification, continuity and length comparison. |
| Proposition 4.3 `prop:angular` | AreaBound, `angularEnergy_bound`, `angularEnergy_admissible` | Partial. Verified the sharp angular bound and equality for real fiber kernels, with area and probability normalizations. The current-to-angular estimate remains. |
| Lemma 5.1 `lem:minimizing` | `Section05/Lemma_5_1/{Axis,Proof}`, `axis_of_periodic`, `period_le_displacement`, `lemma51` | Proved for all marked periods against piecewise C¹ competitors. A free class is represented by a deck element, with arbitrary initial lift. The displacement bound on the universal cover uses the exponential covering from the no-conjugate hypothesis. No external inputs. |
| Lemma 5.2 `lem:nondegenerate` | `Lemma_5_2/Orbit`, `Nondegenerate`, `Proof`, `lemma52`, `ExternalInputs.lemma52` | Relative. Existence and uniqueness up to shift and inversion are strict, with multiplicity. For metrics in the smooth interior of the no-conjugate-points locus, the Green line, symplecticity and fixed prime return perturbation give prime hyperbolicity and nondegeneracy at every iterate. No Euler characteristic bound is needed. |
| Proposition 5.3 `prop:selection` | §5 | Open. Need the comparison under metric changes, selection and rigidity argument. |
| §6 proofs | Section06/WeightedAverages, Section06/ResidualSets | Verified `tendsto_sum_period`, `tendsto_weighted_averages`, `residual_of_compl_and_interior`. See Theorem 1.1 for integration. |
| Corollary 6.1 and Remark 6.2 `cor:sphere`, `rem:torus` | §6 | Open special cases. |

## Checking the external boundary

Exact shared propositions and their adaptations live under `Paper/External`.
The only literature placeholders are individually registered in
[ExternalInputs](ExternalInputs). Each source header records the version
and locator used. The scripts check both source registration and dependencies
in the compiled environment. See [external.py](scripts/external.py) for each
application's required set of named inputs. The ordinary library does not
import this target. An instance using a literature placeholder depends on
`sorryAx`, even when its application file contains no holes.

Run `lake build`, `lake test`, `lake lean Infrastructure.lean` and
`python3 scripts/inventory.py` for the strict side. Then run
`lake build ExternalInputs`, `python3 scripts/external.py` and
`lake env lean scripts/ExternalTypes.lean`. The isolated verifier
`scripts/verify_geometric.py` rebuilds project sources and replays the kernel.
Existing Phase 2 checkpoints and verification records are preserved.

