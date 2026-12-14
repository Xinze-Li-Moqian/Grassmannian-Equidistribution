# Main readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Blueprint snapshot at `68ee8d4d3e1123fb750b389566fa5331630bfdab`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. The live checker queue was compared with the committed node metadata. This packet covers the whole package, including later dependent nodes. Ready entries show the checker stage, including sketch or proof work on frozen statements. Review and formal freeze remain separate.

**Ready (9/9)**  GE-S1-curves, GE-S1-disk, GE-S1-even, GE-S1-frame, GE-S1-generic, GE-S1-smooth, GE-T1.1, GE-T1.3, GE-T1.4

**Package blockers reported by checker**  GE-S2-cont, GE-S3-Gdelta, GE-S3-project, GE-S5-distinct, GE-S5-residual, GE-S6-C, GE-S6-O, GE-S6-dense, GE-S6-glue, GE-X-liStaffa

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

The three headline statements are frozen. GE-T1.1 needs a single marked sequence for all tests, full length weights and density of its line lifts. The strict surface reduction is conditional on generic base data, closedness and two relative residual statements. Its arclength conversion supplies the curve formulation. GE-T1.4 asks for injective base images and individual symmetrized laws. In GE-S1-disk the portmanteau theorem requires a separate proof that the frontier has zero limiting mass.

The cross-package line includes both statement and proof inputs at frozen or later status. A frozen proof input can still lack a proof. Strict adaptations are leads for comparison. The declaration index also includes existing frozen targets where located.

Shared API for the package  16, 10, 47, 43, 44, 9, 50, 49

## GE-S1-curves: Marked orbit and curve correspondence

**statement-specified · v1 · statement**

Each marked orbit gives a closed unit-speed geodesic with matching period and velocity lift. Conversely each such curve determines a marked orbit with that period.

