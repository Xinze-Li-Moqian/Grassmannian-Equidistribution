# GE-X-morseTracking · child-node plan

Lead 10, Codex gpt-6.2-sol high, task_246afa2aa004 and ctx_ba3e352a9d6f. This plan implements decision msg_3ce2db980d24 for the literature package. Each ID below has prefix GE-X-morse-. The two terminal branches feed GE-X-morseTracking. Estimates count new Lean lines including private support, and exclude the already frozen paper declaration.

## First-wave statement reviews

The foundational statement definitions are Hyperbolic, SegmentMap, Quasi, Projection, and TightFunction. SegmentBetween, Geodesic, and Quasiconvex use those frozen definitions. The later cells, affine interpolants, and proof parameters are local, except for a shared potential and the projection frame explicitly called out below. Draft statements belong to the linked node files. The coordinator owns canonical statement, edge, and fingerprint publication.

## Dependency order and proof allocations

| Child suffix | Direct prerequisites for proof or statement | Source and statement boundary | Lean lines |
| --- | --- | --- | ---: |
| Hyperbolic | — | Gromov_Hyperbolicity.thy, Gromov_hyperbolic_subsetI2 and hyperb_ineq. Product parameter with nonnegativity. | 12 |
| SegmentMap | — | Isometries.thy, geodesic_segment_between. Parameter domain, endpoint identities, isometry on the interval. | 12 |
| Quasi | — | Isometries.thy, quasi_isometry_onD and quasi_geodesic_made_lipschitz. Both interval-local estimates and parameter signs. | 12 |
| Projection | — | Isometries.thy, proj_setI and proj_set_geodesic_same_basepoint. Membership and least distance. | 10 |
| TightFunction | — | Lang §3, (3.1), and the alternate route for Bonk_Schramm_Extension.thy, Bonk_Schramm_extension_hyperbolic. Pairwise domination and fixed dual. | 12 |
| Potential | — | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, definition of Main. Specialized coefficient and decay as functions of η, λ, C and span. | 15 |
| SegmentBetween | SegmentMap | Isometries.thy, geodesic_segment_between. Images of the parameterized segments. | 10 |
| Geodesic | SegmentMap | Isometries.thy, geodesic_space. Existence of a segment map for every pair. | 10 |
| Quasiconvex | SegmentBetween | Morse_Gromov_Theorem.thy, quasiconvex. At least one suitable segment for each pair. | 12 |
| SegmentGeometry | SegmentBetween | Isometries.thy, geodesic_segment_dist, geodesic_subsegment_exists, geodesic_segment_topology. Compactness, end-coordinate identities, and subsegments. | 185 |
| FourPoint | Hyperbolic | Gromov_Hyperbolicity.thy, hyperb_quad_ineq and Gromov_hyperbolic_subsetI2. Equivalent sum inequality with additive 2δ. | 55 |
| ThinPolygons | SegmentGeometry, FourPoint, Geodesic | Gromov_Hyperbolicity.thy, thin_triangles1, thin_triangles and thin_quadrilaterals. Two or three covering sides at radii 4δ and 8δ. | 220 |
| TriangleSide | SegmentGeometry, FourPoint | Gromov_Hyperbolicity.thy, dist_triangle_side_middle, infdist_triangle_side, dist_le_max_dist_triangle. Upper/lower product comparison and max bound with δ. | 160 |
| ThickProjection | SegmentMap, Projection | Isometries.thy, proj_set_geodesic_same_basepoint and proj_set_thickening'. Projection from a later point on the same radial segment. | 100 |
| QuasiconvexThickening | Quasiconvex, ThinPolygons, SegmentGeometry | Morse_Gromov_Theorem.thy, quasiconvex_of_geodesic and quasiconvex_thickening. Zero for a segment, loss 8δ for the union of closed balls. | 170 |
| ProjectionBounds | Quasiconvex, TriangleSide, FourPoint, Projection | Morse_Gromov_Theorem.thy, dist_along_quasiconvex and both proj_along_quasiconvex_contraction lemmas. Additive and max bounds. | 175 |
| ProjectionFirstCrossing | ProjectionBounds | Morse_Gromov_Theorem.thy, both quasi_convex_projection_small_gaps lemmas. First crossing up to 4η+2K, with prefix or suffix control. | 155 |
| RadialContraction | ProjectionBounds, ThinPolygons, QuasiconvexThickening, SegmentGeometry, ThickProjection | Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting_aux. Equal-radius points on two projection fibers are at most 5η apart. | 230 |
| DyadicContraction | RadialContraction, ProjectionBounds, QuasiconvexThickening, Geodesic, ThickProjection | Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting, local Main. Control projection endpoints of a chain with 2^k links. | 130 |
| SegmentExpContraction | DyadicContraction, SegmentGeometry, Projection | Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting. Partition into equal subintervals and use dyadic blocks, retaining the sharp 5δ branch. | 275 |
| QuasiconvexExpContraction | SegmentExpContraction, ProjectionBounds, TriangleSide, SegmentGeometry | Morse_Gromov_Theorem.thy, quasiconvex_projection_exp_contracting. Compare to a K-close witness segment at the two projected endpoints. | 160 |
| Frame | SegmentBetween, Projection | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, geometric setup. The connector, proximal projected tails, and Gromov product comparison. | 35 |
| FrameExists | Frame, TriangleSide, SegmentGeometry, ProjectionFirstCrossing, Geodesic, QuasiconvexThickening | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local proofs through Rec (1268–1539). Choose both outer subintervals and compare products. | 350 |
| NearCase | Frame, Quasi, Potential | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.1 (1544–1612). Use two minima and the 12η split. | 125 |
| CylinderSearch | ProjectionFirstCrossing, ThickProjection, ProjectionBounds, SegmentExpContraction, QuasiconvexExpContraction, QuasiconvexThickening, Geodesic | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Ind_k in case 2.2. Return the lower bound on separation at one finite radius. | 385 |
| PotentialGain | NearCase, CylinderSearch, Quasi, Potential, Frame | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.2, local A/B/C. Deduce a shorter interval and sufficient exponential drop. Reflect the parameter for the right-hand case. | 210 |
| ForwardTracking | FrameExists, PotentialGain, TriangleSide | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Main and final 91η estimate. Use induction with length quantum η/(4λ), then the explicit exponential bound. | 200 |
| ReverseTracking | TriangleSide, SegmentGeometry | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2, reverse estimate. If the continuous image is within D of the segment, the segment is within D+δ of the image. | 150 |
| ContinuousTracking | ForwardTracking, ReverseTracking | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2. Take η down to δ and assemble the two directed bounds. | 75 |
| ReplacementMesh | — | Isometries.thy, quasi_geodesic_made_lipschitz (2529–2642). Fixed-width early cells, followed by two equal tail cells. | 135 |
| ReplacementInterpolation | Geodesic | Isometries.thy, quasi_geodesic_made_lipschitz (2381–2394, 2643–2696). Affine-speed interpolation on adjacent cells with agreed endpoints. | 155 |
| ReplacementUpper | ReplacementMesh, ReplacementInterpolation, Quasi | Isometries.thy, quasi_geodesic_made_lipschitz (2680–2909). Global 2λ Lipschitz bound, upper quasi-geodesic bound, and image loss 2C. | 180 |
| ReplacementLower | ReplacementMesh, ReplacementInterpolation, Quasi | Isometries.thy, quasi_geodesic_made_lipschitz (2910–3150). Lower bound with 4C, using two 3h/5 tests on separated cells. | 185 |
| ContinuousReplacement | Quasi, ReplacementMesh, ReplacementInterpolation, ReplacementUpper, ReplacementLower | Isometries.thy, quasi_geodesic_made_lipschitz. Includes C=0, short parameter interval, endpoints, and all constants needed in the sequel. | 115 |
| GeodesicTracking | ContinuousReplacement, ContinuousTracking, SegmentMap, Hyperbolic | Morse_Gromov_Theorem.thy, Morse_Gromov_theorem. Apply the continuous result and handle endpoint separation ≤2C directly. | 120 |
| TightRetraction | TightFunction | Lang §3, Prop. 3.1; replaces the construction in Bonk_Schramm_Extension.thy. Pointwise averaged-dual retraction fixes tight functions and preserves coordinate uniform bounds. | 270 |
| TightMetric | TightFunction | Lang §3, (3.1)–(3.2). Sup distance, evaluation at distance functions, and universal cross-coordinate formula. | 190 |
| TightGeodesic | TightRetraction, TightMetric, SegmentMap | Lang Prop. 3.8 specialized using Prop. 3.1. Project affine interpolation and infer exact distances from the endpoint equality. | 125 |
| TightFourPoint | TightMetric, FourPoint | Lang Prop. 1.3, first assertion; AFP Bonk_Schramm_Extension.thy, Bonk_Schramm_extension_hyperbolic, is the equivalent ambient-extension result. | 95 |
| SameDeltaExtension | TightMetric, TightGeodesic, TightFourPoint, FourPoint, Geodesic | Lang Prop. 1.3 and AFP Bonk_Schramm_Extension.thy, Bonk_Schramm_extension_hyperbolic and to_Bonk_Schramm_extension_isometry. Explicit metric instance, same δ and embedding. | 135 |

