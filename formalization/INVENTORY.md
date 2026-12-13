# Library inventory

Run `python3 scripts/inventory.py` after `lake build` to check these tables. Use `--write` to refresh them after a source change. The [declaration index](declarations.tsv) gives one row per handwritten declaration, including the source line, previous module and Lean axiom set.

## Counts by subject

The definition and theorem columns give public / private counts. Structures and abbreviations have their own columns. Imports count direct source lines including proof-only imports. The root, examples written with `example`, test drivers and compiler-generated constants are excluded.

| Subject | Modules | Defs | Structures | Abbrevs | Theorems | Local imports | Tau Ceti | Mathlib |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Normed spaces | 1 | 2 / 0 | 0 | 0 | 2 / 0 | 0 | 0 | 1 |
| Real analytic estimates | 3 | 0 / 0 | 0 | 0 | 3 / 2 | 0 | 1 | 6 |
| Smooth wave front sets | 5 | 2 / 0 | 0 | 0 | 17 / 1 | 4 | 7 | 0 |
| Analytic wave front sets | 20 | 9 / 0 | 1 | 0 | 60 / 15 | 41 | 22 | 8 |
| Shared wave front estimates | 3 | 2 / 1 | 0 | 0 | 4 / 7 | 6 | 2 | 1 |
| Distributions and test functions | 8 | 7 / 0 | 1 | 0 | 17 / 5 | 4 | 8 | 1 |
| Fourier analysis | 10 | 8 / 1 | 1 | 0 | 27 / 9 | 10 | 9 | 9 |
| Analytic ODEs | 3 | 1 / 1 | 0 | 0 | 5 / 2 | 2 | 2 | 0 |
| Local flows | 5 | 3 / 0 | 1 | 0 | 15 / 1 | 7 | 7 | 1 |
| Riemannian geometry | 6 | 6 / 0 | 2 | 0 | 23 / 1 | 4 | 1 | 8 |
| Independent examples | 2 | 3 / 0 | 0 | 0 | 8 / 0 | 5 | 1 | 0 |
| Paper, angular charts | 7 | 11 / 0 | 7 | 0 | 21 / 0 | 21 | 1 | 0 |
| Paper, flat regression | 2 | 4 / 0 | 0 | 2 | 6 / 1 | 4 | 0 | 0 |
| Paper, definitions | 2 | 2 / 0 | 1 | 0 | 0 / 0 | 0 | 0 | 3 |
| Total | 77 | 60 / 3 | 14 | 2 | 208 / 44 | 108 | 61 | 38 |

## Dependencies between subjects

Each row lists other subjects imported directly. Within-subject imports are omitted. The graph of individual modules is acyclic. Grouping modules by topic can hide their order.

| Subject | Direct local inputs |
| --- | --- |
| Normed spaces | None |
| Real analytic estimates | None |
| Smooth wave front sets | Distributions and test functions, Shared wave front estimates |
| Analytic wave front sets | Distributions and test functions, Fourier analysis, Real analytic estimates, Shared wave front estimates, Smooth wave front sets |
| Shared wave front estimates | Distributions and test functions, Fourier analysis |
| Distributions and test functions | None |
| Fourier analysis | Distributions and test functions, Normed spaces, Real analytic estimates |
| Analytic ODEs | None |
| Local flows | Analytic ODEs, Distributions and test functions |
| Riemannian geometry | Normed spaces |
| Independent examples | Analytic wave front sets, Distributions and test functions, Fourier analysis, Local flows, Riemannian geometry |
| Paper, angular charts | Analytic wave front sets, Distributions and test functions, Fourier analysis, Local flows, Riemannian geometry, Smooth wave front sets |
| Paper, flat regression | Analytic wave front sets, Independent examples, Paper, angular charts |
| Paper, definitions | None |

In the TSV, local dependencies follow references in elaborated types and values through compiler helpers until they reach another source declaration. Tau Ceti references use the same stopping rule and are identified by their defining module. They include instances. A reference in a type alone does not certify an application of a theorem. See [the proof map](INFRASTRUCTURE.md) for that distinction. Private names omit Lean's file-specific prefix.

