# Library inventory

Run `python3 scripts/inventory.py` after `lake build` to check these tables. Use `--write` to refresh them after a source change. The [declaration index](declarations.tsv) gives one row per handwritten declaration, including the source line, previous module and Lean axiom set.

## Counts by subject

The definition and theorem columns give public / private counts. Structures and abbreviations have their own columns. Imports count direct source lines including proof-only imports. The root, examples written with `example`, test drivers and compiler-generated constants are excluded.

| Subject | Modules | Defs | Structures | Abbrevs | Theorems | Local imports | Tau Ceti | Mathlib |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Differential calculus | 7 | 3 / 0 | 0 | 0 | 11 / 0 | 1 | 4 | 23 |
| Normed spaces | 2 | 2 / 0 | 0 | 0 | 3 / 0 | 1 | 1 | 2 |
| Real analytic estimates | 5 | 1 / 0 | 0 | 0 | 8 / 2 | 1 | 2 | 10 |
| Smooth wave front sets | 5 | 2 / 0 | 0 | 0 | 17 / 1 | 4 | 7 | 0 |
| Analytic wave front sets | 21 | 9 / 0 | 1 | 0 | 61 / 15 | 42 | 22 | 8 |
| Shared wave front estimates | 3 | 2 / 1 | 0 | 0 | 4 / 7 | 6 | 2 | 1 |
| Distributions and test functions | 11 | 9 / 0 | 1 | 0 | 24 / 5 | 7 | 11 | 1 |
| Fourier analysis | 18 | 14 / 4 | 1 | 0 | 75 / 20 | 17 | 10 | 24 |
| Analytic ODEs | 3 | 1 / 1 | 0 | 0 | 5 / 2 | 2 | 2 | 0 |
| Local flows | 35 | 21 / 0 | 2 | 0 | 106 / 1 | 37 | 10 | 34 |
| Stable manifolds and continuation | 32 | 17 / 3 | 4 | 0 | 86 / 5 | 49 | 4 | 21 |
| Iteration and local return maps | 9 | 7 / 0 | 0 | 0 | 38 / 0 | 11 | 0 | 29 |
| Distributions on manifolds | 9 | 9 / 0 | 0 | 3 | 38 / 4 | 11 | 12 | 0 |
| Analytic wave front sets on manifolds | 4 | 4 / 0 | 0 | 0 | 12 / 0 | 10 | 1 | 0 |
| Cotangent geometry | 1 | 1 / 0 | 0 | 0 | 4 / 0 | 0 | 2 | 0 |
| Diffeomorphisms | 2 | 0 / 0 | 0 | 0 | 3 / 0 | 1 | 2 | 2 |
| Manifold vector fields | 2 | 0 / 0 | 0 | 0 | 7 / 0 | 0 | 6 | 5 |
| Riemannian geometry | 61 | 51 / 0 | 3 | 2 | 234 / 10 | 85 | 64 | 18 |
| Manifolds | 6 | 0 / 0 | 0 | 0 | 9 / 0 | 2 | 11 | 6 |
| Planar linear algebra | 6 | 1 / 0 | 0 | 0 | 19 / 0 | 4 | 0 | 16 |
| Independent examples | 2 | 3 / 0 | 0 | 0 | 8 / 0 | 5 | 1 | 0 |
| Topology | 4 | 1 / 0 | 0 | 0 | 14 / 0 | 1 | 0 | 9 |
| Weak limits and probability | 6 | 6 / 0 | 1 | 0 | 34 / 0 | 4 | 5 | 7 |
| Paper, literature statements and applications | 10 | 18 / 0 | 0 | 0 | 8 / 0 | 23 | 0 | 2 |
| Paper, main results | 15 | 0 / 0 | 0 | 0 | 34 / 0 | 38 | 8 | 12 |
| Paper, preliminaries | 38 | 3 / 0 | 0 | 0 | 143 / 0 | 84 | 13 | 11 |
| Paper, conjugate points | 71 | 20 / 0 | 7 | 0 | 158 / 4 | 179 | 12 | 25 |
| Paper, intersections | 3 | 3 / 0 | 0 | 0 | 8 / 6 | 5 | 0 | 2 |
| Paper, selection | 13 | 3 / 0 | 0 | 0 | 30 / 0 | 27 | 14 | 3 |
| Paper, conclusion | 2 | 0 / 0 | 0 | 0 | 7 / 0 | 1 | 1 | 3 |
| Paper, conjugate points | 71 | 20 / 0 | 7 | 0 | 158 / 4 | 179 | 12 | 25 |
| Paper, flat regression | 2 | 4 / 0 | 0 | 2 | 6 / 1 | 4 | 0 | 0 |
| Paper, definitions | 35 | 75 / 0 | 1 | 3 | 109 / 0 | 60 | 19 | 17 |
| Total | 443 | 290 / 9 | 21 | 10 | 1323 / 83 | 722 | 246 | 291 |

## Dependencies between subjects

Each row lists other subjects imported directly. Within-subject imports are omitted. The graph of individual modules is acyclic. Grouping modules by topic can hide their order.

| Subject | Direct local inputs |
| --- | --- |
| Differential calculus | None |
| Normed spaces | None |
| Real analytic estimates | None |
| Smooth wave front sets | Distributions and test functions, Shared wave front estimates |
| Analytic wave front sets | Distributions and test functions, Fourier analysis, Real analytic estimates, Shared wave front estimates, Smooth wave front sets |
| Shared wave front estimates | Distributions and test functions, Fourier analysis |
| Distributions and test functions | Analytic wave front sets |
| Fourier analysis | Distributions and test functions, Normed spaces, Real analytic estimates |
| Analytic ODEs | None |
| Local flows | Analytic ODEs, Distributions and test functions |
| Stable manifolds and continuation | Differential calculus, Local flows, Planar linear algebra |
| Iteration and local return maps | Differential calculus |
| Distributions on manifolds | Distributions and test functions |
| Analytic wave front sets on manifolds | Analytic wave front sets, Cotangent geometry, Distributions and test functions, Distributions on manifolds |
| Cotangent geometry | None |
| Diffeomorphisms | None |
| Manifold vector fields | None |
| Riemannian geometry | Analytic ODEs, Differential calculus, Distributions on manifolds, Fourier analysis, Local flows, Manifold vector fields, Manifolds, Normed spaces, Topology, Weak limits and probability |
| Manifolds | Topology |
| Planar linear algebra | None |
| Independent examples | Analytic wave front sets, Distributions and test functions, Fourier analysis, Local flows, Riemannian geometry |
| Topology | Weak limits and probability |
| Weak limits and probability | None |
| Paper, literature statements and applications | Analytic wave front sets on manifolds, Local flows, Manifolds, Paper, definitions, Paper, preliminaries, Planar linear algebra, Riemannian geometry |
| Paper, main results | Diffeomorphisms, Paper, conclusion, Paper, conjugate points, Paper, definitions, Paper, literature statements and applications, Paper, preliminaries, Riemannian geometry, Topology |
| Paper, preliminaries | Fourier analysis, Local flows, Manifolds, Paper, definitions, Paper, literature statements and applications, Riemannian geometry, Topology, Weak limits and probability |
| Paper, conjugate points | Analytic wave front sets, Analytic wave front sets on manifolds, Differential calculus, Distributions and test functions, Distributions on manifolds, Fourier analysis, Iteration and local return maps, Local flows, Paper, conclusion, Paper, definitions, Paper, literature statements and applications, Paper, main results, Paper, preliminaries, Planar linear algebra, Real analytic estimates, Riemannian geometry, Smooth wave front sets, Stable manifolds and continuation |
| Paper, intersections | Fourier analysis, Paper, preliminaries, Riemannian geometry |
| Paper, selection | Paper, definitions, Paper, preliminaries, Planar linear algebra, Riemannian geometry, Topology |
| Paper, conclusion | Paper, definitions |
| Paper, conjugate points | Analytic wave front sets, Analytic wave front sets on manifolds, Differential calculus, Distributions and test functions, Distributions on manifolds, Fourier analysis, Iteration and local return maps, Local flows, Paper, conclusion, Paper, definitions, Paper, literature statements and applications, Paper, main results, Paper, preliminaries, Planar linear algebra, Real analytic estimates, Riemannian geometry, Smooth wave front sets, Stable manifolds and continuation |
| Paper, flat regression | Analytic wave front sets, Independent examples, Paper, conjugate points |
| Paper, definitions | Differential calculus, Local flows, Paper, preliminaries, Planar linear algebra, Riemannian geometry, Topology, Weak limits and probability |

In the TSV, local dependencies follow references in elaborated types and values through compiler helpers until they reach another source declaration. Tau Ceti references use the same stopping rule and are identified by their defining module. They include instances. A reference in a type alone does not certify an application of a theorem. See [the proof map](INFRASTRUCTURE.md) for that distinction. Private names omit Lean's file-specific prefix.

## Module map

Names below omit the package prefix `GrassmannianEquidistribution.`. Each dependency number refers to a row of this table. An asterisk marks a proof-only local import. The root adds 24 public imports and reaches every row.

