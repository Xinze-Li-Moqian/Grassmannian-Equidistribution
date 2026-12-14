# Lean statement drafts

Exploratory declarations only. Theorems use `sorry`. Each table lists short names in the linked module. Nodes held by other sessions or earlier reviews are excluded.


## Fourier

| Node | Declaration | File |
| --- | --- | --- |
| GE-L2.6 | `positiveModes` | [Fourier.lean](Fourier.lean) |
| GE-L2.7 | `abelMeans` | [Fourier.lean](Fourier.lean) |
| GE-L2.9 | `analyticRules` | [Fourier.lean](Fourier.lean) |
| GE-S2-Fourier | `transportModes` | [Fourier.lean](Fourier.lean) |
| GE-S2-Szego | `szego` | [Fourier.lean](Fourier.lean) |
| GE-S2-WF-X | `characteristic` | [Fourier.lean](Fourier.lean) |
| GE-S2-WF-local | `analyticLocal` | [Fourier.lean](Fourier.lean) |
| GE-S2-WF-map | `analyticMap` | [Fourier.lean](Fourier.lean) |
| GE-S2-abel | `abel` | [Fourier.lean](Fourier.lean) |
| GE-S2-gap | `gap` | [Fourier.lean](Fourier.lean) |
| GE-S2-low | `lowModes` | [Fourier.lean](Fourier.lean) |

## Currents

| Node | Declaration | File |
| --- | --- | --- |
| GE-D4-L | `LiouvilleCurrent` | [Currents.lean](Currents.lean) |
| GE-D4-current | `Current` | [Currents.lean](Currents.lean) |
| GE-D4-curve | `curve` | [Currents.lean](Currents.lean) |
| GE-D4-intersection | `intersection` | [Currents.lean](Currents.lean) |
| GE-D4-length | `length` | [Currents.lean](Currents.lean) |
| GE-D4-mass | `mass` | [Currents.lean](Currents.lean) |
| GE-D4-push | `Push` | [Currents.lean](Currents.lean) |
| GE-L4.1 | `currentContinuity` | [Currents.lean](Currents.lean) |
| GE-L4.2 | `lengthBound` | [Currents.lean](Currents.lean) |
| GE-S4-Bonahon | `bonahon` | [Currents.lean](Currents.lean) |
| GE-S4-actual | `actualLines` | [Currents.lean](Currents.lean) |
| GE-S4-axes | `projectedAxes` | [Currents.lean](Currents.lean) |
| GE-S4-count | `mixedCount` | [Currents.lean](Currents.lean) |
| GE-S4-crofton | `crofton` | [Currents.lean](Currents.lean) |
| GE-S4-density | `curveDescent` | [Currents.lean](Currents.lean) |
| GE-S4-densityAngle | `angleDensity` | [Currents.lean](Currents.lean) |
| GE-S4-diverge | `disjointEnds` | [Currents.lean](Currents.lean) |
| GE-S4-domain | `domainIndependence` | [Currents.lean](Currents.lean) |
| GE-S4-end | `endpoints` | [Currents.lean](Currents.lean) |
| GE-S4-hyp | `hyperbolicModel` | [Currents.lean](Currents.lean) |
| GE-S4-lift | `transverseLaw` | [Currents.lean](Currents.lean) |
| GE-S4-linked | `crossingCriterion` | [Currents.lean](Currents.lean) |
| GE-S4-local | `localLifts` | [Currents.lean](Currents.lean) |
| GE-S4-min | `minimizing` | [Currents.lean](Currents.lean) |
| GE-S4-orbit | `orbitalCurrent` | [Currents.lean](Currents.lean) |
| GE-S4-pair | `pairDescent` | [Currents.lean](Currents.lean) |
| GE-S4-radon | `radonPush` | [Currents.lean](Currents.lean) |
| GE-S4-tangent | `tangentNull` | [Currents.lean](Currents.lean) |
| GE-S4-test | `compactFormula` | [Currents.lean](Currents.lean) |
| GE-S4-track | `uniformTracking` | [Currents.lean](Currents.lean) |

GE-S4-Bonahon is drafted in the disk presentation of an oriented finite-type surface without cusps, with core-supported endpoint measures. The cited foliation formulation still needs a comparison with this presentation before external review (Bonahon translation pp. 1–3, 5, 7–8). GE-S4-end uses compact-open convergence of the lifted geodesics. Passing from radial initial data to that hypothesis uses finite-time continuous dependence (paper/sections/04-currents.tex:73–89). GE-S4-densityAngle tests all transverse crossings on a parametrized smooth arc. GE-D4-push uses the graph of the endpoint push with the first closest point to the disk center as time origin. Its measurable realization remains proof work.

