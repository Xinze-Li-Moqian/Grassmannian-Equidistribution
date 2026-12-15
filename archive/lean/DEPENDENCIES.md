# Mathematical dependency map

Start at [Statements](../../formalization/Grassmannian/Paper/Definitions/) for the problems and [Main](../../formalization/Grassmannian/Paper/Main.lean) for the public imports. Arrows point from prerequisites to conclusions. The numbers count distinct open mathematical declarations in proof terms. The two branches share definitions, geometry and compactness arguments. Each [statement](../../formalization/Grassmannian/Paper/Definitions/) can be imported without loading any of the nine inputs.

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

[Unit tangent bundle](../../formalization/Grassmannian/Geometry/UnitTangentBundle/Surface.lean) and [SurfaceLaws](../../formalization/Grassmannian/MeasureTheory/InvariantMeasures/SurfaceLaws.lean) connect the geometric constructions with measures. The sphere belongs to the metric. Radial transport puts measures for nearby metrics on a fixed compact space. The invariant probability on a marked orbit includes the opposite orientation and is divided by its period. The period enters exactly once as a weight in the cumulative law. [ClosedGeodesics](../../formalization/Grassmannian/Paper/Preliminaries/ClosedGeodesics.lean) identifies the flow formulation with unit-speed closed geodesics. The period need not be prime.

## Conjugate points and rigidity

1. [Index criterion](../../formalization/Grassmannian/Paper/Preliminaries/ConjugatePoints.lean) and [ClosedNoConjugate](../../formalization/Grassmannian/Paper/Preliminaries/ClosedNoConjugate.lean) supply the geometric openness and closedness results. The proofs use the whole parameter line.
2. [Projection](../../formalization/Grassmannian/Analysis/Fourier/Projection.lean), [TestConvergence](../../formalization/Grassmannian/Analysis/Fourier/TestConvergence.lean) and [Expansion](../../formalization/Grassmannian/Analysis/Fourier/Expansion.lean) give smooth tests and distributional Fourier inversion. [SupportInclusion](../../formalization/Grassmannian/Paper/Theorem_1_3/Lemma_3_1/Proof.lean) uses the remaining singular-support input, the gap calculation and the Jacobi obstruction. The orientation cover handles nonorientable surfaces.
3. [UniformMass](../../formalization/Grassmannian/Paper/Theorem_1_3/Corollary_3_2/UniformMass.lean) uses a continuous test in the open locus. [LengthFraction](../../formalization/Grassmannian/Paper/Theorem_1_3/Corollary_3_2/LengthFraction.lean) converts its uniform bound into an eventual lower bound on the length fraction. [Corollary 3.2](../../formalization/Grassmannian/Paper/Theorem_1_3/Corollary_3_2/Proof.lean) yields a member and hence the [periodic mark](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_4/GenericMetrics/SelectPrimeMark.lean). The positive constant depends on the metric, while the threshold may depend on the sequence.
4. [ContactReturn](../../formalization/Grassmannian/Dynamics/Contact/ContactReturn.lean) proves the transverse area criterion. Generic jets, hyperbolic perturbation, stable graphs and homoclinic intersections enter the periodic dynamics. On the analytic model, [Saturation](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/Saturation.lean) and [AnalyticRigidity](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_2/Proof.lean) relate regularity and vanishing near the orbit to global uniqueness. [Density](../../formalization/Grassmannian/Paper/Theorem_1_3/Proposition_4_4/Proof.lean) uses approximation and descent. The closed graph upgrades density to generic uniqueness. Every cluster probability of the averages with the prescribed projection is admissible, giving the convergence assertion of 1.3.

## Individual orbits and assembly

For negative Euler characteristic, [Approximation](../../formalization/Grassmannian/Paper/Theorem_1_4/Proposition_6_2/Proof.lean) uses the hyperbolic model, currents, angular rigidity and diagonal selection. [OrbitPersistence](../../formalization/Grassmannian/Paper/Theorem_1_4/Lemma_6_1/Proof.lean) supplies the weak continuity used in [MarkedLength](../../formalization/Grassmannian/Paper/Theorem_1_4/Lemma_6_1/MarkedLength.lean). Comparison of the two minimizing curves gives the derivative. Residual selection excludes all earlier geometric traces. For nonnegative Euler characteristic the [relevant interior is empty](../../formalization/Grassmannian/Paper/Theorem_1_4/NonnegativeEuler.lean).

[Theorem 1.1](../../formalization/Grassmannian/Paper/Theorem_1_1/Proof.lean) combines the relative generic statements on the two open sets. Their omitted frontier is nowhere dense. On the interior without conjugate points the total period diverges, so individual convergence gives cumulative convergence. [Theorem 1.2](../../formalization/Grassmannian/Paper/Theorem_1_2/Proof.lean) passes from full support and nearby periodic vectors to smooth perturbations with the prescribed tangent vector.

## Proof entry points

[Theorem 1.3](../../formalization/Grassmannian/Paper/Theorem_1_3/Proof.lean) combines density of rigid metrics with the closed graph argument. [Theorem 1.4](../../formalization/Grassmannian/Paper/Theorem_1_4/Proof.lean) separates the negative Euler characteristic case from the empty interior case. The two files import neither each other nor the final assembly. [Theorem 1.1](../../formalization/Grassmannian/Paper/Theorem_1_1/Proof.lean) imports both. [Theorem 1.2](../../formalization/Grassmannian/Paper/Theorem_1_2/Proof.lean) imports 1.1. The [source guide](../../formalization/README.md) lists the intermediate results for each branch.

## Independent results and proof inspection

[ThreeTimes](../../formalization/Grassmannian/Geometry/Jacobi/ThreeTimes.lean), [Fundamental](../../formalization/Grassmannian/Geometry/Jacobi/Fundamental.lean) and [Transport](../../formalization/Grassmannian/Geometry/Jacobi/Transport.lean) give the scalar sign criterion, three-time relation and a weak obstruction. Applying these directly to the distribution on the geometric bundle still requires a smooth transport identification. [CapVariance](../../formalization/Grassmannian/MeasureTheory/Probability/CapVariance.lean), [AffineMoments](../../formalization/Grassmannian/Analysis/Calculus/AffineMoments.lean) and the [torus example](../../formalization/Grassmannian/Paper/Examples/TorusCounterexample.lean) are also exported independently.

The [input ledger](OBLIGATIONS.md) indexes all outstanding statements. Run `python3 formalization/tools/verify.py --out /tmp/grass-audit` at the repository root. In `deps.tsv.gz` each row has a declaration ID, name, owner module, kind, instance and class flags, type and body sizes, and three lists of prerequisite IDs. These lists distinguish types, values and structural links. `summary.json` records closures and exact admission names. The [verification of the current layout](ORGANIZATION.md) gives the counts for each proof.
