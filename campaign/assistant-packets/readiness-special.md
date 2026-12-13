# Special readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Blueprint snapshot at `f9be222316ef6b3b36f9c25d84b375612543ab5a`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. The live checker queue was compared with the committed node metadata. This packet covers the whole package, including later dependent nodes. Ready entries show the checker stage, including sketch or proof work on frozen statements. Review and formal freeze remain separate.

**Ready (12/13)**  GE-C6.1, GE-R6.2, GE-S1-nonpositive, GE-S5-primitive, GE-S6-convex, GE-S6-lift, GE-S6-nofocal, GE-S6-null, GE-S6-parallel, GE-S6-quotient, GE-S6-spec, GE-S6-sphere

**Package blockers reported by checker**  GE-D2-mode, GE-L2.2, GE-S2-Fourier, GE-S2-liouville, GE-S2-low, GE-S3-project, GE-S6-lower

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

The registered obligations below follow the graph only. Seven additional names occur in node notes without corresponding blueprint files at this snapshot. GE-X-RHW and GE-X-Han concern GE-S1-nonpositive. GE-X-GR-model and GE-X-GR-strip concern GE-S6-quotient, GE-X-GR-countable concerns GE-S6-null, GE-X-GR-spec concerns GE-S6-spec, and GE-X-BLP-genusZero concerns GE-S6-inject. All seven are proposals with no recorded freeze. The notes are reproduced as source records, without endorsement. Mathlib’s Ergodic concerns one map. Flow ergodicity needs a separate check. Tau Ceti’s expansive flow definition allows a continuous change of time fixing zero. A matching specification or no-focal-points interface is unchecked.

The cross-package line includes both statement and proof inputs at frozen or later status. A frozen proof input can still lack a proof. Strict adaptations are leads for comparison. The declaration index also includes existing frozen targets where located.

Shared API for the package  19, 18, 42, 35, 45

## GE-C6.1: Corollary 6.1 · Sphere and projective plane

**statement-specified · v1 · statement**

For every smooth metric on $S^2$ or $\mathbb{RP}^2$, every
base-equidistributed sequence of closed geodesics is
Grassmannian-equidistributed.

- Source  §6 cor:sphere (overleaf/sections/06-conclusion.tex:9) · overleaf/sections/06-conclusion.tex:9-13 · paper/sections/06-conclusion.tex:108-128
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-line (accepted, geometry), GE-D1-law (accepted, geometry), GE-D1-base (accepted, geometry), GE-D1-normal (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S6-sphere (statement-specified, special), GE-S3-project (statement-specified, density)
- Frozen or accepted elsewhere  GE-D1-metric in geometry, GE-D1-flow in geometry, GE-D1-orbit in geometry, GE-D1-projected in geometry, GE-D1-line in geometry, GE-D1-law in geometry, GE-D1-base in geometry, GE-D1-normal in geometry
- External obligations  GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature)
- API  58, 51, 55, 57, 53, 52, 50, 49, 25, 26, 31, 21, 22, 23, 24
- No direct strict provider listed in the node. Full provider unchecked.

## GE-R6.2: Remark 6.2 · Flat torus

**statement-specified · v1 · statement**

On a flat torus $(M,g)$, there exists $\mu\in\mathcal P_g$
with $\mu\ne \mathfrak{m}_{g}$.

