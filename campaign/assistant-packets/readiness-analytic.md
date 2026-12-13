# Analytic readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Blueprint snapshot at `6e6aa0d148b38060cd09274be4d306209064c4fa`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. The live checker queue was compared with the committed node metadata. This packet covers the whole package, including later dependent nodes. Ready entries show the checker stage, including sketch or proof work on frozen statements. Review and formal freeze remain separate.

**Ready (1/12)**  GE-S3-factor

**Package blockers reported by checker**  GE-D2-KS, GE-D2-mode, GE-D2-return, GE-D2-wave, GE-L2.5, GE-L2.6, GE-L2.9, GE-S2-WF-X, GE-S2-WF-local, GE-S2-liouville, GE-T2.10, GE-X-abbondandoloMajer, GE-X-symplecticReturn

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

GE-S3-factor is a local real-analytic claim with complex values. In the strict graph theorem the hypothesis uses frequent punctured points of the graph in the closure of the off-graph level set. For the axis take the zero graph. The transverse arcs must supply that closure condition. No Tau Ceti germ theorem was verified. The other statements distinguish cone exclusion from strict positivity after transport.

The cross-package line includes both statement and proof inputs at frozen or later status. A frozen proof input can still lack a proof. Strict adaptations are leads for comparison. The declaration index also includes existing frozen targets where located.

Shared API for the package  38, 56, 57

## GE-S3-factor: Analytic germ vanishes at accumulating crossings

**statement-specified · v1 · statement**

An analytic function vanishing on y=0 and on arcs crossing that axis transversely at distinct points tending to zero has zero germ. Divide by the least power of y and apply one-variable uniqueness to the remaining restriction.

- Source  §3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:181-193
- Statement inputs  none
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  none
- External obligations  none
- API  2, 1

## GE-P3.4: Proposition 3.4 · Analytic rigidity

**statement-specified · v1 · off queue**

Let $g$ be a real-analytic metric on a closed connected oriented
surface. Suppose its geodesic flow has a hyperbolic periodic orbit
$\Gamma$ admitting a negative compactly supported index variation
and a transverse homoclinic. Then $\mathcal P_g=\{\mathfrak{m}_{g}\}$.

