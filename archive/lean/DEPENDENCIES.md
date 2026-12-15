# Mathematical dependency map

Start at [Statements](../../formalization/Grassmannian/Theorems/Statements.lean) for the problems and [Main](../../formalization/Grassmannian/Theorems/Main.lean) for their assembly. Arrows point from prerequisites to conclusions. The numbers count distinct open mathematical declarations in proof terms. The two branches share definitions, geometry, and compactness arguments.

~~~text
Li–Staffa ──► generic projected convergence ───────────┐
      └─────► periodic mark with conjugate points     │
                    │                                 │
         support, dynamics, analytic rigidity         │
                    ▼                                 ▼
       dense rigidity ──► 1.3 (8) ───────────────► 1.1 (9) ──► 1.2 (9)
                                                      ▲
       Bonahon ──► nearby approximation ──► 1.4 (1) ──┘
~~~

## Common objects

[UnitBundle](../../formalization/Grassmannian/Geometry/UnitBundle.lean) and [SurfaceLaws](../../formalization/Grassmannian/Measures/SurfaceLaws.lean) connect the geometric constructions with measures. The sphere belongs to the metric. Radial transport puts measures for nearby metrics on a fixed compact space. The invariant probability on a marked orbit includes the opposite orientation and is divided by its period. The period enters exactly once as a weight in the cumulative law. [ClosedGeodesics](../../formalization/Grassmannian/Measures/ClosedGeodesics.lean) identifies the flow formulation with unit-speed closed geodesics. The period need not be prime.

## Conjugate points and rigidity

1. [IndexCriterion](../../formalization/Grassmannian/Jacobi/IndexCriterion.lean) and [ClosedNoConjugate](../../formalization/Grassmannian/Jacobi/ClosedNoConjugate.lean) supply the geometric openness and closedness results. The proofs use the whole parameter line.
2. [Projection](../../formalization/Grassmannian/Fourier/Projection.lean), [TestConvergence](../../formalization/Grassmannian/Fourier/TestConvergence.lean) and [Expansion](../../formalization/Grassmannian/Fourier/Expansion.lean) give smooth tests and distributional Fourier inversion. [SupportInclusion](../../formalization/Grassmannian/Support/SupportInclusion.lean) uses the remaining singular-support input, the gap calculation and the Jacobi obstruction. The orientation cover handles nonorientable surfaces.
3. [UniformMass](../../formalization/Grassmannian/Support/UniformMass.lean) uses a continuous test in the open locus. [ConjugateMember](../../formalization/Grassmannian/Support/ConjugateMember.lean) converts its uniform bound into an eventual lower bound on the length fraction. This yields a member and hence the [periodic mark](../../formalization/Grassmannian/Dynamics/SelectPrimeMark.lean). The positive constant depends on the metric, while the threshold may depend on the sequence.
4. [ContactReturn](../../formalization/Grassmannian/Dynamics/ContactReturn.lean) proves the transverse area criterion. Generic jets, hyperbolic perturbation, stable graphs and homoclinic intersections enter the periodic dynamics. On the analytic model, [Saturation](../../formalization/Grassmannian/Rigidity/Saturation.lean) and [AnalyticRigidity](../../formalization/Grassmannian/Rigidity/AnalyticRigidity.lean) relate regularity and vanishing near the orbit to global uniqueness. [Density](../../formalization/Grassmannian/Rigidity/Density.lean) uses approximation and descent. The closed graph upgrades density to generic uniqueness. Every cluster probability of the averages with the prescribed projection is admissible, giving the convergence assertion of 1.3.

## Individual orbits and assembly

For negative Euler characteristic, [Approximation](../../formalization/Grassmannian/Selection/Approximation.lean) uses the hyperbolic model, currents, angular rigidity and diagonal selection. [OrbitPersistence](../../formalization/Grassmannian/Selection/OrbitPersistence.lean) supplies the weak continuity used in [MarkedLength](../../formalization/Grassmannian/Selection/MarkedLength.lean). Comparison of the two minimizing curves gives the derivative. Residual selection excludes all earlier geometric traces. For nonnegative Euler characteristic the [relevant interior is empty](../../formalization/Grassmannian/Geometry/EmptyInteriorOfNonnegativeEuler.lean).

[Reduction](../../formalization/Grassmannian/Theorems/Reduction.lean) combines the relative generic statements on the two open sets. Their omitted frontier is nowhere dense. On the interior without conjugate points the total period diverges, so individual convergence gives cumulative convergence. [Closing](../../formalization/Grassmannian/Theorems/Closing.lean) passes from full support and nearby periodic vectors to smooth perturbations with the prescribed tangent vector.

## Independent results and proof inspection

[ThreeTimes](../../formalization/Grassmannian/Jacobi/ThreeTimes.lean), [Fundamental](../../formalization/Grassmannian/Jacobi/Fundamental.lean) and [Transport](../../formalization/Grassmannian/Jacobi/Transport.lean) give the scalar sign criterion, three-time relation and a weak obstruction. Applying these directly to the distribution on the geometric bundle still requires a smooth transport identification. [CapVariance](../../formalization/Grassmannian/Angular/CapVariance.lean), [AffineMoments](../../formalization/Grassmannian/Selection/AffineMoments.lean) and the [torus example](../../formalization/Grassmannian/Examples/TorusCounterexample.lean) are also exported independently.

The [input ledger](OBLIGATIONS.md) indexes all outstanding statements. Run `python3 formalization/tools/verify.py --out /tmp/grass-audit` at the repository root. In `deps.tsv.gz` each row has a declaration ID, name, owner module, kind, instance and class flags, type and body sizes, and three lists of prerequisite IDs. These lists distinguish types, values and structural links. `summary.json` records closures and exact admission names. The [verification report](VERIFICATION.md) specifies the counts.
