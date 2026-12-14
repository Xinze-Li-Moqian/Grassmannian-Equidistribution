# Fourier readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Working tree at `941c8aa8205106fe10d12cd4b5041862db6586e2`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. Warnings concern two historical reviewer configurations. This packet covers the whole package, including later dependent nodes. Readiness means statement work can start. Review and formal freeze remain separate.

**Ready (2/13)**  GE-D2-mode, GE-D2-wave

**Package blockers reported by checker**  GE-S2-disint, GE-S2-generator, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-swCriterion, GE-X-swOperator

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

For GE-D2-mode the dual test rotates with the positive character, extracting the opposite mode for bilinear pairing. Distinguish the reference positive sum from F with constant 1 and doubled positive terms. GE-D2-wave uses the chart predicate for absence, with the zero covector excluded separately in the set. No Tau Ceti wavefront provider was verified.

Shared API for the package  24, 25

## GE-D2-mode: Vertical modes and scalar distributions

**statement-specified · v1 · statement**

Use scalar distributions relative to Liouville probability. Modes satisfy Vuₖ=ik uₖ. Bilinear pairing sends k to −k on tests. Singular support is the complement of the largest smooth locus.

- Source  §2 eq:fourier (overleaf/sections/02-preliminaries.tex:158) · overleaf/sections/02-preliminaries.tex:141-158 · overleaf/sections/02-preliminaries.tex:242-243 · paper/sections/02-preliminaries.tex:89-104
- Statement inputs  GE-D1-liouville (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-angle (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- External obligations  none
- API  16, 12, 21, 15, 23, 48, 47, 46, 40, 43, 44, 13, 17, 18, 19, 20, 22

## GE-D2-wave: Analytic wavefront convention

**statement-specified · v1 · statement**

Use nonzero cotangent directions, the negative Fourier phase and the bounded local sequence convention of SW B.2.

- Source  §2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:254-259 · paper/sections/02-preliminaries.tex:249-258
- Statement inputs  none
- Direct freeze blockers  none
- Proof inputs  none
- External obligations  none
- API  2, 41, 42, 1, 3

## GE-L2.6: Lemma 2.6 · Positive Fourier modes

**statement-specified · v1 · waiting**

Let $u\in\mathcal D'(S_gM)$ be real with $Xu=0$, $u_0=1$ and $u_1=0$.
Set
$$
 F=1+2\sum_{k\ge1}u_k.
$$
Then $\Re F=u$, $XF=0$, $F_0=1$ and $F_1=0$.
In particular, the hypotheses hold for $u=\mu$ whenever
$\mu\in\mathcal P_g$.

- Source  §2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:167-176 · overleaf/sections/02-preliminaries.tex:178-220 · paper/sections/02-preliminaries.tex:106-137
- Statement inputs  GE-D2-mode (statement-specified, fourier), GE-D1-admissible (accepted, geometry)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-S2-low, GE-S2-Szego
- External obligations  GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-specified, literature)
- API  31, 32, 45, 40, 43, 44, 15, 12, 13, 16, 17, 18, 19, 20, 21, 22, 23, 26, 27
- Node note  [note] Overleaf uses u for the original real distribution. The reference uses u for the strictly positive part and F=1+2u. The strict theorem also takes PSU invariance.

## GE-L2.7: Lemma 2.7 · Radial Herglotz formula

**statement-specified · v1 · waiting**

Let $\mu\in\mathcal P_g$ and use the Overleaf §2 convention $u=\mu$ and
$$F=1+2\sum_{k\ge1}u_k.$$
The reference edition calls the positive sum alone $u$ and writes $F=1+2u$.
In a local oriented orthonormal frame, for almost every $y$ and
$0<r<1$ the Abel means of $F$ are
$$
 F_r(y,\theta)
 =1+2\sum_{k\ge1}r^ka_k(y)e^{ik\theta}
 =\int_{S_yM}\frac{1+r e^{i(\theta-\phi)}}{1-r e^{i(\theta-\phi)}}
       \,d\mu_y(\phi).
$$
As $r\uparrow1$, $F_r\to F$ in $\mathcal D'(S_gM)$.
If an open arc $J$ satisfies $\mu_y(J)=0$ for almost every $y$
in a base chart, then on each compact subarc $J'\Subset J$ the
kernel and each of its $\theta$-derivatives converge to their values
at $r=1$ uniformly for $\theta\in J'$ and $\phi\notin J$.

- Source  §2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:222-237 · paper/sections/03-conjugate-points.tex:22-39
- Statement inputs  GE-D2-mode (statement-specified, fourier), GE-D1-admissible (accepted, geometry)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-S2-abel, GE-S2-gap
- External obligations  none
- API  45, 10, 11, 40, 43, 44, 15, 12, 13, 16, 17, 18, 19, 20, 21, 22, 23, 26, 27
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  The reference kernel formula is paper/sections/03-conjugate-points.tex:24–30. The earlier label refers only to the definition of F.

## GE-L2.9: Lemma 2.9 · Analytic wavefront set

**statement-specified · v1 · waiting**

Let $u$ be a distribution on a real-analytic manifold $Z$.
In analytic coordinates, $(x_0,\xi_0)$ with $\xi_0\ne0$ lies outside
$\mathrm{WF}_A(u)$ if and only if there is a bounded sequence $(u_N)$ in
the space $\mathcal E'$ of compactly supported distributions in the
chart, agreeing with $u$ on a fixed neighborhood of $x_0$, such that
on an open cone about $\xi_0$
$$
 |\xi|^N|\widehat u_N(\xi)|\le C\bigl(C(N+1)\bigr)^N
 \qquad(N\ge1)
$$
for a constant $C$ independent of $N$ and $\xi$
\cite[Proposition B.2]{SW}.

- Source  §2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:260-284 · paper/sections/02-preliminaries.tex:249-258
- Statement inputs  GE-D2-wave (statement-specified, fourier)
- Direct freeze blockers  GE-D2-wave
- Proof inputs  GE-S2-WF-local, GE-S2-WF-map, GE-X-swCriterion, GE-X-swOperator
- External obligations  GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature)
- API  41, 42, 1, 2, 3
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  The general operator clause depends on the external operator rule. The transport specialization alone does not prove it.