## Fourier definitions

| Node | Declaration | File |
| --- | --- | --- |
| GE-D2-mode | `Scalar`, `mode`, `project`, `singular` | [Fourier.lean](Fourier.lean) |
| GE-D2-wave | `WF` | [Fourier.lean](Fourier.lean) |

## Geodesics

| Node | Declaration | File |
| --- | --- | --- |
| GE-D5-class | `Represents` | [Geodesics.lean](Geodesics.lean) |
| GE-D5-conformal | `family` | [Geodesics.lean](Geodesics.lean) |
| GE-L5.1 | `minimizing` | [Geodesics.lean](Geodesics.lean) |
| GE-L5.2 | `nondegenerate` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-Fermi | `fermi`, `isolatedControl` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-axis | `axis` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-displacement | `displacement` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-exist | `existence` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-iterate | `hyperbolic` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-match | `matchClass` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-periodic | `periodic` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-prime | `prime` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-self | `selfPairs` | [Geodesics.lean](Geodesics.lean) |
| GE-S5-shrink | `sameTrace` | [Geodesics.lean](Geodesics.lean) |

GE-S5-Fermi uses the signed finite control statement in ee31678 and needs statement review. GE-S5-periodic states the fixed-vector exclusion, with the alternative index contradiction left to proof. GE-S5-axis uses the infimum of projected lengths of compatible lifts for distance.

## Support

| Node | Declaration | File |
| --- | --- | --- |
| GE-C3.2 | `conjugateMember` | [Support.lean](Support.lean) |
| GE-L3.1 | `supportInclusion` | [Support.lean](Support.lean) |
| GE-S3-J | `positiveJacobi` | [Support.lean](Support.lean) |
| GE-S3-cluster | `clusters` | [Support.lean](Support.lean) |
| GE-S3-cover | `liftSupport` | [Support.lean](Support.lean) |
| GE-S3-gap | `gapIdentity` | [Support.lean](Support.lean) |
| GE-S3-hit | `hit` | [Support.lean](Support.lean) |
| GE-S3-regular | `regular` | [Support.lean](Support.lean) |
| GE-S3-sign | `derivativeSign` | [Support.lean](Support.lean) |

## Angular

| Node | Declaration | File |
| --- | --- | --- |
| GE-P4.3 | `rigidity` | [Angular.lean](Angular.lean) |
| GE-S4-bigon | `uniqueCrossing` | [Angular.lean](Angular.lean) |
| GE-S4-diff | `differentiation` | [Angular.lean](Angular.lean) |
| GE-S4-fatou | `fatou` | [Angular.lean](Angular.lean) |
| GE-S4-first | `lowerBound` | [Angular.lean](Angular.lean) |
| GE-S4-frame | `frameError` | [Angular.lean](Angular.lean) |
| GE-S4-jac | `jacobian` | [Angular.lean](Angular.lean) |
| GE-S4-max | `maximum` | [Angular.lean](Angular.lean) |
| GE-S4-short | `shortIdentity` | [Angular.lean](Angular.lean) |
| GE-S4-sine | `sineSeries` | [Angular.lean](Angular.lean) |

GE-S4-frame gives the uniform integrated comparison for any measurable replacement with a uniform O(distance) error. Deriving that estimate in each smooth frame is still needed (paper/sections/04-currents.tex:332–340). Parallel transport on short surface geodesics is encoded by a continuous unit field with constant longitudinal component. GE-S4-bigon records uniqueness of the time pair. The common-deck lift identification in the proof is separate.

## Cycles

| Node | Declaration | File |
| --- | --- | --- |
| GE-L3-local | `cycles` | [Cycles.lean](Cycles.lean) |
| GE-S3-action | `zeroMean` | [Cycles.lean](Cycles.lean) |
| GE-S3-iterate | `iteration` | [Cycles.lean](Cycles.lean) |
| GE-S3-resonance | `resonance` | [Cycles.lean](Cycles.lean) |
| GE-S3-scale | `scaling` | [Cycles.lean](Cycles.lean) |
| GE-S3-trace | `positiveTrace` | [Cycles.lean](Cycles.lean) |

## Selection