| No. | Module | Declarations | Direct local inputs |
| ---: | --- | ---: | --- |
| 1 | [`Analysis.Analytic.DerivativeBounds`](GrassmannianEquidistribution/Analysis/Analytic/DerivativeBounds.lean) | 3 | None |
| 2 | [`Analysis.Analytic.GraphCrossings`](GrassmannianEquidistribution/Analysis/Analytic/GraphCrossings.lean) | 1 | 5 |
| 3 | [`Analysis.Analytic.Growth`](GrassmannianEquidistribution/Analysis/Analytic/Growth.lean) | 1 | None |
| 4 | [`Analysis.Analytic.TaylorCriterion`](GrassmannianEquidistribution/Analysis/Analytic/TaylorCriterion.lean) | 1 | None |
| 5 | [`Analysis.Analytic.TransverseZeros`](GrassmannianEquidistribution/Analysis/Analytic/TransverseZeros.lean) | 5 | None |
| 6 | [`Analysis.Calculus.AreaPrimitive`](GrassmannianEquidistribution/Analysis/Calculus/AreaPrimitive.lean) | 5 | None |
| 7 | [`Analysis.Calculus.FlatJet`](GrassmannianEquidistribution/Analysis/Calculus/FlatJet.lean) | 3 | None |
| 8 | [`Analysis.Calculus.PeriodicImplicit`](GrassmannianEquidistribution/Analysis/Calculus/PeriodicImplicit.lean) | 2 | None |
| 9 | [`Analysis.Calculus.PeriodicMinimum`](GrassmannianEquidistribution/Analysis/Calculus/PeriodicMinimum.lean) | 1 | None |
| 10 | [`Analysis.Calculus.RegularCrossing`](GrassmannianEquidistribution/Analysis/Calculus/RegularCrossing.lean) | 1 | 8 |
| 11 | [`Analysis.Calculus.SeparatedBumps`](GrassmannianEquidistribution/Analysis/Calculus/SeparatedBumps.lean) | 1 | None |
| 12 | [`Analysis.Calculus.VectorField`](GrassmannianEquidistribution/Analysis/Calculus/VectorField.lean) | 1 | None |
| 13 | [`Analysis.Distribution.AnalyticTransport`](GrassmannianEquidistribution/Analysis/Distribution/AnalyticTransport.lean) | 3 | 22 |
| 14 | [`Analysis.Distribution.AnalyticValue`](GrassmannianEquidistribution/Analysis/Distribution/AnalyticValue.lean) | 3 | 36 |
| 15 | [`Analysis.Distribution.Germ`](GrassmannianEquidistribution/Analysis/Distribution/Germ.lean) | 4 | None |
| 16 | [`Analysis.Distribution.LocalPullback`](GrassmannianEquidistribution/Analysis/Distribution/LocalPullback.lean) | 3 | 15 |
| 17 | [`Analysis.Distribution.TestFunction.CutoffSequence`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/CutoffSequence.lean) | 1 | None |
| 18 | [`Analysis.Distribution.TestFunction.DerivativeCutoff`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/DerivativeCutoff.lean) | 6 | 17, 19 |
| 19 | [`Analysis.Distribution.TestFunction.Mollification`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/Mollification.lean) | 5 | None |
| 20 | [`Analysis.Distribution.TestFunction.TimeSlice`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/TimeSlice.lean) | 6 | None |
| 21 | [`Analysis.Distribution.TestFunction.WeightedCutoff`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/WeightedCutoff.lean) | 2 | 17 |
| 22 | [`Analysis.Distribution.Transport`](GrassmannianEquidistribution/Analysis/Distribution/Transport.lean) | 3 | None |
| 23 | [`Analysis.Distribution.TransportTest`](GrassmannianEquidistribution/Analysis/Distribution/TransportTest.lean) | 3 | 13 |
| 24 | [`Analysis.Distribution.WaveFrontSet.Analytic.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Angular.lean) | 1 | 25, 45 |
| 25 | [`Analysis.Distribution.WaveFrontSet.Analytic.Basic`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean) | 9 | 30, 46 |
| 26 | [`Analysis.Distribution.WaveFrontSet.Analytic.BoundedFamily`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/BoundedFamily.lean) | 2 | 25 |
| 27 | [`Analysis.Distribution.WaveFrontSet.Analytic.ChangeOfVariables`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean) | 5 | 35 |
| 28 | [`Analysis.Distribution.WaveFrontSet.Analytic.CommonCutoffs`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/CommonCutoffs.lean) | 2 | 35 |
| 29 | [`Analysis.Distribution.WaveFrontSet.Analytic.ConstantTransport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ConstantTransport.lean) | 3 | 42, 52 |
| 30 | [`Analysis.Distribution.WaveFrontSet.Analytic.CutoffDistribution`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/CutoffDistribution.lean) | 6 | 17, 47 |
| 31 | [`Analysis.Distribution.WaveFrontSet.Analytic.LatticeExpansion`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/LatticeExpansion.lean) | 1 | 34 |
| 32 | [`Analysis.Distribution.WaveFrontSet.Analytic.NonstationaryPhase`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/NonstationaryPhase.lean) | 3 | 3, 18, 21, 34 |
| 33 | [`Analysis.Distribution.WaveFrontSet.Analytic.PhaseDirection`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/PhaseDirection.lean) | 7 | 40 |
| 34 | [`Analysis.Distribution.WaveFrontSet.Analytic.PhaseIntegral`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/PhaseIntegral.lean) | 5 | 33, 43 |
| 35 | [`Analysis.Distribution.WaveFrontSet.Analytic.Pullback`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Pullback.lean) | 4 | 31, 32, 44, 69 |
| 36 | [`Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean) | 6 | 28, 37, 70 |
| 37 | [`Analysis.Distribution.WaveFrontSet.Analytic.SmoothInclusion`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SmoothInclusion.lean) | 3 | 25 |
| 38 | [`Analysis.Distribution.WaveFrontSet.Analytic.Subspace`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Subspace.lean) | 4 | 29, 37, 50 |
| 39 | [`Analysis.Distribution.WaveFrontSet.Analytic.Subtraction`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Subtraction.lean) | 1 | 28 |
| 40 | [`Analysis.Distribution.WaveFrontSet.Analytic.Symbol`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Symbol.lean) | 4 | 1 |
| 41 | [`Analysis.Distribution.WaveFrontSet.Analytic.TransportIdentity`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/TransportIdentity.lean) | 3 | 43, 47 |
| 42 | [`Analysis.Distribution.WaveFrontSet.Analytic.VectorField`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean) | 7 | 13, 18, 21, 25, 40, 41 |
| 43 | [`Analysis.Distribution.WaveFrontSet.Analytic.WeightedLeibniz`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/WeightedLeibniz.lean) | 7 | None |
| 44 | [`Analysis.Distribution.WaveFrontSet.Analytic.Witness`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Witness.lean) | 3 | 3, 26 |
| 45 | [`Analysis.Distribution.WaveFrontSet.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Angular.lean) | 8 | 46, 56, 57, 64 |
| 46 | [`Analysis.Distribution.WaveFrontSet.CutoffTest`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/CutoffTest.lean) | 1 | 17, 47 |
| 47 | [`Analysis.Distribution.WaveFrontSet.FourierConvention`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/FourierConvention.lean) | 5 | None |
| 48 | [`Analysis.Distribution.WaveFrontSet.Smooth.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/Angular.lean) | 2 | 45, 49 |
| 49 | [`Analysis.Distribution.WaveFrontSet.Smooth.ChangeOfVariables`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/ChangeOfVariables.lean) | 1 | None |
| 50 | [`Analysis.Distribution.WaveFrontSet.Smooth.LineMeasure`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/LineMeasure.lean) | 8 | 47 |
| 51 | [`Analysis.Distribution.WaveFrontSet.Smooth.OneSided`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/OneSided.lean) | 2 | None |
| 52 | [`Analysis.Distribution.WaveFrontSet.Smooth.Transport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/Transport.lean) | 7 | 22 |
| 53 | [`Analysis.Fourier.Angular.AbsoluteSine`](GrassmannianEquidistribution/Analysis/Fourier/Angular/AbsoluteSine.lean) | 10 | 63 |
| 54 | [`Analysis.Fourier.Angular.Boundary`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean) | 17 | 60 |
| 55 | [`Analysis.Fourier.Angular.CircleMeasure`](GrassmannianEquidistribution/Analysis/Fourier/Angular/CircleMeasure.lean) | 7 | None |
| 56 | [`Analysis.Fourier.Angular.Cutoff`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Cutoff.lean) | 6 | 19, 67 |
| 57 | [`Analysis.Fourier.Angular.Expansion`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Expansion.lean) | 1 | None |
| 58 | [`Analysis.Fourier.Angular.Gap`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Gap.lean) | 5 | 68 |
| 59 | [`Analysis.Fourier.Angular.HardySeries`](GrassmannianEquidistribution/Analysis/Fourier/Angular/HardySeries.lean) | 7 | 65 |
| 60 | [`Analysis.Fourier.Angular.Herglotz`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Herglotz.lean) | 7 | 63 |
| 61 | [`Analysis.Fourier.Angular.LocalExpansion`](GrassmannianEquidistribution/Analysis/Fourier/Angular/LocalExpansion.lean) | 7 | 65 |
| 62 | [`Analysis.Fourier.Angular.ModeCalculus`](GrassmannianEquidistribution/Analysis/Fourier/Angular/ModeCalculus.lean) | 8 | 67, 71 |
| 63 | [`Analysis.Fourier.Angular.Moments`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Moments.lean) | 12 | 55 |
| 64 | [`Analysis.Fourier.Angular.PositiveModes`](GrassmannianEquidistribution/Analysis/Fourier/Angular/PositiveModes.lean) | 4 | None |
| 65 | [`Analysis.Fourier.Angular.Series`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Series.lean) | 8 | 57, 66 |
| 66 | [`Analysis.Fourier.Angular.SeriesPrimitive`](GrassmannianEquidistribution/Analysis/Fourier/Angular/SeriesPrimitive.lean) | 6 | 62 |
| 67 | [`Analysis.Fourier.Angular.Transform`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Transform.lean) | 2 | None |
| 68 | [`Analysis.Fourier.Angular.WeakAbel`](GrassmannianEquidistribution/Analysis/Fourier/Angular/WeakAbel.lean) | 3 | 54 |
| 69 | [`Analysis.Fourier.ConicSummation`](GrassmannianEquidistribution/Analysis/Fourier/ConicSummation.lean) | 2 | None |
| 70 | [`Analysis.Fourier.DerivativeBounds`](GrassmannianEquidistribution/Analysis/Fourier/DerivativeBounds.lean) | 2 | 3, 4 |
| 71 | [`Analysis.Normed.Module.ProductCoordinates`](GrassmannianEquidistribution/Analysis/Normed/Module/ProductCoordinates.lean) | 4 | None |
| 72 | [`Analysis.Normed.Module.ProductDeterminant`](GrassmannianEquidistribution/Analysis/Normed/Module/ProductDeterminant.lean) | 1 | 71 |
| 73 | [`Analysis.ODE.PathSeries`](GrassmannianEquidistribution/Analysis/ODE/PathSeries.lean) | 4 | None |
| 74 | [`Analysis.ODE.PicardInverse`](GrassmannianEquidistribution/Analysis/ODE/PicardInverse.lean) | 3 | 73 |
| 75 | [`Analysis.ODE.PicardPath`](GrassmannianEquidistribution/Analysis/ODE/PicardPath.lean) | 2 | 74 |
| 76 | [`Dynamics.Flow.AnalyticBox`](GrassmannianEquidistribution/Dynamics/Flow/AnalyticBox.lean) | 1 | 82, 107 |
| 77 | [`Dynamics.Flow.AnalyticMotion`](GrassmannianEquidistribution/Dynamics/Flow/AnalyticMotion.lean) | 3 | 75, 103 |
| 78 | [`Dynamics.Flow.Asymptotic`](GrassmannianEquidistribution/Dynamics/Flow/Asymptotic.lean) | 7 | None |
| 79 | [`Dynamics.Flow.AsymptoticPhase`](GrassmannianEquidistribution/Dynamics/Flow/AsymptoticPhase.lean) | 3 | 78 |
| 80 | [`Dynamics.Flow.CoveringTube`](GrassmannianEquidistribution/Dynamics/Flow/CoveringTube.lean) | 3 | 78 |
| 81 | [`Dynamics.Flow.DifferentiableSection`](GrassmannianEquidistribution/Dynamics/Flow/DifferentiableSection.lean) | 5 | 99 |
| 82 | [`Dynamics.Flow.FlowBoxDerivative`](GrassmannianEquidistribution/Dynamics/Flow/FlowBoxDerivative.lean) | 2 | None |
| 83 | [`Dynamics.Flow.Generator`](GrassmannianEquidistribution/Dynamics/Flow/Generator.lean) | 1 | None |
| 84 | [`Dynamics.Flow.HittingCycle`](GrassmannianEquidistribution/Dynamics/Flow/HittingCycle.lean) | 2 | 100 |
| 85 | [`Dynamics.Flow.HomoclinicReturns`](GrassmannianEquidistribution/Dynamics/Flow/HomoclinicReturns.lean) | 3 | 105 |
| 86 | [`Dynamics.Flow.Invariance`](GrassmannianEquidistribution/Dynamics/Flow/Invariance.lean) | 3 | 22, 109 |
| 87 | [`Dynamics.Flow.IteratedReturn`](GrassmannianEquidistribution/Dynamics/Flow/IteratedReturn.lean) | 1 | 81 |
| 88 | [`Dynamics.Flow.LevelCrossings`](GrassmannianEquidistribution/Dynamics/Flow/LevelCrossings.lean) | 1 | 85 |
| 89 | [`Dynamics.Flow.LiftBranch`](GrassmannianEquidistribution/Dynamics/Flow/LiftBranch.lean) | 4 | 80 |
| 90 | [`Dynamics.Flow.LiftRegular`](GrassmannianEquidistribution/Dynamics/Flow/LiftRegular.lean) | 1 | 92 |
| 91 | [`Dynamics.Flow.LiftReturn`](GrassmannianEquidistribution/Dynamics/Flow/LiftReturn.lean) | 1 | 90 |
| 92 | [`Dynamics.Flow.LiftSection`](GrassmannianEquidistribution/Dynamics/Flow/LiftSection.lean) | 3 | 81 |
| 93 | [`Dynamics.Flow.LiftTransversality`](GrassmannianEquidistribution/Dynamics/Flow/LiftTransversality.lean) | 3 | 89, 110 |
| 94 | [`Dynamics.Flow.LinearChange`](GrassmannianEquidistribution/Dynamics/Flow/LinearChange.lean) | 6 | 107 |
| 95 | [`Dynamics.Flow.LocalFamily`](GrassmannianEquidistribution/Dynamics/Flow/LocalFamily.lean) | 1 | 103 |
| 96 | [`Dynamics.Flow.Overlap`](GrassmannianEquidistribution/Dynamics/Flow/Overlap.lean) | 2 | 103 |
| 97 | [`Dynamics.Flow.PeriodicSection`](GrassmannianEquidistribution/Dynamics/Flow/PeriodicSection.lean) | 3 | 107 |
| 98 | [`Dynamics.Flow.Recenter`](GrassmannianEquidistribution/Dynamics/Flow/Recenter.lean) | 2 | 81 |
| 99 | [`Dynamics.Flow.ReturnConjugacy`](GrassmannianEquidistribution/Dynamics/Flow/ReturnConjugacy.lean) | 10 | 107 |
| 100 | [`Dynamics.Flow.ReturnGerm`](GrassmannianEquidistribution/Dynamics/Flow/ReturnGerm.lean) | 1 | 99 |
| 101 | [`Dynamics.Flow.Saddle`](GrassmannianEquidistribution/Dynamics/Flow/Saddle.lean) | 5 | None |
| 102 | [`Dynamics.Flow.SaddleSection`](GrassmannianEquidistribution/Dynamics/Flow/SaddleSection.lean) | 3 | 81, 94, 101 |
| 103 | [`Dynamics.Flow.SmoothMotion`](GrassmannianEquidistribution/Dynamics/Flow/SmoothMotion.lean) | 9 | 20 |
| 104 | [`Dynamics.Flow.StableReturns`](GrassmannianEquidistribution/Dynamics/Flow/StableReturns.lean) | 3 | 97, 101 |
| 105 | [`Dynamics.Flow.StableTube`](GrassmannianEquidistribution/Dynamics/Flow/StableTube.lean) | 4 | 104 |
| 106 | [`Dynamics.Flow.TransverseFrame`](GrassmannianEquidistribution/Dynamics/Flow/TransverseFrame.lean) | 1 | None |
| 107 | [`Dynamics.Flow.TransverseSection`](GrassmannianEquidistribution/Dynamics/Flow/TransverseSection.lean) | 24 | 78 |
| 108 | [`Dynamics.Flow.Variation`](GrassmannianEquidistribution/Dynamics/Flow/Variation.lean) | 2 | 103 |
| 109 | [`Dynamics.Flow.WeakMotion`](GrassmannianEquidistribution/Dynamics/Flow/WeakMotion.lean) | 3 | 103 |
| 110 | [`Dynamics.Flow.WeakTransversality`](GrassmannianEquidistribution/Dynamics/Flow/WeakTransversality.lean) | 4 | 78 |
| 111 | [`Dynamics.Iteration.Action`](GrassmannianEquidistribution/Dynamics/Iteration/Action.lean) | 2 | 6, 116 |
| 112 | [`Dynamics.Iteration.Approximation`](GrassmannianEquidistribution/Dynamics/Iteration/Approximation.lean) | 1 | None |
| 113 | [`Dynamics.Iteration.AreaDerivative`](GrassmannianEquidistribution/Dynamics/Iteration/AreaDerivative.lean) | 2 | 6 |
| 114 | [`Dynamics.Iteration.Polar`](GrassmannianEquidistribution/Dynamics/Iteration/Polar.lean) | 15 | 6 |
| 115 | [`Dynamics.Iteration.Rescaling`](GrassmannianEquidistribution/Dynamics/Iteration/Rescaling.lean) | 6 | 116, 7 |
| 116 | [`Dynamics.Iteration.Tangent`](GrassmannianEquidistribution/Dynamics/Iteration/Tangent.lean) | 7 | None |
| 117 | [`Dynamics.Iteration.Twist`](GrassmannianEquidistribution/Dynamics/Iteration/Twist.lean) | 9 | 116 |
| 118 | [`Dynamics.Iteration.TwistEstimate`](GrassmannianEquidistribution/Dynamics/Iteration/TwistEstimate.lean) | 2 | 115, 117, 119 |
| 119 | [`Dynamics.Iteration.Uniform`](GrassmannianEquidistribution/Dynamics/Iteration/Uniform.lean) | 1 | 112 |
| 120 | [`Dynamics.StableManifold.Arc`](GrassmannianEquidistribution/Dynamics/StableManifold/Arc.lean) | 7 | 122 |
| 121 | [`Dynamics.StableManifold.Bounds`](GrassmannianEquidistribution/Dynamics/StableManifold/Bounds.lean) | 3 | 141 |
| 122 | [`Dynamics.StableManifold.BranchCoordinates`](GrassmannianEquidistribution/Dynamics/StableManifold/BranchCoordinates.lean) | 7 | 130 |
| 123 | [`Dynamics.StableManifold.BranchExistence`](GrassmannianEquidistribution/Dynamics/StableManifold/BranchExistence.lean) | 1 | 124, 137, 85\* |
| 124 | [`Dynamics.StableManifold.BranchGraph`](GrassmannianEquidistribution/Dynamics/StableManifold/BranchGraph.lean) | 1 | 121, 134, 125 |
| 125 | [`Dynamics.StableManifold.BranchTails`](GrassmannianEquidistribution/Dynamics/StableManifold/BranchTails.lean) | 1 | 132, 105 |
| 126 | [`Dynamics.StableManifold.Change`](GrassmannianEquidistribution/Dynamics/StableManifold/Change.lean) | 3 | 145 |
| 127 | [`Dynamics.StableManifold.Continuation`](GrassmannianEquidistribution/Dynamics/StableManifold/Continuation.lean) | 2 | 101 |
| 128 | [`Dynamics.StableManifold.Crossing`](GrassmannianEquidistribution/Dynamics/StableManifold/Crossing.lean) | 2 | 149, 10\* |
| 129 | [`Dynamics.StableManifold.Diagonalize`](GrassmannianEquidistribution/Dynamics/StableManifold/Diagonalize.lean) | 2 | 143, 126, 102 |
| 130 | [`Dynamics.StableManifold.EmbeddedFlow`](GrassmannianEquidistribution/Dynamics/StableManifold/EmbeddedFlow.lean) | 5 | 81, 110 |
| 131 | [`Dynamics.StableManifold.Existence`](GrassmannianEquidistribution/Dynamics/StableManifold/Existence.lean) | 2 | 145, 82, 140\* |
| 132 | [`Dynamics.StableManifold.FinitePassage`](GrassmannianEquidistribution/Dynamics/StableManifold/FinitePassage.lean) | 2 | 104 |
| 133 | [`Dynamics.StableManifold.Flatten`](GrassmannianEquidistribution/Dynamics/StableManifold/Flatten.lean) | 10 | 145 |
| 134 | [`Dynamics.StableManifold.Graph`](GrassmannianEquidistribution/Dynamics/StableManifold/Graph.lean) | 3 | 148 |
| 135 | [`Dynamics.StableManifold.Homoclinic`](GrassmannianEquidistribution/Dynamics/StableManifold/Homoclinic.lean) | 3 | 128, 123, 144 |
| 136 | [`Dynamics.StableManifold.Linearization`](GrassmannianEquidistribution/Dynamics/StableManifold/Linearization.lean) | 3 | 139 |
| 137 | [`Dynamics.StableManifold.LocalBranch`](GrassmannianEquidistribution/Dynamics/StableManifold/LocalBranch.lean) | 2 | 133, 150 |
| 138 | [`Dynamics.StableManifold.LocalInverse`](GrassmannianEquidistribution/Dynamics/StableManifold/LocalInverse.lean) | 1 | None |
| 139 | [`Dynamics.StableManifold.OrbitEquation`](GrassmannianEquidistribution/Dynamics/StableManifold/OrbitEquation.lean) | 5 | 146 |
| 140 | [`Dynamics.StableManifold.ParameterInverse`](GrassmannianEquidistribution/Dynamics/StableManifold/ParameterInverse.lean) | 1 | None |
| 141 | [`Dynamics.StableManifold.Periodic`](GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean) | 5 | 129, 127 |
| 142 | [`Dynamics.StableManifold.Persistence`](GrassmannianEquidistribution/Dynamics/StableManifold/Persistence.lean) | 1 | 151, 135 |
| 143 | [`Dynamics.StableManifold.RegularSection`](GrassmannianEquidistribution/Dynamics/StableManifold/RegularSection.lean) | 4 | 145, 138\* |
| 144 | [`Dynamics.StableManifold.Reverse`](GrassmannianEquidistribution/Dynamics/StableManifold/Reverse.lean) | 7 | 141 |
| 145 | [`Dynamics.StableManifold.SectionFamily`](GrassmannianEquidistribution/Dynamics/StableManifold/SectionFamily.lean) | 9 | 130 |
| 146 | [`Dynamics.StableManifold.Sequence`](GrassmannianEquidistribution/Dynamics/StableManifold/Sequence.lean) | 14 | None |
| 147 | [`Dynamics.StableManifold.Shift`](GrassmannianEquidistribution/Dynamics/StableManifold/Shift.lean) | 2 | 78 |
| 148 | [`Dynamics.StableManifold.StableSequences`](GrassmannianEquidistribution/Dynamics/StableManifold/StableSequences.lean) | 1 | 136, 127 |
| 149 | [`Dynamics.StableManifold.Tangent`](GrassmannianEquidistribution/Dynamics/StableManifold/Tangent.lean) | 2 | 120 |
| 150 | [`Dynamics.StableManifold.Transport`](GrassmannianEquidistribution/Dynamics/StableManifold/Transport.lean) | 1 | 122, 147 |
| 151 | [`Dynamics.StableManifold.Variation`](GrassmannianEquidistribution/Dynamics/StableManifold/Variation.lean) | 3 | 144, 242 |
| 152 | [`Examples.FlatFunction`](GrassmannianEquidistribution/Examples/FlatFunction.lean) | 2 | 36 |
| 153 | [`Examples.FlatMotion`](GrassmannianEquidistribution/Examples/FlatMotion.lean) | 9 | 13, 59, 103, 193 |
| 154 | [`Geometry.Manifold.AnalyticFlow`](GrassmannianEquidistribution/Geometry/Manifold/AnalyticFlow.lean) | 1 | None |
| 155 | [`Geometry.Manifold.Diffeomorph.MovingJet`](GrassmannianEquidistribution/Geometry/Manifold/Diffeomorph/MovingJet.lean) | 1 | None |
| 156 | [`Geometry.Manifold.Diffeomorph.TangentMotion`](GrassmannianEquidistribution/Geometry/Manifold/Diffeomorph/TangentMotion.lean) | 2 | 155 |
| 157 | [`Geometry.Manifold.FiniteOrder`](GrassmannianEquidistribution/Geometry/Manifold/FiniteOrder.lean) | 2 | None |
| 158 | [`Geometry.Manifold.Riemannian.AnalyticDensity`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/AnalyticDensity.lean) | 1 | 207, 221 |
| 159 | [`Geometry.Manifold.Riemannian.Geodesic.Conformal`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Conformal.lean) | 5 | 164 |
| 160 | [`Geometry.Manifold.Riemannian.Geodesic.ExponentialCover`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/ExponentialCover.lean) | 2 | None |
| 161 | [`Geometry.Manifold.Riemannian.Geodesic.FamilyFlow`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/FamilyFlow.lean) | 1 | 162 |
| 162 | [`Geometry.Manifold.Riemannian.Geodesic.FamilySpray`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/FamilySpray.lean) | 2 | 164 |
| 163 | [`Geometry.Manifold.Riemannian.Geodesic.LengthLift`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/LengthLift.lean) | 2 | 441 |
| 164 | [`Geometry.Manifold.Riemannian.Geodesic.MetricDependence`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean) | 7 | 208, 238\* |
| 165 | [`Geometry.Manifold.Riemannian.Geodesic.MinimizeLift`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean) | 2 | None |
| 166 | [`Geometry.Manifold.Riemannian.Geodesic.Nonconjugate`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Nonconjugate.lean) | 2 | 160, 208, 169 |
| 167 | [`Geometry.Manifold.Riemannian.IndexForm.Dirichlet`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Dirichlet.lean) | 4 | None |
| 168 | [`Geometry.Manifold.Riemannian.IndexForm.Scalar`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean) | 4 | None |
| 169 | [`Geometry.Manifold.Riemannian.Jacobi.ConjugatePoints`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ConjugatePoints.lean) | 1 | None |
| 170 | [`Geometry.Manifold.Riemannian.Jacobi.Cotangent`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Cotangent.lean) | 6 | 168 |
| 171 | [`Geometry.Manifold.Riemannian.Jacobi.FirstIntegral`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/FirstIntegral.lean) | 4 | 193 |
| 172 | [`Geometry.Manifold.Riemannian.Jacobi.LieTransport`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/LieTransport.lean) | 2 | 170 |
| 173 | [`Geometry.Manifold.Riemannian.Jacobi.ParallelNormal`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ParallelNormal.lean) | 1 | None |
| 174 | [`Geometry.Manifold.Riemannian.Jacobi.Segment`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Segment.lean) | 2 | 169 |
| 175 | [`Geometry.Manifold.Riemannian.Pullback.Parameter`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Pullback/Parameter.lean) | 3 | None |
| 176 | [`Geometry.Manifold.Riemannian.SmoothInterpolation`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/SmoothInterpolation.lean) | 2 | 232, 11 |
| 177 | [`Geometry.Manifold.Riemannian.Surface.Ambient`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Ambient.lean) | 4 | 182 |
| 178 | [`Geometry.Manifold.Riemannian.Surface.Analytic`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Analytic.lean) | 4 | 188, 200 |
| 179 | [`Geometry.Manifold.Riemannian.Surface.AnalyticAction`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AnalyticAction.lean) | 2 | 205, 75 |
| 180 | [`Geometry.Manifold.Riemannian.Surface.AnalyticSection`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AnalyticSection.lean) | 1 | 179, 154, 76, 106, 81 |
| 181 | [`Geometry.Manifold.Riemannian.Surface.AngularChart`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularChart.lean) | 15 | 177 |
| 182 | [`Geometry.Manifold.Riemannian.Surface.AngularFrame`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularFrame.lean) | 12 | 202, 178, 208 |
| 183 | [`Geometry.Manifold.Riemannian.Surface.Canonical`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Canonical.lean) | 5 | 191, 206, 237 |
| 184 | [`Geometry.Manifold.Riemannian.Surface.Change`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Change.lean) | 4 | 191, 206, 12\* |
| 185 | [`Geometry.Manifold.Riemannian.Surface.ChartFields`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/ChartFields.lean) | 12 | 181 |
| 186 | [`Geometry.Manifold.Riemannian.Surface.CircleAction`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/CircleAction.lean) | 12 | 206, 210, 54 |
| 187 | [`Geometry.Manifold.Riemannian.Surface.Connection`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Connection.lean) | 5 | None |
| 188 | [`Geometry.Manifold.Riemannian.Surface.Coordinates`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Coordinates.lean) | 3 | 187, 193 |
| 189 | [`Geometry.Manifold.Riemannian.Surface.Direction`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Direction.lean) | 5 | 187 |
| 190 | [`Geometry.Manifold.Riemannian.Surface.Distribution`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Distribution.lean) | 4 | 192, 183, 214, 223, 227 |
| 191 | [`Geometry.Manifold.Riemannian.Surface.FlowEquation`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/FlowEquation.lean) | 4 | 185, 194 |
| 192 | [`Geometry.Manifold.Riemannian.Surface.FourierPhase`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/FourierPhase.lean) | 11 | 196, 61 |
| 193 | [`Geometry.Manifold.Riemannian.Surface.Frame`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Frame.lean) | 11 | 71, 204 |
| 194 | [`Geometry.Manifold.Riemannian.Surface.Horizontal`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Horizontal.lean) | 4 | 189, 193 |
| 195 | [`Geometry.Manifold.Riemannian.Surface.Intrinsic`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Intrinsic.lean) | 5 | 189 |
| 196 | [`Geometry.Manifold.Riemannian.Surface.Jacobian`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Jacobian.lean) | 10 | 184, 72\* |
| 197 | [`Geometry.Manifold.Riemannian.Surface.JointAction`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/JointAction.lean) | 1 | 191 |
| 198 | [`Geometry.Manifold.Riemannian.Surface.Motion`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Motion.lean) | 4 | 205, 95 |
| 199 | [`Geometry.Manifold.Riemannian.Surface.Orbit`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Orbit.lean) | 1 | 201 |
| 200 | [`Geometry.Manifold.Riemannian.Surface.Oriented`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Oriented.lean) | 2 | None |
| 201 | [`Geometry.Manifold.Riemannian.Surface.Overlap`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Overlap.lean) | 2 | 198, 184, 96\* |
| 202 | [`Geometry.Manifold.Riemannian.Surface.Polar`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Polar.lean) | 9 | 195 |
| 203 | [`Geometry.Manifold.Riemannian.Surface.RelativeAngle`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/RelativeAngle.lean) | 10 | 186 |
| 204 | [`Geometry.Manifold.Riemannian.Surface.Rotation`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Rotation.lean) | 8 | None |
| 205 | [`Geometry.Manifold.Riemannian.Surface.TimeMap`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/TimeMap.lean) | 12 | 197 |
| 206 | [`Geometry.Manifold.Riemannian.Surface.Vertical`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Vertical.lean) | 7 | 181 |
| 207 | [`Geometry.Manifold.Riemannian.SymmetricGenerators`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/SymmetricGenerators.lean) | 2 | None |
| 208 | [`Geometry.Manifold.Riemannian.UnitTangent`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean) | 10 | None |
| 209 | [`Geometry.Manifold.Riemannian.UnitTangent.AbsoluteSine`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AbsoluteSine.lean) | 4 | 210 |
| 210 | [`Geometry.Manifold.Riemannian.UnitTangent.AngularCoordinates`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularCoordinates.lean) | 5 | 213, 63 |
| 211 | [`Geometry.Manifold.Riemannian.UnitTangent.AngularIsometry`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularIsometry.lean) | 1 | 217, 212 |
| 212 | [`Geometry.Manifold.Riemannian.UnitTangent.AngularLaw`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean) | 10 | 218, 55, 248 |
| 213 | [`Geometry.Manifold.Riemannian.UnitTangent.Circle`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Circle.lean) | 6 | 212 |
| 214 | [`Geometry.Manifold.Riemannian.UnitTangent.Compact`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Compact.lean) | 1 | 208 |
| 215 | [`Geometry.Manifold.Riemannian.UnitTangent.Connected`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Connected.lean) | 2 | 210 |
| 216 | [`Geometry.Manifold.Riemannian.UnitTangent.Lines`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Lines.lean) | 6 | 218 |
| 217 | [`Geometry.Manifold.Riemannian.UnitTangent.LocalIsometry`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/LocalIsometry.lean) | 5 | 218 |
| 218 | [`Geometry.Manifold.Riemannian.UnitTangent.Reversal`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean) | 6 | 214 |
| 219 | [`Geometry.Manifold.TangentLocalInverse`](GrassmannianEquidistribution/Geometry/Manifold/TangentLocalInverse.lean) | 1 | None |
| 220 | [`Geometry.Manifold.VectorBundle.Cotangent.Coordinates`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Cotangent/Coordinates.lean) | 5 | None |
| 221 | [`Geometry.Manifold.VectorBundle.Section.AnalyticApproximation`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/AnalyticApproximation.lean) | 2 | 222 |
| 222 | [`Geometry.Manifold.VectorBundle.Section.AnalyticGenerators`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/AnalyticGenerators.lean) | 2 | None |
| 223 | [`Geometry.Manifold.VectorBundle.Section.Distribution.Atlas`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/Atlas.lean) | 9 | 230 |
| 224 | [`Geometry.Manifold.VectorBundle.Section.Distribution.ChartTest`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/ChartTest.lean) | 4 | 229 |
| 225 | [`Geometry.Manifold.VectorBundle.Section.Distribution.DensityRatio`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/DensityRatio.lean) | 3 | 224 |
| 226 | [`Geometry.Manifold.VectorBundle.Section.Distribution.InverseRatio`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/InverseRatio.lean) | 2 | 225 |
| 227 | [`Geometry.Manifold.VectorBundle.Section.Distribution.LieDerivative`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/LieDerivative.lean) | 8 | 230, 23 |
| 228 | [`Geometry.Manifold.VectorBundle.Section.Distribution.Measurable`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/Measurable.lean) | 3 | 230 |
| 229 | [`Geometry.Manifold.VectorBundle.Section.Distribution.Regular`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/Regular.lean) | 5 | 228, 223 |
| 230 | [`Geometry.Manifold.VectorBundle.Section.Distribution.Scalar`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/Scalar.lean) | 17 | 16 |
| 231 | [`Geometry.Manifold.VectorBundle.Section.Distribution.WeakLimit`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/Distribution/WeakLimit.lean) | 3 | 223 |
| 232 | [`Geometry.Manifold.VectorBundle.Section.SmoothInterpolation`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/SmoothInterpolation.lean) | 1 | 442 |
| 233 | [`Geometry.Manifold.VectorBundle.Section.WaveFrontSet.Analytic`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/WaveFrontSet/Analytic.lean) | 5 | 220, 223, 27 |
| 234 | [`Geometry.Manifold.VectorBundle.Section.WaveFrontSet.AnalyticValue`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/WaveFrontSet/AnalyticValue.lean) | 4 | 235, 14 |
| 235 | [`Geometry.Manifold.VectorBundle.Section.WaveFrontSet.Representative`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/WaveFrontSet/Representative.lean) | 6 | 233, 36 |
| 236 | [`Geometry.Manifold.VectorBundle.Section.WaveFrontSet.Subtraction`](GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/WaveFrontSet/Subtraction.lean) | 1 | 39, 235, 229 |
| 237 | [`Geometry.Manifold.VectorField.Chart`](GrassmannianEquidistribution/Geometry/Manifold/VectorField/Chart.lean) | 3 | None |
| 238 | [`Geometry.Manifold.VectorField.Parameters`](GrassmannianEquidistribution/Geometry/Manifold/VectorField/Parameters.lean) | 4 | None |
| 239 | [`LinearAlgebra.Planar.Area`](GrassmannianEquidistribution/LinearAlgebra/Planar/Area.lean) | 2 | 243 |
| 240 | [`LinearAlgebra.Planar.Crossing`](GrassmannianEquidistribution/LinearAlgebra/Planar/Crossing.lean) | 2 | 243 |
| 241 | [`LinearAlgebra.Planar.Diagonalization`](GrassmannianEquidistribution/LinearAlgebra/Planar/Diagonalization.lean) | 3 | 243 |
| 242 | [`LinearAlgebra.Planar.Hyperbolicity`](GrassmannianEquidistribution/LinearAlgebra/Planar/Hyperbolicity.lean) | 1 | 243 |
| 243 | [`LinearAlgebra.Planar.Multipliers`](GrassmannianEquidistribution/LinearAlgebra/Planar/Multipliers.lean) | 11 | None |
| 244 | [`LinearAlgebra.Planar.Rotation`](GrassmannianEquidistribution/LinearAlgebra/Planar/Rotation.lean) | 1 | None |
| 245 | [`MeasureTheory.Measure.Disintegration`](GrassmannianEquidistribution/MeasureTheory/Measure/Disintegration.lean) | 8 | None |
| 246 | [`MeasureTheory.Measure.Mixture`](GrassmannianEquidistribution/MeasureTheory/Measure/Mixture.lean) | 7 | None |
| 247 | [`MeasureTheory.Measure.MixtureContinuity`](GrassmannianEquidistribution/MeasureTheory/Measure/MixtureContinuity.lean) | 1 | 246, 248\* |
| 248 | [`MeasureTheory.Measure.Parametric`](GrassmannianEquidistribution/MeasureTheory/Measure/Parametric.lean) | 3 | None |
| 249 | [`MeasureTheory.Measure.TwoSheeted`](GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean) | 11 | 246, 250 |
| 250 | [`MeasureTheory.Measure.WeightedProbability`](GrassmannianEquidistribution/MeasureTheory/Measure/WeightedProbability.lean) | 11 | None |
| 251 | [`Paper.Admissible`](GrassmannianEquidistribution/Paper/Admissible.lean) | 2 | None |
| 252 | [`Paper.ConjugatePoints.Analytic`](GrassmannianEquidistribution/Paper/ConjugatePoints/Analytic.lean) | 1 | 258, 235 |
| 253 | [`Paper.ConjugatePoints.AnalyticAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean) | 8 | 77, 254, 260 |
| 254 | [`Paper.ConjugatePoints.AnalyticOrbit`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean) | 8 | 24, 27, 36, 42, 256 |
| 255 | [`Paper.ConjugatePoints.ChartSegments`](GrassmannianEquidistribution/Paper/ConjugatePoints/ChartSegments.lean) | 3 | 15, 86, 256 |
| 256 | [`Paper.ConjugatePoints.Charts`](GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean) | 7 | 57, 172 |
| 257 | [`Paper.ConjugatePoints.FlowAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/FlowAtlas.lean) | 4 | 108, 255 |
| 258 | [`Paper.ConjugatePoints.GeometricAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/GeometricAtlas.lean) | 4 | 190, 199, 253 |
| 259 | [`Paper.ConjugatePoints.SmoothOrbit`](GrassmannianEquidistribution/Paper/ConjugatePoints/SmoothOrbit.lean) | 4 | 48, 51, 52, 256 |
| 260 | [`Paper.ConjugatePoints.SurfaceAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/SurfaceAtlas.lean) | 5 | 193, 257 |
| 261 | [`Paper.Definitions.Dynamics.Homoclinic`](GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean) | 2 | 283, 110 |
| 262 | [`Paper.Definitions.Dynamics.Iteration`](GrassmannianEquidistribution/Paper/Definitions/Dynamics/Iteration.lean) | 1 | 264, 87 |
| 263 | [`Paper.Definitions.Dynamics.KupkaSmale`](GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean) | 4 | 264, 261 |
| 264 | [`Paper.Definitions.Dynamics.Multipliers`](GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean) | 6 | 265, 243 |
| 265 | [`Paper.Definitions.Dynamics.Saddle`](GrassmannianEquidistribution/Paper/Definitions/Dynamics/Saddle.lean) | 2 | 283, 102 |
| 266 | [`Paper.Definitions.Dynamics.Twist`](GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean) | 3 | 263, 98, 7 |
| 267 | [`Paper.Definitions.Fourier.Bump`](GrassmannianEquidistribution/Paper/Definitions/Fourier/Bump.lean) | 1 | 271 |
| 268 | [`Paper.Definitions.Fourier.Functional`](GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean) | 8 | 271 |
| 269 | [`Paper.Definitions.Fourier.ModeDensity`](GrassmannianEquidistribution/Paper/Definitions/Fourier/ModeDensity.lean) | 4 | 203, 324 |
| 270 | [`Paper.Definitions.Fourier.Projection`](GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean) | 6 | 268 |
| 271 | [`Paper.Definitions.Fourier.Tests`](GrassmannianEquidistribution/Paper/Definitions/Fourier/Tests.lean) | 11 | 186 |
| 272 | [`Paper.Definitions.Fourier.Transport`](GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean) | 9 | 270 |
| 273 | [`Paper.Definitions.Geometry.AnalyticMetric`](GrassmannianEquidistribution/Paper/Definitions/Geometry/AnalyticMetric.lean) | 3 | 280 |
| 274 | [`Paper.Definitions.Geometry.ChangeAtlas`](GrassmannianEquidistribution/Paper/Definitions/Geometry/ChangeAtlas.lean) | 5 | 283, 217 |
| 275 | [`Paper.Definitions.Geometry.ClosedGeodesic`](GrassmannianEquidistribution/Paper/Definitions/Geometry/ClosedGeodesic.lean) | 2 | 283 |
| 276 | [`Paper.Definitions.Geometry.Conformal`](GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean) | 6 | 283, 175\* |
| 277 | [`Paper.Definitions.Geometry.FreeClass`](GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean) | 5 | 441, 278 |
| 278 | [`Paper.Definitions.Geometry.Geodesic`](GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean) | 7 | 283 |
| 279 | [`Paper.Definitions.Geometry.Index`](GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean) | 5 | 278, 195 |
| 280 | [`Paper.Definitions.Geometry.OrientationLift`](GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean) | 15 | 285, 217, 249 |
| 281 | [`Paper.Definitions.Geometry.Radial`](GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean) | 12 | 278 |
| 282 | [`Paper.Definitions.Geometry.SmoothFamilies`](GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean) | 1 | 284, 176 |
| 283 | [`Paper.Definitions.Geometry.SmoothMetric`](GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean) | 18 | 216, 169 |
| 284 | [`Paper.Definitions.Geometry.Topology`](GrassmannianEquidistribution/Paper/Definitions/Geometry/Topology.lean) | 2 | 283 |
| 285 | [`Paper.Definitions.Measures.Borel`](GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean) | 12 | 283 |
| 286 | [`Paper.Definitions.Measures.ChangeAtlas`](GrassmannianEquidistribution/Paper/Definitions/Measures/ChangeAtlas.lean) | 5 | 274, 288, 211\*, 250\* |
| 287 | [`Paper.Definitions.Measures.Cumulative`](GrassmannianEquidistribution/Paper/Definitions/Measures/Cumulative.lean) | 5 | 250, 294 |
| 288 | [`Paper.Definitions.Measures.Liouville`](GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean) | 9 | 285, 213, 246, 251 |
| 289 | [`Paper.Definitions.Measures.Orbital`](GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean) | 9 | 250 |
| 290 | [`Paper.Definitions.Measures.Projected`](GrassmannianEquidistribution/Paper/Definitions/Measures/Projected.lean) | 2 | 289, 294 |
| 291 | [`Paper.Definitions.Measures.ReferenceOrbit`](GrassmannianEquidistribution/Paper/Definitions/Measures/ReferenceOrbit.lean) | 1 | 289, 285, 281 |
| 292 | [`Paper.Definitions.Measures.Transport`](GrassmannianEquidistribution/Paper/Definitions/Measures/Transport.lean) | 2 | 251, 250 |
| 293 | [`Paper.Definitions.Measures.Unnormalized`](GrassmannianEquidistribution/Paper/Definitions/Measures/Unnormalized.lean) | 2 | 288 |
| 294 | [`Paper.Equidistribution`](GrassmannianEquidistribution/Paper/Equidistribution.lean) | 1 | None |
| 295 | [`Paper.Examples.FlatPlane`](GrassmannianEquidistribution/Paper/Examples/FlatPlane.lean) | 6 | 296 |
| 296 | [`Paper.Examples.FlatWaveFront`](GrassmannianEquidistribution/Paper/Examples/FlatWaveFront.lean) | 7 | 153, 253, 29\* |
| 297 | [`Paper.External.AbbondandoloMajer`](GrassmannianEquidistribution/Paper/External/AbbondandoloMajer.lean) | 5 | 101 |
| 298 | [`Paper.External.BLP`](GrassmannianEquidistribution/Paper/External/BLP.lean) | 4 | 272, 279, 288 |
| 299 | [`Paper.External.Contreras`](GrassmannianEquidistribution/Paper/External/Contreras.lean) | 1 | 266, 284 |
| 300 | [`Paper.External.ContrerasOliveira`](GrassmannianEquidistribution/Paper/External/ContrerasOliveira.lean) | 1 | 263, 79, 200 |
| 301 | [`Paper.External.LiStaffa`](GrassmannianEquidistribution/Paper/External/LiStaffa.lean) | 2 | 285, 322, 358 |
| 302 | [`Paper.External.Liouville`](GrassmannianEquidistribution/Paper/External/Liouville.lean) | 4 | 288, 200 |
| 303 | [`Paper.External.MorseIndex`](GrassmannianEquidistribution/Paper/External/MorseIndex.lean) | 2 | 279, 167 |
| 304 | [`Paper.External.StrohmaierWitten`](GrassmannianEquidistribution/Paper/External/StrohmaierWitten.lean) | 1 | 233 |
| 305 | [`Paper.External.SymplecticReturn`](GrassmannianEquidistribution/Paper/External/SymplecticReturn.lean) | 3 | 264, 100, 239 |
| 306 | [`Paper.External.Whitney`](GrassmannianEquidistribution/Paper/External/Whitney.lean) | 3 | 157, 158, 273 |
| 307 | [`Paper.Section01.Corollary_1_2.Directions`](GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Directions.lean) | 2 | None |
| 308 | [`Paper.Section01.Corollary_1_2.Proof`](GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Proof.lean) | 3 | 309, 310, 313, 284 |
| 309 | [`Paper.Section01.Corollary_1_2.Pullback`](GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Pullback.lean) | 3 | 278, 175, 156 |
| 310 | [`Paper.Section01.Corollary_1_2.Rescaling`](GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Rescaling.lean) | 2 | 281 |
| 311 | [`Paper.Section01.Theorem_1_1.Density`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Density.lean) | 2 | 290 |
| 312 | [`Paper.Section01.Theorem_1_1.Proof`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Proof.lean) | 2 | 314, 311, 438, 439 |
| 313 | [`Paper.Section01.Theorem_1_1.Surfaces`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean) | 3 | 288, 301, 312, 307 |
| 314 | [`Paper.Section01.Theorem_1_3.Equidistribution`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean) | 1 | 318, 290 |
| 315 | [`Paper.Section01.Theorem_1_3.Proof`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Proof.lean) | 2 | 314, 330, 440 |
| 316 | [`Paper.Section01.Theorem_1_3.Rigidity`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Rigidity.lean) | 1 | 317, 415 |
| 317 | [`Paper.Section01.Theorem_1_3.Surfaces`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean) | 3 | 315, 332, 328, 284\* |
| 318 | [`Paper.Section01.Theorem_1_3.WeakLimits`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean) | 4 | 251, 287, 289 |
| 319 | [`Paper.Section01.Theorem_1_4.Distinct`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean) | 3 | 321, 289, 288 |
| 320 | [`Paper.Section01.Theorem_1_4.Proof`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean) | 1 | 319, 291, 332, 328 |
| 321 | [`Paper.Section01.Theorem_1_4.Residual`](GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Residual.lean) | 2 | None |
| 322 | [`Paper.Section02.ClosedGeodesics.Proof`](GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean) | 4 | 275 |
| 323 | [`Paper.Section02.Disintegration.AreaProjection`](GrassmannianEquidistribution/Paper/Section02/Disintegration/AreaProjection.lean) | 1 | 293, 324 |
| 324 | [`Paper.Section02.Disintegration.Proof`](GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean) | 6 | 245, 288 |
| 325 | [`Paper.Section02.Lemma_2_1.AngularFrame`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/AngularFrame.lean) | 1 | 288, 281, 292\* |
| 326 | [`Paper.Section02.Lemma_2_1.Area`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean) | 3 | 285 |
| 327 | [`Paper.Section02.Lemma_2_1.Invariance`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean) | 2 | 343, 302 |
| 328 | [`Paper.Section02.Lemma_2_1.Liouville`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Liouville.lean) | 3 | 325, 326, 329\*, 247\* |
| 329 | [`Paper.Section02.Lemma_2_1.Orthogonal`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Orthogonal.lean) | 2 | 281 |
| 330 | [`Paper.Section02.Lemma_2_1.Proof`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean) | 4 | 248, 251 |
| 331 | [`Paper.Section02.Lemma_2_1.RadialFlow`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean) | 6 | 281, 164\* |
| 332 | [`Paper.Section02.Lemma_2_1.Reference`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean) | 11 | 288, 331, 326, 330, 292\* |
| 333 | [`Paper.Section02.Lemma_2_12.Proof`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean) | 5 | 263, 262, 305 |
| 334 | [`Paper.Section02.Lemma_2_13.Branches`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Branches.lean) | 1 | 336, 263, 93 |
| 335 | [`Paper.Section02.Lemma_2_13.Iteration`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Iteration.lean) | 1 | 333 |
| 336 | [`Paper.Section02.Lemma_2_13.Local`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Local.lean) | 7 | 337, 219, 443, 79 |
| 337 | [`Paper.Section02.Lemma_2_13.Periods`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean) | 5 | 341 |
| 338 | [`Paper.Section02.Lemma_2_13.Proof`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Proof.lean) | 2 | 339, 334, 335 |
| 339 | [`Paper.Section02.Lemma_2_13.Returns`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Returns.lean) | 3 | 336, 305, 91 |
| 340 | [`Paper.Section02.Lemma_2_2.Area`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean) | 5 | 280 |
| 341 | [`Paper.Section02.Lemma_2_2.Directions`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean) | 6 | 280 |
| 342 | [`Paper.Section02.Lemma_2_2.Index`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Index.lean) | 3 | 341, 347 |
| 343 | [`Paper.Section02.Lemma_2_2.Proof`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean) | 6 | 340, 341, 288, 211\* |
| 344 | [`Paper.Section02.Lemma_2_3.Invariance`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Invariance.lean) | 4 | 279 |
| 345 | [`Paper.Section02.Lemma_2_3.Normal`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Normal.lean) | 3 | 303, 173 |
| 346 | [`Paper.Section02.Lemma_2_3.Persistence`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean) | 6 | 279, 331 |
| 347 | [`Paper.Section02.Lemma_2_3.Proof`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean) | 6 | 348, 344, 346 |
| 348 | [`Paper.Section02.Lemma_2_3.Segment`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Segment.lean) | 1 | 345, 174, 322\* |
| 349 | [`Paper.Section02.Lemma_2_4.Proof`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_4/Proof.lean) | 1 | 347, 168 |
| 350 | [`Paper.Section02.Lemma_2_5.FirstIntegral`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_5/FirstIntegral.lean) | 3 | 171, 191, 206 |
| 351 | [`Paper.Section02.Lemma_2_6.Admissible`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Admissible.lean) | 4 | 298, 352 |
| 352 | [`Paper.Section02.Lemma_2_6.Generator`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Generator.lean) | 5 | 272, 350, 83 |
| 353 | [`Paper.Section02.Lemma_2_6.Proof`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Proof.lean) | 1 | 355, 351, 302 |
| 354 | [`Paper.Section02.Lemma_2_6.Series`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Series.lean) | 1 | 353 |
| 355 | [`Paper.Section02.Lemma_2_6.Szego`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Szego.lean) | 6 | 272 |
| 356 | [`Paper.Section02.Lemma_2_7.Abel`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean) | 8 | 60, 61 |
| 357 | [`Paper.Section02.Lemma_2_7.Pairing`](GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean) | 6 | 272, 58 |
| 358 | [`Paper.Section02.SmoothTests.Proof`](GrassmannianEquidistribution/Paper/Section02/SmoothTests/Proof.lean) | 3 | 287, 290 |
| 359 | [`Paper.Section02.Theorem_2_14.Proof`](GrassmannianEquidistribution/Paper/Section02/Theorem_2_14/Proof.lean) | 1 | 300 |
| 360 | [`Paper.Section03.Corollary_3_2.Limits`](GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean) | 2 | 318, 290 |
| 361 | [`Paper.Section03.Corollary_3_2.Oriented`](GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Oriented.lean) | 1 | 362 |
| 362 | [`Paper.Section03.Corollary_3_2.Proof`](GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean) | 3 | 360, 376 |
| 363 | [`Paper.Section03.HyperbolicCycles.Action`](GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean) | 4 | 365, 9 |
| 364 | [`Paper.Section03.HyperbolicCycles.Band`](GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Band.lean) | 4 | 368, 366 |
| 365 | [`Paper.Section03.HyperbolicCycles.Crossing`](GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean) | 3 | 114, 113, 240 |
| 366 | [`Paper.Section03.HyperbolicCycles.Graph`](GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Graph.lean) | 5 | 363, 8 |
| 367 | [`Paper.Section03.HyperbolicCycles.Proof`](GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean) | 2 | 364, 111, 118 |
| 368 | [`Paper.Section03.HyperbolicCycles.Resonance`](GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Resonance.lean) | 6 | 117, 114 |
| 369 | [`Paper.Section03.Lemma_3_1.AngularTests`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/AngularTests.lean) | 7 | 381 |
| 370 | [`Paper.Section03.Lemma_3_1.BoundaryValue`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/BoundaryValue.lean) | 6 | 356, 374 |
| 371 | [`Paper.Section03.Lemma_3_1.CircleParts`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/CircleParts.lean) | 3 | 374, 58, 83 |
| 372 | [`Paper.Section03.Lemma_3_1.Differentiation`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Differentiation.lean) | 3 | 352, 197 |
| 373 | [`Paper.Section03.Lemma_3_1.FiberIntegration`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/FiberIntegration.lean) | 5 | 357, 371, 369 |
| 374 | [`Paper.Section03.Lemma_3_1.GapDerivative`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/GapDerivative.lean) | 4 | 54 |
| 375 | [`Paper.Section03.Lemma_3_1.Oriented`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Oriented.lean) | 1 | 377, 380, 324, 349 |
| 376 | [`Paper.Section03.Lemma_3_1.Proof`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Proof.lean) | 1 | 375, 342, 327 |
| 377 | [`Paper.Section03.Lemma_3_1.RegularLocus`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/RegularLocus.lean) | 1 | 354 |
| 378 | [`Paper.Section03.Lemma_3_1.Representative`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Representative.lean) | 3 | 379 |
| 379 | [`Paper.Section03.Lemma_3_1.Separation`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Separation.lean) | 3 | 267, 272 |
| 380 | [`Paper.Section03.Lemma_3_1.StrictSign`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/StrictSign.lean) | 2 | 373 |
| 381 | [`Paper.Section03.Lemma_3_1.StrongTransport`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/StrongTransport.lean) | 2 | 372, 378 |
| 382 | [`Paper.Section03.Lemma_3_1.Vertical`](GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Vertical.lean) | 2 | 370 |
| 383 | [`Paper.Section03.Proposition_3_4.Admissible`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Admissible.lean) | 1 | 385, 392, 395, 354, 252 |
| 384 | [`Paper.Section03.Proposition_3_4.AngularIntegral`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/AngularIntegral.lean) | 4 | 393 |
| 385 | [`Paper.Section03.Proposition_3_4.AngularLimit`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/AngularLimit.lean) | 1 | 399, 405 |
| 386 | [`Paper.Section03.Proposition_3_4.BranchDensity`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/BranchDensity.lean) | 2 | 384 |
| 387 | [`Paper.Section03.Proposition_3_4.Continuation`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Continuation.lean) | 1 | 236, 304 |
| 388 | [`Paper.Section03.Proposition_3_4.FiberAverage`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/FiberAverage.lean) | 3 | 288 |
| 389 | [`Paper.Section03.Proposition_3_4.Homoclinic`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Homoclinic.lean) | 1 | 2, 88, 297 |
| 390 | [`Paper.Section03.Proposition_3_4.IntrinsicTests`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/IntrinsicTests.lean) | 4 | 372, 183 |
| 391 | [`Paper.Section03.Proposition_3_4.InvariantLocus`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/InvariantLocus.lean) | 1 | 401, 258, 234 |
| 392 | [`Paper.Section03.Proposition_3_4.LiouvilleDensity`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/LiouvilleDensity.lean) | 1 | 386, 388 |
| 393 | [`Paper.Section03.Proposition_3_4.LocalModes`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/LocalModes.lean) | 5 | 192, 186, 356 |
| 394 | [`Paper.Section03.Proposition_3_4.MeasureIdentity`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/MeasureIdentity.lean) | 1 | 226, 358 |
| 395 | [`Paper.Section03.Proposition_3_4.ModePairing`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/ModePairing.lean) | 1 | 269, 270 |
| 396 | [`Paper.Section03.Proposition_3_4.Multipliers`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Multipliers.lean) | 1 | 305, 241 |
| 397 | [`Paper.Section03.Proposition_3_4.Obstruction`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Obstruction.lean) | 1 | 398, 391, 344 |
| 398 | [`Paper.Section03.Proposition_3_4.Patch`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Patch.lean) | 1 | 383, 394, 387, 215 |
| 399 | [`Paper.Section03.Proposition_3_4.PositiveSeries`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/PositiveSeries.lean) | 1 | 190, 229, 231, 393 |
| 400 | [`Paper.Section03.Proposition_3_4.Proof`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Proof.lean) | 1 | 396, 402 |
| 401 | [`Paper.Section03.Proposition_3_4.ReturnValue`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/ReturnValue.lean) | 2 | 14, 257 |
| 402 | [`Paper.Section03.Proposition_3_4.Saddle`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Saddle.lean) | 1 | 403, 265, 180 |
| 403 | [`Paper.Section03.Proposition_3_4.Section`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Section.lean) | 1 | 397, 404, 346, 261 |
| 404 | [`Paper.Section03.Proposition_3_4.Transverse`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Transverse.lean) | 1 | 389, 110 |
| 405 | [`Paper.Section03.Proposition_3_4.WeakTransport`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/WeakTransport.lean) | 3 | 390, 225, 227 |
| 406 | [`Paper.Section03.Proposition_3_5.Analytic`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Analytic.lean) | 1 | 400, 411, 273 |
| 407 | [`Paper.Section03.Proposition_3_5.AnalyticModel`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/AnalyticModel.lean) | 1 | 306 |
| 408 | [`Paper.Section03.Proposition_3_5.Approximation`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Approximation.lean) | 2 | 413, 406, 414 |
| 409 | [`Paper.Section03.Proposition_3_5.Cycles`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Cycles.lean) | 2 | 266, 367, 84 |
| 410 | [`Paper.Section03.Proposition_3_5.Density`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Density.lean) | 1 | 419, 407 |
| 411 | [`Paper.Section03.Proposition_3_5.Homoclinic`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Homoclinic.lean) | 2 | 338, 359, 342, 327 |
| 412 | [`Paper.Section03.Proposition_3_5.Hyperbolic`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Hyperbolic.lean) | 2 | 409, 333, 346 |
| 413 | [`Paper.Section03.Proposition_3_5.Marked`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Marked.lean) | 1 | 418, 412, 411, 299 |
| 414 | [`Paper.Section03.Proposition_3_5.Openness`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean) | 3 | 411, 417, 396, 282, 142 |
| 415 | [`Paper.Section03.Proposition_3_5.Proof`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Proof.lean) | 1 | 408, 410 |
| 416 | [`Paper.Section03.Proposition_3_5.RadialFamily`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialFamily.lean) | 4 | 161, 331 |
| 417 | [`Paper.Section03.Proposition_3_5.RadialTransfer`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialTransfer.lean) | 5 | 421, 261, 264, 91\*, 93\* |
| 418 | [`Paper.Section03.Proposition_3_5.Selection`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Selection.lean) | 2 | 362, 301, 438, 284 |
| 419 | [`Paper.Section03.Proposition_3_5.Transfer`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Transfer.lean) | 1 | 286, 420 |
| 420 | [`Paper.Section03.Proposition_3_5.TransferIndex`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/TransferIndex.lean) | 2 | 274, 347 |
| 421 | [`Paper.Section03.Proposition_3_5.TransverseDisk`](GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/TransverseDisk.lean) | 3 | 416, 131, 191, 106\* |
| 422 | [`Paper.Section04.Proposition_4_3.AngularFourier`](GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AngularFourier.lean) | 10 | 53 |
| 423 | [`Paper.Section04.Proposition_4_3.AreaBound`](GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean) | 4 | 323, 424 |
| 424 | [`Paper.Section04.Proposition_4_3.FiberBound`](GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/FiberBound.lean) | 3 | 209, 422 |
| 425 | [`Paper.Section05.Lemma_5_1.Axis`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean) | 3 | 441, 165 |
| 426 | [`Paper.Section05.Lemma_5_1.Proof`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean) | 3 | 277, 425, 166, 163 |
| 427 | [`Paper.Section05.Lemma_5_2.Corner`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Corner.lean) | 1 | 436 |
| 428 | [`Paper.Section05.Lemma_5_2.Existence`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Existence.lean) | 1 | 277, 430, 427 |
| 429 | [`Paper.Section05.Lemma_5_2.Length`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Length.lean) | 4 | 426, 276, 281 |
| 430 | [`Paper.Section05.Lemma_5_2.Minimum`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Minimum.lean) | 1 | 436, 214\* |
| 431 | [`Paper.Section05.Lemma_5_2.Nondegenerate`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean) | 3 | 435, 244 |
| 432 | [`Paper.Section05.Lemma_5_2.Orbit`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean) | 4 | 437, 428 |
| 433 | [`Paper.Section05.Lemma_5_2.Preserve`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean) | 4 | 429, 159\* |
| 434 | [`Paper.Section05.Lemma_5_2.Proof`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Proof.lean) | 1 | 432, 431 |
| 435 | [`Paper.Section05.Lemma_5_2.Return`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean) | 3 | 335 |
| 436 | [`Paper.Section05.Lemma_5_2.Segment`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Segment.lean) | 2 | 441, 208 |
| 437 | [`Paper.Section05.Lemma_5_2.Trace`](GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Trace.lean) | 3 | 433 |
| 438 | [`Paper.Section06.ResidualSets.Proof`](GrassmannianEquidistribution/Paper/Section06/ResidualSets/Proof.lean) | 3 | None |
| 439 | [`Paper.Section06.WeightedAverages.Proof`](GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean) | 4 | 294 |
| 440 | [`Topology.ClosedGraph`](GrassmannianEquidistribution/Topology/ClosedGraph.lean) | 3 | None |
| 441 | [`Topology.Covering.Loop`](GrassmannianEquidistribution/Topology/Covering/Loop.lean) | 9 | None |
| 442 | [`Topology.Diagonal`](GrassmannianEquidistribution/Topology/Diagonal.lean) | 1 | None |
| 443 | [`Topology.TwoSheeted`](GrassmannianEquidistribution/Topology/TwoSheeted.lean) | 2 | 249 |