## GE-S2-Fourier: Raising and lowering transport

**statement-specified · v1 · waiting**

With η±=(X∓iH)/2, η± maps degree k to k±1 and (Xu)ₖ=η₊uₖ₋₁+η₋uₖ₊₁ for every integer k. Test the bracket identity against single modes.

- Source  §2 eq:fourier (overleaf/sections/02-preliminaries.tex:158) · overleaf/sections/02-preliminaries.tex:146-165 · paper/sections/02-preliminaries.tex:89-100
- Statement inputs  GE-D2-mode (statement-specified, fourier), GE-D1-flow (accepted, geometry)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-S2-frame, GE-X-blpSmoothProjection, GE-X-blpExpansion
- External obligations  GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature)
- API  47, 40, 43, 44, 15, 12, 13, 16, 17, 18, 19, 20, 21, 22, 23
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  The displayed projection identity is the general interface. The positive-mode Szegő argument remains a separate specialization.

## GE-S2-Szego: Reconstruction and invariant positive part

**statement-specified · v1 · waiting**

A real invariant u with modes 1 and 0 in degrees 0 and 1 respectively admits F=1+2Σₖ₊uₖ with Re F=u, XF=0 and the same low modes. Use u₋₁=0 and the invariant constant term.

- Source  §2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:205-220 · paper/sections/02-preliminaries.tex:118-134
- Statement inputs  GE-D2-mode (statement-specified, fourier), GE-D1-liouville (accepted, geometry)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-S2-Fourier, GE-X-blpSmoothProjection, GE-X-blpExpansion, GE-X-liouville
- External obligations  GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-specified, literature)
- API  31, 33, 34, 48, 40, 43, 44, 15, 12, 13, 16, 17, 18, 19, 20, 21, 22, 23

