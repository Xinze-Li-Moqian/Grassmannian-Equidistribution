# Measured costs

The left-to-right order is canonical 3499e9c5, optimized 0980bccf, and the new implementation 591bbff1. The audit-only edits through f4d349cd do not alter library sources. Every figure comes from a fresh project build and a Lean environment export. The union contains each reachable declaration once. Library counts include declarations outside that union.

| Measure | Canonical | Previous optimized | New optimized |
|---|---:|---:|---:|
| Lean files | 562 | 571 | 538 |
| Active lines | 106,827 | 106,878 | 99,776 |
| Paper.Main import closure, lines | 105,179 | 102,124 | 99,773 |
| Extension lines | 1,638 | 4,740 | 0 |
| Umbrella lines | 10 | 14 | 3 |
| Local declarations (union) | 5,680 | 5,604 | 5,518 |
| Local hyperedges (union) | 11,310 | 11,158 | 10,985 |
| Local theorem body objects (union) | 14,462,243 | 13,748,691 | 13,294,579 |
| Maximum proof expression depth (union) | 386 | 345 | 345 |
| Project dependency depth (union) | 43 | 43 | 43 |
| All reachable declarations (union) | 125,456 | 125,375 | 125,399 |
| Upstream theorem body objects (union) | 49,314,676 | 49,305,603 | 49,364,158 |
| Admitted inputs (union) | 9 | 7 | 7 |
| Local declarations (library) | 9,123 | 9,199 | 8,741 |
| Local hyperedges (library) | 18,195 | 18,347 | 17,431 |
| Local theorem body objects (library) | 15,227,689 | 15,172,188 | 13,951,784 |
| Maximum proof expression depth (library) | 386 | 345 | 345 |
| Project dependency depth (library) | 43 | 43 | 43 |
| All reachable declarations (library) | 129,553 | 129,637 | 129,089 |
| Upstream theorem body objects (library) | 49,574,080 | 49,573,832 | 49,548,517 |
| Admitted inputs (library) | 9 | 9 | 7 |
| Build seconds | 419.6 | 224.81 | 632.46 |
| Peak child RSS in bytes | 2,164,834,304 | 2,168,487,936 | 2,097,414,144 |

| Root | Local declarations | Proof objects | Expression depth | Open inputs |
|---|---:|---:|---:|---:|
| Grassmannian.theorem11 | 5,657 → 5,583 → 5,497 | 14,377,238 → 13,666,120 → 13,212,008 | 386 → 345 → 345 | 9 → 7 → 7 |
| Grassmannian.corollary12 | 5,680 → 5,604 → 5,518 | 14,462,243 → 13,748,691 → 13,294,579 | 386 → 345 → 345 | 9 → 7 → 7 |
| Grassmannian.theorem13 | 2,734 → 2,673 → 2,586 | 6,997,433 → 6,429,363 → 5,974,822 | 345 → 345 → 345 | 8 → 6 → 6 |
| Grassmannian.theorem14 | 3,558 → 3,545 → 3,545 | 8,232,539 → 8,090,337 → 8,090,337 | 386 → 278 → 278 | 1 → 1 → 1 |

| Local closure | Previous proof objects | New proof objects | Previous inputs | New inputs |
|---|---:|---:|---:|---:|
| supportInclusion | 2,085,853 | 1,821,796 | 1 | 0 |
| conjugateMember | 2,109,024 | 1,936,277 | 1 | 0 |
| analyticRigidity | 3,531,711 | 3,314,806 | 1 | 1 |
| arc_unique | 21,148 | 5,822 | 0 | 0 |
| propagate | 1,602,728 | 1,581,701 | 0 | 0 |
| positivePart | 2,645,679 | 2,460,650 | 0 | 0 |
| denseRigidity | 6,377,698 | 5,907,670 | 6 | 6 |

## Interpretation

Relative to 0980bccf the four roots reach 86 fewer local declarations, 173 fewer project hyperedges and 454,112 fewer local theorem-body expression objects. Maximum proof depth is unchanged. The upstream closure grows by 110 declarations and 58,555 theorem-body objects. Counting both project and upstream yields 24 more declarations and 395,557 fewer theorem-body objects. The optimization is therefore not a uniform improvement across metrics. Theorem 1.4 has identical local costs.

The core line count fell by 2,351. The active library fell by 7,102 lines, of which 4,751 are from the change in extensions and umbrella. See the [archive accounting](STRUCTURAL_SIMPLIFICATIONS.md). The library now falls below 100,000 active lines. It does not meet the 90,000 or 80,000 targets. The audit and prototypes in this directory add 179 Lean lines outside the build target, including 107 independent experimental lines. There is no dependency from the library to these scripts.

## Measurement boundaries

Physical lines include comments, blank lines and module headers. Each nonempty group of type, body or inductive prerequisites counts as one hyperedge. The graph includes typeclass terms and generated declarations. Proof objects sum Lean's expression object counts over theorem bodies. Expression depth and the longest path through local declarations measure different things. The three-way [comparison script](compare.py) checks package pins, compiler identity, source hashes, compiled signatures and the exact sets of direct admissions. The [target closure](target-closure.json) independently records the unchanged transitive definition sources.

The builds used six Lean threads and the same upstream packages on Darwin. Build time excludes graph extraction and replay. The wall times overlap with other verification jobs and vary with contention. Peak memory is the maximum RSS of a child, not total concurrent memory. The second independent clone used four threads. Its Lake build completed in 738.83 seconds. The timing utility could not read kern.clockrate in the sandbox after Lake finished, so its extra resource statistics were unavailable. Replay and axiom checks were run separately.

[Canonical graph](../baseline/deps.tsv.gz) and [previous graph](../optimized/deps.tsv.gz) match the fresh exports byte for byte after decompression. Their new build measurements are [here](canonical/build.json) and [here](previous/build.json). The [new graph](final/deps.tsv.gz), [depths](final/depth.tsv), [measurements](final/build.json), [complete analysis](final/metrics.json) and [independent statistics](final/independent.json) accompany this report.
