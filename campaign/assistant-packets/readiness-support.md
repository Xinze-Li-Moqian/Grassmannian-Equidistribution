# Support readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Working tree at `ae8352db71373f091b5715edb9e18145647dfe2d`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. Warnings concern two historical reviewer configurations. This packet covers the whole package, including later dependent nodes. Readiness means statement work can start. Review and formal freeze remain separate.

**Ready (4/9)**  GE-C3.2, GE-L3.1, GE-S3-cluster, GE-S3-hit

**Package blockers reported by checker**  GE-D2-cover, GE-D2-mode, GE-L2.2, GE-L2.3, GE-L2.4, GE-L2.5, GE-L2.6, GE-L2.7, GE-S2-disint, GE-S2-weak, GE-T2.8

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

GE-L3.1 and GE-C3.2 can be stated while their proof steps wait. The reference proof supplies the gap bound and descent. Cumulative averages use the first n+1 terms with positive length weights. GE-S3-cluster needs existence and admissibility of every cluster. GE-S3-hit uses support to detect a hit in an open set.

Shared API for the package  20, 19, 47, 43, 49, 48

## GE-C3.2: Corollary 3.2 · A conjugate closed orbit

**statement-specified · v1 · statement**

If $g\in\mathcal C$ admits a base-equidistributed sequence of closed
geodesics, then one member of the sequence has conjugate points
along its complete geodesic.