- Source  §3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · overleaf/sections/03-conjugate-points.tex:93-98 · paper/sections/03-conjugate-points.tex:159-164 · paper/sections/03-conjugate-points.tex:166-199
- Statement inputs  GE-D2-index (statement-frozen, jacobi), GE-D2-KS (statement-specified, dynamics), GE-D1-admissible (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D2-KS
- Proof inputs  GE-S3-saturate (statement-specified, analytic), GE-S3-transverse (statement-specified, analytic), GE-S3-factor (statement-specified, analytic), GE-S3-continue (statement-specified, analytic), GE-S2-liouville (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D2-index in jacobi, GE-D1-admissible in geometry, GE-D1-liouville in geometry, GE-D1-metric in geometry
- External obligations  GE-T2.10 (statement-specified, literature), GE-X-abbondandoloMajer (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  52, 64, 60, 62, 63, 39, 40, 21, 19, 20, 41, 42

## GE-S3-cut: Angular cutoffs

**statement-specified · v1 · off queue**

Localize with a fixed base cutoff and angular cutoffs ψ_N supported in a common compact interval, equal to one on a common neighborhood, uniformly bounded through order two and with derivative N+2 bounded by C(CN)^N, independent of N≥1.

- Source  §3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:105-118
- Statement inputs  GE-D2-wave (statement-specified, fourier)
- Direct freeze blockers  GE-D2-wave
- Proof inputs  none
- Frozen or accepted elsewhere  none
- External obligations  none
- API  9, 5, 7, 8

## GE-S3-transverse: Accumulating transverse returns

**statement-specified · v1 · off queue**

The forward homoclinic tail gives distinct crossings of the stable graph by global unstable arcs converging to the saddle, including the case of negative multipliers.

- Source  §3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:186-192
- Statement inputs  GE-D2-KS (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-KS
- Proof inputs  GE-S3-stable (statement-specified, analytic)
- Frozen or accepted elsewhere  none
- External obligations  GE-X-abbondandoloMajer (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  11, 53, 4, 21, 19, 20

## GE-L3.3: Lemma 3.3 · One-sided analytic wavefront

**statement-specified · v1 · off queue**

Let $g$ be a real-analytic metric on a closed oriented surface.
Suppose that $Xu=0$ and that in every local oriented analytic
angular chart
$$
 u(x,\theta)=\sum_{k\ge1}a_k(x)e^{ik\theta},
 \qquad \sup_{k\ge1}\|a_k\|_{L^\infty(K)}<\infty
$$
for each compact subset $K$ of the base chart. Then
$$
 \mathrm{WF}_A(u)\subseteq
 \bigl\{((x,v),\xi)\in T^*(S_gM)\setminus 0 :
   \xi(X_{(x,v)})=0,\ \xi(V_{(x,v)})>0\bigr\}.
$$
Moreover, $u$ is analytic near every $(x,v)\in S_gM$ for which
$\gamma_{x,v}$ admits a negative compactly supported index variation.

- Source  §3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · overleaf/sections/03-conjugate-points.tex:74-90 · paper/sections/03-conjugate-points.tex:84-103 · paper/sections/03-conjugate-points.tex:105-157
- Statement inputs  GE-D2-wave (statement-specified, fourier), GE-D2-mode (statement-specified, fourier), GE-D2-index (statement-frozen, jacobi)
- Direct freeze blockers  GE-D2-wave, GE-D2-mode
- Proof inputs  GE-S3-positive (statement-specified, analytic), GE-S3-clear (statement-specified, analytic)
- Frozen or accepted elsewhere  GE-D2-index in jacobi
- External obligations  GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature)
- API  12, 64, 7, 8, 55, 58, 59, 29, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37, 39, 40
- Node note  [note] The proof uses the transport specialization of Lemma 2.9 and the strict square identity. It does not require a general analytic PDE theorem.

## GE-S3-clear: Analyticity over negative directions

**statement-specified · v1 · off queue**

Over a direction with a negative test the positive solution would violate the square identity. Closed conicity and compactness of the unit cosphere give absence over a neighborhood and an analytic representative.

- Source  §3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:153-156
- Statement inputs  GE-D2-wave (statement-specified, fourier), GE-D2-index (statement-frozen, jacobi), GE-D2-mode (statement-specified, fourier)
- Direct freeze blockers  GE-D2-wave, GE-D2-mode
- Proof inputs  GE-S3-positive (statement-specified, analytic), GE-S2-square (statement-frozen, jacobi), GE-S2-WF-local (statement-specified, fourier)
- Frozen or accepted elsewhere  GE-D2-index in jacobi, GE-S2-square in jacobi
- External obligations  GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature)
- API  17, 14, 18, 64, 65, 3, 7, 8, 39, 40, 55, 58, 59, 29, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37

## GE-S3-cone: Negative cone exclusion

**statement-specified · v1 · off queue**

For the positive local expansion with uniformly bounded coefficients on compacts, the localized sequence is bounded by a fixed C² seminorm. In ξθ≤−c‖ξ‖ the Fourier transform is bounded by C(CN)^N(1+‖ξ‖)^(-N), with C depending on chart, coefficient bound and c>0.

- Source  §3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:120-142
- Statement inputs  GE-D2-wave (statement-specified, fourier), GE-D2-mode (statement-specified, fourier)
- Direct freeze blockers  GE-D2-wave, GE-D2-mode
- Proof inputs  GE-S3-cut (statement-specified, analytic), GE-S2-WF-local (statement-specified, fourier)
- Frozen or accepted elsewhere  none
- External obligations  none
- API  10, 6, 5, 7, 8, 55, 58, 59, 29, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37

## GE-S3-continue: Global continuation and recovery of the measure

**statement-specified · v1 · off queue**

If the positive part equals a constant on an open flow box, subtract it on the connected analytic unit bundle. The wavefront contains no opposite pair, hence the difference vanishes globally. The zeroth mode and conjugation determine μ.

- Source  §3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:194-198
- Statement inputs  GE-D2-wave (statement-specified, fourier), GE-D2-mode (statement-specified, fourier), GE-D1-admissible (accepted, geometry), GE-D1-liouville (accepted, geometry)
- Direct freeze blockers  GE-D2-wave, GE-D2-mode
- Proof inputs  GE-S3-realize (statement-specified, analytic), GE-T2.10 (statement-specified, literature)
- Frozen or accepted elsewhere  GE-D1-admissible in geometry, GE-D1-liouville in geometry
- External obligations  GE-T2.10 (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature)
- API  45, 48, 50, 60, 62, 4, 7, 8, 55, 58, 59, 29, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37, 41, 42

## GE-S3-positive: Strict positivity after transport

**statement-specified · v1 · off queue**

Analytic transport invariance gives ξ(X)=0 and j(t)=ξₜ(V)≥0 for all t. A zero forces j′=0 there, impossible for a nonzero characteristic covector.

- Source  §3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · paper/sections/03-conjugate-points.tex:144-151
- Statement inputs  GE-D2-wave (statement-specified, fourier), GE-D1-flow (accepted, geometry), GE-D2-mode (statement-specified, fourier)
- Direct freeze blockers  GE-D2-wave, GE-D2-mode
- Proof inputs  GE-S3-cone (statement-specified, analytic), GE-L2.9 (statement-specified, fourier), GE-S2-WF-X (statement-specified, fourier), GE-L2.5 (statement-specified, jacobi)
- Frozen or accepted elsewhere  GE-D1-flow in geometry
- External obligations  GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature)
- API  15, 13, 16, 61, 3, 7, 8, 55, 58, 59, 29, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37

## GE-S3-realize: Realize the positive spectrum on the analytic bundle

**statement-specified · v1 · off queue**

Take the strictly positive part of μ−m_g. In analytic angular charts its mode densities are uniformly bounded, and weak transport gives the analytic wavefront bound and regularity near the marked orbit.

- Source  §3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:167-170 · paper/sections/02-preliminaries.tex:106-134
- Statement inputs  GE-D1-admissible (accepted, geometry), GE-D2-wave (statement-specified, fourier), GE-D2-mode (statement-specified, fourier), GE-D2-index (statement-frozen, jacobi)
- Direct freeze blockers  GE-D2-wave, GE-D2-mode
- Proof inputs  GE-L2.6 (statement-specified, fourier), GE-L3.3 (statement-specified, analytic)
- Frozen or accepted elsewhere  GE-D1-admissible in geometry, GE-D2-index in jacobi
- External obligations  GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature)
- API  51, 44, 60, 64, 41, 42, 7, 8, 55, 58, 59, 29, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37, 39, 40

## GE-S3-saturate: Constancy on weak manifolds

**statement-specified · v1 · off queue**

Analyticity propagates along flow saturation. The invariant representative equals its orbit value c on both weak manifolds by convergence in the two time directions.

- Source  §3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:168-174
- Statement inputs  GE-D2-KS (statement-specified, dynamics), GE-D2-wave (statement-specified, fourier)
- Direct freeze blockers  GE-D2-KS, GE-D2-wave
- Proof inputs  GE-S3-realize (statement-specified, analytic)
- Frozen or accepted elsewhere  none
- External obligations  GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature)
- API  47, 46, 4, 21, 19, 20, 7, 8

