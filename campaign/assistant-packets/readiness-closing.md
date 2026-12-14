# Closing readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Blueprint snapshot at `28dd574349c4459e86c8ea4a9ef3d91833a527a0`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. The live checker queue was compared with the committed node metadata. This packet covers the whole package, including later dependent nodes. Ready entries show the checker stage, including sketch or proof work on frozen statements. Review and formal freeze remain separate.

**Ready (5/5)**  GE-C1.2, GE-S1-approx, GE-S1-directions, GE-S1-jet, GE-S1-pullback

**Package blockers reported by checker**  GE-S3-baire

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

The audit supplies the sequence argument. Its convergence of marks takes place in the tangent bundle as the metric varies. The strict pullback theorem takes equality under the tangent map and returns the original tangent vector in the new unit sphere at the same return time. For the approximation step, compare the sequence quantifiers with the strict rescaling results. A fixed-metric reduction by itself does not establish all the intermediate sequence claims.

The cross-package line includes both statement and proof inputs at frozen or later status. A frozen proof input can still lack a proof. Strict adaptations are leads for comparison. The declaration index also includes existing frozen targets where located.

Shared API for the package  10, 6, 23, 20, 22, 5, 28, 25

## GE-C1.2: Corollary 1.2 · Smooth closing at the exact vector

**statement-frozen · v1 · expansion**

Let $M$ be a closed connected smooth surface, possibly nonorientable.
For every $g\in\mathrm{Met}^\infty(M)$ and every $(x,v)\in S_gM$, there exist
smooth Riemannian metrics $g_j$ on $M$ and times $T_j>0$ such that
$$
 g_j\xrightarrow{C^\infty}g,\qquad
 (g_j)_x(v,v)=1,\qquad
 \varphi^{g_j}_{T_j}(x,v)=(x,v).
$$