## Previous import paths

Replace the suffix of an old import with the linked suffixes. Parentheses count moved declarations. For a narrower import look up the specific name in the TSV. The root import and declaration namespaces are unchanged.

| Before Phase 1 | Current modules |
| --- | --- |
| `Admissible` | [`Paper.Admissible`](GrassmannianEquidistribution/Paper/Admissible.lean) (2) |
| `ConjugatePoints` | [`Geometry.Manifold.Riemannian.Jacobi.ConjugatePoints`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ConjugatePoints.lean) (1) |
| `Equidistribution` | [`Paper.Equidistribution`](GrassmannianEquidistribution/Paper/Equidistribution.lean) (1) |
| `Microlocal.AnalyticAtlas` | [`Analysis.Distribution.AnalyticTransport`](GrassmannianEquidistribution/Analysis/Distribution/AnalyticTransport.lean) (1)<br>[`Dynamics.Flow.AnalyticMotion`](GrassmannianEquidistribution/Dynamics/Flow/AnalyticMotion.lean) (1)<br>[`Paper.ConjugatePoints.AnalyticAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean) (4) |
| `Microlocal.AnalyticBounds` | [`Analysis.Analytic.DerivativeBounds`](GrassmannianEquidistribution/Analysis/Analytic/DerivativeBounds.lean) (3) |
| `Microlocal.AnalyticCovariance` | [`Analysis.Distribution.WaveFrontSet.Analytic.ChangeOfVariables`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean) (5) |
| `Microlocal.AnalyticMotion` | [`Dynamics.Flow.AnalyticMotion`](GrassmannianEquidistribution/Dynamics/Flow/AnalyticMotion.lean) (2) |
| `Microlocal.AnalyticProjection` | [`Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean) (6) |
| `Microlocal.AnalyticPullback` | [`Analysis.Distribution.WaveFrontSet.Analytic.Pullback`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Pullback.lean) (4) |
| `Microlocal.AnalyticSubspace` | [`Analysis.Distribution.WaveFrontSet.Analytic.Subspace`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Subspace.lean) (4) |
| `Microlocal.AnalyticTransport` | [`Analysis.Distribution.WaveFrontSet.Analytic.ConstantTransport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ConstantTransport.lean) (3) |
| `Microlocal.AnalyticVectorField` | [`Analysis.Distribution.Transport`](GrassmannianEquidistribution/Analysis/Distribution/Transport.lean) (1)<br>[`Analysis.Distribution.WaveFrontSet.Analytic.VectorField`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean) (6) |
| `Microlocal.AnalyticWaveFront` | [`Analysis.Distribution.WaveFrontSet.Analytic.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Angular.lean) (1)<br>[`Analysis.Distribution.WaveFrontSet.Analytic.Basic`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean) (9) |
| `Microlocal.AnalyticWitness` | [`Analysis.Distribution.WaveFrontSet.Analytic.Witness`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Witness.lean) (3) |
| `Microlocal.AngularChart` | [`Analysis.Distribution.TestFunction.CutoffSequence`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/CutoffSequence.lean) (1)<br>[`Analysis.Distribution.WaveFrontSet.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Angular.lean) (8)<br>[`Analysis.Distribution.WaveFrontSet.CutoffTest`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/CutoffTest.lean) (1)<br>[`Analysis.Distribution.WaveFrontSet.Smooth.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/Angular.lean) (1)<br>[`Analysis.Fourier.Angular.Expansion`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Expansion.lean) (1)<br>[`Analysis.Fourier.Angular.Transform`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Transform.lean) (1) |
| `Microlocal.AngularCutoff` | [`Analysis.Fourier.Angular.Cutoff`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Cutoff.lean) (6)<br>[`Analysis.Fourier.Angular.Transform`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Transform.lean) (1) |
| `Microlocal.AngularOrbit` | [`Analysis.Distribution.AnalyticTransport`](GrassmannianEquidistribution/Analysis/Distribution/AnalyticTransport.lean) (1)<br>[`Analysis.Distribution.WaveFrontSet.Analytic.VectorField`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean) (1)<br>[`Paper.ConjugatePoints.AnalyticOrbit`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean) (7)<br>[`Paper.ConjugatePoints.Charts`](GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean) (7) |
| `Microlocal.AngularSeries` | [`Analysis.Fourier.Angular.Series`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Series.lean) (8) |
| `Microlocal.BoundedFamily` | [`Analysis.Distribution.WaveFrontSet.Analytic.BoundedFamily`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/BoundedFamily.lean) (2) |
| `Microlocal.ChartSegments` | [`Dynamics.Flow.SmoothMotion`](GrassmannianEquidistribution/Dynamics/Flow/SmoothMotion.lean) (1)<br>[`Paper.ConjugatePoints.ChartSegments`](GrassmannianEquidistribution/Paper/ConjugatePoints/ChartSegments.lean) (2) |
| `Microlocal.CommonCutoffs` | [`Analysis.Distribution.WaveFrontSet.Analytic.CommonCutoffs`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/CommonCutoffs.lean) (2) |
| `Microlocal.ConicSummation` | [`Analysis.Fourier.ConicSummation`](GrassmannianEquidistribution/Analysis/Fourier/ConicSummation.lean) (2) |
| `Microlocal.Cotangent` | [`Analysis.Distribution.WaveFrontSet.Smooth.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/Angular.lean) (1)<br>[`Analysis.Distribution.WaveFrontSet.Smooth.ChangeOfVariables`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/ChangeOfVariables.lean) (1)<br>[`Geometry.Manifold.Riemannian.Jacobi.Cotangent`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Cotangent.lean) (6)<br>[`Paper.ConjugatePoints.AnalyticOrbit`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean) (1) |
| `Microlocal.CutoffDistribution` | [`Analysis.Distribution.WaveFrontSet.Analytic.CutoffDistribution`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/CutoffDistribution.lean) (6) |
| `Microlocal.DerivativeCutoff` | [`Analysis.Distribution.TestFunction.DerivativeCutoff`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/DerivativeCutoff.lean) (6) |
| `Microlocal.FlatExample` | [`Examples.FlatFunction`](GrassmannianEquidistribution/Examples/FlatFunction.lean) (2) |
| `Microlocal.FlatMotion` | [`Examples.FlatMotion`](GrassmannianEquidistribution/Examples/FlatMotion.lean) (9) |
| `Microlocal.FlatPlane` | [`Paper.Examples.FlatPlane`](GrassmannianEquidistribution/Paper/Examples/FlatPlane.lean) (6) |
| `Microlocal.FlatWaveFront` | [`Paper.Examples.FlatWaveFront`](GrassmannianEquidistribution/Paper/Examples/FlatWaveFront.lean) (7) |
| `Microlocal.FlowAtlas` | [`Dynamics.Flow.SmoothMotion`](GrassmannianEquidistribution/Dynamics/Flow/SmoothMotion.lean) (1)<br>[`Paper.ConjugatePoints.AnalyticAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean) (4)<br>[`Paper.ConjugatePoints.FlowAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/FlowAtlas.lean) (4) |
| `Microlocal.FlowInvariance` | [`Dynamics.Flow.Invariance`](GrassmannianEquidistribution/Dynamics/Flow/Invariance.lean) (3) |
| `Microlocal.FourierConvention` | [`Analysis.Distribution.WaveFrontSet.FourierConvention`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/FourierConvention.lean) (5) |
| `Microlocal.FourierGrowth` | [`Analysis.Fourier.DerivativeBounds`](GrassmannianEquidistribution/Analysis/Fourier/DerivativeBounds.lean) (2) |
| `Microlocal.GermTransport` | [`Analysis.Distribution.Germ`](GrassmannianEquidistribution/Analysis/Distribution/Germ.lean) (4)<br>[`Analysis.Distribution.Transport`](GrassmannianEquidistribution/Analysis/Distribution/Transport.lean) (1)<br>[`Paper.ConjugatePoints.ChartSegments`](GrassmannianEquidistribution/Paper/ConjugatePoints/ChartSegments.lean) (1) |
| `Microlocal.Growth` | [`Analysis.Analytic.Growth`](GrassmannianEquidistribution/Analysis/Analytic/Growth.lean) (1)<br>[`Analysis.Distribution.TestFunction.WeightedCutoff`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/WeightedCutoff.lean) (2) |
| `Microlocal.HardySeries` | [`Analysis.Fourier.Angular.HardySeries`](GrassmannianEquidistribution/Analysis/Fourier/Angular/HardySeries.lean) (7) |
| `Microlocal.JacobiIndex` | [`Geometry.Manifold.Riemannian.IndexForm.Scalar`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean) (4) |
| `Microlocal.LatticeExpansion` | [`Analysis.Distribution.WaveFrontSet.Analytic.LatticeExpansion`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/LatticeExpansion.lean) (1) |
| `Microlocal.LieTransport` | [`Geometry.Manifold.Riemannian.Jacobi.LieTransport`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/LieTransport.lean) (2) |
| `Microlocal.LineMeasure` | [`Analysis.Distribution.WaveFrontSet.Smooth.LineMeasure`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/LineMeasure.lean) (8) |
| `Microlocal.ModeCalculus` | [`Analysis.Fourier.Angular.ModeCalculus`](GrassmannianEquidistribution/Analysis/Fourier/Angular/ModeCalculus.lean) (8) |
| `Microlocal.Mollification` | [`Analysis.Distribution.TestFunction.Mollification`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/Mollification.lean) (5) |
| `Microlocal.NonstationaryPhase` | [`Analysis.Distribution.WaveFrontSet.Analytic.NonstationaryPhase`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/NonstationaryPhase.lean) (3) |
| `Microlocal.OneSided` | [`Analysis.Distribution.WaveFrontSet.Smooth.OneSided`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/OneSided.lean) (2) |
| `Microlocal.PathSeries` | [`Analysis.ODE.PathSeries`](GrassmannianEquidistribution/Analysis/ODE/PathSeries.lean) (4) |
| `Microlocal.PhaseDirection` | [`Analysis.Distribution.WaveFrontSet.Analytic.PhaseDirection`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/PhaseDirection.lean) (7) |
| `Microlocal.PhaseIntegral` | [`Analysis.Distribution.WaveFrontSet.Analytic.PhaseIntegral`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/PhaseIntegral.lean) (5) |
| `Microlocal.PicardInverse` | [`Analysis.ODE.PicardInverse`](GrassmannianEquidistribution/Analysis/ODE/PicardInverse.lean) (3) |
| `Microlocal.PicardPath` | [`Analysis.ODE.PicardPath`](GrassmannianEquidistribution/Analysis/ODE/PicardPath.lean) (2) |
| `Microlocal.PositiveModes` | [`Analysis.Fourier.Angular.PositiveModes`](GrassmannianEquidistribution/Analysis/Fourier/Angular/PositiveModes.lean) (4) |
| `Microlocal.Rotation` | [`Geometry.Manifold.Riemannian.Surface.Rotation`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Rotation.lean) (8) |
| `Microlocal.SeriesPrimitive` | [`Analysis.Fourier.Angular.SeriesPrimitive`](GrassmannianEquidistribution/Analysis/Fourier/Angular/SeriesPrimitive.lean) (6) |
| `Microlocal.SmoothInclusion` | [`Analysis.Distribution.WaveFrontSet.Analytic.SmoothInclusion`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SmoothInclusion.lean) (3) |
| `Microlocal.SmoothMotion` | [`Dynamics.Flow.SmoothMotion`](GrassmannianEquidistribution/Dynamics/Flow/SmoothMotion.lean) (7) |
| `Microlocal.SmoothOrbit` | [`Analysis.Distribution.AnalyticTransport`](GrassmannianEquidistribution/Analysis/Distribution/AnalyticTransport.lean) (1)<br>[`Analysis.Distribution.Transport`](GrassmannianEquidistribution/Analysis/Distribution/Transport.lean) (1)<br>[`Analysis.Distribution.WaveFrontSet.Smooth.Transport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/Transport.lean) (1)<br>[`Paper.ConjugatePoints.SmoothOrbit`](GrassmannianEquidistribution/Paper/ConjugatePoints/SmoothOrbit.lean) (4) |
| `Microlocal.SurfaceAtlas` | [`Paper.ConjugatePoints.SurfaceAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/SurfaceAtlas.lean) (5) |
| `Microlocal.SurfaceFrame` | [`Analysis.Normed.Module.ProductCoordinates`](GrassmannianEquidistribution/Analysis/Normed/Module/ProductCoordinates.lean) (4)<br>[`Geometry.Manifold.Riemannian.Surface.Frame`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Frame.lean) (11) |
| `Microlocal.Symbol` | [`Analysis.Distribution.WaveFrontSet.Analytic.Symbol`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Symbol.lean) (4) |
| `Microlocal.TaylorCriterion` | [`Analysis.Analytic.TaylorCriterion`](GrassmannianEquidistribution/Analysis/Analytic/TaylorCriterion.lean) (1) |
| `Microlocal.TestMotion` | [`Analysis.Distribution.TestFunction.TimeSlice`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/TimeSlice.lean) (6) |
| `Microlocal.Transport` | [`Analysis.Distribution.WaveFrontSet.Smooth.Transport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/Transport.lean) (6) |
| `Microlocal.TransportIdentity` | [`Analysis.Distribution.WaveFrontSet.Analytic.TransportIdentity`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/TransportIdentity.lean) (3) |
| `Microlocal.Variation` | [`Dynamics.Flow.Variation`](GrassmannianEquidistribution/Dynamics/Flow/Variation.lean) (2) |
| `Microlocal.WeakMotion` | [`Dynamics.Flow.WeakMotion`](GrassmannianEquidistribution/Dynamics/Flow/WeakMotion.lean) (3) |
| `Microlocal.WeightedLeibniz` | [`Analysis.Distribution.WaveFrontSet.Analytic.WeightedLeibniz`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/WeightedLeibniz.lean) (7) |