## GE-S3-stable: Analytic stable germ

**statement-specified · v1 · off queue**

At the hyperbolic orbit pass to a regular analytic section with saddle return and straighten its analytic stable curve.

- Source  §3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:176-181
- Statement inputs  GE-D2-return (statement-specified, dynamics), GE-D2-KS (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-return, GE-D2-KS
- Proof inputs  GE-X-abbondandoloMajer (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- Frozen or accepted elsewhere  none
- External obligations  GE-X-abbondandoloMajer (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  49, 43, 22, 23, 24, 25, 26, 54, 21, 19, 20

## Declaration index

1. `GrassmannianEquidistribution.analytic_constant_at_graph` — `formalization/GrassmannianEquidistribution/Analysis/Analytic/GraphCrossings.lean:16`
2. `GrassmannianEquidistribution.analytic_constant_at_crossings` — `formalization/GrassmannianEquidistribution/Analysis/Analytic/TransverseZeros.lean:112`
3. `GrassmannianEquidistribution.Microlocal.SolvesAnalyticTransport` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/AnalyticTransport.lean:22`
4. `GrassmannianEquidistribution.Microlocal.analyticValue` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/AnalyticValue.lean:21`
5. `GrassmannianEquidistribution.Microlocal.CutoffSequence` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/TestFunction/CutoffSequence.lean:23`
6. `GrassmannianEquidistribution.Microlocal.HasPositiveAngularExpansion.nonneg_of_mem_chartAnalyticWaveFrontSet` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Angular.lean:23`
7. `GrassmannianEquidistribution.Microlocal.IsAnalyticDirection` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean:57`
8. `GrassmannianEquidistribution.Microlocal.chartAnalyticWaveFrontSet` — `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean:67`
9. `GrassmannianEquidistribution.Microlocal.exists_angular_cutoffs` — `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Cutoff.lean:129`
10. `GrassmannianEquidistribution.Microlocal.analytic_estimate_of_positive_modes` — `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/PositiveModes.lean:76`
11. `GrassmannianEquidistribution.FlowCoordinates.frequent_marks` — `formalization/GrassmannianEquidistribution/Dynamics/Flow/HomoclinicReturns.lean:43`
12. `GrassmannianEquidistribution.lemma33` — `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Analytic.lean:38`
13. `GrassmannianEquidistribution.Microlocal.FlowAtlas.waveFront_bound` — `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:42`
14. `GrassmannianEquidistribution.Microlocal.FlowAtlas.analytic_of_negative_index` — `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:47`
15. `GrassmannianEquidistribution.Microlocal.MotionAtlas.analytic_time_maps` — `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:64`
16. `GrassmannianEquidistribution.Microlocal.OrbitCharts.waveFront_bound` — `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:70`
17. `GrassmannianEquidistribution.Microlocal.OrbitCharts.no_waveFront_of_negative_index` — `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:76`
18. `GrassmannianEquidistribution.Microlocal.OrbitCharts.analytic_of_negative_index` — `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:86`
19. `GrassmannianEquidistribution.SmoothMetric.transverse` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:30`
20. `GrassmannianEquidistribution.SmoothMetric.HasTransverseHomoclinic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:33`
21. `GrassmannianEquidistribution.SmoothMetric.KupkaSmale` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:48`
22. `GrassmannianEquidistribution.SmoothMetric.ReturnChart` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:35`
23. `GrassmannianEquidistribution.SmoothMetric.HasMultiplier` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:38`
24. `GrassmannianEquidistribution.SmoothMetric.HyperbolicReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:42`
25. `GrassmannianEquidistribution.SmoothMetric.NondegenerateReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45`
26. `GrassmannianEquidistribution.SmoothMetric.IrrationalElliptic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:47`
27. `GrassmannianEquidistribution.Surface.IsDistribution` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:52`
28. `GrassmannianEquidistribution.Surface.pairing` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:84`
29. `GrassmannianEquidistribution.Surface.dualMode` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:41`
30. `GrassmannianEquidistribution.Surface.HasMode` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:42`
31. `GrassmannianEquidistribution.Surface.IsSzego` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:46`
32. `GrassmannianEquidistribution.Surface.verticalDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:51`
33. `GrassmannianEquidistribution.Surface.flowDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:56`
34. `GrassmannianEquidistribution.Surface.horizontalDerivative` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:60`
35. `GrassmannianEquidistribution.Surface.WeakFirstIntegral` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:64`
36. `GrassmannianEquidistribution.Surface.RepresentsOn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:73`
37. `GrassmannianEquidistribution.Surface.singularSupport` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:78`
38. `GrassmannianEquidistribution.SmoothMetric.IsAnalytic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/AnalyticMetric.lean:25`
39. `GrassmannianEquidistribution.SmoothMetric.normalIndex` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:30`
40. `GrassmannianEquidistribution.SmoothMetric.negativeIndex` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:33`
41. `GrassmannianEquidistribution.SmoothMetric.liouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40`
42. `GrassmannianEquidistribution.SmoothMetric.admissible` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:44`
43. `GrassmannianEquidistribution.stableGraph_of_saddle` — `formalization/GrassmannianEquidistribution/Paper/External/AbbondandoloMajer.lean:61`
44. `GrassmannianEquidistribution.SmoothMetric.analytic_admissible` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Admissible.lean:48`
45. `GrassmannianEquidistribution.constant_of_one_sided_waveFront` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Continuation.lean:24`
46. `GrassmannianEquidistribution.constant_at_homoclinic` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Homoclinic.lean:25`
47. `GrassmannianEquidistribution.Surface.analyticValue_flow` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/InvariantLocus.lean:39`
48. `GrassmannianEquidistribution.probability_eq_of_constant` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/MeasureIdentity.lean:28`
49. `GrassmannianEquidistribution.SmoothMetric.hyperbolic_saddle` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Multipliers.lean:29`
50. `GrassmannianEquidistribution.SmoothMetric.liouville_of_patch` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Patch.lean:42`
51. `GrassmannianEquidistribution.Surface.positiveAngularSpectrum_of_weakLimit` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/PositiveSeries.lean:34`
52. `GrassmannianEquidistribution.SmoothMetric.proposition34` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Proof.lean:40`
53. `GrassmannianEquidistribution.constant_at_transverse` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Transverse.lean:23`
54. `TauCeti.returnDerivative` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Flow/ReturnDerivative.lean:158`
55. `TauCeti.Manifold.Orientation` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Orientation/Basic.lean:41`
56. `AnalyticAt` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Analytic/Basic.lean:110`
57. `Distribution` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Distribution/Distribution.lean:168`
58. `AddCircle.fourier` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:123`
59. `AddCircle.fourierCoeff` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Analysis/Fourier/AddCircle.lean:301`
60. `GrassmannianYangyang.admissible` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Admissible.lean:22`
61. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`
62. `GrassmannianYangyang.liouville` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean:19`
63. `GrassmannianYangyang.SmoothMetric` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16`
64. `GrassmannianYangyang.normalIndex` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean:20`
65. `GrassmannianYangyang.normalIndex_eq_of_positive_jacobi` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiIndex.lean:16`

## Source lines

### `overleaf/sections/03-conjugate-points.tex:74-90`

~~~tex
\begin{lemma}\label{lem:analytic}
Let $g$ be a real-analytic metric on a closed oriented surface.
Suppose that $Xu=0$ and that in every local oriented analytic
angular chart
\[
 u(x,\theta)=\sum_{k\ge1}a_k(x)e^{ik\theta},
 \qquad \sup_{k\ge1}\|a_k\|_{L^\infty(K)}<\infty
\]
for each compact subset $K$ of the base chart. Then
\begin{equation}\label{eq:wavefront}
 \WF_A(u)\subseteq
 \bigl\{((x,v),\xi)\in T^*(S_gM)\setminus 0 :
   \xi(X_{(x,v)})=0,\ \xi(V_{(x,v)})>0\bigr\}.
\end{equation}
Moreover, $u$ is analytic near every $(x,v)\in S_gM$ for which
$\gamma_{x,v}$ admits a negative compactly supported index variation.
\end{lemma}
~~~

### `overleaf/sections/03-conjugate-points.tex:93-98`

~~~tex
\begin{proposition}\label{prop:analytic}
Let $g$ be a real-analytic metric on a closed connected oriented
surface. Suppose its geodesic flow has a hyperbolic periodic orbit
$\Gamma$ admitting a negative compactly supported index variation
and a transverse homoclinic. Then $\mathcal P_g=\{\LiouvilleProb{g}\}$.
\end{proposition}
~~~

### `paper/sections/02-preliminaries.tex:106-134`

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
~~~

### `paper/sections/03-conjugate-points.tex:84-103`

~~~tex
For analytic metrics we need an analytic version of the one-sided
wavefront bound in \cite[Corollary~4.3]{BLP}. The boundedness of the
fiber coefficients allows us to prove it directly.

\begin{lemma}\label{lem:analytic}
Let $g$ be a real-analytic metric on a closed oriented surface.
Suppose that $Xu=0$ and that in every local oriented analytic
angular chart
\[
 u(x,\theta)=\sum_{k\ge1}a_k(x)e^{ik\theta},
 \qquad \sup_{k\ge1}\|a_k\|_{L^\infty(K)}<\infty
\]
for each compact subset $K$ of the base chart. Then
\begin{equation}\label{eq:wavefront}
 \WF_A(u)\subset
 \{(z,\xi):\xi(X_z)=0,\ \xi(V_z)>0\}.
\end{equation}
Moreover, $u$ is analytic near every direction with a negative
compactly supported index variation.
\end{lemma}
~~~

### `paper/sections/03-conjugate-points.tex:105-157`

~~~tex
\begin{proof}
We first exclude $\xi(V)<0$. In analytic base and angle coordinates
take a fixed smooth compactly supported base cutoff $\chi$ equal
to one near the given base point. Choose angular cutoffs $\psi_N$
supported in a common compact subinterval, equal to one on a common
neighborhood of the given angle, with uniformly bounded derivatives
through order two and
\[
 \|\psi_N^{(N+2)}\|_\infty\le C(CN)^N .
\]
Indeed, convolve a fixed smooth cutoff with $N$ copies of a unit-mass
mollifier rescaled to support radius $\varepsilon/N$, for small fixed
$\varepsilon$. Apply two derivatives to the cutoff and one to each
mollifier, whose differentiated $L^1$ norm is $O(N)$.

The distributions $u_N=\chi\psi_Nu$ form a bounded set in
$\mathcal E'$ since two integrations by parts in the angle bound
their action on a test by a fixed $C^2$ seminorm times
$C\sum_{k\ge1}k^{-2}$. Use the Fourier phase
$e^{-i(x\cdot\xi_x+\theta\xi_\theta)}$. The base factor satisfies
$|\widehat{\chi a_k}|\le\|\chi a_k\|_{L^1}$ uniformly in $k$.
For the angular factor, integration by parts $N+2$ times for
$|\tau|\ge1$ and the trivial
bound otherwise give
$|\widehat\psi_N(\tau)|\le C(CN)^N(1+|\tau|)^{-N-2}$, increasing
$C$ if necessary. Thus in a cone $\xi_\theta\le-c|\xi|$, $c>0$,
\begin{equation}\label{eq:cutoff}
 \begin{aligned}
 |\widehat u_N(\xi_x,\xi_\theta)|
   &\le C(CN)^N\sum_{k\ge1}(1+|\xi_\theta-k|)^{-N-2}\\
   &\le C'(C'N)^N(1+|\xi|)^{-N}.
 \end{aligned}
\end{equation}
Here $|\xi_\theta-k|\ge c|\xi|+k$. The criterion in
\cite[Proposition~B.2]{SW} requires a bounded sequence agreeing with
$u$ near the point and satisfying this conic estimate. A fixed
smooth base cutoff is admissible because all the decay in this cone
comes from the angular factor.

Analytic elliptic regularity for $X$ gives
$\WF_A(u)\subset\{\xi(X)=0\}$. Since each $\varphi_t^g$ is an
analytic diffeomorphism and $(\varphi_t^g)^*u=u$, covariance makes
$\WF_A(u)$ invariant under cotangent transport. For
$(z,\xi)\in\WF_A(u)$ take $\xi_t$ and $j(t)=\xi_t(V)$ as in
Section~\ref{sec:fourier}. Then $j$ is a nonnegative Jacobi solution
and cannot vanish together with its derivative. A zero would be a
minimum, so $j>0$. This proves \eqref{eq:wavefront}.

Over a direction with a negative variation, such a solution is
impossible by \eqref{eq:positive-jacobi}. Hence there is no analytic
wavefront covector there. By closedness and conicity, the same
holds over a neighborhood, and $u$ is analytic on that neighborhood.
\end{proof}
~~~

### `paper/sections/03-conjugate-points.tex:159-164`

~~~tex
\begin{proposition}\label{prop:analytic}
Let $g$ be a real-analytic metric on a closed connected oriented
surface. Suppose its geodesic flow has a hyperbolic periodic orbit
$\Gamma$ admitting a negative compactly supported index variation
and a transverse homoclinic. Then $\mathcal P_g=\{m_g\}$.
\end{proposition}
~~~

### `paper/sections/03-conjugate-points.tex:166-199`

~~~tex
\begin{proof}
For $\mu\in\mathcal P_g$ form $u$ as in \eqref{eq:positive-modes}.
Lemma~\ref{lem:analytic} makes $u$ analytic near $\Gamma$. It is
analytic on the flow saturation of this neighborhood, since flow
maps are analytic and preserve $u$ as a distribution. Invariance
is therefore a pointwise identity there. Write $c$ for the value
on $\Gamma$. Both $W^s(\Gamma)$ and $W^u(\Gamma)$ lie in the
saturation, and $u=c$ on them by convergence to $\Gamma$ in forward
and backward time, respectively.

Take an analytic transverse section $\Sigma$ through $p\in\Gamma$.
Its local return is analytic by the implicit function theorem.
By the analytic stable manifold theorem
\cite[Theorem~3.1]{AbbondandoloMajer}, choose analytic coordinates
on $\Sigma$ with $p=(0,0)$ and the local stable curve given by
$y=0$. If the germ of $u|_\Sigma-c$ at $p$ is nonzero, its
convergent power series gives
\[
 u|_\Sigma(x,y)-c=y^m B(x,y),\qquad m\ge1,\qquad B(x,0)\not\equiv0 .
\]
Successive returns of the forward tail of the transverse homoclinic
give distinct points $(x_n,0)\to(0,0)$, $x_n\ne0$, at which global
unstable arcs cross the local stable curve transversely. Along each
arc $u=c$. Dividing by $y^m$ off the stable curve and taking the
limit at the crossing gives $B(x_n,0)=0$. This contradicts the
one-variable analytic identity theorem. The argument allows negative
multipliers and complex-valued $u$.

Thus $u=c$ in an open flow box. By \eqref{eq:wavefront}, $u-c$
satisfies \eqref{eq:unique-continuation} on the connected analytic
manifold $S_gM$, so $u\equiv c$. Its zeroth mode vanishes, hence
$c=0$. The negative modes of $\mu-m_g$ are conjugates of the positive
ones, and its zeroth mode is zero. Therefore $\mu=m_g$.
\end{proof}
~~~

## Action and ownership

The analytic lead can prepare GE-S3-factor and check the arc-to-closure implication. Fourier supplies the mode and wavefront interfaces. Dynamics supplies marked returns and the Kupka–Smale condition. The coordinator handles cross-package freezes and external statement reviews. Keep local transport and recovery of the global measure as distinct checks.