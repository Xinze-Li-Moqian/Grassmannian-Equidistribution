# Grassmannian equidistribution in Lean

Open this directory as a standalone Lake project. The [working manuscript](../overleaf/main.tex)
sets the labels. The [reference edition](../paper/main.tex) contains the longer proofs.
The two editions differ in several places listed in the [mathematical index](INFRASTRUCTURE.md#manuscript-crosswalk).

**Phase 1 checkpoint, 2026-12-13 UTC.** The strongest result for the paper is
[`MotionAtlas.analytic_waveFront`](GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean).
It proves both conclusions of Lemma 3.3 given compatible angular charts along a
complete orbit, the surface frame equations, analytic overlaps and the analytic
transport equation. The chart data include a positive angular expansion.
Constructing these inputs from a closed real analytic Riemannian surface and
the distribution in the paper remains open. Proposition 3.4 and the main
theorems have no completed Lean proof in this package.

## Build and check

Use [elan](https://github.com/leanprover/elan) from the repository root.

```sh
cd formalization
lake exe cache get                  # Mathlib cache on a new checkout
lake build
lake test
lake lean Infrastructure.lean
python3 scripts/inventory.py        # standard library only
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
#check MotionAtlas.analytic_waveFront
#check FlatModel.boundarySeries_origin
```

The [root](GrassmannianEquidistribution.lean) exports the entire library. The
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
| [Geometry](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/) | Surface frames, Jacobi transport, conjugate points and scalar index forms |
| [Examples](GrassmannianEquidistribution/Examples/) | A smooth nonanalytic function and a flat motion independent of the paper |
| [Paper](GrassmannianEquidistribution/Paper/) | Admissibility and cumulative convergence, angular orbit data, the coordinate arguments and the flat application |

The first four branches contain 66 modules and never import `Paper`, even
indirectly. The 11 modules under `Paper` specialize this material. Topics
represented only by upstream results have entries in [Infrastructure.lean](Infrastructure.lean)
until there are local declarations to place in a subject directory.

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
- [Verification record](VERIFICATION.md) describes the independent build,
  type comparison, axiom audit and kernel replay. The
  [pre-migration archive](checkpoints/lean-before-phase1-2026-12-13.zip)
  contains the previous source, type inventory and verification logs.
  Extract it outside this package to inspect the old tree.