- Source  §3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · overleaf/sections/03-conjugate-points.tex:67-71 · paper/sections/03-conjugate-points.tex:68-72 · paper/sections/03-conjugate-points.tex:74-81
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-base (accepted, geometry), GE-D1-normal (accepted, geometry), GE-D1-region (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-L3.1, GE-S3-cluster, GE-S3-hit
- External obligations  GE-T2.8 (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature)
- API  34, 59, 54, 56, 58, 53, 52, 57, 50, 22, 26, 27, 12, 13, 14, 21

## GE-L3.1: Lemma 3.1 · Support on conjugate directions

**statement-specified · v1 · statement**

For every $g\in\mathrm{Met}^\infty(M)$ and every $\mu\in\mathcal P_g$,
$$
  \{(x,v)\in S_gM : \gamma_{x,v}\text{ has conjugate points}\}
  \subseteq \mathrm{supp}\mu.
$$

- Source  §3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:3-9 · paper/sections/03-conjugate-points.tex:3-12 · paper/sections/03-conjugate-points.tex:14-66
- Statement inputs  GE-D1-admissible (accepted, geometry), GE-D1-jacobi (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S3-J, GE-S3-cover
- External obligations  GE-T2.8 (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature)
- API  39, 51, 55, 54, 59, 15, 16, 17, 18, 24, 25, 12, 13, 14
- Node note  [note] The Overleaf proof stops at line 63. Use the reference gap inequality and orientation descent.

## GE-S3-cluster: Admissible cluster of cumulative laws

**statement-specified · v1 · statement**

For a base-equidistributed sequence the period-weighted averages of the symmetrized probabilities have an admissible cluster point and every cluster is admissible.

- Source  §3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · paper/sections/03-conjugate-points.tex:74-81 · paper/sections/03-conjugate-points.tex:347-356
- Statement inputs  GE-D1-sym (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-admissible (accepted, geometry), GE-D1-normal (accepted, geometry), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S2-weak
- External obligations  none
- API  23, 32, 28, 60, 58, 51, 52, 59, 50, 22, 26, 27, 24, 25

## GE-S3-hit: A closed orbit meets the conjugate set

**statement-specified · v1 · statement**

If the support of a cluster of cumulative probabilities meets the open invariant reversal-stable conjugate set, some orbit in the sequence meets it.

- Source  §3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · paper/sections/03-conjugate-points.tex:74-81
- Statement inputs  GE-D1-orbit (accepted, geometry), GE-D2-index (statement-frozen, jacobi), GE-D1-sym (accepted, geometry), GE-D1-jacobi (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-L2.3
- External obligations  GE-X-morseIndex (statement-frozen, literature)
- API  31, 33, 56, 61, 60, 55, 50, 22, 26, 12, 13, 14

## GE-S3-J: Positive global Jacobi contradiction

**statement-specified · v1 · waiting**

The negative vertical derivative of Im F along the entire orbit solves the scalar Jacobi equation and is at least 1/2, contradicting the negative compact test.

- Source  §3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:52-61
- Statement inputs  GE-D2-index (statement-frozen, jacobi), GE-D1-admissible (accepted, geometry), GE-D2-mode (statement-specified, fourier)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-S3-sign, GE-L2.5, GE-L2.4
- External obligations  GE-T2.8 (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature)
- API  41, 38, 61, 51, 12, 13, 14, 24, 25, 44, 45, 46, 3, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11

## GE-S3-cover: Support descent

**statement-specified · v1 · waiting**

Local isometry lifts conjugacy, and the projected support of the lifted probability lies in the original support. Hence oriented support inclusion implies the unrestricted one.

- Source  §3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:63-66
- Statement inputs  GE-D2-cover (statement-specified, measures), GE-D1-admissible (accepted, geometry), GE-D2-index (statement-frozen, jacobi), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D2-cover
- Proof inputs  GE-L2.2, GE-S2-segment
- External obligations  GE-X-morseIndex (statement-frozen, literature)
- API  51, 61, 59, 15, 16, 17, 18, 24, 25, 12, 13, 14
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  [note] The geometric transfer and measure push are available. The support consequence is used inside the proof of Lemma 3.1.

## GE-S3-gap: Boundary value on a support gap

**statement-specified · v1 · waiting**

On a product gap the conditionals give the angular interval zero mass almost everywhere. Away from its ends the Abel integral identifies F with the integral of i cot((θ−φ)/2), with vertical derivative obtained under the integral.

- Source  §3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:24-44 · paper/sections/03-conjugate-points.tex:22-48
- Statement inputs  GE-D2-mode (statement-specified, fourier), GE-D1-admissible (accepted, geometry)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-S2-disint, GE-L2.7
- External obligations  none
- API  30, 35, 36, 51, 44, 45, 46, 3, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 24, 25
- Node note  [note] Use test-pairing convergence and the first derivative directly. The all-orders formulation of Lemma 2.7 is a separate target.

## GE-S3-regular: Smooth locus along a missing orbit

**statement-specified · v1 · waiting**

For a conjugate direction outside the support the entire orbit avoids the support and the positive-mode reconstruction F is smooth near every point of that orbit.

- Source  §3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:10-62 · paper/sections/03-conjugate-points.tex:14-20
- Statement inputs  GE-D1-admissible (accepted, geometry), GE-D2-mode (statement-specified, fourier), GE-D2-index (statement-frozen, jacobi), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-L2.6, GE-T2.8, GE-L2.3
- External obligations  GE-T2.8 (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature)
- API  40, 29, 51, 61, 59, 24, 25, 44, 45, 46, 3, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14

## GE-S3-sign: Pointwise vertical sign

**statement-specified · v1 · waiting**

The imaginary derivative is at most −1/2 because csc²≥1 and the conditional mass is one. Extend to the entire smooth gap by positivity on tests.

- Source  §3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:40-50
- Statement inputs  GE-D2-mode (statement-specified, fourier), GE-D1-admissible (accepted, geometry), GE-D2-index (statement-frozen, jacobi)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-S3-regular, GE-S3-gap
- External obligations  GE-T2.8 (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature)
- API  42, 37, 51, 61, 44, 45, 46, 3, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 24, 25, 12, 13, 14

## Declaration index

1. `GrassmannianEquidistribution.Surface.IsDistribution` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:52`
2. `GrassmannianEquidistribution.Surface.pairing` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:84`
3. `GrassmannianEquidistribution.Surface.dualMode` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:41`
4. `GrassmannianEquidistribution.Surface.HasMode` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:42`
5. `GrassmannianEquidistribution.Surface.IsSzego` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:46`
6. `GrassmannianEquidistribution.Surface.verticalDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:51`
7. `GrassmannianEquidistribution.Surface.flowDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:56`
8. `GrassmannianEquidistribution.Surface.horizontalDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:60`
9. `GrassmannianEquidistribution.Surface.WeakFirstIntegral` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:64`
10. `GrassmannianEquidistribution.Surface.RepresentsOn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:73`
11. `GrassmannianEquidistribution.Surface.singularSupport` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:78`
12. `GrassmannianEquidistribution.SmoothMetric.normalIndex` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:30`
13. `GrassmannianEquidistribution.SmoothMetric.negativeIndex` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:33`
14. `GrassmannianEquidistribution.SmoothMetric.conjugateDirection` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:36`
15. `GrassmannianEquidistribution.OrientationLift.canonical` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:67`
16. `GrassmannianEquidistribution.OrientationLift.metric` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:79`
17. `GrassmannianEquidistribution.OrientationLift.sphereProjection` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:103`
18. `GrassmannianEquidistribution.OrientationLift.sphereDeck` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:108`
19. `GrassmannianEquidistribution.SmoothMetric.Sphere` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37`
20. `GrassmannianEquidistribution.SmoothMetric.flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104`
21. `GrassmannianEquidistribution.SmoothMetric.noConjugatePoints` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:118`
22. `GrassmannianEquidistribution.cumulative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Cumulative.lean:24`
23. `GrassmannianEquidistribution.cumulative_invariant` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Cumulative.lean:32`
24. `GrassmannianEquidistribution.SmoothMetric.liouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40`
25. `GrassmannianEquidistribution.SmoothMetric.admissible` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:44`
26. `GrassmannianEquidistribution.symmetrizedOrbit` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:30`
27. `GrassmannianEquidistribution.ProjectedEquidistributed` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Projected.lean:23`
28. `GrassmannianEquidistribution.admissible_of_mapClusterPt` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean:37`
29. `GrassmannianEquidistribution.SmoothMetric.support_flow_iff` — `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:78`
30. `GrassmannianEquidistribution.Surface.pairing_on_gap` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:99`
31. `GrassmannianEquidistribution.orbit_hits_open_of_cluster_support` — `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:30`
32. `GrassmannianEquidistribution.exists_admissible_cluster` — `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:57`
33. `GrassmannianEquidistribution.corollary32_of_support` — `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean:35`
34. `GrassmannianEquidistribution.corollary32` — `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean:59`
35. `GrassmannianEquidistribution.angularIntegral_distribution_eq` — `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/BoundaryValue.lean:104`
36. `GrassmannianEquidistribution.Surface.derivative_pairing_on_gap` — `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/FiberIntegration.lean:76`
37. `GrassmannianEquidistribution.im_herglotz_derivative_le` — `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/GapDerivative.lean:95`
38. `GrassmannianEquidistribution.SmoothMetric.lemma31_oriented` — `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Oriented.lean:38`
39. `GrassmannianEquidistribution.SmoothMetric.lemma31` — `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Proof.lean:36`
40. `GrassmannianEquidistribution.SmoothMetric.admissible_regular` — `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/RegularLocus.lean:34`
41. `GrassmannianEquidistribution.Surface.jacobi_on_regular_locus` — `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/StrongTransport.lean:78`
42. `GrassmannianEquidistribution.vertical_im_le_on_gap` — `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Vertical.lean:76`
43. `Flow.PeriodicTrajectory` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:320`
44. `TauCeti.Manifold.Orientation` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Orientation/Basic.lean:41`
45. `AddCircle.fourier` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:123`
46. `AddCircle.fourierCoeff` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:301`
47. `Flow` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:84`
48. `MeasureTheory.ProbabilityMeasure` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean:102`
49. `MeasureTheory.Measure.support` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Support.lean:59`
50. `MapClusterPt` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/Defs/Filter.lean:283`
51. `GrassmannianYangyang.admissible` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Admissible.lean:22`
52. `GrassmannianYangyang.areaProbability` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AreaProbability.lean:17`
53. `GrassmannianYangyang.baseProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean:17`
54. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`
55. `GrassmannianYangyang.HasConjugatePoints` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/HasConjugatePoints.lean:17`
56. `GrassmannianYangyang.MarkedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/MarkedOrbit.lean:17`
57. `GrassmannianYangyang.NoConjugatePoints` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean:18`
58. `GrassmannianYangyang.ProjectedEquidistributed` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ProjectedEquidistributed.lean:17`
59. `GrassmannianYangyang.SmoothMetric` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16`
60. `GrassmannianYangyang.symmetrizedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SymmetrizedOrbit.lean:18`
61. `GrassmannianYangyang.normalIndex` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean:20`

## Source lines

### `overleaf/sections/03-conjugate-points.tex:3-62`

~~~tex
\begin{lemma}\label{lem:support}
For every $g\in\Met^\infty(M)$ and every $\mu\in\mathcal P_g$,
\[
  \{(x,v)\in S_gM : \gamma_{x,v}\text{ has conjugate points}\}
  \subseteq \supp\mu.
\]
\end{lemma}
\begin{proof}
    Suppose first that $M$ is oriented.
    Assume by contradiction that there exists
    \[
        (x,v)\in S_gM\setminus\supp\mu
    \]
    such that $\gamma_{x,v}$ has conjugate points.
    By geodesic flow invariance~\eqref{eq:flow-invariance},
    $\supp\mu$ is invariant under $\geoflow{g}{t}$ for every
    $t\in\mathbb R$. Hence
    \[
        \geoflow{g}{t}(x,v)\notin\supp\mu
        \qquad\text{for all }t\in\mathbb R.
    \]
    Fix $t\in\mathbb R$. In the angular coordinates
    induced by a local oriented orthonormal frame,
    choose an open neighborhood $U\subset M$ of
    $\gamma_{x,v}(t)$ and an interval $(\alpha,\beta)$
    such that
    \[
        \geoflow{g}{t}(x,v)\in U\times(\alpha,\beta)
        \subseteq S_gM\setminus\supp\mu.
    \]
    Since $U\times(\alpha,\beta)$ is disjoint from
    $\supp\mu$, the disintegration~\eqref{eq:disintegration} gives
    \[
        0=\mu\bigl(U\times(\alpha,\beta)\bigr)
        =\frac{1}{A_g}\int_U
        \mu_y((\alpha,\beta))\,dA_g(y).
    \]
    By nonnegativity,
    \[
        \mu_y((\alpha,\beta))=0
        \qquad\text{for a.e. }y\in U.
    \]

    Applying Lemma~\ref{lem:positive-modes} to $u=\mu$, we obtain
    $F=1+2\sum_{k\ge1}\mu_k$ with $XF=0$, $F_0=1$ and $F_1=0$.
    It follows from Theorem~\ref{thm:singular-support} that
    \[
        \singsupp F
        \subseteq
        \{(y,w)\in S_gM:
        \gamma_{y,w}\text{ has no conjugate points}\}.
    \]
    Since $\gamma_{x,v}$ has conjugate points,
    we may shrink $U\times(\alpha,\beta)$ about
    $\geoflow{g}{t}(x,v)$ so that $F$ is smooth there.
    As $t$ was arbitrary, $F$ is smooth in a neighborhood
    of every point of the orbit
    \[
        \{\geoflow{g}{t}(x,v):t\in\mathbb R\}.
    \]
~~~

### `overleaf/sections/03-conjugate-points.tex:67-71`

~~~tex
\begin{corollary}\label{cor:negative}
If $g\in\mathcal C$ admits a base-equidistributed sequence of closed
geodesics, then one member of the sequence has conjugate points
along its complete geodesic.
\end{corollary}
~~~

### `paper/sections/03-conjugate-points.tex:3-12`

~~~tex
For a measure satisfying \eqref{eq:conditions}, a gap in the angular
support around a direction with conjugate points would produce a
positive Jacobi solution along the entire geodesic. This gives the
link between base equidistribution and the location of a closed orbit.

\begin{lemma}\label{lem:support}
Let $g$ be a smooth metric on a closed connected surface and let
$\mu\in\mathcal P_g$. Every direction whose complete geodesic has
conjugate points belongs to $\supp\mu$.
\end{lemma}
~~~

### `paper/sections/03-conjugate-points.tex:14-66`

~~~tex
\begin{proof}
Assume first that $M$ is oriented and form $F$ as in
\eqref{eq:herglotz}. Suppose that $z\notin\supp\mu$ and that
$\gamma_z$ has conjugate points. The complement of the support is
open and invariant. Since $F_0=1$ and $F_1=0$, the regularity
theorem in Section~\ref{sec:fourier} makes $F$ smooth near every
point of the orbit of $z$.

Around any such point take a product chart $U\times J$ in this
smooth locus disjoint from the support. For almost every $x\in U$
we have $\mu_x(J)=0$. By \eqref{eq:disintegration}, for $0<r<1$
the angular Abel means of $F$ are
\[
 1+2\sum_{k\ge1}r^ka_k(x)e^{ik\theta}
   =\int\frac{1+r e^{i(\theta-\phi)}}
              {1-r e^{i(\theta-\phi)}}\,d\mu_x(\phi).
\]
The left side tends to $F$ in distributions by rapid decay of
the test coefficients. On every $J'\Subset J$ the denominator on
the right stays uniformly away from zero for $\phi\notin J$ as
$r\uparrow1$. The kernel and its angular derivatives thus converge
uniformly there. Bounded convergence therefore identifies the limit
in distributions with the boundary value of the integral on
$U\times J'$. Both representatives are smooth in the angle for
almost every $x$. Thus for almost every $x$ the identity and its
angular derivative hold for every $\theta\in J'$, giving
\begin{equation}\label{eq:gap}
 \begin{aligned}
 F(x,\theta)&=i\int\cot\!\left(\frac{\theta-\phi}{2}\right)
                                  d\mu_x(\phi),\\
 V\operatorname{Im} F(x,\theta)
   &=-\frac12\int\csc^2\!\left(\frac{\theta-\phi}{2}\right)
                                  d\mu_x(\phi)\le-\frac12 .
 \end{aligned}
\end{equation}
The inequality uses that $\mu_x$ has mass one. By smoothness it
holds everywhere along the orbit.

Put $h=\operatorname{Im} F$. Since $Xh=0$ in a neighborhood of
the orbit, $dh$ annihilates $X$ and is transported by the cotangent
flow there. The calculation in Section~\ref{sec:fourier} shows that
\[
 j(t)=-dh_{\varphi_t^g z}(V)
\]
solves $j''+K_g(\gamma_z(t))j=0$. By \eqref{eq:gap} it is at least
$1/2$ for every $t\in\mathbb R$. This contradicts
\eqref{eq:positive-jacobi} and the negative variation in
\eqref{eq:index}.

On a nonorientable surface, use the lift of $\mu$ from
Section~\ref{sec:measures}. Conjugate points lift by local isometry
and the image of the lifted support lies in $\supp\mu$.
\end{proof}
~~~

### `paper/sections/03-conjugate-points.tex:68-72`

~~~tex
\begin{corollary}\label{cor:negative}
If $g\in\mathcal C$ admits a base-equidistributed sequence of closed
geodesics, then one member of the sequence has conjugate points
along its complete geodesic.
\end{corollary}
~~~

### `paper/sections/03-conjugate-points.tex:74-81`

~~~tex
\begin{proof}
Otherwise the length-weighted averages of the probabilities
\eqref{eq:orbital} are supported on the closed set of directions
without conjugate points. A weak subsequential limit has the same
support restriction. It is invariant under the flow and reversal
and projects to normalized area, contradicting Lemma~\ref{lem:support}
since $g\in\mathcal C$.
\end{proof}
~~~

### `paper/sections/03-conjugate-points.tex:347-356`

~~~tex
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
~~~

## Action and ownership

The support lead can prepare the four ready statements. Check the coefficient normalization and orientation descent against the reference proof. The Fourier lead supplies GE-D2-mode and the measures lead GE-D2-cover. The coordinator handles reviews, freezes and the remaining external obligations. The frozen index is a statement input and its proof status must be tracked separately.