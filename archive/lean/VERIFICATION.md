# Verification · 15 December 2026

> This record describes the original consolidated library at `d2e7e159`. Links follow the current layout. See [the theorem-based organization](ORGANIZATION.md) for the subsequent checks.

**The library and four statement comparisons compile. All four main results remain conditional.** The project introduces no axiom declaration. Lean reports `propext`, `Classical.choice`, `Quot.sound` and `sorryAx` on the four proofs. The complete set of direct admissions consists of the [nine named statements](OBLIGATIONS.md). Their types and the goal types are free of admissions. Each admission is a theorem in the corresponding `External` module.

## Scope and results

| Metric | Yangyang Li, 49ca464f | Minimal, final comparison | Canonical |
|---|---:|---:|---:|
| Source files in the project | 841 | 891 | 554 |
| Source lines in the project | 145,306 | 149,159 | 106,665 |
| Files in the build | 761 | 807 | 554 |
| Lines in the build | 125,929 | 129,565 | 106,665 |
| Project declarations loaded | 10,115 | 10,387 | 9,086 |
| Reachable declarations including upstream | 126,956 | 125,914 | 125,444 |
| Reachable project declarations | 6,328 | 6,136 | 5,667 |
| Project hyperedges | 12,603 | 12,219 | 11,284 |
| Project theorem expression objects | 16,847,896 | 15,492,431 | 14,460,033 |
| Maximum depth including upstream | 374 | 366 | 364 |
| Distinct admissions | 13 | 11 | 9 |
| Clean build wall time (s) | 545.55 | 602.13 | 509.17 |
| Peak RSS reported by wait4 (MiB) | 1,916.9 | 1,923.2 | 1,929.0 |

| Statement | All reachable | Project reachable | Project hyperedges | Project theorem objects | Depth | Open |
|---|---:|---:|---:|---:|---:|---:|
| 1.1 | 125,342 | 5,648 | 11,246 | 14,375,403 | 363 | 9 |
| 1.2 | 125,444 | 5,667 | 11,284 | 14,460,033 | 364 | 9 |
| 1.3 | 97,012 | 2,733 | 5,452 | 6,996,594 | 353 | 8 |
| 1.4 | 119,952 | 3,558 | 7,078 | 8,232,539 | 362 | 1 |

| Main result | Yangyang Li | Minimal | Canonical |
|---|---:|---:|---:|
| 1.1 | 13 | 11 | 9 |
| 1.2 | 13 | 11 | 9 |
| 1.3 | 12 | 10 | 8 |
| 1.4 | 2 | 1 | 1 |

The first table measures reachability from the union of the four roots. For the canonical library, that union coincides with the closure of 1.2. Its proof applies 1.1, whose proof uses both 1.3 and 1.4. The only input for 1.4 is `externalBonahon`. The eight inputs for 1.3 exclude Bonahon. The quantitative Corollary 3.2 and its existence consequence use only `externalSingularSupport`. The orbital fraction identity, contact return, Fourier projection and expansion, marked-length derivative, index criterion, three-time identity and torus example have no admitted prerequisites.

## Method

* Lean `v4.37.0-rc2` with the pinned Mathlib and Tau Ceti revisions in [the manifest](../../formalization/lake-manifest.json). The clean build used a separate checkout of the staged source tree exported with `git checkout-index`. It started with no project build artifacts. Only the pinned third-party packages and their compiled caches were reused. All ten package revisions matched the manifest. The independent checkout's project sources and verification files were compared byte for byte with the delivered files.
* Three clean Lake builds used `LEAN_NUM_THREADS=6`. The older builds target Yangyang Li's four `Frozen.Paper` modules and the final research overlay's `GrassmannianMinimal.Comparison` respectively. The latter loads side-by-side comparisons, with only `new11` through `new14` used as reachability roots. The canonical build runs `lake build`, including all independent results. The old source inventories cover their corresponding project directories, including modules outside the selected builds. The project modules recorded as built in each clean log match the corresponding transitive source import list exactly. Source lines include blanks and comments. Checkers outside the libraries and third-party sources are excluded.
* Wall times exclude cache preparation and graph extraction. The runs overlapped with other checks. Treat timings as observations under load. The macOS `wait4` maximum resident set size measures a process high water mark. Aggregate simultaneous memory consumption across workers was not measured. The clean canonical log had nine admission warnings and 22 other project warnings, including unused section variables and a redundant simplifier argument.
* The declaration count uses the owning module reported by Lean, including private and generated declarations. The full graph follows types, theorem proofs, definition and opaque bodies, inductive constructors and recursor links. Each nonempty type, value or structural prerequisite set contributes one hyperedge. Proof objects sum `Expr.numObjs` on project theorem bodies, counting shared expression objects once per body. Depth is the longest path in vertices after contracting strongly connected components, including upstream constants. Source imports alone would overcount the admissions used by a given result.
* [Statements.lean](../../formalization/tools/Statements.lean) replays all four historical propositions in the canonical vocabulary and proves both directions without importing the main proofs. Only the three standard axioms occur. For 1.1 and 1.3, the proof uses reversal symmetry and retains the same sequence. For 1.2 and 1.4, the comparison is definitional. The correspondence to the manuscript was checked mathematically. Lean does not verify a translation from LaTeX.

The two independent builds of the canonical sources gave the same dependency statistics. The two uncompressed graph exports agree byte for byte. The verification supplement includes the three graphs, the source checksums, the clean build logs and the independent checker. The smaller project closure reduces the number of project expressions needed by the four main proofs. Peak memory was slightly higher in this run. No claim of optimality or a general speedup follows from one run.

## Reproduction and reviews

Run `python3 formalization/tools/verify.py --out /tmp/grass-check` from a fresh checkout after installing the pinned dependencies. [Graph.lean](../../formalization/tools/Graph.lean) prints the theorem types and axiom inventories. The script saves the statement log, Lean graph log, compressed dependency graph and JSON summary, and checks all roots and the library-wide closure. The historical measurements require the snapshots in the [preservation record](PRESERVATION.md).

An [independent Lean review](LEAN_REVIEW.md) used its own expression traversal and compared results to Lean's axiom collector. See also the [mathematical review](MATHEMATICAL_REVIEW.md), [repository integration review](INTEGRATION_REVIEW.md) and [migration decisions](MIGRATION.md). These checks certify the stated reductions relative to their inputs. The external mathematical claims, including the precise versions of the literature results required by the formalization, remain to be proved.