## GE-S2-WF-X: Transport characteristic set

**statement-specified · v1 · waiting**

For the homogeneous analytic vector field equation Xu=0, each analytic wavefront covector annihilates X.

- Source  §2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:281-284 · paper/sections/02-preliminaries.tex:253-257 · paper/sections/03-conjugate-points.tex:144-147
- Statement inputs  GE-D2-wave (statement-specified, fourier), GE-D1-flow (accepted, geometry)
- Direct freeze blockers  GE-D2-wave
- Proof inputs  none
- External obligations  none
- API  7, 8, 47, 41, 42, 1, 2, 3

## GE-S2-WF-local: Local cutoff criterion and analytic regularity

**statement-specified · v1 · waiting**

Use a bounded compact-distribution sequence equal to u on a common neighborhood and one cone estimate with C independent of N and ξ. Absence of wavefront above an open set implies analyticity there.

- Source  §2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:260-277 · paper/sections/02-preliminaries.tex:249-258
- Statement inputs  GE-D2-wave (statement-specified, fourier)
- Direct freeze blockers  GE-D2-wave
- Proof inputs  none
- External obligations  none
- API  4, 6, 41, 42, 1, 2, 3

## GE-S2-WF-map: Analytic pullback covariance

**statement-specified · v1 · waiting**

A local analytic diffeomorphism carries analytic wavefront by the transpose differential at corresponding basepoints. Apply the inverse for equality.

- Source  §2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:276-281 · paper/sections/02-preliminaries.tex:249-256
- Statement inputs  GE-D2-wave (statement-specified, fourier)
- Direct freeze blockers  GE-D2-wave
- Proof inputs  none
- External obligations  none
- API  5, 41, 42, 1, 2, 3

## GE-S2-abel: Abel integral and limit

**statement-specified · v1 · waiting**

For each probability conditional and 0<r<1 sum the geometric series under the integral. Rapid decay on tests yields distributional convergence as r tends up to one.

- Source  §2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:222-233 · paper/sections/03-conjugate-points.tex:22-32
- Statement inputs  GE-D2-mode (statement-specified, fourier), GE-D1-admissible (accepted, geometry)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-S2-disint
- External obligations  none
- API  35, 36, 37, 38, 45, 10, 11, 40, 43, 44, 15, 12, 13, 16, 17, 18, 19, 20, 21, 22, 23, 26, 27

## GE-S2-gap: Kernel convergence away from the pole

**statement-specified · v1 · waiting**

For J′ compactly inside J all angular derivatives converge uniformly on J′ times the complement of J by compact separation from the pole.

- Source  §2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:233-237 · paper/sections/03-conjugate-points.tex:32-39
- Statement inputs  GE-D2-mode (statement-specified, fourier)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  none
- External obligations  none
- API  10, 11, 9, 39, 40, 43, 44, 15, 12, 13, 16, 17, 18, 19, 20, 21, 22, 23
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  None at statement level. The proof obligations above remain.

## GE-S2-low: Low modes of admissible measures

**statement-specified · v1 · waiting**

Conditional probabilities have zeroth coefficient one, all coefficients bounded by one and all odd ones zero. The associated distribution is real and invariant.

- Source  §2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:178-204 · paper/sections/02-preliminaries.tex:106-123 · paper/sections/01-introduction.tex:114-117
- Statement inputs  GE-D1-admissible (accepted, geometry), GE-D2-mode (statement-specified, fourier)
- Direct freeze blockers  GE-D2-mode
- Proof inputs  GE-S2-disint, GE-X-blpSmoothProjection, GE-S2-generator
- External obligations  GE-X-blpSmoothProjection (statement-specified, literature)
- API  28, 29, 30, 14, 45, 26, 27, 40, 43, 44, 15, 12, 13, 16, 17, 18, 19, 20, 21, 22, 23

## Declaration index

