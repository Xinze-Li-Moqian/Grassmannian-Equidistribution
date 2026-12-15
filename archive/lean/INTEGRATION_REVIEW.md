# Independent integration review

> This record describes the original consolidated library at `d2e7e159`. Links follow the current layout. See [the theorem-based organization](ORGANIZATION.md) for the subsequent checks.

**The canonical tree has one Lake library and nine admitted declarations.**
I found no missing local import, dependency cycle, unreachable module or
additional source admission. All four main results remain conditional. The
[obligation guide](OBLIGATIONS.md) gives the statements still to prove.

## Source and dependency checks

I compared the active project with the main checkout at `82557b03`, the
research worktree’s `.baseline/final` and the temporary `Lean/` project.
Build products and migration scratch files were excluded from the source
inventory. All four projects pin the same Lean toolchain and the same ten
package revisions, compared by package name. The only upstream roots
imported directly by the canonical sources are Mathlib and Tau Ceti.
The manifest contains no local path dependencies.

Following all local imports from [Grassmannian.lean](../../formalization/Grassmannian.lean)
reached 554 modules through 1,667 distinct edges at review time. The graph
admits a topological ordering. Each import resolves to a unique local path
or an upstream root. No file imports the same module twice. The retired
namespaces, the frozen interface and the old provider layer are absent
from the active Lean sources. The earlier campaign files and blueprint
remain available in Git history.

[Main](../../formalization/Grassmannian/Paper/Main.lean) reaches 541
modules including itself. The other 13 consist of the library root and
12 modules for the flat torus example and its parallel law, scalar Jacobi
fields and transport, cap variance and affine moments. These are intentional
independent results. The support application and closed-geodesic
correspondence also have explicit root imports. A path through an ordinary
import can make a module part of the build without publicly re-exporting it.

| Entry module | Admitted declarations in its import closure |
|---|---|
| Theorems.Statements, Theorems.Reduction | None |
| Dynamics.ContactReturn, Jacobi.IndexCriterion, Fourier.Expansion, Selection.MarkedLength | None |
| Rigidity.Density | All except Bonahon |
| Measures.GenericBase | Li–Staffa |
| Selection.Approximation | Bonahon |
| Support.ConjugateMember | Singular support |
| Theorems.Main | All nine |

Each module under [External](../../formalization/Grassmannian/External/)
contains one direct `sorry`. All nine statements match their counterparts
in each earlier tree after removing imports, whitespace and comments and
adjusting namespaces. I found no local axiom declaration, direct use of
`sorryAx`, `admit`, `native_decide` or unsafe implementation in the library.
Some proved criteria retain `External` in their declaration names. In
particular, the contact calculation supplies the area criterion needed at
the periodic mark. The stronger historical Jacobi realization and the
general analytic wave operator rule are absent from the current imports.

## Statement preservation

The four [target definitions](../../formalization/Grassmannian/Paper/Definitions/) and
[comparison proofs](../../formalization/Grassmannian/Paper/Preliminaries/StatementEquivalence.lean)
match the research and temporary `Targets` modules under the same
normalization. The SHA-256 values in the [replay checks](../../formalization/tools/Statements.lean)
match all four original files in both main and the research overlay.
The comparisons for 1.1 and 1.3 use reversal symmetry to pass between line
and tangent tests on the same marked sequence. The 1.1 comparison includes
density. The checks for 1.2 and 1.4 use definitional equality.

The closing proof now constructs second countability and the Borel
structures locally. Its public statement preserves the prescribed
vector in the fixed tangent bundle. The manuscript calls this Theorem 1.2
and Lean retains the name `corollary12`. The [mathematical review](MATHEMATICAL_REVIEW.md)
discusses the other statement and normalization checks.

## Reuse and remaining maintenance

I found two copies of the disk separation argument. They now share
[DiskCrosscut](../../formalization/Grassmannian/Geometry/GeodesicCurrents/DiskCrosscut.lean).
For [mixed tangencies](../../formalization/Grassmannian/Paper/Theorem_1_4/Lemma_5_2/MixedTangenciesNull.lean),
alternating ideal endpoints force a meeting. The
[same-metric criterion](../../formalization/Grassmannian/Paper/Theorem_1_4/Currents/LinkedCrossingCriterion.lean)
also proves the converse using a transverse coordinate. The shared proof
requires that coordinate only in the converse. This change removes 362
lines across the three files and preserves the two application statements.
I checked the shared module and both applications separately in Lean
against an earlier build, adapting two geometry import paths for that
build. The canonical sources match the generated files.

[GapIdentity](../../formalization/Grassmannian/Paper/Theorem_1_3/Lemma_3_1/GapIdentity.lean)
and [DerivativeSign](../../formalization/Grassmannian/Paper/Theorem_1_3/Lemma_3_1/DerivativeSign.lean)
now use the same [pushforward kernel and restricted integration argument](../../formalization/Grassmannian/MeasureTheory/Disintegration/FamilyKernel.lean).
No two complete module bodies matched after normalization. Short local
calculations on endpoint pairs, finite sums of smooth maps and segment
distances still recur in private helpers.

The source preflight in [verify.py](../../formalization/tools/verify.py) passed.
Its token search includes comments, so ordinary prose can trigger a
false positive. This happened once in a comment on unique crossing and
was resolved by rewording it. The table above describes imports. An
individual theorem can use fewer inputs than its module imports.
The compiled declaration graph and Lean’s axiom checks are needed to
determine the inputs of each proof. This review covers source integration
and the focused crosscut check. It does not certify the literature
assumptions or independently replay the full build.