- Source  §6 rem:torus (overleaf/sections/06-conclusion.tex:16) · overleaf/sections/06-conclusion.tex:16-19 · paper/sections/06-conclusion.tex:130-140
- Statement inputs  GE-D1-admissible (accepted, geometry), GE-D1-liouville (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S6-parallel (statement-specified, special)
- Frozen or accepted elsewhere  GE-D1-admissible in geometry, GE-D1-liouville in geometry
- External obligations  none
- API  47, 54, 20, 21, 22, 23, 24
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S1-nonpositive: Base rigidity from ergodicity in nonpositive curvature

**statement-specified · v1 · statement**

On a closed nonpositively curved surface of negative Euler characteristic, apply RHW ergodicity and Han uniqueness on the oriented surface. Lift when necessary and deduce the cumulative assertion.

- Source  paper/sections/01-introduction.tex:102-113
- Statement inputs  GE-D1-admissible (accepted, geometry), GE-D4-chi (accepted, geometry), GE-D1-projected (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-L2.2 (statement-specified, measures), GE-S3-project (statement-specified, density)
- Frozen or accepted elsewhere  GE-D1-admissible in geometry, GE-D4-chi in geometry, GE-D1-projected in geometry
- External obligations  none
- API  47, 59, 57, 15, 16, 41, 21, 22, 23, 24, 31
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  Propose two external children. GE-X-RHW (Thm. 1.1 p. 1) gives Liouville ergodicity for every closed connected χ<0 surface with C³⁺ᴸⁱᵖ metric and K≤0. GE-X-Han (Thm. 1.1 p. 3, (1.1) p. 2) gives equality to Liouville probability for every invariant probability projecting to normalized area on a connected complete oriented finite-area surface with ergodic Liouville law. Neither input requires reversal symmetry.

## GE-S5-primitive: Symmetrization and primitive representatives

**statement-specified · v1 · statement**

Time shifts, reversal and iterates preserve the symmetrized probability. Any fixed geometric image gives a singular law relative to Liouville. Passing to primitive representatives preserves the limit.

- Source  §5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:218-224
- Statement inputs  GE-D1-sym (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-base (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-sym in geometry, GE-D1-orbit in geometry, GE-D1-base in geometry
- External obligations  none
- API  32, 30, 60, 55, 50, 36, 37, 25, 27, 28, 29, 26
- Node note  [note] Independent of the sufficient Portmanteau argument for distinct traces.

## GE-S6-convex: Equally weighted orbit blocks

**statement-specified · v1 · statement**

For any finite list of continuous tests on the compact quotient, invariance and finite convex approximation give a mean of k≥3 length-L time averages, allowing repetitions, within any prescribed positive tolerance.

- Source  §6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:79-88
- Statement inputs  GE-D1-flow (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-flow in geometry
- External obligations  none
- API  51, 25, 27, 28, 29
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S6-lift: Lift quotient periods

**statement-specified · v1 · statement**

A deck map identifying two vectors in a transverse interval has zero longitudinal shift and a fixed point. Thus the interval projects injectively. The time-T map on a periodic fibre fixes a point, and arbitrarily short periods are impossible.

- Source  §6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:62-71
- Statement inputs  GE-D1-orbit (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S6-quotient (statement-specified, special), GE-S6-lower (statement-specified, conclusion)
- Frozen or accepted elsewhere  GE-D1-orbit in geometry
- External obligations  none
- API  55, 43, 44, 46, 34, 25, 26
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S6-nofocal: Single-orbit approximation without focal points

**statement-specified · v1 · statement**

For a fixed no-focal-points metric with χ<0, lifted periodic probabilities tend to Liouville by singleton fibres almost everywhere. Project the orientation cover when needed. The assertion holds before and after symmetrization.

- Source  §6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · overleaf/sections/06-conclusion.tex:7-7 · paper/sections/01-introduction.tex:119-123 · paper/sections/06-conclusion.tex:100-106
- Statement inputs  GE-D1-orbitLaw (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D4-chi (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S6-null (statement-specified, special), GE-S6-spec (statement-specified, special), GE-S6-lift (statement-specified, special), GE-L2.2 (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D1-orbitLaw in geometry, GE-D1-liouville in geometry, GE-D4-chi in geometry
- External obligations  GE-X-liouville (statement-frozen, literature)
- API  56, 54, 59, 43, 44, 46, 15, 16, 25, 27, 28, 29, 26, 21, 22, 23, 24
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S6-null: Singleton fibres almost everywhere

**statement-specified · v1 · statement**

Positive-diameter fibres form a Borel set by closed diameter thresholds. Its inverse image lies in countably many periodic strips whose parallel vectors have Liouville measure zero.

- Source  paper/sections/06-conclusion.tex:73-77
- Statement inputs  GE-D1-liouville (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S6-quotient (statement-specified, special)
- Frozen or accepted elsewhere  GE-D1-liouville in geometry
- External obligations  none
- API  54, 43, 44, 46, 21, 22, 23, 24
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  Propose external GE-X-GR-countable for GR Lemma 3.7 and Cor. 3.8 p. 10, that nontrivial maximal strips in the universal cover are periodic and form an at most countable family under the hypotheses of GE-S6-quotient. Only countability is used for nullity.

## GE-S6-parallel: Parallel two-direction measure

**statement-specified · v1 · statement**

On any flat torus take normalized area times the equally weighted opposite parallel directions. Translation invariance and reversal give admissibility. Atomic fibres distinguish the result from Liouville.

- Source  §6 rem:torus (overleaf/sections/06-conclusion.tex:16) · paper/sections/06-conclusion.tex:130-134
- Statement inputs  GE-D1-normal (accepted, geometry), GE-D1-admissible (accepted, geometry), GE-D1-angle (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-normal in geometry, GE-D1-admissible in geometry, GE-D1-angle in geometry
- External obligations  none
- API  49, 47, 48, 20, 21, 22, 23, 24, 1, 2, 3, 39, 40
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  [note] The flat-plane analytic regression is not the torus example.

## GE-S6-quotient: No-focal-points quotient

**statement-specified · v1 · statement**

For a fixed oriented no-focal-points surface with χ<0 use a compact time-preserving expansive mixing quotient with local product structure. Its fibres arise from transverse intervals of parallel vectors in maximal flat strips, or are singletons.

- Source  paper/sections/06-conclusion.tex:48-61
- Statement inputs  GE-D4-chi (accepted, geometry), GE-D1-flow (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D4-chi in geometry, GE-D1-flow in geometry
- External obligations  none
- API  59, 51, 43, 44, 46, 33
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  Propose external GE-X-GR-model for compact metrizability and the continuous expansive mixing flow with local product structure induced by all real times on this quotient of a closed oriented smooth genus>1 surface without focal points. Propose GE-X-GR-strip for the flat strip and bounded convex horosphere section assertions on its cover. An abstract semiconjugacy alone does not identify the fibres.

## GE-S6-spec: Periodic specification approximates the quotient law

**statement-specified · v1 · statement**

For finitely many tests approximate the mean of time averages by equal weights with repetitions and at least three blocks. Periodic specification gives error bounded by the modulus at δ plus O((T+δ)/L) times the test norm independently of block count.

- Source  paper/sections/06-conclusion.tex:79-98
- Statement inputs  GE-D1-liouville (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S6-quotient (statement-specified, special), GE-S6-lift (statement-specified, special), GE-S2-liouville (statement-specified, measures), GE-S6-convex (statement-specified, special)
- Frozen or accepted elsewhere  GE-D1-liouville in geometry
- External obligations  GE-X-liouville (statement-frozen, literature)
- API  54, 43, 44, 46, 33, 25, 27, 28, 29, 21, 22, 23, 24
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  Propose external GE-X-GR-spec for periodic orbit specification as in Cor. 6.4 p. 28 and the definition p. 27, with source transition time T₀>0. Derive the following equal-block project specialization internally. For every continuous expansive mixing flow without stationary points on a compact metric space with local product structure, every δ>0 admits T>δ so for all L>0 and k≥3 prescribed points xⱼ there are y, τ>0 and shifts r₀=0 with successive differences below δ in absolute value, ψ_τ y=y, |τ−k(L+T)|≤kδ and d(ψ_{j(L+T)+rⱼ+t}y,ψ_t xⱼ)<δ for 0≤j<k and 0≤t≤L. GE-S6-lift supplies absence of stationary points.

## GE-S6-sphere: Uniqueness on sphere and projective plane

**statement-specified · v1 · statement**

Apply transport recursively to μ−m_g from its zero and first modes. All positive modes vanish, then the negative modes by conjugation. Descend uniqueness to the projective plane.

- Source  §6 cor:sphere (overleaf/sections/06-conclusion.tex:9) · paper/sections/06-conclusion.tex:115-126 · paper/sections/01-introduction.tex:97-100
- Statement inputs  GE-D1-liouville (accepted, geometry), GE-D1-admissible (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S6-inject (statement-specified, special), GE-S2-Fourier (statement-specified, fourier), GE-S2-low (statement-specified, fourier), GE-S2-liouville (statement-specified, measures), GE-L2.2 (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D1-liouville in geometry, GE-D1-admissible in geometry
- External obligations  GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature)
- API  54, 47, 15, 16, 21, 22, 23, 24
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S6-inject: Injectivity of lowering on the sphere

**statement-specified · v1 · off queue**

On the two-sphere η₋ is injective on each positive degree, by absence of holomorphic k-differentials and elliptic regularity for distributions.

- Source  paper/sections/06-conclusion.tex:115-123
- Statement inputs  GE-D2-mode (statement-specified, fourier)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  none
- Frozen or accepted elsewhere  none
- External obligations  none
- API  38, 39, 40, 6, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  Propose external GE-X-BLP-genusZero for Lemma 2.2(i) p. 9, dim ker(η₋ on smooth degree k)=max(1−2k,0) for every integer k on a closed oriented genus-zero surface. Supply the elliptic regularity bridge internally. The authors of the present paper observe that the induction in the proof of BLP Lemma 5.2, p. 24, (5.3), uses no curvature assumption (paper/sections/06-conclusion.tex:115–123). No second stub for that induction is needed.

## Declaration index

1. `GrassmannianEquidistribution.UnitTangent.framedDirection` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:31`
2. `GrassmannianEquidistribution.UnitTangent.framedLaw` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:44`
3. `GrassmannianEquidistribution.UnitTangent.angularLaw` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:79`
4. `GrassmannianEquidistribution.Surface.IsDistribution` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:52`
5. `GrassmannianEquidistribution.Surface.pairing` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:84`
6. `GrassmannianEquidistribution.Surface.dualMode` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:41`
7. `GrassmannianEquidistribution.Surface.HasMode` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:42`
8. `GrassmannianEquidistribution.Surface.IsSzego` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:46`
9. `GrassmannianEquidistribution.Surface.verticalDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:51`
10. `GrassmannianEquidistribution.Surface.flowDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:56`
11. `GrassmannianEquidistribution.Surface.horizontalDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:60`
12. `GrassmannianEquidistribution.Surface.WeakFirstIntegral` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:64`
13. `GrassmannianEquidistribution.Surface.RepresentsOn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:73`
14. `GrassmannianEquidistribution.Surface.singularSupport` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:78`
15. `GrassmannianEquidistribution.OrientationLift.metric` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:79`
16. `GrassmannianEquidistribution.OrientationLift.sphereProjection` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:103`
17. `GrassmannianEquidistribution.SmoothMetric.radial` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:94`
18. `GrassmannianEquidistribution.SmoothMetric.Sphere` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37`
19. `GrassmannianEquidistribution.SmoothMetric.flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104`
20. `GrassmannianEquidistribution.SmoothMetric.areaProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:86`
21. `GrassmannianEquidistribution.SmoothMetric.angular` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:33`
22. `GrassmannianEquidistribution.SmoothMetric.liouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40`
23. `GrassmannianEquidistribution.SmoothMetric.grassmannianProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:42`
24. `GrassmannianEquidistribution.SmoothMetric.admissible` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:44`
25. `GrassmannianEquidistribution.orbitProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:26`
26. `GrassmannianEquidistribution.symmetrizedOrbit` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:30`
27. `GrassmannianEquidistribution.integral_orbitProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:33`
28. `GrassmannianEquidistribution.symmetrizedOrbit_reversal` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:59`
29. `GrassmannianEquidistribution.symmetrizedOrbit_flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:67`
30. `GrassmannianEquidistribution.integral_symmetrizedOrbit` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:75`
31. `GrassmannianEquidistribution.ProjectedEquidistributed` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Projected.lean:23`
32. `GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:70`
33. `TauCeti.IsExpansiveFlow` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Expansive/Flow.lean:45`
34. `Flow.minimalPeriod` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:206`
35. `Flow.PeriodicTrajectory` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:320`
36. `Flow.PeriodicTrajectory.iterate` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:363`
37. `Flow.PeriodicTrajectory.primitive` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:475`
38. `TauCeti.Manifold.Orientation` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Orientation/Basic.lean:41`
39. `AddCircle.fourier` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:123`
40. `AddCircle.fourierCoeff` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:301`
41. `Ergodic` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Ergodic/Ergodic.lean:51`
42. `Flow` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:84`
43. `Flow.IsSemiconjugacy` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:266`
44. `Flow.IsFactorOf` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:281`
45. `MeasureTheory.ProbabilityMeasure` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean:102`
46. `Topology.IsQuotientMap` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/Defs/Induced.lean:168`
47. `GrassmannianYangyang.admissible` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Admissible.lean:22`
48. `GrassmannianYangyang.angularLaw` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AngularLaw.lean:17`
49. `GrassmannianYangyang.areaProbability` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AreaProbability.lean:17`
50. `GrassmannianYangyang.baseProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean:17`
51. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`
52. `GrassmannianYangyang.lineProbability` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/LineProbability.lean:20`
53. `GrassmannianYangyang.lineProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/LineProjection.lean:18`
54. `GrassmannianYangyang.liouville` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean:19`
55. `GrassmannianYangyang.MarkedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/MarkedOrbit.lean:17`
56. `GrassmannianYangyang.orbitProbability` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/OrbitProbability.lean:18`
57. `GrassmannianYangyang.ProjectedEquidistributed` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ProjectedEquidistributed.lean:17`
58. `GrassmannianYangyang.SmoothMetric` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16`
59. `GrassmannianYangyang.surfaceEuler` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SurfaceEuler.lean:16`
60. `GrassmannianYangyang.symmetrizedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SymmetrizedOrbit.lean:18`

## Source lines

### `overleaf/sections/01-introduction.tex:113-113`

~~~tex
\begin{theorem}\label{thm:individual}
~~~

### `overleaf/sections/06-conclusion.tex:1-1`

~~~tex
\section{Special cases}\label{sec:conclusion}
~~~

### `overleaf/sections/06-conclusion.tex:7-7`

~~~tex
% INSERT HERE — Individual approximation without focal points.
~~~

### `overleaf/sections/06-conclusion.tex:9-13`

~~~tex
\begin{corollary}\label{cor:sphere}
For every smooth metric on $S^2$ or $\mathbb{RP}^2$, every
base-equidistributed sequence of closed geodesics is
Grassmannian-equidistributed.
\end{corollary}
~~~

### `overleaf/sections/06-conclusion.tex:16-19`

~~~tex
\begin{remark}\label{rem:torus}
On a flat torus $(M,g)$, there exists $\mu\in\mathcal P_g$
with $\mu\ne \LiouvilleProb{g}$.
\end{remark}
~~~

### `paper/sections/01-introduction.tex:97-100`

~~~tex
Bohr, Lefeuvre and Paternain \cite[Section~1.2]{BLP}. Their proof
of \cite[Lemma~5.2]{BLP} gives injectivity on the two-sphere without
a curvature restriction. See Corollary~\ref{cor:sphere} for the
consequence on $S^2$ and $\mathbb{RP}^2$.
~~~

### `paper/sections/01-introduction.tex:102-113`

~~~tex
Katok, Knieper and Weiss \cite[Conjecture~3]{KKW} asked whether
Liouville measure is the only invariant probability projecting to
normalized volume on a compact negatively curved manifold.
Han \cite[Theorem~1.1]{Han} proved this in dimension two, more
generally on connected complete oriented surfaces of finite area
with ergodic Liouville measure. No symmetry under velocity reversal
is needed in his theorem. Together with the ergodicity theorem of
Rodriguez Hertz, Rodriguez Hertz and Wu \cite[Theorem~1.1]{RHW}, this
gives uniqueness on closed surfaces of nonpositive curvature and
negative Euler characteristic, by passage to the orientation cover
when necessary. In these cases every base-equidistributed sequence
satisfies \eqref{eq:grassmannian}. Theorem~\ref{thm:rigidity} below
~~~

### `paper/sections/01-introduction.tex:119-123`

~~~tex
For each fixed metric without focal points on a closed surface of
negative Euler characteristic, individual periodic orbit probabilities
approximate $m_g$, even before symmetrization. This includes all
nonpositively curved metrics on such a surface. We give the deduction
from Gelfert and Ruggiero \cite{GR} in Section~\ref{sec:conclusion}.
~~~

### `paper/sections/05-selection.tex:218-224`

~~~tex
At a fixed metric $g$ in this intersection choose one witnessing
orbit for each $k$. Their probabilities converge to $m_g$.
A fixed geometric image determines one symmetrized probability,
independent of orientation and iteration, and this probability is
singular with respect to $m_g$. Thus no image occurs infinitely often.
Pass to a subsequence with distinct images and to primitive
representatives to obtain \eqref{eq:individual}.
~~~

### `paper/sections/06-conclusion.tex:48-71`

~~~tex
\medskip
\noindent\textit{Individual approximation without focal points.}
We justify the assertion in Section~\ref{sec:previous} for a fixed
metric without focal points on a closed surface with $\chi(M)<0$.
Assume first that $M$ is oriented, so its genus is greater than one.
Gelfert and Ruggiero \cite[Theorem~A and Theorem~5.1(i),(iv),(vii)]{GR}
construct a time-preserving quotient of the geodesic flow which is
expansive and topologically mixing and has local product structure
on a compact metric space.

The fibers of the quotient are singletons or compact intervals.
Indeed, by \cite[Theorem~3.2, Lemmas~3.4--3.5 and Definition~4.1]{GR}
a nontrivial fiber is the projection of a transverse interval of
parallel vectors cut out by a horosphere in a maximal flat strip.
This projection is injective. A deck transformation identifying two
of the vectors would preserve the strip and its longitudinal
direction. Since the vectors are on the same transverse interval,
its longitudinal shift would be zero. Its action on that interval
would then have a fixed point, impossible for a nonidentity deck
transformation. If a point of the quotient has period $T>0$, the
time-$T$ map preserves its fiber and has a fixed point there by the
interval fixed point theorem. In particular the quotient flow has
no stationary points, since one would give arbitrarily short
positive periods upstairs.
~~~

### `paper/sections/06-conclusion.tex:73-77`

~~~tex
The set of quotient points whose fibers have positive diameter is
Borel, since those with diameter at least $1/n$ form a closed set
for each $n$. By \cite[Lemma~3.7 and Corollary~3.8]{GR} its preimage
lies in countably many periodic flat strips. The parallel vectors
of each strip form a two-dimensional set of $m_g$-measure zero.
~~~

### `paper/sections/06-conclusion.tex:79-98`

~~~tex
By \cite[Section~6.1, Corollary~6.4]{GR} the quotient has periodic
specification. We explain why this gives approximation of the image
of $m_g$ by single periodic probabilities. Fix finitely many
continuous tests, a shadowing tolerance $\delta$ and a corresponding
transition time $T>\delta$. By invariance the desired integrals
are the mean of the vectors of time averages over intervals of
length $L$, with initial point distributed according to the image
of $m_g$. Approximate this mean by an equally weighted average of
$k\ge3$ such vectors, using compactness and rational approximation
of finite convex weights, with repetitions allowed.

Apply specification with $k$ blocks of length $L+T$ starting at zero.
The shadowing intervals have length $L$, successive gaps are
$T\pm\delta$, and the period differs from $k(L+T)$ by at most
$k\delta$. The final endpoint can therefore differ from the period
by at most $T+2k\delta$. For each test, the error in replacing the
finite average by the periodic average is bounded by its modulus of
continuity at $\delta$ plus $O((T+\delta)/L)$ times its uniform
norm, independently of $k$. Taking $\delta$ small and then $L$ large
gives the claimed weak approximation.
~~~

### `paper/sections/06-conclusion.tex:100-106`

~~~tex
Lift the periodic probabilities by the periodic points just obtained.
Time preservation ensures that their projections are the prescribed
probabilities. Every weak limit of the lifts projects to the image of
$m_g$ and hence equals $m_g$ by disintegration, since almost every
fiber for this image measure is a singleton. On a nonorientable
surface apply the argument to the orientation cover and project its
periodic orbits. In either case symmetrization preserves the limit.
~~~

### `paper/sections/06-conclusion.tex:108-128`

~~~tex
\begin{corollary}\label{cor:sphere}
For every smooth metric on $S^2$ or $\mathbb{RP}^2$, every
base-equidistributed sequence of closed geodesics is
Grassmannian-equidistributed.
\end{corollary}

\begin{proof}
For $M=S^2$ and $\mu\in\mathcal P_g$ put $u=\mu-m_g$, as a
distribution relative to $m_g$. Then $Xu=0$ and $u_0=u_1=0$.
As in \cite[Lemmas~2.2 and~5.2]{BLP}, the operator $\eta_-$ on
$\Omega_k$ is injective for $k\ge1$ since the sphere has no
nonzero holomorphic $k$-differentials. Elliptic regularity gives
the same injectivity on distributions. Starting at $k=1$ in
\eqref{eq:fourier} and proceeding by induction gives $u_k=0$
for all $k>0$. The negative modes vanish by conjugation.
This part of the proof of \cite[Lemma~5.2]{BLP} uses no curvature
assumption. Thus $\mathcal P_g=\{m_g\}$ for every metric on $S^2$,
and the same holds on $\mathbb{RP}^2$ by the lift in
Section~\ref{sec:measures}. The weak-limit argument following
\eqref{eq:averages} proves the corollary.
\end{proof}
~~~

### `paper/sections/06-conclusion.tex:130-140`

~~~tex
\begin{remark}\label{rem:torus}
On a flat torus, take normalized area times the probability giving
mass $1/2$ to each of two fixed opposite directions in a parallel
frame. This measure satisfies \eqref{eq:conditions} and differs from
$m_g$. Thus uniform base projection alone need not determine a
reversal-symmetric invariant probability. In negative Euler
characteristic, Proposition~\ref{prop:angular} uses both the base
projection and the endpoint current. This distinction is why the
selection argument for Theorem~\ref{thm:individual} seeks a
particular sequence.
\end{remark}
~~~

## Action and ownership

The special lead can prepare the ready statements while distinguishing registered dependencies from the seven literature proposals. Fourier supplies GE-D2-mode for lowering injectivity. The coordinator must decide how to handle the unregistered claims and any necessary global interpretation before relying on them. No external statement or proof is supplied by this packet.