40 children total, estimated at 5,355 Lean lines. The published root has two direct proof inputs in the proposal, SameDeltaExtension and GeodesicTracking. Allow 75 additional lines for the root provider. The candidate draft and implementation estimates do not include review and gate work.

## Preserving the constant

Set η>δ in the forward estimate, use projection length 18η, depth 55η and exponent fraction 3/25. The invariant's constant term is λ²(83η + 11C/2) − 2η. Its coefficient is 3200 λ² η exp(−459 log 2 / 50) / log 2, which is ≤8λ²η. Use the Mathlib certified lower bound on log 2 and the degree-two lower bound on exp at (9/50) log 2. The distance to the original segment incurs at most 2δ, so the strict forward bound has coefficient 91 on η. Closedness of the bound gives the same coefficient on δ. The reverse estimate adds at most δ, giving λ²(11C/2+92δ). The long endpoint case uses additive 4C after smoothing and image loss 2C, giving λ²(24C+92δ). The short endpoint case uses the common initial point and radius 4λ²C.

The other branch carries the additive four-point constant 2δ exactly through the tight span. A uniform bound on two tight functions is equivalent to their cross-coordinate bound over all pairs. Apply that equivalence twice to transfer Lang's four-point inequality. The original supplied segment is composed with the isometric embedding, including its exact parameter length, before using GeodesicTracking. Mathlib's isometric Hausdorff-distance identity transports the conclusion back. The root paper file retains its published binders throughout.

