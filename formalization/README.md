# Grassmannian

This is the Lean project for equidistribution and smooth closing on closed connected surfaces. There is one Lake target. Import `Grassmannian` for the full library or a specific module for a smaller dependency set.

**The four principal results are conditional.** Nine outstanding statements are isolated in [External](Grassmannian/External/). They are the only admitted proofs in the project. The [obligation guide](../docs/lean/OBLIGATIONS.md) explains the precise scope and use of each input.

## Build and verify

Run the following commands in this directory with elan and Python 3 installed.

~~~sh
lake exe cache get
lake build
python3 ../tools/lean/verify.py --no-build
~~~

The cache command downloads precompiled Mathlib dependencies on a fresh installation. Lake builds uncached dependencies, including Tau Ceti, at the revisions in the manifest. The project requires no sibling checkout. Run the Python command without `--no-build` to build first. Use `--out /tmp/grassmannian-audit` to keep the proof graph and results. The check traverses types and values, including private declarations, and checks the four statement equivalences.

## Start with the theorems

[Statements](Grassmannian/Theorems/Statements.lean) defines the goals and proves the equivalence with the tangent-line formulation. [Main](Grassmannian/Theorems/Main.lean) gives the four proofs. Each row lists the number of distinct open declarations reachable from the stated result.

| Result | Public declaration | Open | First mathematical step |
|---|---|---:|---|
| 1.1 | Grassmannian.theorem11 | 9 | Combine the two relative residual sets in [Reduction](Grassmannian/Theorems/Reduction.lean). |
| 1.2 | Grassmannian.corollary12 | 9 | Apply [Closing](Grassmannian/Theorems/Closing.lean) to the full support of Liouville probability. |
| 1.3 | Grassmannian.theorem13 | 8 | Show [density of rigidity](Grassmannian/Rigidity/Density.lean) for metrics with conjugate points. |
| 1.4 | Grassmannian.theorem14 | 1 | Combine [approximation](Grassmannian/Selection/Approximation.lean) with persistence in a fixed class. |

The closing statement is called Theorem 1.2 in the current manuscript. Its Lean name retains the conventional corollary label. The conclusion fixes both the point and the velocity. The metric space has the smooth topology. No orientation is assumed on the surface. The normalization in [Statements](Grassmannian/Theorems/Statements.lean) counts a marked period, including every traversal, exactly once.

## Where to contribute

Replace the proof in the corresponding file while retaining its type, or prove the needed specialization and change the actual callers. Each input has a short [strategy and dependency description](../docs/lean/OBLIGATIONS.md).

| Problem | File in Grassmannian/External |
|---|---|
| Single-curve density and intersection of currents, the only remaining input for 1.4 | [Bonahon](Grassmannian/External/Bonahon.lean) |
| Generic equidistribution on the surface | [LiStaffa](Grassmannian/External/LiStaffa.lean) |
| Regularity of invariant distributions at conjugate directions | [SingularSupport](Grassmannian/External/SingularSupport.lean) |
| Generic jets of the return map | [GenericJets](Grassmannian/External/GenericJets.lean) |
| Homoclinic intersections | [Homoclinics](Grassmannian/External/Homoclinics.lean) |
| Stable and unstable graphs | [StableGraph](Grassmannian/External/StableGraph.lean) |
| Analytic structure and embedding | [WhitneyEmbedding](Grassmannian/External/WhitneyEmbedding.lean) |
| Analytic approximation | [WhitneyApproximation](Grassmannian/External/WhitneyApproximation.lean) |
| Propagation of vanishing | [UniqueContinuation](Grassmannian/External/UniqueContinuation.lean) |

For example, run `lake build Grassmannian.External.Bonahon` to check that module. After any change, rebuild the library and rerun the verifier. It fails if a direct admission is added, moved or removed. When an input is proved, update the expected sets in [verify.py](../tools/lean/verify.py) after checking the new closure.

The [dependency map](../docs/lean/DEPENDENCIES.md) describes shared constructions, the [quantitative support result](Grassmannian/Support/ConjugateMember.lean) and independent results.