| Node | Declaration | File |
| --- | --- | --- |
| GE-S5-continue | `continuation` | [Selection.lean](Selection.lean) |
| GE-S5-current | `currentSequence` | [Selection.lean](Selection.lean) |
| GE-S5-diagonal | `diagonal` | [Selection.lean](Selection.lean) |
| GE-S5-distinct | `distinct` | [Selection.lean](Selection.lean) |
| GE-S5-limit | `limit` | [Selection.lean](Selection.lean) |
| GE-S5-log | `logComparison` | [Selection.lean](Selection.lean) |
| GE-S5-moments | `moments` | [Selection.lean](Selection.lean) |
| GE-S5-normalize | `normalize` | [Selection.lean](Selection.lean) |
| GE-S5-penalty | `maximizers` | [Selection.lean](Selection.lean) |
| GE-S5-residual | `residualApproximation` | [Selection.lean](Selection.lean) |
| GE-S5-uniform | `uniform` | [Selection.lean](Selection.lean) |
| GE-S5-variation | `firstVariation` | [Selection.lean](Selection.lean) |

## Density

| Node | Declaration | File |
| --- | --- | --- |
| GE-S3-C2 | `persistence` | [Density.lean](Density.lean) |
| GE-S3-Gdelta | `uniqueness` | [Density.lean](Density.lean) |
| GE-S3-approx | `approximation` | [Density.lean](Density.lean) |
| GE-S3-baire | `smoothBaire` | [Density.lean](Density.lean) |
| GE-S3-cross | `crossing` | [Density.lean](Density.lean) |
| GE-S3-descend | `descend` | [Density.lean](Density.lean) |
| GE-S3-disk | `diskCycle` | [Density.lean](Density.lean) |
| GE-S3-family | `family` | [Density.lean](Density.lean) |
| GE-S3-hyper | `nearby` | [Density.lean](Density.lean) |
| GE-S3-mark | `mark` | [Density.lean](Density.lean) |
| GE-S3-model | `analyticModel` | [Density.lean](Density.lean) |
| GE-S3-open | `openMarked` | [Density.lean](Density.lean) |
| GE-S3-project | `project` | [Density.lean](Density.lean) |
| GE-S3-select | `select` | [Density.lean](Density.lean) |
| GE-S3-sequences | `stableGraphs` | [Density.lean](Density.lean) |

GE-S3-sequences is the planar saddle statement in diagonal coordinates, applied again to the inverse germ for the unstable arc. The source uses a saddle in paper/sections/03-conjugate-points.tex:276–298. Replace “For a hyperbolic fixed point of a local C¹ diffeomorphism” by “For a hyperbolic saddle fixed point of a planar local C¹ diffeomorphism” since sinks and sources lack two one-dimensional arcs. GE-S3-family uses joint smoothness of the disk and time germs, which implies C¹ convergence on smaller closed disks.

## Analytic

| Node | Declaration | File |
| --- | --- | --- |
| GE-L3.3 | `analyticBound` | [Analytic.lean](Analytic.lean) |
| GE-P3.4 | `rigidity` | [Analytic.lean](Analytic.lean) |
| GE-S3-clear | `clear` | [Analytic.lean](Analytic.lean) |
| GE-S3-cone | `cone` | [Analytic.lean](Analytic.lean) |
| GE-S3-continue | `continuation` | [Analytic.lean](Analytic.lean) |
| GE-S3-cut | `angularCutoffs` | [Analytic.lean](Analytic.lean) |
| GE-S3-factor | `zeroGerm` | [Analytic.lean](Analytic.lean) |
| GE-S3-positive | `strictPositive` | [Analytic.lean](Analytic.lean) |
| GE-S3-realize | `positivePart` | [Analytic.lean](Analytic.lean) |
| GE-S3-saturate | `saturation` | [Analytic.lean](Analytic.lean) |
| GE-S3-stable | `stableChart` | [Analytic.lean](Analytic.lean) |
| GE-S3-transverse | `crossings` | [Analytic.lean](Analytic.lean) |

GE-S3-cone and GE-L3.3 use coordinates of the pushforward pairing, including the positive analytic base density. To compare with scalar coordinates, divide the test by that density as in GE-S3-realize. GE-S3-factor uses the off-axis closure condition supplied by the crossing arcs.

## Main

| Node | Declaration | File |
| --- | --- | --- |
| GE-S1-curves | `curves` | [Main.lean](Main.lean) |
| GE-S1-disk | `diskLimit` | [Main.lean](Main.lean) |
| GE-S1-even | `evenTests` | [Main.lean](Main.lean) |
| GE-S1-frame | `halfTurn` | [Main.lean](Main.lean) |
| GE-S1-generic | `genericBase` | [Main.lean](Main.lean) |
| GE-S1-smooth | `extendTests` | [Main.lean](Main.lean) |

GE-S1-disk is stated for a measurable framed domain with area-null frontier. Applying it to a smoothly bounded disk requires the boundary-null argument in its Proof (paper/sections/01-introduction.tex:47–53).

## Closing