## Sources and evidence

- Gouëzel's AFP Gromov Hyperbolicity entry hosts the four theory files named in the table. Its optimized forward induction proves the exact constant used here. Use the local source copies from Lead 8 in .lake/logs for the cited line ranges. [AFP entry](https://www.isa-afp.org/entries/Gromov_Hyperbolicity.html)
- Gouëzel–Shchur, Theorem 1.1 and Lemma 2.1, and the proof discussion in §§2–4. [arXiv 1810.04579](https://arxiv.org/abs/1810.04579)
- Lang uses the additive four-point convention in (1.3), for which the parameter here is 2δ. The affine path is projected via Prop. 3.1, and the distance estimates use §3 and Prop. 1.3. [arXiv 1107.5971v2](https://arxiv.org/pdf/1107.5971v2)
- Preparatory notes and pin checks are in campaign/worker-reports/ge-x-morse-tracking-interpolation-contracts.md and campaign/worker-reports/ge-x-morse-tracking-extension-contracts.md. Lead 8's earlier source and API reports remain the search baseline. The pin has the Gromov product, Hausdorff distance, and the certified log and exponential inequalities. No existing same-δ extension or quantitative Morse theorem was located at this pin.

## Retained preparation workers

Child Run run_e27c9cc4c701. Both real admissions were on the shared formalize-thm11 checkout, using configured Codex gpt-6.3-astra roles and keep-open. Their bounded output is accepted as preparation, with the recorded future proof-gate wait endpoint.

| Scope | Task and Dispatch | Terminal | Output and next endpoint |
| --- | --- | --- | --- |
| Tight span | task_06e6f224f151 / ctx_7812d4791852 | structworker_1033a82e-e29a-4268-9c68-c9057f77a5a1 | Extension contracts report, waiting for the frozen extension proof and parent sketch gates |
| Interpolation | task_e18ae57d3296 / ctx_763791fafc71 | structworker_1b1c6848-2cde-4ac5-8736-73729a5d5848 | Interpolation contracts report, waiting for the frozen continuous replacement proof and parent sketch gates |