1. `GrassmannianEquidistribution.Microlocal.UniformlySupported` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean:30`
2. `GrassmannianEquidistribution.Microlocal.IsAnalyticDirection` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean:57`
3. `GrassmannianEquidistribution.Microlocal.chartAnalyticWaveFrontSet` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean:67`
4. `GrassmannianEquidistribution.Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:41`
5. `GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:74`
6. `GrassmannianEquidistribution.Microlocal.hasAnalyticRepresentative_of_no_waveFront` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean:39`
7. `GrassmannianEquidistribution.Microlocal.inner_eq_zero_of_analytic_vector_field` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean:159`
8. `GrassmannianEquidistribution.Microlocal.SolvesAnalyticTransport.characteristic` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean:181`
9. `GrassmannianEquidistribution.weak_boundary_on_gap` — `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Gap.lean:75`
10. `GrassmannianEquidistribution.radialHerglotz` — `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Herglotz.lean:27`
11. `GrassmannianEquidistribution.herglotz_integral` — `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Herglotz.lean:85`
12. `GrassmannianEquidistribution.Surface.IsDistribution` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:52`
13. `GrassmannianEquidistribution.Surface.pairing` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:84`
14. `GrassmannianEquidistribution.SmoothMetric.modeDensity_bound` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/ModeDensity.lean:39`
15. `GrassmannianEquidistribution.Surface.dualMode` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:41`
16. `GrassmannianEquidistribution.Surface.HasMode` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:42`
17. `GrassmannianEquidistribution.Surface.IsSzego` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:46`
18. `GrassmannianEquidistribution.Surface.verticalDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:51`
19. `GrassmannianEquidistribution.Surface.flowDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:56`
20. `GrassmannianEquidistribution.Surface.horizontalDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:60`
21. `GrassmannianEquidistribution.Surface.WeakFirstIntegral` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:64`
22. `GrassmannianEquidistribution.Surface.RepresentsOn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:73`
23. `GrassmannianEquidistribution.Surface.singularSupport` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:78`
24. `GrassmannianEquidistribution.SmoothMetric.Sphere` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37`
25. `GrassmannianEquidistribution.SmoothMetric.flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104`
26. `GrassmannianEquidistribution.SmoothMetric.liouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40`
27. `GrassmannianEquidistribution.SmoothMetric.admissible` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:44`
28. `GrassmannianEquidistribution.SmoothMetric.zero_admissible` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:67`
29. `GrassmannianEquidistribution.SmoothMetric.odd_admissible` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:75`
30. `GrassmannianEquidistribution.SmoothMetric.firstIntegral_admissible` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean:94`
31. `GrassmannianEquidistribution.SmoothMetric.positive_modes` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Proof.lean:38`
32. `GrassmannianEquidistribution.SmoothMetric.positive_admissible` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Series.lean:34`
33. `GrassmannianEquidistribution.Surface.negative_first_zero` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Szego.lean:51`
34. `GrassmannianEquidistribution.Surface.IsSzego.reconstruct` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Szego.lean:79`
35. `GrassmannianEquidistribution.angular_abel_eq` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:67`
36. `GrassmannianEquidistribution.angular_abel_pairing` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:76`
37. `GrassmannianEquidistribution.angular_abel_limit` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:103`
38. `GrassmannianEquidistribution.Surface.angular_abel_limit` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:68`
39. `GrassmannianEquidistribution.Surface.pairing_on_gap` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:99`
40. `TauCeti.Manifold.Orientation` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Orientation/Basic.lean:41`
41. `Distribution` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Distribution/Distribution.lean:168`
42. `TestFunction` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Distribution/TestFunction.lean:67`
43. `AddCircle.fourier` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:123`
44. `AddCircle.fourierCoeff` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:301`
45. `GrassmannianYangyang.admissible` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Admissible.lean:22`
46. `GrassmannianYangyang.angularLaw` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AngularLaw.lean:17`
47. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`
48. `GrassmannianYangyang.liouville` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean:19`

## Source lines

### `overleaf/sections/02-preliminaries.tex:141-165`

~~~tex
Assume that $M$ is oriented. We view measures as scalar distributions
relative to $\LiouvilleProb{g}$, so that $\LiouvilleProb{g}$ itself
is represented by $1$. In this convention $X\mu=0$ expresses
flow invariance~\eqref{eq:flow-invariance}.

Write $\Omega_k=\ker(V-ik)$ in $\mathcal D'(S_gM)$ and denote the
$k$th mode of $u$ by $u_k\in\Omega_k$. In a local oriented
orthonormal frame, $u_k(y,\theta)=a_k(y)e^{ik\theta}$, where for
smooth $u$
\[
 a_k(y)=\int_0^{2\pi}u(y,\theta)e^{-ik\theta}\,\frac{d\theta}{2\pi}.
\]
The coefficient depends on the frame, but $u_k$ is global. We use
the distributional Fourier expansion of \cite[Section~2.1.2]{BLP}.
For the bilinear pairing with smooth tests, the projection onto
positive modes is dual to the projection onto negative modes.
The raising and lowering operators $\eta_\pm=(X\mp iH)/2$ satisfy
\begin{equation}\label{eq:fourier}
 \begin{gathered}
 X=\eta_++\eta_-,\qquad
 \eta_\pm:\Omega_k\longrightarrow\Omega_{k\pm1},\\
 (Xu)_k=\eta_+u_{k-1}+\eta_-u_{k+1}\qquad(k\in\mathbb Z).
 \end{gathered}
\end{equation}
% INSERT HERE — Fourier decomposition and transport.
~~~

### `overleaf/sections/02-preliminaries.tex:167-176`

~~~tex
\begin{lemma}[Positive Fourier modes]\label{lem:positive-modes}
Let $u\in\mathcal D'(S_gM)$ be real with $Xu=0$, $u_0=1$ and $u_1=0$.
Set
\begin{equation}\label{eq:positive-modes}
 F=1+2\sum_{k\ge1}u_k.
\end{equation}
Then $\Re F=u$, $XF=0$, $F_0=1$ and $F_1=0$.
In particular, the hypotheses hold for $u=\mu$ whenever
$\mu\in\mathcal P_g$.
\end{lemma}
~~~

### `overleaf/sections/02-preliminaries.tex:178-220`

~~~tex
\begin{proof}
First take $\mu\in\mathcal P_g$ and use the conditional probabilities
in~\eqref{eq:disintegration}. All coefficient identities below hold
for almost every $y$.
In local angular coordinates, define the fiberwise
Fourier coefficients of $\mu$ by
\[
    a_k(y):=\int_{S_yM}e^{-ik\theta}\,d\mu_y(\theta),
    \qquad k\in\mathbb Z.
\]
Thus $\mu_k(y,\theta)=a_k(y)e^{ik\theta}$ for almost every $y$.
Since $\mu_y$ is a probability measure, we have
\[
    a_0(y)=1,\qquad |a_k(y)|\leq 1.
\]
Moreover, by reversal invariance
\eqref{eq:reversal-invariance},
\[
    a_k(y)=(-1)^k a_k(y),
\]
and hence all odd Fourier coefficients vanish. In this case the
complex-valued distribution in~\eqref{eq:positive-modes} is given by
\[
    F(y,\theta)=1+2\sum_{j=1}^{\infty}
    a_{2j}(y)e^{2ij\theta}.
\]
The series converges in the sense of distributions
since the coefficients $a_{2j}$ are uniformly bounded
and the Fourier coefficients of smooth test functions
decay rapidly.
By geodesic flow invariance~\eqref{eq:flow-invariance}, $X\mu=0$.

Now let $u$ be any real distribution satisfying the hypotheses.
Then $u_{-k}=\overline{u_k}$, so in particular $u_{-1}=0$. We have
\[
 u=\Re F=\tfrac12(F+\overline F),\qquad
 0=2Xu=XF+X\overline F.
\]
Since $F_0=1$ and $F_1=0$, it follows from~\eqref{eq:fourier} that
the distribution $XF$ has only strictly positive Fourier modes,
whereas $X\overline F$ has only strictly negative Fourier modes.
By uniqueness of the Fourier decomposition, $XF=0$.
\end{proof}
~~~

### `overleaf/sections/02-preliminaries.tex:222-237`

~~~tex
\begin{lemma}[Radial Herglotz formula]\label{lem:herglotz}
Let $\mu\in\mathcal P_g$ and take $u=\mu$ in~\eqref{eq:positive-modes}.
In a local oriented orthonormal frame, for almost every $y$ and
$0<r<1$ the Abel means of $F$ are
\begin{equation}\label{eq:herglotz}
 F_r(y,\theta)
 =1+2\sum_{k\ge1}r^ka_k(y)e^{ik\theta}
 =\int_{S_yM}\frac{1+r e^{i(\theta-\phi)}}{1-r e^{i(\theta-\phi)}}
       \,d\mu_y(\phi).
\end{equation}
As $r\uparrow1$, $F_r\to F$ in $\mathcal D'(S_gM)$.
If an open arc $J$ satisfies $\mu_y(J)=0$ for almost every $y$
in a base chart, then on each compact subarc $J'\Subset J$ the
kernel and each of its $\theta$-derivatives converge to their values
at $r=1$ uniformly for $\theta\in J'$ and $\phi\notin J$.
\end{lemma}
~~~

### `overleaf/sections/02-preliminaries.tex:242-243`

~~~tex
The singular support $\singsupp u$ of a distribution $u$ is the
complement of the largest open set on which $u$ is smooth.
~~~

### `overleaf/sections/02-preliminaries.tex:254-284`

~~~tex
For a real-analytic metric $g$ and $u\in\mathcal D'(S_gM)$,
$\WF_A(u)$ denotes the analytic wavefront set of $u$ in the sense
of H\"ormander
\cite[Sections~8.4--8.6]{Hormander}. We use the Fourier phase
$e^{-i(x\cdot\xi_x+\theta\xi_\theta)}$ in local angular coordinates.

\begin{lemma}[Analytic wavefront set]\label{lem:analytic-wavefront}
Let $u$ be a distribution on a real-analytic manifold $Z$.
In analytic coordinates, $(x_0,\xi_0)$ with $\xi_0\ne0$ lies outside
$\WF_A(u)$ if and only if there is a bounded sequence $(u_N)$ in
the space $\mathcal E'$ of compactly supported distributions in the
chart, agreeing with $u$ on a fixed neighborhood of $x_0$, such that
on an open cone about $\xi_0$
\begin{equation}\label{eq:analytic-cutoff}
 |\xi|^N|\widehat u_N(\xi)|\le C\bigl(C(N+1)\bigr)^N
 \qquad(N\ge1)
\end{equation}
for a constant $C$ independent of $N$ and $\xi$
\cite[Proposition~B.2]{SW}.

If $\WF_A(u)$ has no covectors over an open set, then $u$
is analytic there. For an analytic
diffeomorphism $f:Z'\to Z$ one has
\[
 \WF_A(f^*u)=
 \{(x,(D_x f)^*\xi):(f(x),\xi)\in\WF_A(u)\}.
\]
If $Pu=0$ for a linear differential operator with analytic coefficients,
then $\WF_A(u)$ lies in the zero set of the principal symbol of $P$
\cite[Section~2.3 and Appendix~C]{SW}.
\end{lemma}
~~~

### `paper/sections/01-introduction.tex:114-117`

~~~tex
uses reversal symmetry, automatic for the measures associated with
tangent lines. It makes the first angular Fourier mode vanish, a
property we use in the transport equation. We make no ergodicity
assumption.
~~~

### `paper/sections/02-preliminaries.tex:89-104`

~~~tex
Write $\Omega_k=\ker(V-ik)$ for the space of $k$th fiber modes
on $S_gM$, equivalently the sections of the corresponding complex
line bundle over $M$. For $\eta_\pm=(X\mp iH)/2$ and the Fourier
components $u_k$ of a distribution $u$, one has
\begin{equation}\label{eq:fourier}
 X=\eta_++\eta_-,\quad
 \eta_\pm:\Omega_k\longrightarrow\Omega_{k\pm1},\quad
 Xu=0\ \Longleftrightarrow\
 \eta_+u_{k-1}+\eta_-u_{k+1}=0\quad(k\in\mathbb Z).
\end{equation}
Indeed, $[V,\eta_\pm]=\pm i\eta_\pm$ gives the mapping property,
and the mode equations follow by testing against single modes.
We use the regularity theorem of Bohr, Lefeuvre and Paternain
\cite[Corollary~4.2]{BLP}. If $Xu=0$ and $u_0,u_1$ are smooth, then
the singular support of $u$ is invariant and consists of geodesics
without conjugate points.
~~~

### `paper/sections/02-preliminaries.tex:106-137`

~~~tex
For $\mu\in\mathcal P_g$ disintegrate over normalized area.
Use a local oriented orthonormal frame to write
\begin{equation}\label{eq:disintegration}
 d\mu=\frac{dA_g(x)}{A_g}\,d\mu_x(\theta),
 \qquad a_k(x)=\int e^{-ik\theta}\,d\mu_x(\theta).
\end{equation}
The conditional measures are probabilities almost everywhere.
Regard $\mu$ as a scalar distribution relative to the invariant
density $m_g$. Thus $X\mu=0$ and its $k$th mode is locally
$\mu_k=a_k(x)e^{ik\theta}$. A change of frame changes the coefficient
by the phase compensating the change of angle. We have
$|a_k|\le1$, $\mu_0=1$, and $\mu_k=0$ for odd $k$ by reversal.
The positive modes of $\mu-m_g$ define the distribution
\begin{equation}\label{eq:positive-modes}
 u=\sum_{k\ge1}a_k(x)e^{ik\theta}
   =\sum_{j\ge1}a_{2j}(x)e^{2ij\theta},
\end{equation}
since the Fourier coefficients of a smooth test decay rapidly.
For modes $k\ge2$ the equations for $Xu$ are those for $X\mu$.
At the two endpoints they read
\[
 (Xu)_1=\eta_-\mu_2=-\eta_+\mu_0=-\eta_+1=0,
 \qquad (Xu)_0=\eta_-\mu_1=0 .
\]
All negative modes vanish as well. Thus $Xu=0$, and
\begin{equation}\label{eq:herglotz}
 F=1+2u
\end{equation}
is invariant. This positive-frequency construction also appears in
Han \cite[Section~2.3]{Han}. The Herglotz integral for $F$ will turn
a gap in the support of $\mu$ into a sign condition on the angular
derivative of $\operatorname{Im} F$.
~~~

### `paper/sections/02-preliminaries.tex:249-258`

~~~tex
For the analytic part of the argument we use the analytic wavefront
set $\WF_A$ in the sense of H\"ormander
\cite[Sections~8.4--8.6]{Hormander}. We recall the following facts
from Strohmaier and Witten \cite[Section~2.3 and Appendix~C]{SW}.
The analytic wavefront set transforms covariantly under analytic
diffeomorphisms. For a distribution solving a homogeneous linear
differential equation with analytic coefficients it lies in the
characteristic set of the operator. Its absence over an open set
implies analyticity there. We use the bounded-sequence criterion
of \cite[Proposition~B.2]{SW} and the following consequence of
~~~

### `paper/sections/03-conjugate-points.tex:22-39`

~~~tex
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
~~~

### `paper/sections/03-conjugate-points.tex:144-147`

~~~tex
Analytic elliptic regularity for $X$ gives
$\WF_A(u)\subset\{\xi(X)=0\}$. Since each $\varphi_t^g$ is an
analytic diffeomorphism and $(\varphi_t^g)^*u=u$, covariance makes
$\WF_A(u)$ invariant under cotangent transport. For
~~~

## Action and ownership

The Fourier lead can prepare GE-D2-mode and GE-D2-wave independently. Check the transpose sign and bounded sequence convention before submitting both to the coordinator for review and freeze. The coordinator assigns the BLP and SW obligations identified below the individual statements. The frame input belongs to Jacobi.