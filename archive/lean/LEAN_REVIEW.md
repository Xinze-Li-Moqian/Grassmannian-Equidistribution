# Independent check of the compiled Lean proofs

**All four main declarations are present and conditional.** Each theorem
elaborated at its [declared target](../../formalization/Grassmannian/Theorems/Statements.lean).
For 1.2 I omitted the second countability, measurability and Borel instances
from the test context. The [proof](../../formalization/Grassmannian/Theorems/Main.lean)
supplies them locally. All four target definitions and the four theorem
types are free of admissions.

## Proof dependencies

Each row counts distinct project declarations reachable from a theorem,
including the theorem itself. The private count uses Lean's private-name
predicate and includes generated helpers. The last column counts modules
containing reachable declarations outside the transitive public imports of
[Grassmannian](../../formalization/Grassmannian.lean).

| Root under `Grassmannian` | Open inputs | Declarations | Private | Modules outside public imports |
|---|---:|---:|---:|---:|
| `theorem11` | 9 | 5,648 | 3,138 | 473 |
| `corollary12` | 9 | 5,667 | 3,139 | 478 |
| `theorem13` | 8 | 2,733 | 1,009 | 324 |
| `theorem14` | 1 | 3,558 | 2,286 | 192 |

The proof of `theorem11` invokes both `theorem13` and `theorem14`.
The proof of `corollary12` invokes `theorem11`. The following nine theorems
in `Grassmannian.Surfaces` account for every direct occurrence of `sorryAx`.
Each occurrence is in the body of the indicated theorem in its own
[external module](../../formalization/Grassmannian/External/).

* **1.3** reaches `externalGenericJets`, `externalHomoclinics`,
  `externalLiStaffa`, `externalSingularSupport`, `externalStableGraph`,
  `externalUniqueContinuation`, `externalWhitneyApproximation` and
  `externalWhitneyEmbedding`.
* **1.4** reaches only `externalBonahon`. Both **1.1** and **1.2** reach all nine.

Each root depends on exactly four axioms, `propext`, `Quot.sound`,
`Classical.choice` and `sorryAx`. The shared admission axiom alone cannot
distinguish the nine [open statements](OBLIGATIONS.md). I found no project
axiom and no additional admission in the library.

## Why the private proofs matter

* **1.3.** `denseRigidity` calls the private
  [`densityOnModel`](../../formalization/Grassmannian/Rigidity/Density.lean).
  One branch goes through `selectPrimeMark`, `conjugateMember`,
  `conjugate_fraction`, `conjugate_mass` and `supportInclusion`.
  The private [`supportInclusion_oriented`](../../formalization/Grassmannian/Support/SupportInclusion.lean)
  then reaches `externalSingularSupport` through `regular`. This is the
  sole admission for both `conjugateMember` and `conjugate_fraction`.
* **1.4.** `nearbyOrbitApproximation` calls `fixedCurveCurrentSequence`,
  whose private [`connected_cover_approximation`](../../formalization/Grassmannian/Currents/FixedCurveCurrentSequence.lean)
  calls `orientationCoverIntersection`. Its private
  [`upstairs_pairing_properties`](../../formalization/Grassmannian/Currents/OrientationCoverIntersection.lean)
  uses `externalBonahon`.

The contact return calculation, Fourier projection and expansion,
marked-length derivative, three-time identity, index criterion, cumulative
fraction estimate and torus counterexample each pass without `sorryAx`.
The same holds for the tangent-to-line comparison theorems
`target11_iff_lines_dense` and `target13_iff_lines`.

## How I checked

I imported only Lean and the compiled library root, with private bodies
available, under the pinned toolchain. All 554 source modules matched
the imported project module names. Following public imports alone reaches 61
modules including the root. I looked up 9,086 declarations, including 5,967
private declarations, in Lean's checked environment. I followed references
in types, theorem proofs,
definitions and opaque values, including projections, constructors and
recursor links. For each main theorem I walked its proof and type separately.
For all 9,787 distinct upstream declarations referenced directly, I used
Lean's `collectAxioms` to check their transitive axioms. The result agreed
with Lean's own reports for 87 declarations in the statement, main and
external modules.

The [repository verifier](../../formalization/tools/verify.py) provides a repeatable
check using the [full graph](../../formalization/tools/Graph.lean). This review
used a separate walk of compiled declarations and no archived graph. It
relies on the built library and Lean's upstream axiom information. It does
not prove the admitted statements or verify their source literature.
