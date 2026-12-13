# Angular readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Blueprint snapshot at `464be613fefc922c228950d6eeb4999a6d67fb59`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. The live checker queue was compared with the committed node metadata. This packet covers the whole package, including later dependent nodes. Ready entries show the checker stage, including sketch or proof work on frozen statements. Review and formal freeze remain separate.

**Ready (5/10)**  GE-S4-bigon, GE-S4-diff, GE-S4-frame, GE-S4-jac, GE-S4-sine

**Package blockers reported by checker**  GE-D4-L, GE-D4-intersection, GE-D4-mass, GE-D4-push, GE-S2-disint, GE-S4-actual, GE-S4-crofton, GE-S4-lift, GE-S4-min

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

The strict angular energy theorem produces a Markov kernel, the area disintegration, fibre concentration, the upper bound and equality rigidity. The crossing-to-energy inequality needs its own argument with that same kernel. The source uses ordered crossings and permits singular conditional measures. The strict integer Fourier coefficients must be paired to recover the cosine expansion. A short parallel transport API and a full linked-intersection provider remain unchecked.

The cross-package line includes both statement and proof inputs at frozen or later status. A frozen proof input can still lack a proof. Strict adaptations are leads for comparison. The declaration index also includes existing frozen targets where located.

Shared API for the package  27, 28, 16, 18, 19

## GE-S4-bigon: Uniqueness of a short crossing

**statement-specified · v1 · statement**