- Source  §1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · overleaf/sections/01-introduction.tex:48-58 · audit/CLOSING_LEMMA.md:39-87
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-sphere (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-T1.1 (statement-frozen, main), GE-S1-directions (statement-specified, closing), GE-S1-approx (statement-specified, closing), GE-S1-jet (statement-specified, closing), GE-S1-pullback (statement-specified, closing)
- Frozen or accepted elsewhere  GE-D1-metric in geometry, GE-D1-flow in geometry, GE-D1-sphere in geometry, GE-T1.1 in main
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-T2.10 (statement-specified, literature), GE-T2.11 (statement-specified, literature), GE-T2.8 (statement-specified, literature), GE-X-abbondandoloMajer (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-contrerasOliveira (statement-specified, literature), GE-X-greenLine (statement-specified, literature), GE-X-liStaffa (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature), GE-X-whitneyApproximation (statement-specified, literature), GE-X-whitneyEmbedding (statement-specified, literature)
- API  13, 35, 33, 29, 34, 36, 24, 26, 27, 21
- Node note  [note] No reference-edition proof. Overleaf line 59 is an editorial placeholder. The audit gives the correction and the library normalizes by constant rescaling before taking closure.

## GE-S1-approx: Approximation by periodic marks

**statement-specified · v1 · statement**

If metrics with dense periodic directions are dense, approximate any unit vector at g by periodic marks for nearby smooth metrics converging to g in the smooth topology.

- Source  §1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:48-54
- Statement inputs  GE-D1-flow (accepted, geometry), GE-D1-sphere (accepted, geometry), GE-D2-radial (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S3-baire (statement-specified, density)
- Frozen or accepted elsewhere  GE-D1-flow in geometry, GE-D1-sphere in geometry, GE-D2-radial in geometry
- External obligations  none
- API  17, 18, 12, 29, 34, 31, 2, 3, 4

## GE-S1-directions: Density of periodic vectors

**statement-specified · v1 · statement**

Dense periodic lines imply dense periodic vectors, since the line projection is open and the reverse of a periodic vector is periodic.

- Source  §1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · paper/sections/01-introduction.tex:83-91 · audit/CLOSING_LEMMA.md:39-47
- Statement inputs  GE-D1-line (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-reverse (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-line in geometry, GE-D1-flow in geometry, GE-D1-reverse in geometry
- External obligations  none
- API  11, 19, 30, 29, 32, 7, 8, 9

## GE-S1-jet: Realize nearby marked tangent data

**statement-specified · v1 · statement**

Given nonzero (x,v) and nearby tangent vectors converging to it, realize the tail by tangent maps at (x,v) of diffeomorphisms tending smoothly to the identity, supported in a single chart.

- Source  §1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:55-75
- Statement inputs  GE-D1-metric (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-metric in geometry
- External obligations  none
- API  1, 33, 24, 26, 27

## GE-S1-pullback: Pullback preserves the marked return

**statement-specified · v1 · statement**

Pullback by a smooth near-identity diffeomorphism realizing the mark preserves the return time, makes the original vector unit and preserves convergence of the metrics.

- Source  §1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:77-86
- Statement inputs  GE-D1-flow (accepted, geometry), GE-D1-sphere (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S1-jet (statement-specified, closing)
- Frozen or accepted elsewhere  GE-D1-flow in geometry, GE-D1-sphere in geometry
- External obligations  none
- API  15, 16, 29, 34, 24, 26, 27, 21, 14

## Declaration index

1. `GrassmannianEquidistribution.exists_smooth_tangent_motion` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Diffeomorph/TangentMotion.lean:61`
2. `GrassmannianEquidistribution.SmoothMetric.normalizeVector` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:49`
3. `GrassmannianEquidistribution.SmoothMetric.radialMap` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:74`
4. `GrassmannianEquidistribution.SmoothMetric.radial` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:94`
5. `GrassmannianEquidistribution.SmoothMetric` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:30`
6. `GrassmannianEquidistribution.SmoothMetric.Sphere` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37`
7. `GrassmannianEquidistribution.SmoothMetric.reverse` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:45`
8. `GrassmannianEquidistribution.SmoothMetric.line` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:70`
9. `GrassmannianEquidistribution.SmoothMetric.line_reverse` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:89`
10. `GrassmannianEquidistribution.SmoothMetric.flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104`
11. `GrassmannianEquidistribution.dense_periodic_of_dense_lines` — `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Directions.lean:36`
12. `GrassmannianEquidistribution.closing_of_dense_periodic_metrics` — `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Proof.lean:29`
13. `GrassmannianEquidistribution.corollary12_of_main` — `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Proof.lean:65`
14. `GrassmannianEquidistribution.SmoothMetric.geodesic_pullback` — `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Pullback.lean:32`
15. `GrassmannianEquidistribution.SmoothMetric.return_pullback` — `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Pullback.lean:47`
16. `GrassmannianEquidistribution.SmoothMetric.close_at_fixed_metric` — `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Pullback.lean:68`
17. `GrassmannianEquidistribution.SmoothMetric.exists_normalization` — `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Rescaling.lean:31`
18. `GrassmannianEquidistribution.SmoothMetric.dense_periodic_rescale` — `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Rescaling.lean:51`
19. `GrassmannianEquidistribution.periodic_directions_of_grassmannian` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:72`
20. `Flow.PeriodicTrajectory` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:320`
21. `Diffeomorph.pullbackMetricHomeomorph` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Pullback/Topology.lean:454`
22. `Bundle.ContMDiffRiemannianMetric.chartCkTopology` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean:112`
23. `Flow` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:84`
24. `Diffeomorph` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Geometry/Manifold/Diffeomorph.lean:82`
25. `TangentBundle` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Geometry/Manifold/IsManifold/Basic.lean:1083`
26. `mfderiv` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Geometry/Manifold/MFDeriv/Defs.lean:338`
27. `tangentMap` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Geometry/Manifold/MFDeriv/Defs.lean:354`
28. `residual` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/GDelta/Basic.lean:164`
29. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`
30. `GrassmannianYangyang.lineProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/LineProjection.lean:18`
31. `GrassmannianYangyang.radial` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Radial.lean:17`
32. `GrassmannianYangyang.reversal` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Reversal.lean:17`
33. `GrassmannianYangyang.SmoothMetric` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16`
34. `GrassmannianYangyang.UnitSphere` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean:17`
35. `GrassmannianYangyang.corollary12` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Corollary12.lean:18`
36. `GrassmannianYangyang.theorem11` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem11.lean:24`

## Source lines

### `audit/CLOSING_LEMMA.md:39-87`

~~~tex
\begin{proof}
Fix a metric $h$ from the residual set of Theorem~\ref{thm:main}.
Each nonempty open set in $G_1(M)$ supports a nonnegative continuous
function with positive $\Lambda_h$-integral by \eqref{eq:liouville}.
By \eqref{eq:grassmannian} at least one closed geodesic meets that
set in its tangent-line lift. The map $S_hM\to G_1(M)$ is an open
double covering, and the two unit vectors above every such periodic
line are periodic by time reversal. Thus periodic vectors are dense
in $S_hM$.

The smooth metrics form a Baire space, being open in the Fr\'echet
space of smooth symmetric two-tensors. Choose metrics $h_j$ from
this residual set converging smoothly to $g$. The vectors
$(x,v/|v|_{h_j})$ converge to $(x,v)$ in $TM$. In a fixed auxiliary
distance on $TM$ choose a periodic $z_j=(x_j,v_j)\in S_{h_j}M$
within $1/j$ of $(x,v/|v|_{h_j})$, and let $T_j>0$ be a period.

We construct $\Phi_j\to\mathrm{id}_M$ smoothly with
$D\Phi_j(x,v)=(x_j,v_j)$, where $D\Phi_j$ denotes the tangent map.
Use a chart at $x$ with image $U\subset\mathbb R^2$ taking $x$ to
$0$. In this chart, for large $j$, write $(0,b)$ and $(a_j,b_j)$
for $(x,v)$ and $(x_j,v_j)$. Then $a_j\to0$ and $b_j\to b\ne0$.
Choose $\rho\in C^\infty_c(U)$ equal to one near $0$ and a linear
functional $\lambda$ with $\lambda(b)=1$. Extend $\rho$ by zero and set
\[
 u_j(y)=\rho(y)\bigl(a_j+\lambda(y)(b_j-b)\bigr),\qquad
 F_j(y)=y+u_j(y).
\]
Then $F_j(0)=a_j$, $DF_j(0)b=b_j$ and
$\|u_j\|_{C^k}\le C_k(|a_j|+|b_j-b|)$ for each $k\ge0$.
Discarding finitely many indices, we have $\|Du_j\|_\infty<1$.
For every $w$ the contraction $y\mapsto w-u_j(y)$ has a unique
fixed point in $\mathbb R^2$. Thus $F_j$ is bijective, with
everywhere invertible derivative, hence a diffeomorphism. It fixes
the complement of a compact subset of $U$, so it maps $U$ onto
itself and extends on $M$ by the identity. These extensions are the
required $\Phi_j$.

Set $g_j=\Phi_j^*h_j$. The coordinate formula for pullback uses at
most $k+1$ derivatives of $\Phi_j$ and $k$ of $h_j$ at order $k$,
so $g_j\to g$ smoothly. Moreover $(g_j)_x(v,v)=(h_j)_{x_j}(v_j,v_j)=1$.
The isometry $\Phi_j:(M,g_j)\to(M,h_j)$ takes unit-speed geodesics
to unit-speed geodesics with the same time parameter. Thus
\[
 D\Phi_j\circ\varphi_t^{g_j}
 =\varphi_t^{h_j}\circ D\Phi_j\qquad\text{on }S_{g_j}M.
\]
Taking $t=T_j$ and using injectivity gives the assertion.
\end{proof}
~~~

### `overleaf/sections/01-introduction.tex:48-58`

~~~tex
\begin{corollary}[$C^\infty$-closing lemma for geodesic flows on surfaces]
\label{cor:smooth-closing}
Let $M$ be a closed connected smooth surface, possibly nonorientable.
For every $g\in\Met^\infty(M)$ and every $(x,v)\in S_gM$, there exist
smooth Riemannian metrics $g_j$ on $M$ and times $T_j>0$ such that
\[
 g_j\xrightarrow{C^\infty}g,\qquad
 (g_j)_x(v,v)=1,\qquad
 \geoflow{g_j}{T_j}(x,v)=(x,v).
\]
\end{corollary}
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

## Action and ownership

The closing lead can prepare the four auxiliary statements against the frozen corollary and check that the pullback preserves the exact vector and positive marked time. The density lead supplies GE-S3-baire. The main lead supplies GE-T1.1. The coordinator owns the existing corollary freeze and any decisions on proof dependencies.