## Module map

Names below omit the package prefix `GrassmannianEquidistribution.`. Each dependency number refers to a row of this table. An asterisk marks a proof-only local import. The root adds 7 public imports and reaches every row.

| No. | Module | Declarations | Direct local inputs |
| ---: | --- | ---: | --- |
| 1 | [`Analysis.Analytic.DerivativeBounds`](GrassmannianEquidistribution/Analysis/Analytic/DerivativeBounds.lean) | 3 | None |
| 2 | [`Analysis.Analytic.Growth`](GrassmannianEquidistribution/Analysis/Analytic/Growth.lean) | 1 | None |
| 3 | [`Analysis.Analytic.TaylorCriterion`](GrassmannianEquidistribution/Analysis/Analytic/TaylorCriterion.lean) | 1 | None |
| 4 | [`Analysis.Distribution.AnalyticTransport`](GrassmannianEquidistribution/Analysis/Distribution/AnalyticTransport.lean) | 3 | 11 |
| 5 | [`Analysis.Distribution.Germ`](GrassmannianEquidistribution/Analysis/Distribution/Germ.lean) | 4 | None |
| 6 | [`Analysis.Distribution.TestFunction.CutoffSequence`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/CutoffSequence.lean) | 1 | None |
| 7 | [`Analysis.Distribution.TestFunction.DerivativeCutoff`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/DerivativeCutoff.lean) | 6 | 6, 8 |
| 8 | [`Analysis.Distribution.TestFunction.Mollification`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/Mollification.lean) | 5 | None |
| 9 | [`Analysis.Distribution.TestFunction.TimeSlice`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/TimeSlice.lean) | 6 | None |
| 10 | [`Analysis.Distribution.TestFunction.WeightedCutoff`](GrassmannianEquidistribution/Analysis/Distribution/TestFunction/WeightedCutoff.lean) | 2 | 6 |
| 11 | [`Analysis.Distribution.Transport`](GrassmannianEquidistribution/Analysis/Distribution/Transport.lean) | 3 | None |
| 12 | [`Analysis.Distribution.WaveFrontSet.Analytic.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Angular.lean) | 1 | 13, 32 |
| 13 | [`Analysis.Distribution.WaveFrontSet.Analytic.Basic`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean) | 9 | 18, 33 |
| 14 | [`Analysis.Distribution.WaveFrontSet.Analytic.BoundedFamily`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/BoundedFamily.lean) | 2 | 13 |
| 15 | [`Analysis.Distribution.WaveFrontSet.Analytic.ChangeOfVariables`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean) | 5 | 23 |
| 16 | [`Analysis.Distribution.WaveFrontSet.Analytic.CommonCutoffs`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/CommonCutoffs.lean) | 2 | 23 |
| 17 | [`Analysis.Distribution.WaveFrontSet.Analytic.ConstantTransport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ConstantTransport.lean) | 3 | 29, 39 |
| 18 | [`Analysis.Distribution.WaveFrontSet.Analytic.CutoffDistribution`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/CutoffDistribution.lean) | 6 | 6, 34 |
| 19 | [`Analysis.Distribution.WaveFrontSet.Analytic.LatticeExpansion`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/LatticeExpansion.lean) | 1 | 22 |
| 20 | [`Analysis.Distribution.WaveFrontSet.Analytic.NonstationaryPhase`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/NonstationaryPhase.lean) | 3 | 2, 7, 10, 22 |
| 21 | [`Analysis.Distribution.WaveFrontSet.Analytic.PhaseDirection`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/PhaseDirection.lean) | 7 | 27 |
| 22 | [`Analysis.Distribution.WaveFrontSet.Analytic.PhaseIntegral`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/PhaseIntegral.lean) | 5 | 21, 30 |
| 23 | [`Analysis.Distribution.WaveFrontSet.Analytic.Pullback`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Pullback.lean) | 4 | 19, 20, 31, 48 |
| 24 | [`Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean) | 6 | 16, 25, 49 |
| 25 | [`Analysis.Distribution.WaveFrontSet.Analytic.SmoothInclusion`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SmoothInclusion.lean) | 3 | 13 |
| 26 | [`Analysis.Distribution.WaveFrontSet.Analytic.Subspace`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Subspace.lean) | 4 | 17, 25, 37 |
| 27 | [`Analysis.Distribution.WaveFrontSet.Analytic.Symbol`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Symbol.lean) | 4 | 1 |
| 28 | [`Analysis.Distribution.WaveFrontSet.Analytic.TransportIdentity`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/TransportIdentity.lean) | 3 | 30, 34 |
| 29 | [`Analysis.Distribution.WaveFrontSet.Analytic.VectorField`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean) | 7 | 4, 7, 10, 13, 27, 28 |
| 30 | [`Analysis.Distribution.WaveFrontSet.Analytic.WeightedLeibniz`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/WeightedLeibniz.lean) | 7 | None |
| 31 | [`Analysis.Distribution.WaveFrontSet.Analytic.Witness`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Witness.lean) | 3 | 2, 14 |
| 32 | [`Analysis.Distribution.WaveFrontSet.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Angular.lean) | 8 | 33, 40, 41, 44 |
| 33 | [`Analysis.Distribution.WaveFrontSet.CutoffTest`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/CutoffTest.lean) | 1 | 6, 34 |
| 34 | [`Analysis.Distribution.WaveFrontSet.FourierConvention`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/FourierConvention.lean) | 5 | None |
| 35 | [`Analysis.Distribution.WaveFrontSet.Smooth.Angular`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/Angular.lean) | 2 | 32, 36 |
| 36 | [`Analysis.Distribution.WaveFrontSet.Smooth.ChangeOfVariables`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/ChangeOfVariables.lean) | 1 | None |
| 37 | [`Analysis.Distribution.WaveFrontSet.Smooth.LineMeasure`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/LineMeasure.lean) | 8 | 34 |
| 38 | [`Analysis.Distribution.WaveFrontSet.Smooth.OneSided`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/OneSided.lean) | 2 | None |
| 39 | [`Analysis.Distribution.WaveFrontSet.Smooth.Transport`](GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Smooth/Transport.lean) | 7 | 11 |
| 40 | [`Analysis.Fourier.Angular.Cutoff`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Cutoff.lean) | 6 | 8, 47 |
| 41 | [`Analysis.Fourier.Angular.Expansion`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Expansion.lean) | 1 | None |
| 42 | [`Analysis.Fourier.Angular.HardySeries`](GrassmannianEquidistribution/Analysis/Fourier/Angular/HardySeries.lean) | 7 | 45 |
| 43 | [`Analysis.Fourier.Angular.ModeCalculus`](GrassmannianEquidistribution/Analysis/Fourier/Angular/ModeCalculus.lean) | 8 | 47, 50 |
| 44 | [`Analysis.Fourier.Angular.PositiveModes`](GrassmannianEquidistribution/Analysis/Fourier/Angular/PositiveModes.lean) | 4 | None |
| 45 | [`Analysis.Fourier.Angular.Series`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Series.lean) | 8 | 41, 46 |
| 46 | [`Analysis.Fourier.Angular.SeriesPrimitive`](GrassmannianEquidistribution/Analysis/Fourier/Angular/SeriesPrimitive.lean) | 6 | 43 |
| 47 | [`Analysis.Fourier.Angular.Transform`](GrassmannianEquidistribution/Analysis/Fourier/Angular/Transform.lean) | 2 | None |
| 48 | [`Analysis.Fourier.ConicSummation`](GrassmannianEquidistribution/Analysis/Fourier/ConicSummation.lean) | 2 | None |
| 49 | [`Analysis.Fourier.DerivativeBounds`](GrassmannianEquidistribution/Analysis/Fourier/DerivativeBounds.lean) | 2 | 2, 3 |
| 50 | [`Analysis.Normed.Module.ProductCoordinates`](GrassmannianEquidistribution/Analysis/Normed/Module/ProductCoordinates.lean) | 4 | None |
| 51 | [`Analysis.ODE.PathSeries`](GrassmannianEquidistribution/Analysis/ODE/PathSeries.lean) | 4 | None |
| 52 | [`Analysis.ODE.PicardInverse`](GrassmannianEquidistribution/Analysis/ODE/PicardInverse.lean) | 3 | 51 |
| 53 | [`Analysis.ODE.PicardPath`](GrassmannianEquidistribution/Analysis/ODE/PicardPath.lean) | 2 | 52 |
| 54 | [`Dynamics.Flow.AnalyticMotion`](GrassmannianEquidistribution/Dynamics/Flow/AnalyticMotion.lean) | 3 | 53, 56 |
| 55 | [`Dynamics.Flow.Invariance`](GrassmannianEquidistribution/Dynamics/Flow/Invariance.lean) | 3 | 11, 58 |
| 56 | [`Dynamics.Flow.SmoothMotion`](GrassmannianEquidistribution/Dynamics/Flow/SmoothMotion.lean) | 9 | 9 |
| 57 | [`Dynamics.Flow.Variation`](GrassmannianEquidistribution/Dynamics/Flow/Variation.lean) | 2 | 56 |
| 58 | [`Dynamics.Flow.WeakMotion`](GrassmannianEquidistribution/Dynamics/Flow/WeakMotion.lean) | 3 | 56 |
| 59 | [`Examples.FlatFunction`](GrassmannianEquidistribution/Examples/FlatFunction.lean) | 2 | 24 |
| 60 | [`Examples.FlatMotion`](GrassmannianEquidistribution/Examples/FlatMotion.lean) | 9 | 4, 42, 56, 65 |
| 61 | [`Geometry.Manifold.Riemannian.IndexForm.Scalar`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean) | 4 | None |
| 62 | [`Geometry.Manifold.Riemannian.Jacobi.ConjugatePoints`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/ConjugatePoints.lean) | 1 | None |
| 63 | [`Geometry.Manifold.Riemannian.Jacobi.Cotangent`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Cotangent.lean) | 6 | 61 |
| 64 | [`Geometry.Manifold.Riemannian.Jacobi.LieTransport`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/LieTransport.lean) | 2 | 63 |
| 65 | [`Geometry.Manifold.Riemannian.Surface.Frame`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Frame.lean) | 11 | 50, 66 |
| 66 | [`Geometry.Manifold.Riemannian.Surface.Rotation`](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Rotation.lean) | 8 | None |
| 67 | [`Paper.Admissible`](GrassmannianEquidistribution/Paper/Admissible.lean) | 2 | None |
| 68 | [`Paper.ConjugatePoints.AnalyticAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean) | 8 | 54, 69, 74 |
| 69 | [`Paper.ConjugatePoints.AnalyticOrbit`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean) | 8 | 12, 15, 24, 29, 71 |
| 70 | [`Paper.ConjugatePoints.ChartSegments`](GrassmannianEquidistribution/Paper/ConjugatePoints/ChartSegments.lean) | 3 | 5, 55, 71 |
| 71 | [`Paper.ConjugatePoints.Charts`](GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean) | 7 | 41, 64 |
| 72 | [`Paper.ConjugatePoints.FlowAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/FlowAtlas.lean) | 4 | 57, 70 |
| 73 | [`Paper.ConjugatePoints.SmoothOrbit`](GrassmannianEquidistribution/Paper/ConjugatePoints/SmoothOrbit.lean) | 4 | 35, 38, 39, 71 |
| 74 | [`Paper.ConjugatePoints.SurfaceAtlas`](GrassmannianEquidistribution/Paper/ConjugatePoints/SurfaceAtlas.lean) | 5 | 65, 72 |
| 75 | [`Paper.Equidistribution`](GrassmannianEquidistribution/Paper/Equidistribution.lean) | 1 | None |
| 76 | [`Paper.Examples.FlatPlane`](GrassmannianEquidistribution/Paper/Examples/FlatPlane.lean) | 6 | 77 |
| 77 | [`Paper.Examples.FlatWaveFront`](GrassmannianEquidistribution/Paper/Examples/FlatWaveFront.lean) | 7 | 60, 68, 17\* |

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