For 0<s<inj_g(M)/3 two forward s-segments have at most one transverse crossing by the normal-ball bigon argument. It determines the pair of lifts up to common deck action.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:266-272
- Statement inputs  GE-D1-region (accepted, geometry), GE-D1-flow (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S4-min (statement-specified, currents)
- Frozen or accepted elsewhere  GE-D1-region in geometry, GE-D1-flow in geometry
- External obligations  none
- API  34, 33, 21, 22, 10, 4, 5, 6
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-diff: Limit for singular fibre laws

**statement-specified · v1 · statement**

Apply Lebesgue differentiation to each bounded measurable angular moment in the base variable. Dominated convergence and absolute summability identify the limit with the area integral of the fibre double integral, without densities in angle.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:347-357
- Statement inputs  GE-D1-angle (accepted, geometry), GE-D1-area (accepted, geometry), GE-D1-flow (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S4-frame (statement-specified, angular), GE-S4-sine (statement-specified, angular), GE-S2-disint (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D1-angle in geometry, GE-D1-area in geometry, GE-D1-flow in geometry
- External obligations  none
- API  30, 31, 33, 7, 8, 9, 1, 3, 14, 23, 24, 11, 12, 4, 5, 6
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-frame: Remove short parallel transport

**statement-specified · v1 · statement**

Uniform ball mass is 1+O(ε²). With finitely many compactly supported frame cutoffs the angle error is O(ε) uniformly, hence the integrated error tends to zero using the area marginal.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:325-340
- Statement inputs  GE-D1-angle (accepted, geometry), GE-D1-area (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-angle in geometry, GE-D1-area in geometry
- External obligations  none
- API  30, 31, 7, 8, 9, 21, 22, 23, 24, 11, 12
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-jac: Crossing Jacobian estimate

**statement-specified · v1 · statement**

Normalize the ε-ball kernel by πε². In the two segment times the exponential displacement has columns −v,w at a crossing. Its absolute Jacobian equals the absolute sine, giving an indicator bound by the lower limit of the integrated kernel times transported absolute sine.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:288-315
- Statement inputs  GE-D1-flow (accepted, geometry), GE-D1-base (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-flow in geometry, GE-D1-base in geometry
- External obligations  none
- API  33, 32, 21, 22, 4, 5, 6
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-sine: Absolutely summable sine series

**statement-specified · v1 · statement**

For every real t, abs(sin t)=2/π−(4/π)Σ_{n≥1}cos(2nt)/(4n²−1), with absolute summability uniform in t.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:342-346
- Statement inputs  none
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  none
- External obligations  none
- API  3, 2, 1, 14

## GE-S4-fatou: Fatou and independent time shifts

**statement-specified · v1 · off queue**

Apply Fatou to the crossing indicator and invariance to both time variables. Bound P_s by s² times the lower limit of the spatial kernel integral against ν⊗ν.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:316-323
- Statement inputs  GE-D1-flow (accepted, geometry), GE-D4-push (statement-specified, currents), GE-D1-area (accepted, geometry)
- Direct freeze blockers  GE-D4-push
- Proof inputs  GE-S4-jac (statement-specified, angular)
- Frozen or accepted elsewhere  GE-D1-flow in geometry, GE-D1-area in geometry
- External obligations  none
- API  33, 31, 4, 5, 6, 29, 25, 11, 12
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-max: Sharp fibre inequality and equality

**statement-specified · v1 · off queue**

For reversal-invariant probability conditionals the even Fourier squared moduli give the deficit from 2/π. Equality forces Haar by vanishing odd modes and Fourier uniqueness. Integrate over unnormalized area and conclude equality of measures in the maximal case.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:359-370
- Statement inputs  GE-D1-angle (accepted, geometry), GE-D1-area (accepted, geometry), GE-D4-mass (statement-specified, currents)
- Direct freeze blockers  GE-D4-mass
- Proof inputs  GE-S4-sine (statement-specified, angular), GE-S2-disint (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D1-angle in geometry, GE-D1-area in geometry
- External obligations  none
- API  15, 20, 18, 17, 30, 31, 1, 3, 14, 7, 8, 9, 23, 24, 11, 12, 13

## GE-S4-first: Intersection bounded by angular energy

**statement-specified · v1 · off queue**

For ν in Proposition 4.3 divide the short-crossing estimate by s² to obtain the first inequality with the same conditional kernel as in the second.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:354-357
- Statement inputs  GE-D4-push (statement-specified, currents), GE-D4-intersection (statement-specified, currents), GE-D1-area (accepted, geometry)
- Direct freeze blockers  GE-D4-push, GE-D4-intersection
- Proof inputs  GE-S4-short (statement-specified, angular), GE-S4-fatou (statement-specified, angular), GE-S4-diff (statement-specified, angular)
- Frozen or accepted elsewhere  GE-D1-area in geometry
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  31, 29, 25, 26, 11, 12
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-short: Short-crossing mass

**statement-specified · v1 · off queue**

For ν as in Proposition 4.3 the ordered interior crossing mass P_s is s²i(C_g(ν),C_g(ν)). Each time window has length s, the four orientation weights sum to one and endpoints are null.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:274-286
- Statement inputs  GE-D4-intersection (statement-specified, currents), GE-D4-push (statement-specified, currents), GE-D1-area (accepted, geometry)
- Direct freeze blockers  GE-D4-intersection, GE-D4-push
- Proof inputs  GE-S4-bigon (statement-specified, angular), GE-S4-actual (statement-specified, currents), GE-S4-lift (statement-specified, currents)
- Frozen or accepted elsewhere  GE-D1-area in geometry
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  31, 21, 22, 29, 25, 26, 11, 12
- No direct strict provider listed in the node. Full provider unchecked.

## GE-P4.3: Proposition 4.3 · Angular bound and rigidity

**statement-specified · v1 · off queue**

Let $g$ have no conjugate points. Suppose $\nu$ is a finite measure
on $S_gM$ invariant under the flow and reversal, with
$\pi_*\nu=dA_g$. Write $d\nu=dA_g(x)\,d\nu_x(\theta)$, where
$\nu_x$ is a probability. Then
$$
 \begin{aligned}
 i(\mathcal C_g(\nu),\mathcal C_g(\nu))
 &\le\int_M\iint|\sin(\theta-\phi)|\,
      d\nu_x(\theta)\,d\nu_x(\phi)\,dA_g(x)\\
 &\le\frac{2}{\pi}A_g .
 \end{aligned}
$$
If $\mathcal C_g(\nu)=C_g$, then $\nu=\mathcal{L}_{g}$.

- Source  §4 prop:angular (overleaf/sections/04-currents.tex:67) · overleaf/sections/04-currents.tex:67-81 · paper/sections/04-currents.tex:249-263 · paper/sections/04-currents.tex:265-371
- Statement inputs  GE-D4-intersection (statement-specified, currents), GE-D4-push (statement-specified, currents), GE-D4-L (statement-specified, currents), GE-D4-mass (statement-specified, currents), GE-D1-area (accepted, geometry)
- Direct freeze blockers  GE-D4-intersection, GE-D4-push, GE-D4-L, GE-D4-mass
- Proof inputs  GE-S4-first (statement-specified, angular), GE-S4-max (statement-specified, angular), GE-S4-crofton (statement-specified, currents)
- Frozen or accepted elsewhere  GE-D1-area in geometry
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature)
- API  18, 17, 31, 29, 25, 26, 13, 11, 12
- Node note  Proof still requires the crossing estimate and the self-pairing part of Crofton. Neither is a hypothesis of the proposition.

## Declaration index

1. `GrassmannianEquidistribution.absoluteSineCoeff` — `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/AbsoluteSine.lean:25`
2. `GrassmannianEquidistribution.summable_absoluteSineCoeff` — `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/AbsoluteSine.lean:34`
3. `GrassmannianEquidistribution.hasSum_absoluteSine` — `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/AbsoluteSine.lean:111`
4. `GrassmannianEquidistribution.UnitTangent.flow` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:75`
5. `GrassmannianEquidistribution.UnitTangent.velocity_lift` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:81`
6. `GrassmannianEquidistribution.UnitTangent.geodesic` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:87`
7. `GrassmannianEquidistribution.UnitTangent.framedDirection` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:31`
8. `GrassmannianEquidistribution.UnitTangent.framedLaw` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:44`
9. `GrassmannianEquidistribution.UnitTangent.angularLaw` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:79`
10. `GrassmannianEquidistribution.SmoothMetric.noConjugatePoints` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:118`
11. `GrassmannianEquidistribution.SmoothMetric.area` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:68`
12. `GrassmannianEquidistribution.SmoothMetric.areaProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:86`
13. `GrassmannianEquidistribution.SmoothMetric.unnormalizedLiouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Unnormalized.lean:29`
14. `GrassmannianEquidistribution.sineAverage` — `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AngularFourier.lean:23`
15. `GrassmannianEquidistribution.hasSum_sineAverage_self` — `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AngularFourier.lean:80`
16. `GrassmannianEquidistribution.SmoothMetric.angularEnergy` — `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:43`
17. `GrassmannianEquidistribution.SmoothMetric.angularEnergy_admissible` — `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:47`
18. `GrassmannianEquidistribution.SmoothMetric.angularEnergy_bound` — `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:86`
19. `GrassmannianEquidistribution.UnitTangent.meanSine` — `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/FiberBound.lean:30`
20. `GrassmannianEquidistribution.UnitTangent.meanSine_bound_and_rigidity` — `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/FiberBound.lean:48`
21. `TauCeti.Manifold.injectivityRadiusAt` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Geodesic/InjectivityRadius/Basic.lean:73`
22. `TauCeti.Manifold.injectivityRadius` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Geodesic/InjectivityRadius/Basic.lean:79`
23. `AddCircle.fourier` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:123`
24. `AddCircle.fourierCoeff` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:301`
25. `MeasureTheory.SMulInvariantMeasure` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Group/Defs.lean:59`
26. `MeasureTheory.IsFundamentalDomain` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Group/FundamentalDomain.lean:68`
27. `ProbabilityTheory.Kernel` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Probability/Kernel/Defs.lean:55`
28. `ProbabilityTheory.IsMarkovKernel` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Probability/Kernel/Defs.lean:139`
29. `CompactlySupportedContinuousMap` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/ContinuousMap/CompactlySupported.lean:40`
30. `GrassmannianYangyang.angularLaw` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AngularLaw.lean:17`
31. `GrassmannianYangyang.area` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Area.lean:17`
32. `GrassmannianYangyang.baseProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean:17`
33. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`
34. `GrassmannianYangyang.NoConjugatePoints` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean:18`

## Source lines

### `overleaf/sections/04-currents.tex:67-81`

~~~tex
\begin{proposition}\label{prop:angular}
Let $g$ have no conjugate points. Suppose $\nu$ is a finite measure
on $S_gM$ invariant under the flow and reversal, with
$\pi_*\nu=dA_g$. Write $d\nu=dA_g(x)\,d\nu_x(\theta)$, where
$\nu_x$ is a probability. Then
\begin{equation}\label{eq:angular-bound}
 \begin{aligned}
 i(\mathcal C_g(\nu),\mathcal C_g(\nu))
 &\le\int_M\iint|\sin(\theta-\phi)|\,
      d\nu_x(\theta)\,d\nu_x(\phi)\,dA_g(x)\\
 &\le\frac{2}{\pi}A_g .
 \end{aligned}
\end{equation}
If $\mathcal C_g(\nu)=C_g$, then $\nu=\Liouville{g}$.
\end{proposition}
~~~

### `paper/sections/04-currents.tex:249-263`

~~~tex
\begin{proposition}\label{prop:angular}
Let $g$ have no conjugate points. Suppose $\nu$ is a finite measure
on $S_gM$ invariant under the flow and reversal, with
$\pi_*\nu=dA_g$. Write $d\nu=dA_g(x)\,d\nu_x(\theta)$, where
$\nu_x$ is a probability. Then
\begin{equation}\label{eq:angular-bound}
 \begin{aligned}
 i(\mathcal C_g(\nu),\mathcal C_g(\nu))
 &\le\int_M\iint|\sin(\theta-\phi)|\,
      d\nu_x(\theta)\,d\nu_x(\phi)\,dA_g(x)\\
 &\le\frac{2}{\pi}A_g .
 \end{aligned}
\end{equation}
If $\mathcal C_g(\nu)=C_g$, then $\nu=L_g$.
\end{proposition}
~~~

### `paper/sections/04-currents.tex:265-371`

~~~tex
\begin{proof}
Fix $0<s<\inj_g(M)/3$. Two forward geodesic segments of length
$s$ have at most one transverse crossing. Two crossings would give
a bigon of perimeter at most $2s$ contained in a normal ball and
hence lifting to a bigon in $\widetilde M$, contrary to uniqueness
of segments. Also, each segment is embedded. A crossing therefore
specifies a unique pair of intersecting lifts of the two segments
up to a common deck transformation, by lifting both at the crossing.

Let $P_s$ be the $\nu\otimes\nu$ mass of ordered pairs of vectors
whose forward length-$s$ segments cross transversely in their
interiors. Disintegrate the lifted measures along lines. For each
ordered pair of crossing unoriented lines modulo the deck group,
and either orientation of each, the starting times placing the
crossing in the two segments range over intervals of length $s$.
Reversal symmetry gives weight $1/4$ to each of the four orientation
choices. Endpoint times have zero mass by arclength disintegration.
Since every pair of representatives of linked endpoints crosses
once and the lifted crossing is unique, we obtain
\begin{equation}\label{eq:short-crossing}
 P_s=s^2 i(\mathcal C_g(\nu),\mathcal C_g(\nu)).
\end{equation}

To estimate $P_s$, for small $\varepsilon>0$ put
\[
 K_\varepsilon(x,y)
   =\frac{\mathbf 1_{\{d_g(x,y)<\varepsilon\}}}{\pi\varepsilon^2}.
\]
Let $P_{y\to x}$ denote parallel transport along the short joining
geodesic. For $v,w\in S_gM$ put
\[
 I_\varepsilon(v,w)=\int_{(0,s)^2}
 K_\varepsilon(\gamma_v(t),\gamma_w(a))
 \bigl|\sin\angle\bigl(\dot\gamma_v(t),
 P_{\gamma_w(a)\to\gamma_v(t)}\dot\gamma_w(a)\bigr)\bigr|\,dt\,da ,
\]
with integrand zero outside the support of the kernel.
At an interior transverse crossing the displacement
\[
 (t,a)\longmapsto\exp_{\gamma_v(t)}^{-1}\bigl(\gamma_w(a)\bigr)
\]
in a local orthonormal frame has derivative with columns
$-\dot\gamma_v(t)$ and $\dot\gamma_w(a)$. Its absolute Jacobian
there equals the nonzero absolute sine of the crossing angle.
Changing variables near the crossing thus gives a contribution
tending to one, since the ratio of the sine factor to the absolute
Jacobian tends to one at the origin. Hence
\[
 \mathbf 1_{\{\text{interior transverse crossing}\}}
 \le\liminf_{\varepsilon\downarrow0} I_\varepsilon(v,w).
\]
Applying Fatou's lemma along any sequence $\varepsilon\downarrow0$
and using flow invariance for the independent shifts $t$ and $a$
gives
\begin{equation}\label{eq:fatou}
 P_s\le s^2\liminf_{\varepsilon\downarrow0}
 \iint K_\varepsilon(x,y)
   |\sin\angle(v,P_{y\to x}w)|\,d\nu(x,v)\,d\nu(y,w).
\end{equation}

We compute the limit also for singular conditional measures.
By the area expansion in normal coordinates, uniformly in $x$,
\[
 \int_M K_\varepsilon(x,y)\,dA_g(y)
   =\frac{\Area_g(B_g(x,\varepsilon))}{\pi\varepsilon^2}
   =1+O(\varepsilon^2).
\]
Take a partition of unity in $x$ subordinate to finitely many
orthonormal frame charts, with each support compactly inside its
chart. Take $\varepsilon$ less than a Lebesgue number of this cover
and less than the distance from each support to the complement of
its chart. Thus the joining segment stays in the chosen chart.
Parallel transport changes the angular difference in this frame
by $O(\varepsilon)$. The resulting error in \eqref{eq:fatou} tends
to zero since $\pi_*\nu=dA_g$ and the displayed masses are uniformly
bounded.

Use the absolutely convergent Fourier expansion
\begin{equation}\label{eq:sine}
 |\sin t|=\frac{2}{\pi}
    -\frac{4}{\pi}\sum_{n\ge1}\frac{\cos(2nt)}{4n^2-1}.
\end{equation}
With $\widehat\nu_x(k)=\int e^{-ik\theta}\,d\nu_x(\theta)$ in a
frame, each cosine term integrates in the two angles to
$\operatorname{Re}\bigl(\widehat\nu_x(2n)
\overline{\widehat\nu_y(2n)}\bigr)$. The $K_\varepsilon$ averages
in $y$ of each bounded measurable coefficient converge to its value
at $x$ almost everywhere by Lebesgue differentiation and the mass
estimate above. Dominated convergence in $x$ and absolute summability
justify the limit through the series. Thus the limit in
\eqref{eq:fatou} is the first integral in \eqref{eq:angular-bound}.
Together with \eqref{eq:short-crossing} this gives the first
inequality.

Finally, at almost every $x$, \eqref{eq:sine} gives
\begin{equation}\label{eq:angular-fourier}
 \iint|\sin(\theta-\phi)|\,d\nu_x(\theta)\,d\nu_x(\phi)
   =\frac{2}{\pi}
     -\frac{4}{\pi}\sum_{n\ge1}
         \frac{|\widehat\nu_x(2n)|^2}{4n^2-1}.
\end{equation}
This proves the second inequality. If $\mathcal C_g(\nu)=C_g$,
\eqref{eq:crofton} forces equality throughout. Hence all nonconstant
even coefficients vanish almost everywhere. Reversal symmetry kills
the odd modes, so almost every $\nu_x$ is uniform by Fourier
uniqueness. Thus $\nu=L_g$.
\end{proof}
~~~

## Action and ownership

The angular lead can prepare the five ready statements, checking the normal-ball radius, the crossing Jacobian, frame errors and summability before passing to the limit. The currents lead supplies intersection, pushforward and Liouville current definitions. The coordinator handles freezes and any shared-interface issue concerning the crossing pairing.