| Node | Declaration | File |
| --- | --- | --- |
| GE-S1-approx | `approximate` | [Closing.lean](Closing.lean) |
| GE-S1-directions | `denseDirections` | [Closing.lean](Closing.lean) |
| GE-S1-jet | `jet` | [Closing.lean](Closing.lean) |
| GE-S1-pullback | `pullback` | [Closing.lean](Closing.lean) |

## Special

| Node | Declaration | File |
| --- | --- | --- |
| GE-C6.1 | `sphereImplication` | [Special.lean](Special.lean) |
| GE-R6.2 | `torusCounterexample` | [Special.lean](Special.lean) |
| GE-S1-nonpositive | `nonpositive` | [Special.lean](Special.lean) |
| GE-S5-primitive | `primitive` | [Special.lean](Special.lean) |
| GE-S6-convex | `blocks` | [Special.lean](Special.lean) |
| GE-S6-inject | `lowering` | [Special.lean](Special.lean) |
| GE-S6-lift | `lift` | [Special.lean](Special.lean) |
| GE-S6-nofocal | `noFocalApproximation` | [Special.lean](Special.lean) |
| GE-S6-null | `nullFibres` | [Special.lean](Special.lean) |
| GE-S6-parallel | `parallelLaw` | [Special.lean](Special.lean) |
| GE-S6-quotient | `quotient` | [Special.lean](Special.lean) |
| GE-S6-spec | `specification` | [Special.lean](Special.lean) |
| GE-S6-sphere | `sphereUniqueness` | [Special.lean](Special.lean) |

GE-S6-quotient uses uniqueness up to orbit as approved for review (GR pp. 19–20, paper/sections/06-conclusion.tex:53–56). GE-S6-spec states the finite-test conclusion using the explicit normalized period integral.

## Literature

| Node | Declaration | File |
| --- | --- | --- |
| GE-T2.10 | `uniqueContinuation` | [Literature.lean](Literature.lean) |
| GE-T2.11 | `genericJets`, `genericAll` | [Literature.lean](Literature.lean) |
| GE-T2.8 | `singularSupportLaw` | [Literature.lean](Literature.lean) |
| GE-X-abbondandoloMajer | `stableGraph` | [Literature.lean](Literature.lean) |
| GE-X-blpExpansion | `expansion` | [Literature.lean](Literature.lean) |
| GE-X-blpSmoothProjection | `projection` | [Literature.lean](Literature.lean) |
| GE-X-blpSzego | `commutator` | [Literature.lean](Literature.lean) |
| GE-X-contrerasOliveira | `homoclinics` | [Literature.lean](Literature.lean) |
| GE-X-greenLine | `greenLimits` | [Literature.lean](Literature.lean) |
| GE-X-liStaffa | `baseSequence` | [Literature.lean](Literature.lean) |
| GE-X-morseTracking | `tracking` | [Literature.lean](Literature.lean) |
| GE-X-primeReturnPerturbation | `perturbSegments` | [Literature.lean](Literature.lean) |
| GE-X-swCriterion | `criterion` | [Literature.lean](Literature.lean) |
| GE-X-swOperator | `operator` | [Literature.lean](Literature.lean) |
| GE-X-whitneyApproximation | `approximation` | [Literature.lean](Literature.lean) |
| GE-X-whitneyEmbedding | `embedding` | [Literature.lean](Literature.lean) |

GE-T2.11 has both the general finite or infinite regularity statement and its smooth surface instance (Contreras pp. 768–770, paper/sections/02-preliminaries.tex:148–155). The general draft uses chart derivative neighborhoods, unit-geodesic families, the differential of the contact form on the center section and plots continuous on the corresponding whole half-orbit to read immersed tangents. Check this last topology against the weak-manifold formulation when reviewing GE-T2.11 and GE-X-contrerasOliveira. The latter uses the project Kupka–Smale hypothesis, including same-orbit transversality.

GE-X-greenLine expresses the normal Jacobi system in a parallel frame along the chosen geodesic. GE-X-primeReturnPerturbation uses scalar Jacobi transfer in a parallel unit normal, determinant one in dimension two, and basic chart C² neighborhoods restricted to Cʳ metrics. The same parametrized curve supplies the same velocity lift. GE-X-liStaffa records the full length as a marked period.

GE-X-swCriterion uses the equivalent FBI condition (Strohmaier–Witten Prop. B.1 p. 32) against Prop. B.2 p. 33. GE-X-swOperator uses the chart form of the assertion. GE-T2.10 uses distribution densities read in analytic charts. GE-X-blpExpansion conjugates the test argument. GE-X-blpSzego requires all modes smooth in (4.1). These equivalences and convention changes need review before freezing.
