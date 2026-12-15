# Organizing the formalization by theorem

The [source guide](../../formalization/README.md) locates each result. The [dependency map](DEPENDENCIES.md) explains the mathematics and the [input ledger](OBLIGATIONS.md) links the remaining work to its applications.

## Import structure

One Lake library exports the whole project through `Grassmannian`. Import `Grassmannian.Paper.Main` for the four main results. A proof imports the proof of a different main theorem only at its entry point. Theorem 1.1 calls 1.3 and 1.4. Theorem 1.2 calls 1.1. Neither 1.3 nor 1.4 depends on the other.

| Location under `Grassmannian/` | Files | Role |
|---|---:|---|
| `Analysis`, `Dynamics`, `Geometry`, `MeasureTheory`, `Topology` | 392 | Reusable mathematics, independent of the paper and external inputs |
| `External` | 9 | One inherited open statement per file, each using only infrastructure and upstream libraries |
| `Paper/Definitions` | 7 | Four independent targets and the conventions for equidistribution |
| `Paper/Preliminaries` | 18 | Shared arguments and historical statement equivalences. Only the generic base result imports an external input directly |
| `Paper/Theorem_1_1`, `Paper/Theorem_1_2` | 3, 4 | Assembly and the closing argument |
| `Paper/Theorem_1_3`, `Paper/Theorem_1_4` | 61, 59 | Sections 3–4 and 5–6, subdivided by the intermediate results they serve |
| `Paper/Examples` | 7 | Independent applications |
| `Paper/Main.lean` and the root `Grassmannian.lean` | 2 | Public imports |

## Verification

Compared with `1764d73b`, the library grows from 554 to 562 source files. Five modules were split into twelve, with a separate file for public imports. Independent review matched the four target definitions and 23 theorem declarations in those modules, including their bodies. The remaining 548 non-root files have matching code tokens after excluding project imports, comments and whitespace. The old import paths have changed. The declaration names of the four targets and their proofs remain stable.

A clean project build reused the pinned upstream packages and no project build products. Lake completed successfully in 258 seconds. A separate file importing only `Grassmannian.Paper.Main` checked all four declarations. The [statement checks](../../formalization/tools/Statements.lean) proved all four equivalences using only `propext`, `Classical.choice` and `Quot.sound`. The main proofs additionally use `sorryAx` through the nine listed statements. There are no project axiom declarations. The build reported nine admissions and 22 linter warnings about unused variables or a simp argument.

| Result | Modules for statement | Modules for proof | Project declarations in proof | Open inputs |
|---|---:|---:|---:|---:|
| 1.1 | 19 | 539 | 5,657 | 9 |
| 1.2 | 7 | 546 | 5,680 | 9 |
| 1.3 | 20 | 366 | 2,734 | 8 |
| 1.4 | 17 | 244 | 3,558 | 1 |

Module counts include each entry and its transitive local imports. Declaration counts include only the project constants reachable through types, values and structural links. All four statement modules are independent of `External`. The only open input for 1.4 is Bonahon.

## Comparison with the previous graph

The [earlier audit](VERIFICATION.md) counted 5,667 project declarations across the four proofs. The new graph counts 5,680, with 11,310 nonempty groups of dependencies, 14,462,243 theorem expression objects and the same maximum depth of 364. The set of open statements for each result is unchanged.

Splitting the four targets produced twelve more Lean-generated `_proof_` declarations. Lean now attributes the existing `scalarCurvature.congr_simp` theorem to `Grassmannian.Geometry.Jacobi.Index` instead of the upstream `TauCeti.Geometry.Manifold.Riemannian.Scaling`. The combined count including upstream declarations rose by twelve, from 125,444 to 125,456. A comparison by name, accounting for renamed private modules and excluding target proof auxiliaries and generated congruence lemmas, found the same reachable declarations and direct dependencies for each main result. The full library has 9,123 declarations including 24 additional private declarations for local notation outside these proof closures.

To repeat the current checks and retain the graph, run `python3 formalization/tools/verify.py --out /tmp/grass-audit` from the repository root. The checker enforces import directions, verifies the direct calls between the four proofs and compares each compiled closure with the input ledger.
