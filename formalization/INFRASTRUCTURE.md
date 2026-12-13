# Mathematical infrastructure

This is a map of the results available at the Phase 1 checkpoint. For full Lean
types run `lake lean Infrastructure.lean`. The [module map](INVENTORY.md#module-map)
links every file. [declarations.tsv](declarations.tsv) records references found in
the compiled declarations. A name in [Infrastructure.lean](Infrastructure.lean)
alone indicates an interface to inspect, with no claim that the paper uses it yet.

## What the strongest result proves

[`MotionAtlas.analytic_waveFront`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean#L95)
is the coordinate version of `lem:analytic` (Lemma 3.3). The initial chart
has marked point $z$, distribution $u$, flow field $X$ and vertical vector $V$.
Covectors in a finite-dimensional real inner product space are represented by
vectors via the inner product. The conclusions refer to this marked point.

1. Every covector in the analytic wave front fiber there satisfies
   $\xi(X_z)=0$ and $\xi(V)>0$.
2. For any compactly supported $C^1$ function $b$ on the parameter line with
   $\int_\mathbb R ((b')^2-Kb^2)\,dt<0$, the distribution has a real analytic
   representative in an open neighborhood of $z$. Agreement is tested on
   real test functions supported in that neighborhood.

The input is a family of compatible local objects over **all real times**.
The following list separates the data to be supplied from the consequences
proved in the library.

| Required input | Exact content |
| --- | --- |
| [`AngularData`](GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean) in every chart | An open chart, a marked point, a distribution with a positive angular expansion, a linear identification of base times angle, and $X,H,V$ spanning at the point, with $V=e(0,1)$. |
| [`MotionAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/FlowAtlas.lean) | For each $t$, a connected open interval about $t$ and a neighborhood of the initial point. In a fixed target chart a [smooth motion](GrassmannianEquidistribution/Dynamics/Flow/SmoothMotion.lean) solves the ODE and has a jointly smooth inverse on an open tube. The maps carry the initial point to the marked points and the time-zero map is the identity. |
| Same-time overlaps | For nearby times $s$, the two descriptions of the motion at $s$ give equal germs of pulled-back distributions and the same inverse images of $V$ and $H$ under the differentials. `MotionAtlas.AnalyticOverlaps` also requires both transition germs to be analytic at the corresponding images. |
| Continuous $K$ and [`AngularData.HasSurfaceFrame`](GrassmannianEquidistribution/Paper/ConjugatePoints/SurfaceAtlas.lean) | At every marked base point the surface structure equations below hold. The germs of $X,H$ agree with the prescribed horizontal lifts. |
| [`SolvesAnalyticTransport`](GrassmannianEquidistribution/Analysis/Distribution/AnalyticTransport.lean) | In every chart $X=\sum_i a_i v_i$ for finitely many constant directions and analytic coefficients on the open domain. The weak equation is $\sum_i a_i\partial_{v_i}u=0$. |

### How the inputs are used

| Step | Verified result and dependency |
| --- | --- |
| Surface geometry | [`SurfaceFrameAt`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Frame.lean) assumes differentiability of $a,b,p,q$ at the base point, spanning by $a,b$, $[a,b]=-pa-qb$ and $a(q)-b(p)+p^2+q^2=-K$ there. Rotation and lifting give $[V,X]=H$, $[H,V]=X$ and $[X,H]=KV$. `AngularData.HasSurfaceFrame.brackets` and `MotionAtlas.ofSurfaceFrames` give the required `FlowAtlas`. |
| Flow invariance | [`SmoothMotion.pull_eq`](GrassmannianEquidistribution/Dynamics/Flow/Invariance.lean) uses smooth transport, compactly supported time-dependent test densities and the absolute inverse Jacobian. `FlowAtlas.invariant` combines interval constancy and equality of germs at the same time, using `AgreeNear.all_times`. |
| Linearized dynamics | [`SmoothMotion.inverse_variation`](GrassmannianEquidistribution/Dynamics/Flow/Variation.lean) and same-time frame compatibility give `FlowAtlas.toOrbitCharts`. Its `TimeMap` objects now carry the invariance identity. [`OrbitCharts.jacobi`](GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean) uses the inverse differential's adjoint and [Lie transport](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/LieTransport.lean). |
| Analyticity in space | The [Picard argument](GrassmannianEquidistribution/Analysis/ODE/PicardPath.lean) starts from existing trajectories. [`SmoothMotion.analyticAt_nearby`](GrassmannianEquidistribution/Dynamics/Flow/AnalyticMotion.lean) and both overlap germs yield `MotionAtlas.analytic_time_maps` by connectedness of the time line. Analyticity of each time map at the marked source is thus derived. |
| Propagation and the index | [`AnalyticOrbit`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean) uses the chart results below. The [transported vertical component](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Cotangent.lean) solves the scalar Jacobi equation. The nonzero transverse data and nonnegativity give strict positivity. The [scalar index identity](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean) for a positive $C^2$ solution and a compact $C^1$ test rules out a singular covector when the test is negative. |

A separate [smooth argument](GrassmannianEquidistribution/Paper/ConjugatePoints/SmoothOrbit.lean)
works with `OrbitCharts`. It includes the invariance of the time maps and the
variational data in its hypotheses. `OrbitCharts.smooth_of_constant_real_part`
uses smooth transport at time zero and a locally constant real part on real
tests. `OrbitCharts.smooth_of_negative_index` requires smooth transport in every
chart and a negative test. Neither establishes the general singular support
theorem for invariant distributions with only their first two modes smooth.

## Reusable analysis

### Frequencies, test functions and series

- [Fourier convention](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/FourierConvention.lean)
  rescales Tau Ceti's [local transform][fourier] by $(2\pi)^{-1}$ in the frequency
  to give the phase $e^{-i\langle x,\xi\rangle}$. The smooth cutoff can be chosen
  equal to one near the point, starting from a [nonzero cutoff][basic].
- [`HasPositiveAngularExpansion`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Expansion.lean)
  indexes frequency $k+1$ by $k\in\mathbb N$. It asks for a.e. strongly measurable
  coefficients with a uniform essential bound on each compact subset of the
  projected chart. The sum is a `HasSum` of test pairings relative to
  $dx\,d\theta$. Pointwise convergence is not required.
- [`integral_mode_second_vertical`](GrassmannianEquidistribution/Analysis/Fourier/Angular/ModeCalculus.lean)
  and [`modeDistribution_pairing`](GrassmannianEquidistribution/Analysis/Fourier/Angular/SeriesPrimitive.lean)
  implement two vertical derivatives of a summable primitive.
  [`hasSum_angularSeries` and `angularSeries_expansion`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Series.lean)
  construct this pairing for a volume-preserving linear identification and a
  **global** uniform essential bound. Deriving a series from a probability,
  proving its chart compatibility and obtaining transport are separate tasks.
- [`HasPositiveAngularExpansion.negative_frequency`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Angular.lean)
  supplies the cutoff estimates for the smooth and analytic arguments. The
  one-chart conclusion is $\xi(V)\geq 0$. Strict positivity uses the orbit argument.

### Wave front sets in a chart

| Scope | Local library and upstream inputs |
| --- | --- |
| Smooth | [Transport](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/Transport.lean) treats variable coefficients by [smooth microlocal ellipticity][elliptic]. It includes the [planar calculation](../archive/notes/wavefront-transport.tex) and the closed-cone estimate for a constant direction. [Change of variables](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/ChangeOfVariables.lean) uses [smooth covariance][smooth]. [One-sided regularity](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/OneSided.lean) uses conjugation and [projection to singular support][projection]. |
| Analytic definition | [`IsAnalyticDirection`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean) takes the Fourier sequence criterion as the definition. There is one neighborhood of agreement, common compact support, a uniform finite order bound and the conic estimate in `eq:analytic-cutoff`. [`exists_uniformlySupported_iff`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/BoundedFamily.lean) relates that boundedness to common compact support and pointwise boundedness on each test. Only nonzero covectors over the open domain enter the wave front set. |
| Analytic covariance | [`isAnalyticDirection_iff_hasAnalyticCutoffs` and `mem_chartAnalyticWaveFrontSet_iff_of_pullback`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean) give the cutoff characterization and change of coordinates. Covariance uses a smooth partial diffeomorphism, analytic germs in both directions and a local pullback equality of distributions. [Nonstationary phase](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/NonstationaryPhase.lean) and the [lattice expansion](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/LatticeExpansion.lean) use the [upstream Fourier expansion][lattice]. |
| Analytic regularity | [`inner_eq_zero_of_analytic_transport_on`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean) handles the analytic transport equation. [`hasAnalyticRepresentative_iff` and `fst_image_chartAnalyticWaveFrontSet`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean) identify absence of singular covectors over a point with existence of an analytic representative nearby. The chart theory does not assume a global analytic calculus or prove equivalence with an independent definition via the FBI transform. |

## Regression models

- [`hardySeries_equation` and `hardySeries_singular`](GrassmannianEquidistribution/Analysis/Fourier/Angular/HardySeries.lean)
  concern the series of all strictly positive modes with coefficient one.
  [`FlatModel.motion`, `surface_frame` and `solves`](GrassmannianEquidistribution/Examples/FlatMotion.lean)
  give the unwrapped flat flow, zero curvature and the transport equation.
  The [application to the angular atlas](GrassmannianEquidistribution/Paper/Examples/FlatWaveFront.lean)
  yields [`FlatModel.boundarySeries_origin`](GrassmannianEquidistribution/Paper/Examples/FlatPlane.lean#L37).
  Both the smooth and analytic fibers at the origin consist **exactly** of
  covectors $(0,s)$ with $s>0$. The series has odd modes, so it cannot be the
  positive part of a reversal-invariant probability. The example tests neither
  general surface transitions nor a negative variation.
- The [horizontal length measure](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/LineMeasure.lean)
  has both normal rays along the line, also in the
  [analytic calculation](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Subspace.lean).
  A [flat function](GrassmannianEquidistribution/Examples/FlatFunction.lean)
  separates smooth regularity from analytic regularity.

## Manuscript crosswalk

The label is more reliable than the theorem number across editions. This table
records the differences that affect interpretation of the Lean files.

| Working edition | Reference edition | Lean status |
| --- | --- | --- |
| [§1](../overleaf/sections/01-introduction.tex) gives `def:admissible` and separate `eq:flow-invariance`, `eq:reversal-invariance`, `eq:area-projection`. | [§1](../paper/sections/01-introduction.tex) groups these in `eq:conditions` under `thm:rigidity`. | [`IsAdmissible` and `admissibleProbabilities`](GrassmannianEquidistribution/Paper/Admissible.lean) use a given flow, reversal, projection and probability on the base. No uniqueness follows from the definition alone. |
| `eq:grassmannian`, `eq:individual`, `cor:smooth-closing` | The two convergence formulas are shared. The closing corollary occurs only in the working edition. | [`LengthEquidistributed`](GrassmannianEquidistribution/Paper/Equidistribution.lean) tests the cumulative average with positive traversal lengths and indices 0 through $n$. Individual weak convergence concerns the sequence of orbit probabilities itself. The generic assertions and closing corollary are open in Lean. |
| [§2](../overleaf/sections/02-preliminaries.tex) names `lem:closed-graph` and `lem:orientation-lift`. | [§2](../paper/sections/02-preliminaries.tex) gives the arguments in `sec:measures`, including `eq:invariance-limit`. | The fixed-flow invariant probability results in the index cover one constraint. The two extra pushforwards, varying metric and orientation lift need separate proofs. |
| `lem:index-criterion`, `lem:positive-jacobi`, `lem:jacobi-transport` | See `eq:index`, `eq:positive-jacobi` and the frame conventions in `sec:fourier`. | [`HasConjugatePoints`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ConjugatePoints.lean) uses two free times on the whole parameter line of a supplied curve. The scalar identity and coordinate transport above are available. The geometric index criterion remains open. |
| `lem:positive-modes`, `lem:herglotz`, `thm:singular-support` | `eq:positive-modes`, `eq:herglotz` and the cited smooth singular support input | The series and the smooth orbit arguments do not yet give the complete passage from an admissible probability. The positive expansion excludes negative modes and allows a bounded, nonsmooth first mode. The cited smooth theorem allows negative modes and assumes smoothness of modes zero and one. |
| `lem:analytic-wavefront` and `eq:analytic-cutoff` state a general test. | [§3](../paper/sections/03-conjugate-points.tex) uses `eq:cutoff` for the specific angular estimate. | The chart definition, covariance, projection and first-order transport calculation are available. The general analytic differential-operator statement of §2 exceeds the scope of the transport calculation. |
| [§3](../overleaf/sections/03-conjugate-points.tex), `lem:support` | The reference proof includes `eq:gap` and a boundary limit. The working proof stops after obtaining smoothness near the orbit. | The smooth result above is conditional on chart and transport data. Support inclusion, the boundary limit and `cor:negative` have no full formal proof here. |
| `lem:analytic`, `eq:wavefront` use $(x,v)$. | The reference uses $z$ with the same hypotheses and sign. | See the two coordinate conclusions above. Both editions quantify over closed oriented analytic surfaces. The Lean result starts with the chart data. |

## Upstream interfaces and outstanding work

These tools are available at the pinned revisions. The controls in
[Infrastructure.lean](Infrastructure.lean) also cover periodic orbits, hyperbolic
splittings, the local inclination lemma, probability kernels and varifold compactness.

1. **First priority for a future mathematical phase.** Construct the inputs to
   `MotionAtlas.analytic_waveFront` at an arbitrary unit vector on a closed
   oriented real analytic surface. This includes deriving the structure equations
   and curvature sign from the metric, identifying the geodesic field and
   the common local flow domains, and transferring the distribution, its
   expansion and the transport equation between angular charts. Tau Ceti has
   [smooth dependence of maximal geodesics][flow] and [completeness][compact].
   The atlas and the identification with the intrinsic statement remain open.
2. **Measure and index inputs.** Construct the normalized disintegration and
   reversal identities, account for the low Fourier modes, and justify the
   support-gap and Abel limit arguments. The [circle moment theorem][moments]
   gives uniqueness from moments. The [support lemma][support] gives eventual
   positive mass under weak convergence. The [two-dimensional Jacobi result][jacobi]
   concerns the norm of a normal field under nonvanishing hypotheses. The
   [shortening theorem][shortening] supplies a piecewise smooth endpoint-zero
   vector field. The negative compact scalar test still has to be supplied.
   The [orientation cover][cover] and [unoriented lines][lines] interfaces do
   not yet implement the equal-weight lift for this problem.
3. **Outside this checkpoint.** Proposition 3.4 (`prop:analytic`), including
   analytic unique continuation, and the generic dynamics in `prop:density`
   remain unproved in Lean. The [currents](../paper/sections/04-currents.tex),
   [selection](../paper/sections/05-selection.tex) and [final assembly](../paper/sections/06-conclusion.tex)
   arguments also remain open. In particular the endpoint-pair intersection
   form is distinct from a varifold weight. The mass in `prop:angular` is the
   surface area before normalization.

[fourier]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Distribution/WaveFrontSet/Basic.lean#L126
[basic]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Distribution/WaveFrontSet/Basic.lean#L312
[elliptic]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Distribution/WaveFrontSet/EllipticRegularity.lean#L1074
[smooth]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Distribution/WaveFrontSet/ChangeOfVariables.lean#L407
[projection]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Distribution/WaveFrontSet/SingularSupport.lean#L179
[lattice]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Distribution/WaveFrontSet/ChangeOfVariables.lean#L114
[support]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/MeasureTheory/Measure/Portmanteau.lean#L319
[flow]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Flow/Basic.lean#L126
[compact]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Compact.lean#L75
[jacobi]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/Riemannian/Jacobi/TwoDim.lean#L131
[shortening]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/Riemannian/Jacobi/Conjugate/Shortening.lean#L63
[moments]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Bochner/Herglotz.lean#L301
[cover]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Topology/VectorBundle/Orientation/Cover/Quotient.lean#L161
[lines]: https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Topology/Grassmannian/Unoriented.lean#L32
