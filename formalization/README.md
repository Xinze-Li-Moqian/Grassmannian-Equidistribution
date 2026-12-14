# Grassmannian equidistribution in Lean

Open this directory as a single Lake project. The three library targets share
one Lean toolchain, dependency manifest and build cache.

| Import | Scope | Proof status |
| --- | --- | --- |
| [GrassmannianEquidistribution](GrassmannianEquidistribution.lean) | Shared mathematical library and paper results | Default target, no placeholders |
| [ExternalInputs](ExternalInputs.lean) | Literature statements and their applications to the strict library | Conditional, checked by [external.py](scripts/external.py) |
| [GrassmannianYangyang](GrassmannianYangyang.lean) | Yangyang Li's proofs of Theorems 1.1, 1.3, 1.4 and Corollary 1.2 | Conditional, checked by [AuditCombined.lean](scripts/AuditCombined.lean) |

Both conditional targets import the strict library independently. The
[proof guide](GrassmannianYangyang/README.md) follows the theorem numbering
at the time of the [blueprint](../blueprint/nodes/). For later manuscript
revisions compare the actual statements in the [working manuscript](../overleaf/main.tex)
and [reference edition](../paper/main.tex).

## Strict library checkpoints

**Phase 2 · Lemma 3.3.** [`GrassmannianEquidistribution.lemma33`](GrassmannianEquidistribution/Paper/ConjugatePoints/Analytic.lean#L38)
is the geometric theorem on the unit tangent bundle of any closed oriented
real analytic Riemannian surface. Its distributional assumptions are weak
transport and the positive Fourier expansion with a uniform essential bound
on each compact base subset. It proves the intrinsic wave front bound and
analyticity near every direction admitting a negative compactly supported
index variation. See the [full statement](PHASE2.md#complete-type), [checks](PHASE2.md#verification) and
[proof map](INFRASTRUCTURE.md).

**Phase 1 checkpoint, 2026-12-13 UTC.** The strongest result at that checkpoint was
[`MotionAtlas.analytic_waveFront`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean).
It proves both conclusions of Lemma 3.3 given compatible angular charts along a
complete orbit, the surface frame equations, analytic overlaps and the analytic
transport equation. The chart data include a positive angular expansion.
[GeometricAtlas](GrassmannianEquidistribution/Paper/ConjugatePoints/GeometricAtlas.lean)
now constructs these inputs from the metric and the distribution. The
application to admissible probabilities, Proposition 3.4 and the main
theorems remain outside the proof.

## Build and check

Use [elan](https://github.com/leanprover/elan) from the repository root.

```sh
cd formalization
lake exe cache get                  # Mathlib cache on a new checkout
lake build
lake test
lake lean Infrastructure.lean
python3 scripts/inventory.py        # standard library only

# Conditional results and joint checks
lake build ExternalInputs GrassmannianYangyang
python3 scripts/external.py
lake env lean scripts/AuditCombined.lean
```

The first build can take time to compile Tau Ceti. [lakefile.toml](lakefile.toml),
[lake-manifest.json](lake-manifest.json) and [lean-toolchain](lean-toolchain)
pin Lean 4.37.0-rc2, [Tau Ceti at c7c4564a](https://github.com/TauCetiProject/TauCeti/tree/c7c4564a2d2b8569c6b0b754ab2de02515355909)
and [Mathlib at a7bad5ae](https://github.com/leanprover-community/mathlib4/tree/a7bad5ae42e320dcf36ebf887120108d5239c727).
No sibling workspace is needed.

## Choose an import

```lean
import GrassmannianEquidistribution

open GrassmannianEquidistribution GrassmannianEquidistribution.Microlocal

#check IsAdmissible
#check @lemma33
#print axioms lemma33
#check MotionAtlas.analytic_waveFront
#check FlatModel.boundarySeries_origin
```

The [root](GrassmannianEquidistribution.lean) exports the strict library. The
`Microlocal` **namespace** survives the directory change so existing expressions
continue to elaborate. To import a single result, use its current file path.
For example, the following builds the smooth orbit argument without importing
the theory of analytic wave front sets.

```sh
lake build GrassmannianEquidistribution.Paper.ConjugatePoints.SmoothOrbit
```

| Directory under [the library](GrassmannianEquidistribution/) | Contents |
| --- | --- |
| [Analysis](GrassmannianEquidistribution/Analysis/) | Normed spaces, analytic estimates, distributions, smooth and analytic wave front sets, Fourier series and ODEs |
| [Dynamics](GrassmannianEquidistribution/Dynamics/Flow/) | Local motions, pullback invariance, variational equations and analytic dependence |
| [Geometry](GrassmannianEquidistribution/Geometry/Manifold/) | Surface frames and flow, Jacobi transport and index forms, covectors, test densities and intrinsic wave front sets |
| [Examples](GrassmannianEquidistribution/Examples/) | A smooth nonanalytic function and a flat motion independent of the paper |
| [Paper](GrassmannianEquidistribution/Paper/) | Admissibility and cumulative convergence, angular orbit data, Lemma 3.3 on surfaces and the flat application |

See the [inventory](INVENTORY.md) for all current subject areas and modules.
[Infrastructure.lean](Infrastructure.lean) also lists relevant upstream results.

## Find a result or reproduce the checkpoint

- [Mathematical index](INFRASTRUCTURE.md) gives the inputs, proved conclusions,
  models, upstream interfaces and remaining obligations by manuscript label.
- [Library inventory](INVENTORY.md) counts definitions and theorems by subject,
  shows direct imports and maps [all previous paths](INVENTORY.md#previous-import-paths).
  [declarations.tsv](declarations.tsv) lists the file, line, dependencies and
  axioms of each handwritten declaration. Regenerate both with
  `python3 scripts/inventory.py --write` after a future source change.
- [Checks.lean](Checks.lean) tests the public API. [Infrastructure.lean](Infrastructure.lean)
  prints local and upstream types. The latter is a separate inspection target.
- The [Phase 2 checkpoint](checkpoints/phase2d.zip) contains the source,
  earlier checkpoints and [verification logs](PHASE2.md#verification).
  After the ordinary build and inventory run
  `python3 -B scripts/verify_geometric.py` to repeat both. This command
  uses a temporary source copy and the pinned dependency builds.
- [Phase 1 verification](VERIFICATION.md) describes the earlier build,
  type comparison, axiom audit and kernel replay. The
  [pre-migration archive](checkpoints/lean-before-phase1-2026-12-13.zip)
  contains the previous source, type inventory and verification logs.
  Extract it outside this package to inspect the old tree.