- Source  §1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:25-43 · overleaf/sections/02-preliminaries.tex:64-69 · paper/sections/01-introduction.tex:47-49
- Statement inputs  GE-D1-curve (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-base (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-curve in geometry, GE-D1-orbit in geometry, GE-D1-flow in geometry, GE-D1-base in geometry
- External obligations  none
- API  39, 40, 41, 55, 60, 56, 54, 6, 7, 26, 27

## GE-S1-disk: Disk and angle continuity sets

**statement-specified · v1 · statement**

For a sequence satisfying the continuous-test limit and a smoothly bounded framed disk D, the length fraction with line angle in an interval I modulo π tends to Area(D)|I|/(π A_g). Boundaries have zero limiting mass.

- Source  §1 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/01-introduction.tex:47-53
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-line (accepted, geometry), GE-D1-law (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S1-frame (statement-specified, main)
- Frozen or accepted elsewhere  GE-D1-metric in geometry, GE-D1-flow in geometry, GE-D1-orbit in geometry, GE-D1-projected in geometry, GE-D1-line in geometry, GE-D1-law in geometry
- External obligations  none
- API  64, 56, 60, 62, 58, 57, 48, 22, 25, 17, 26, 27, 29, 11, 12, 13, 14, 15, 18, 19, 20, 21
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S1-even: Equidistribution of both orientations

**statement-specified · v1 · statement**

For each metric and sequence in Theorem 1.1 the cumulative symmetrized probabilities tend weakly to Liouville probability. Descend the even part of each test along the line quotient.

- Source  §1 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/01-introduction.tex:83-91
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-line (accepted, geometry), GE-D1-law (accepted, geometry), GE-D1-sym (accepted, geometry), GE-D1-liouville (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-T1.1 (statement-frozen, main)
- Frozen or accepted elsewhere  GE-D1-metric in geometry, GE-D1-flow in geometry, GE-D1-orbit in geometry, GE-D1-projected in geometry, GE-D1-line in geometry, GE-D1-law in geometry, GE-D1-sym in geometry, GE-D1-liouville in geometry
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-T2.10 (statement-specified, literature), GE-T2.11 (statement-specified, literature), GE-T2.8 (statement-specified, literature), GE-X-abbondandoloMajer (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-contrerasOliveira (statement-specified, literature), GE-X-greenLine (statement-specified, literature), GE-X-liStaffa (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature), GE-X-whitneyApproximation (statement-specified, literature), GE-X-whitneyEmbedding (statement-specified, literature)
- API  28, 5, 14, 64, 56, 60, 62, 58, 57, 65, 59, 71, 22, 25, 17, 26, 27, 29, 11, 12, 13, 15, 18, 19, 20, 21

## GE-S1-frame: Frame independence and the half-circle formula

**statement-specified · v1 · statement**

Frame changes preserve the uniform directional law. Integrating a line test over a full turn equals its average over a half turn by π-periodicity.

- Source  §1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:15-23 · paper/sections/01-introduction.tex:19-28
- Statement inputs  GE-D1-line (accepted, geometry), GE-D1-law (accepted, geometry), GE-D1-angle (accepted, geometry), GE-D1-normal (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-line in geometry, GE-D1-law in geometry, GE-D1-angle in geometry, GE-D1-normal in geometry
- External obligations  none
- API  3, 25, 15, 58, 57, 52, 53, 1, 2, 4, 22, 11, 12, 13, 14, 18, 19, 20, 21, 45, 46

## GE-S1-generic: Generic base sequence for continuous tests

**statement-specified · v1 · statement**

On a residual set of smooth metrics on M a single sequence is base-equidistributed.

- Source  §1 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/01-introduction.tex:5-8 · paper/sections/03-conjugate-points.tex:209-215 · paper/sections/06-conclusion.tex:19-23
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-base (accepted, geometry), GE-D1-normal (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-X-liStaffa (statement-specified, literature), GE-S1-smooth (statement-specified, main), GE-S1-curves (statement-specified, main)
- Frozen or accepted elsewhere  GE-D1-metric in geometry, GE-D1-flow in geometry, GE-D1-orbit in geometry, GE-D1-projected in geometry, GE-D1-base in geometry, GE-D1-normal in geometry
- External obligations  GE-X-liStaffa (statement-specified, literature)
- API  32, 64, 56, 60, 62, 54, 53, 31, 26, 27, 29

## GE-S1-smooth: Smooth tests suffice on the base

**statement-specified · v1 · statement**

Uniform approximation extends convergence on all smooth base tests to all continuous real tests, since each cumulative measure has mass one.

- Source  §1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:61-64 · paper/sections/01-introduction.tex:55-59
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-base (accepted, geometry), GE-D1-normal (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-metric in geometry, GE-D1-flow in geometry, GE-D1-orbit in geometry, GE-D1-projected in geometry, GE-D1-base in geometry, GE-D1-normal in geometry
- External obligations  none
- API  42, 64, 56, 60, 62, 54, 53, 26, 27, 29

## GE-T1.1: Theorem 1.1 · Grassmannian equidistribution

**statement-frozen · v1 · expansion**

Let $M$ be a closed connected smooth surface, possibly nonorientable.
There exists a residual subset $\mathcal R\subset\mathrm{Met}^\infty(M)$
such that for every $g\in\mathcal R$ there is a sequence of nonconstant
closed $g$-geodesics $\{\gamma_j\}_{j\ge1}$ satisfying
$$
 \lim_{N\to\infty}
 \frac{\displaystyle\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}
   H\bigl(\gamma_j(s),[\dot\gamma_j(s)]\bigr)\,ds}
      {\displaystyle\sum_{j=1}^N\ell_g(\gamma_j)}
 =\int_{G_1(M)}H\,d\Lambda_{g}
 \qquad \text{for every } H\in C(G_1(M)).
$$
Here each geodesic is parametrized by $g$-arclength. In particular,
the tangent-line lifts of closed geodesics are dense in $G_1(M)$.

- Source  §1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:28-43 · paper/sections/01-introduction.tex:30-45 · paper/sections/06-conclusion.tex:18-46
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-line (accepted, geometry), GE-D1-law (accepted, geometry), GE-D1-lines (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D1-sphere (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S6-C (statement-specified, conclusion), GE-S6-O (statement-specified, conclusion), GE-S6-glue (statement-specified, conclusion), GE-S6-dense (statement-specified, conclusion), GE-S1-curves (statement-specified, main), GE-S2-closed (sketched, jacobi)
- Frozen or accepted elsewhere  GE-D1-metric in geometry, GE-D1-flow in geometry, GE-D1-orbit in geometry, GE-D1-projected in geometry, GE-D1-line in geometry, GE-D1-law in geometry, GE-D1-lines in geometry, GE-D1-liouville in geometry, GE-D1-sphere in geometry, GE-S2-closed in jacobi
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-T2.10 (statement-specified, literature), GE-T2.11 (statement-specified, literature), GE-T2.8 (statement-specified, literature), GE-X-abbondandoloMajer (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-contrerasOliveira (statement-specified, literature), GE-X-greenLine (statement-specified, literature), GE-X-liStaffa (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature), GE-X-whitneyApproximation (statement-specified, literature), GE-X-whitneyEmbedding (statement-specified, literature)
- API  34, 35, 71, 64, 56, 60, 62, 58, 57, 66, 59, 67, 68, 33, 23, 24, 6, 7, 17, 26, 27, 29, 11, 12, 13, 14, 15, 18, 19, 20, 21
- Node note  [note] The existing reduction still assumes individual convergence on O. Its witness gives the displayed arclength statement via the trajectory bridge.

## GE-T1.3: Theorem 1.3 · Generic rigidity on C

**statement-frozen · v1 · expansion**

There is a residual subset of $\mathcal C$ such that for every metric
$g$ in this subset, $\mathcal P_g=\{\mathfrak{m}_{g}\}$.
Consequently, for such a metric every base-equidistributed sequence
of closed geodesics satisfies the Overleaf §1 lines 28–43 limit for every $H\in C(G_1(M))$,
$$
\lim_{N\to\infty}
\frac{\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}H(\gamma_j(s),[\dot\gamma_j(s)])\,ds}
{\sum_{j=1}^N\ell_g(\gamma_j)}
=\int_{G_1(M)} H\,d\Lambda_g .
$$

- Source  §1 thm:rigidity (overleaf/sections/01-introduction.tex:97) · overleaf/sections/01-introduction.tex:97-102 · paper/sections/01-introduction.tex:142-152 · paper/sections/03-conjugate-points.tex:331-360
- Statement inputs  GE-D1-region (accepted, geometry), GE-D1-admissible (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-line (accepted, geometry), GE-D1-law (accepted, geometry), GE-D1-base (accepted, geometry), GE-D1-normal (accepted, geometry), GE-D1-lines (accepted, geometry), GE-D1-sphere (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-P3.5 (statement-frozen, density), GE-S3-Gdelta (statement-specified, density), GE-S3-project (statement-specified, density)
- Frozen or accepted elsewhere  GE-D1-region in geometry, GE-D1-admissible in geometry, GE-D1-liouville in geometry, GE-D1-metric in geometry, GE-D1-flow in geometry, GE-D1-orbit in geometry, GE-D1-projected in geometry, GE-D1-line in geometry, GE-D1-law in geometry, GE-D1-base in geometry, GE-D1-normal in geometry, GE-D1-lines in geometry, GE-D1-sphere in geometry, GE-P3.5 in density
- External obligations  GE-T2.10 (statement-specified, literature), GE-T2.11 (statement-specified, literature), GE-T2.8 (statement-specified, literature), GE-X-abbondandoloMajer (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-contrerasOliveira (statement-specified, literature), GE-X-liStaffa (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature), GE-X-whitneyApproximation (statement-specified, literature), GE-X-whitneyEmbedding (statement-specified, literature)
- API  37, 36, 72, 61, 51, 59, 64, 56, 60, 62, 58, 57, 54, 53, 66, 67, 70, 17, 18, 19, 20, 21, 26, 27, 29, 11, 12, 13, 14, 15

## GE-T1.4: Theorem 1.4 · Individual orbits on O

**statement-frozen · v1 · expansion**

There is a residual subset of $\mathcal O$ such that for every metric
$g$ in this subset there exists a sequence of geometrically distinct
closed geodesics $\gamma_j$ with
$$
 \eta_{\gamma_j}\rightharpoonup \mathfrak{m}_{g} .
$$

- Source  §1 thm:individual (overleaf/sections/01-introduction.tex:113) · overleaf/sections/01-introduction.tex:113-120 · paper/sections/01-introduction.tex:163-170 · paper/sections/05-selection.tex:205-225 · paper/sections/06-conclusion.tex:3-16
- Statement inputs  GE-D1-region (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-base (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-reverse (accepted, geometry), GE-D1-sym (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D1-metric (accepted, geometry), GE-D1-sphere (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S5-residual (statement-specified, selection), GE-S5-distinct (statement-specified, selection), GE-S6-empty (statement-frozen, conclusion), GE-S2-cont (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D1-region in geometry, GE-D1-flow in geometry, GE-D1-base in geometry, GE-D1-orbit in geometry, GE-D1-reverse in geometry, GE-D1-sym in geometry, GE-D1-liouville in geometry, GE-D1-metric in geometry, GE-D1-sphere in geometry, GE-S6-empty in conclusion
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-greenLine (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  38, 73, 61, 56, 54, 60, 63, 65, 59, 64, 67, 69, 30, 26, 27, 18, 19, 20, 21
- Node note  [filled] The two empty-domain branches require no reference. The negative branch takes one r for all metrics and uses GE-P5.3 and GE-S5-move through GE-S5-residual. The motion result concerns each local witness separately. No additional child or global continuous section is needed for this node.

## Declaration index

1. `GrassmannianEquidistribution.UnitTangent.framedDirection` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:31`
2. `GrassmannianEquidistribution.UnitTangent.framedLaw` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:44`
3. `GrassmannianEquidistribution.UnitTangent.framedLaw_eq` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:53`
4. `GrassmannianEquidistribution.UnitTangent.angularLaw` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:79`
5. `GrassmannianEquidistribution.UnitTangent.line_eq_iff` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Lines.lean:58`
6. `GrassmannianEquidistribution.SmoothMetric.IsClosedGeodesic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/ClosedGeodesic.lean:25`
7. `GrassmannianEquidistribution.SmoothMetric.IsClosedGeodesic.lift` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/ClosedGeodesic.lean:32`
8. `GrassmannianEquidistribution.SmoothMetric.radial` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:94`
9. `GrassmannianEquidistribution.SmoothMetric` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:30`
10. `GrassmannianEquidistribution.SmoothMetric.Sphere` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37`
11. `GrassmannianEquidistribution.SmoothMetric.Grassmannian` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:64`
12. `GrassmannianEquidistribution.SmoothMetric.line` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:70`
13. `GrassmannianEquidistribution.SmoothMetric.line_surjective` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:76`
14. `GrassmannianEquidistribution.SmoothMetric.line_eq_iff` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:82`
15. `GrassmannianEquidistribution.SmoothMetric.line_reverse` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:89`
16. `GrassmannianEquidistribution.SmoothMetric.flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104`
17. `GrassmannianEquidistribution.cumulative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Cumulative.lean:24`
18. `GrassmannianEquidistribution.SmoothMetric.angular` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:33`
19. `GrassmannianEquidistribution.SmoothMetric.liouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40`
20. `GrassmannianEquidistribution.SmoothMetric.grassmannianProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:42`
21. `GrassmannianEquidistribution.SmoothMetric.admissible` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:44`
22. `GrassmannianEquidistribution.SmoothMetric.liouville_reverse` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:55`
23. `GrassmannianEquidistribution.SmoothMetric.liouville_open_pos` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:63`
24. `GrassmannianEquidistribution.SmoothMetric.grassmannian_open_pos` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:72`
25. `GrassmannianEquidistribution.SmoothMetric.integral_liouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:77`
26. `GrassmannianEquidistribution.orbitProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:26`
27. `GrassmannianEquidistribution.symmetrizedOrbit` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:30`
28. `GrassmannianEquidistribution.symmetrizedOrbit_map` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:53`
29. `GrassmannianEquidistribution.ProjectedEquidistributed` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Projected.lean:23`
30. `GrassmannianEquidistribution.SmoothMetric.referenceOrbit` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/ReferenceOrbit.lean:24`
31. `GrassmannianEquidistribution.External.LiStaffa` — `formalization/GrassmannianEquidistribution/Paper/External/LiStaffa.lean:34`
32. `GrassmannianEquidistribution.generic_base_of_liStaffa` — `formalization/GrassmannianEquidistribution/Paper/External/LiStaffa.lean:46`
33. `GrassmannianEquidistribution.main_of_base_rigidity_individual` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Proof.lean:45`
34. `GrassmannianEquidistribution.surface_main_reduction` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:33`
35. `GrassmannianEquidistribution.arclength_conclusion` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:51`
36. `GrassmannianEquidistribution.theorem13` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Rigidity.lean:34`
37. `GrassmannianEquidistribution.theorem13_of_density` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean:60`
38. `GrassmannianEquidistribution.theorem14_of_selection` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31`
39. `GrassmannianEquidistribution.SmoothMetric.trajectory_isClosedGeodesic` — `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:38`
40. `GrassmannianEquidistribution.SmoothMetric.lift_trajectory` — `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:47`
41. `GrassmannianEquidistribution.SmoothMetric.exists_trajectory_of_closed` — `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:51`
42. `GrassmannianEquidistribution.baseEquidistributed_of_smooth_tests` — `formalization/GrassmannianEquidistribution/Paper/Section02/SmoothTests/Proof.lean:60`
43. `Flow.PeriodicTrajectory` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:320`
44. `Bundle.ContMDiffRiemannianMetric.chartCkTopology` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean:112`
45. `AddCircle.fourier` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:123`
46. `AddCircle.fourierCoeff` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:301`
47. `Flow` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:84`
48. `MeasureTheory.ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Portmanteau.lean:349`
49. `MeasureTheory.ProbabilityMeasure` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean:102`
50. `residual` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/GDelta/Basic.lean:164`
51. `GrassmannianYangyang.admissible` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Admissible.lean:22`
52. `GrassmannianYangyang.angularLaw` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AngularLaw.lean:17`
53. `GrassmannianYangyang.areaProbability` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AreaProbability.lean:17`
54. `GrassmannianYangyang.baseProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean:17`
55. `GrassmannianYangyang.IsClosedGeodesic` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ClosedGeodesic.lean:15`
56. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`
57. `GrassmannianYangyang.lineProbability` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/LineProbability.lean:20`
58. `GrassmannianYangyang.lineProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/LineProjection.lean:18`
59. `GrassmannianYangyang.liouville` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean:19`
60. `GrassmannianYangyang.MarkedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/MarkedOrbit.lean:17`
61. `GrassmannianYangyang.NoConjugatePoints` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean:18`
62. `GrassmannianYangyang.ProjectedEquidistributed` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ProjectedEquidistributed.lean:17`
63. `GrassmannianYangyang.reversal` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Reversal.lean:17`
64. `GrassmannianYangyang.SmoothMetric` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16`
65. `GrassmannianYangyang.symmetrizedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SymmetrizedOrbit.lean:18`
66. `GrassmannianYangyang.TangentLines` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/TangentLines.lean:17`
67. `GrassmannianYangyang.UnitSphere` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean:17`
68. `GrassmannianYangyang.closedNoConjugate` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean:17`
69. `GrassmannianYangyang.emptyInteriorOfNonnegativeEuler` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EmptyInteriorOfNonnegativeEuler.lean:17`
70. `GrassmannianYangyang.proposition35` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition35.lean:20`
71. `GrassmannianYangyang.theorem11` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem11.lean:24`
72. `GrassmannianYangyang.theorem13` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem13.lean:27`
73. `GrassmannianYangyang.theorem14` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem14.lean:24`

## Source lines

### `overleaf/sections/01-introduction.tex:15-23`

~~~tex
If $v_\theta$ is the unit vector of angle $\theta$ in a local
orthonormal frame, then
\begin{equation}\label{eq:liouville}
 d\LiouvilleProb{g}=\frac{dA_g}{A_g}\,\frac{d\theta}{2\pi},
 \qquad
 \int_{G_1(M)} H\,d\GrassmannianProb{g}
 =\frac{1}{A_g}\int_M\frac{1}{\pi}\int_0^\pi
     H(x,[v_\theta])\,d\theta\,dA_g(x).
\end{equation}
~~~

### `overleaf/sections/01-introduction.tex:25-43`

~~~tex
We write $\ell_g(\gamma)$ for the length of a closed geodesic,
counting each traversal. Repetitions and self-intersections are allowed.

\begin{theorem}\label{thm:main}
Let $M$ be a closed connected smooth surface, possibly nonorientable.
There exists a residual subset $\mathcal R\subset\Met^\infty(M)$
such that for every $g\in\mathcal R$ there is a sequence of nonconstant
closed $g$-geodesics $\{\gamma_j\}_{j\ge1}$ satisfying
\begin{equation}\label{eq:grassmannian}
 \lim_{N\to\infty}
 \frac{\displaystyle\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}
   H\bigl(\gamma_j(s),[\dot\gamma_j(s)]\bigr)\,ds}
      {\displaystyle\sum_{j=1}^N\ell_g(\gamma_j)}
 =\int_{G_1(M)}H\,d\GrassmannianProb{g}
 \qquad \text{for every } H\in C(G_1(M)).
\end{equation}
Here each geodesic is parametrized by $g$-arclength. In particular,
the tangent-line lifts of closed geodesics are dense in $G_1(M)$.
\end{theorem}
~~~

### `overleaf/sections/01-introduction.tex:61-64`

~~~tex
We call a sequence of closed $g$-geodesics \emph{base-equidistributed}
if \eqref{eq:grassmannian} holds for all tests depending only on $x$,
and \emph{Grassmannian-equidistributed} if it holds for every
$H\in C(G_1(M))$.
~~~

### `overleaf/sections/01-introduction.tex:97-102`

~~~tex
\begin{theorem}\label{thm:rigidity}
There is a residual subset of $\mathcal C$ such that for every metric
$g$ in this subset, $\mathcal P_g=\{\LiouvilleProb{g}\}$.
Consequently, for such a metric every base-equidistributed sequence
of closed geodesics satisfies~\eqref{eq:grassmannian}.
\end{theorem}
~~~

### `overleaf/sections/01-introduction.tex:113-120`

~~~tex
\begin{theorem}\label{thm:individual}
There is a residual subset of $\mathcal O$ such that for every metric
$g$ in this subset there exists a sequence of geometrically distinct
closed geodesics $\gamma_j$ with
\begin{equation}\label{eq:individual}
 \eta_{\gamma_j}\rightharpoonup \LiouvilleProb{g} .
\end{equation}
\end{theorem}
~~~

### `overleaf/sections/02-preliminaries.tex:64-69`

~~~tex
Write $X$ for the generator of $\geoflow{g}{t}$.
For $(x,v)\in S_gM$, the complete unit-speed geodesic
\[
 \gamma_{x,v}(t)=\pi(\geoflow{g}{t}(x,v)),\qquad t\in\mathbb R,
\]
satisfies $\gamma_{x,v}(0)=x$ and $\dot\gamma_{x,v}(0)=v$.
~~~

### `paper/sections/01-introduction.tex:5-8`

~~~tex
For a generic smooth Riemannian metric on a closed surface, Li and
Staffa \cite[Theorem~1.1]{LiStaffa} and Liu and Liu
\cite[Theorem~1.4]{LiuLiu} proved that a sequence of closed geodesics
can distribute its cumulative length according to area. We prove
~~~

### `paper/sections/01-introduction.tex:19-28`

~~~tex
by $v$. If $v_\theta$ is the unit vector of angle $\theta$ in a local
orthonormal frame, then
\begin{equation}\label{eq:liouville}
 dm_g=\frac{dA_g}{A_g}\,\frac{d\theta}{2\pi},
 \qquad
 \int_{G_1(M)} H\,d\Lambda_g
 =\frac{1}{A_g}\int_M\frac{1}{\pi}\int_0^\pi
     H(x,[v_\theta])\,d\theta\,dA_g(x).
\end{equation}
Both formulas are independent of the frame, including its orientation.
~~~

### `paper/sections/01-introduction.tex:30-45`

~~~tex
\begin{theorem}\label{thm:main}
Let $M$ be a closed connected smooth surface, possibly nonorientable.
There exists a residual subset $\mathcal R\subset\Met^\infty(M)$
such that for every $g\in\mathcal R$ there is a sequence of nonconstant
closed $g$-geodesics $\{\gamma_j\}_{j\ge1}$ satisfying
\begin{equation}\label{eq:grassmannian}
 \lim_{N\to\infty}
 \frac{\displaystyle\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}
   H\bigl(\gamma_j(s),[\dot\gamma_j(s)]\bigr)\,ds}
      {\displaystyle\sum_{j=1}^N\ell_g(\gamma_j)}
 =\int_{G_1(M)}H\,d\Lambda_g
 \qquad \text{for every } H\in C(G_1(M)).
\end{equation}
Here each geodesic is parametrized by $g$-arclength. In particular,
the tangent-line lifts of closed geodesics are dense in $G_1(M)$.
\end{theorem}
~~~

### `paper/sections/01-introduction.tex:47-53`

~~~tex
All the geodesics in \eqref{eq:grassmannian} belong to one metric.
Repetitions and self-intersections are allowed, and each traversal
contributes its full length. For instance, in a smoothly bounded disk
$D$ with a local orthonormal frame, the fraction of total length
spent in $D$ with line angle in an interval $I$ modulo $\pi$ tends
to $\Area_g(D)|I|/(\pi A_g)$. This follows by approximation since
the boundary of the test set is $\Lambda_g$-null.
~~~

### `paper/sections/01-introduction.tex:55-59`

~~~tex
We call a sequence \emph{base-equidistributed} if
\eqref{eq:grassmannian} holds for tests depending only on $x$.
The right side then equals the normalized area integral.
By uniform approximation it suffices to test smooth functions on
$M$, since the averages have mass one.
~~~

### `paper/sections/01-introduction.tex:83-91`

~~~tex
Contreras, Knieper, Mazzucchelli and Schulz
\cite[pp.~1699--1700]{CKMS} pointed out that for generic Riemannian
metrics both equidistribution in the unit tangent bundle and density
of periodic directions were open. Theorem~\ref{thm:main} gives the
former by counting both orientations with equal weight. Indeed, for
$\phi\in C(S_gM)$ one takes
$H(x,[v])=\bigl(\phi(x,v)+\phi(x,-v)\bigr)/2$ in
\eqref{eq:grassmannian}. In particular, periodic directions are
dense in $S_gM$.
~~~

### `paper/sections/01-introduction.tex:142-152`

~~~tex
\begin{theorem}\label{thm:rigidity}
There is a residual subset of $\mathcal C$ such that for every metric
$g$ in this subset, $m_g$ is the unique probability measure $\mu$
on $S_gM$ satisfying
\begin{equation}\label{eq:conditions}
 (\varphi_t^g)_*\mu=\mu\quad(t\in\mathbb R),\qquad
 R_*\mu=\mu,\qquad \pi_*\mu=A_g^{-1}\,dA_g.
\end{equation}
Consequently, for such a metric every base-equidistributed sequence
of closed geodesics satisfies~\eqref{eq:grassmannian}.
\end{theorem}
~~~

### `paper/sections/01-introduction.tex:163-170`

~~~tex
\begin{theorem}\label{thm:individual}
There is a residual subset of $\mathcal O$ such that for every metric
$g$ in this subset there exists a sequence of geometrically distinct
closed geodesics $\gamma_j$ with
\begin{equation}\label{eq:individual}
 \eta_{\gamma_j}\rightharpoonup m_g .
\end{equation}
\end{theorem}
~~~

### `paper/sections/03-conjugate-points.tex:209-215`

~~~tex
Let $\mathcal U$ be a nonempty relatively open subset of $\mathcal C$.
By Section~\ref{sec:measures} it is open in $\Met^\infty(M)$,
a Baire space since it is an open subset of the Fr\'echet space of
smooth symmetric two-tensors. Choose $g_0\in\mathcal U$ in both the
residual set of Section~\ref{sec:inputs} and that of
\cite[Theorem~1.1]{LiStaffa}. The latter supplies a base-equidistributed
sequence, also for continuous tests by uniform approximation.
~~~

### `paper/sections/03-conjugate-points.tex:331-360`

~~~tex
\begin{proof}[Proof of Theorem~\ref{thm:rigidity}]
For each $n\ge1$ the set
\[
 B_n=\{g\in\Met^\infty(M):d_w(\mu,m_g)\ge1/n
                   \text{ for some }\mu\in\mathcal P_g\}
\]
is closed by compactness of $\Prob(Y)$, the closed graph property
in Section~\ref{sec:measures} and weak continuity of $m_g$.
Consequently
\[
 \{g:\mathcal P_g=\{m_g\}\}
   =\bigcap_{n\ge1}\bigl(\Met^\infty(M)\setminus B_n\bigr)
\]
is a $G_\delta$, dense in $\mathcal C$ by
Proposition~\ref{prop:density}.

At any such metric, let $\{\gamma_j\}$ be base-equidistributed.
Form the length-weighted averages
\begin{equation}\label{eq:averages}
 \frac{\sum_{j=1}^N\ell_g(\gamma_j)\,\eta_{\gamma_j}}
      {\sum_{j=1}^N\ell_g(\gamma_j)} .
\end{equation}
Each average is invariant under the geodesic flow and reversal.
Its projection to $M$ converges to normalized area by base
equidistribution. Thus every weak subsequential limit satisfies
\eqref{eq:conditions} and equals $m_g$. Compactness gives convergence
of the whole sequence. Under $(x,v)\mapsto(x,[v])$ the two
directions in \eqref{eq:orbital} have the same image. Pushing
\eqref{eq:averages} forward therefore proves \eqref{eq:grassmannian}.
\end{proof}
~~~

### `paper/sections/05-selection.tex:205-225`

~~~tex
\begin{proof}[Proof of Theorem~\ref{thm:individual} when $\chi(M)<0$]
For $k\ge1$ put
\[
 E_k=\{h\in\mathcal O:\text{some closed }h\text{-geodesic }\gamma
                  \text{ satisfies }d_w(\eta_\gamma,m_h)<1/k\}.
\]
Each $E_k$ is open in $\mathcal O$. By Lemma~\ref{lem:nondegenerate}
the witnessing orbit continues, and both its normalized orbital
measure and $m_h$ vary continuously. Each $E_k$ is dense by
Proposition~\ref{prop:selection}, since $m_{h_j}\rightharpoonup m_g$
along the approximating metrics there. Hence $\bigcap_k E_k$ is
residual in $\mathcal O$.

At a fixed metric $g$ in this intersection choose one witnessing
orbit for each $k$. Their probabilities converge to $m_g$.
A fixed geometric image determines one symmetrized probability,
independent of orientation and iteration, and this probability is
singular with respect to $m_g$. Thus no image occurs infinitely often.
Pass to a subsequence with distinct images and to primitive
representatives to obtain \eqref{eq:individual}.
\end{proof}
~~~

### `paper/sections/06-conclusion.tex:3-16`

~~~tex
\begin{proof}[Completion of the proof of Theorem~\ref{thm:individual}]
Hopf's theorem \cite[p.~47]{Hopf} states that a closed surface
without conjugate points has nonpositive total curvature, with
equality only if its Gaussian curvature vanishes identically.
The nonorientable case also follows on the orientation cover.
By Gauss--Bonnet, $\mathcal N$ is empty if $\chi(M)>0$ and consists
of the flat metrics if $\chi(M)=0$. Flat metrics have empty smooth
interior. Indeed, for a smooth nonconstant $f$ and flat $g$, the
curvature of $e^{2\varepsilon f}g$ is
$-\varepsilon e^{-2\varepsilon f}\Delta_g f$, which is nonzero
somewhere for every $\varepsilon\ne0$. Thus $\mathcal O$ is empty
if $\chi(M)\ge0$. Section~\ref{sec:selection} proves the theorem in
all remaining cases.
\end{proof}
~~~

### `paper/sections/06-conclusion.tex:18-46`

~~~tex
\begin{proof}[Proof of Theorem~\ref{thm:main}]
On $\mathcal C$, intersect the residual set of
Theorem~\ref{thm:rigidity} with the residual set of Li and Staffa
\cite[Theorem~1.1]{LiStaffa}. For every metric in the intersection
the resulting base-equidistributed sequence satisfies
\eqref{eq:grassmannian}.

On $\mathcal O$, Theorem~\ref{thm:individual} gives a residual set
of metrics with individual convergence \eqref{eq:individual}.
Fix one of these metrics. The sum of the lengths tends to infinity
since a nonconstant closed geodesic of a fixed compact metric has
a positive length lower bound given by the injectivity radius.
For each continuous test, split the average \eqref{eq:averages}
into a fixed finite initial part and a tail on which the normalized
orbit errors are uniformly small. The initial part has vanishing
relative weight, so the averages converge to $m_g$. Projection to
$G_1(M)$ gives \eqref{eq:grassmannian}.

Finally, $\mathcal C\cup\mathcal O=
\Met^\infty(M)\setminus\partial\mathcal N$ is open and dense.
A relatively meagre subset of either open set is meagre in the
ambient space. The two exceptional sets together with the nowhere
dense boundary $\partial\mathcal N$ are therefore meagre. Take
$\mathcal R$ to be a dense $G_\delta$ in their complement.
Since $\Lambda_g$ has full support, a nonnegative continuous test
supported in any given nonempty open set and positive somewhere
there has positive limiting average. Thus the tangent-line lifts
are dense in $G_1(M)$.
\end{proof}
~~~

## Action and ownership

The main lead can prepare the six auxiliary statements and expand the three frozen targets using their listed proof inputs. The conclusion lead owns the two relative branches, gluing and density. Jacobi supplies closedness, density supplies the rigidity input, and selection supplies the individual-orbit argument. The coordinator retains external statement decisions, review and freezes. Keep the strict reductions conditional until their hypotheses have been discharged.