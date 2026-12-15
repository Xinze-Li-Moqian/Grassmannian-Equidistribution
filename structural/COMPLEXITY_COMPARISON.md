# Complexity comparison

Source profiles count every line including comments. The core is the transitive import closure of Paper.Main. The separate top-level entry imports that core and the active extensions. Reachability below follows compiled constants instead of imports.

## Source and build

| Measure | Canonical | Previous | New | Δ previous | Δ % | Δ canonical | Δ % |
|---|---:|---:|---:|---:|---:|---:|---:|
| total files | 562 | 571 | 550 | -21 | -3.68% | -12 | -2.14% |
| total lines | 106,827 | 106,878 | 99,834 | -7,044 | -6.59% | -6,993 | -6.55% |
| total bytes | 5,727,696 | 5,723,366 | 5,317,395 | -405,971 | -7.09% | -410,301 | -7.16% |
| core files | 549 | 543 | 537 | -6 | -1.10% | -12 | -2.19% |
| core lines | 105,179 | 102,124 | 98,845 | -3,279 | -3.21% | -6,334 | -6.02% |
| core bytes | 5,643,055 | 5,459,534 | 5,266,774 | -192,760 | -3.53% | -376,281 | -6.67% |
| extensions files | 12 | 27 | 12 | -15 | -55.56% | 0 | +0.00% |
| extensions lines | 1,638 | 4,740 | 979 | -3,761 | -79.35% | -659 | -40.23% |
| extensions bytes | 84,173 | 263,068 | 50,153 | -212,915 | -80.94% | -34,020 | -40.42% |
| entry files | 1 | 1 | 1 | 0 | +0.00% | 0 | +0.00% |
| entry lines | 10 | 14 | 10 | -4 | -28.57% | 0 | +0.00% |
| entry bytes | 468 | 764 | 468 | -296 | -38.74% | 0 | +0.00% |
| Clean build seconds | 335.65 | 388.66 | 630.18 | 241.52 | +62.14% | 294.53 | +87.75% |
| Peak child RSS in MiB | 2,076.67 | 2,045.58 | 2,003.98 | -41.59 | -2.03% | -72.69 | -3.50% |

The revisions are 3499e9c5, 0980bccf, efad5550. All three use Lean (version 4.37.0-rc2, arm64-apple-darwin24.6.0, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release) with the same Lake pins and six Lean threads. The two older clean runs are archived. The new clean checkout ran alongside other jobs. RSS is the maximum reported child process figure on Darwin, not the sum of concurrent workers. These single runs give no isolated speed comparison.

## union

| Measure | Canonical | Previous | New | Δ previous | Δ % | Δ canonical | Δ % |
|---|---:|---:|---:|---:|---:|---:|---:|
| local | 5,680 | 5,604 | 5,452 | -152 | -2.71% | -228 | -4.01% |
| total | 125,456 | 125,375 | 125,334 | -41 | -0.03% | -122 | -0.10% |
| definitions | 796 | 789 | 773 | -16 | -2.03% | -23 | -2.89% |
| theorems | 4,840 | 4,771 | 4,633 | -138 | -2.89% | -207 | -4.28% |
| hyperedges | 11,310 | 11,158 | 10,854 | -304 | -2.72% | -456 | -4.03% |
| statementObjects | 2,581,213 | 2,493,516 | 2,374,879 | -118,637 | -4.76% | -206,334 | -7.99% |
| definitionObjects | 388,407 | 381,817 | 360,600 | -21,217 | -5.56% | -27,807 | -7.16% |
| proofObjects | 14,462,243 | 13,748,691 | 13,096,344 | -652,347 | -4.74% | -1,365,899 | -9.44% |
| maxProofDepth | 386 | 345 | 345 | 0 | +0.00% | -41 | -10.62% |
| maxTypeDepth | 132 | 132 | 132 | 0 | +0.00% | 0 | +0.00% |
| theoremDepth | 42 | 42 | 42 | 0 | +0.00% | 0 | +0.00% |
| projectDepth | 43 | 43 | 43 | 0 | +0.00% | 0 | +0.00% |
| depth | 364 | 364 | 364 | 0 | +0.00% | 0 | +0.00% |
| inputs | 9 | 7 | 7 | 0 | +0.00% | -2 | -22.22% |
| upstreamProofObjects | 49,314,676 | 49,305,603 | 49,365,752 | 60,149 | +0.12% | 51,076 | +0.10% |

## shared

| Measure | Canonical | Previous | New | Δ previous | Δ % | Δ canonical | Δ % |
|---|---:|---:|---:|---:|---:|---:|---:|
| local | 652 | 652 | 651 | -1 | -0.15% | -1 | -0.15% |
| total | 91,688 | 91,840 | 92,460 | 620 | +0.68% | 772 | +0.84% |
| definitions | 87 | 87 | 87 | 0 | +0.00% | 0 | +0.00% |
| theorems | 561 | 561 | 560 | -1 | -0.18% | -1 | -0.18% |
| hyperedges | 1,302 | 1,302 | 1,300 | -2 | -0.15% | -2 | -0.15% |
| statementObjects | 239,971 | 240,112 | 240,022 | -90 | -0.04% | 51 | +0.02% |
| definitionObjects | 42,974 | 42,974 | 42,974 | 0 | +0.00% | 0 | +0.00% |
| proofObjects | 866,508 | 867,354 | 866,925 | -429 | -0.05% | 417 | +0.05% |
| maxProofDepth | 173 | 173 | 173 | 0 | +0.00% | 0 | +0.00% |
| maxTypeDepth | 116 | 116 | 116 | 0 | +0.00% | 0 | +0.00% |
| theoremDepth | 16 | 16 | 16 | 0 | +0.00% | 0 | +0.00% |
| projectDepth | 20 | 20 | 20 | 0 | +0.00% | 0 | +0.00% |
| depth | 340 | 340 | 340 | 0 | +0.00% | 0 | +0.00% |
| inputs | 0 | 0 | 0 | 0 | – | 0 | – |
| upstreamProofObjects | 26,792,180 | 26,979,365 | 27,319,335 | 339,970 | +1.26% | 527,155 | +1.97% |

## Grassmannian.theorem11

| Measure | Canonical | Previous | New | Δ previous | Δ % | Δ canonical | Δ % |
|---|---:|---:|---:|---:|---:|---:|---:|
| local | 5,657 | 5,583 | 5,431 | -152 | -2.72% | -226 | -4.00% |
| total | 125,350 | 125,271 | 125,230 | -41 | -0.03% | -120 | -0.10% |
| definitions | 795 | 788 | 772 | -16 | -2.03% | -23 | -2.89% |
| theorems | 4,818 | 4,751 | 4,613 | -138 | -2.90% | -205 | -4.25% |
| hyperedges | 11,264 | 11,116 | 10,812 | -304 | -2.73% | -452 | -4.01% |
| statementObjects | 2,568,652 | 2,481,193 | 2,362,556 | -118,637 | -4.78% | -206,096 | -8.02% |
| definitionObjects | 387,354 | 380,764 | 359,547 | -21,217 | -5.57% | -27,807 | -7.18% |
| proofObjects | 14,377,238 | 13,666,120 | 13,013,773 | -652,347 | -4.77% | -1,363,465 | -9.48% |
| maxProofDepth | 386 | 345 | 345 | 0 | +0.00% | -41 | -10.62% |
| maxTypeDepth | 132 | 132 | 132 | 0 | +0.00% | 0 | +0.00% |
| theoremDepth | 41 | 41 | 41 | 0 | +0.00% | 0 | +0.00% |
| projectDepth | 42 | 42 | 42 | 0 | +0.00% | 0 | +0.00% |
| depth | 363 | 363 | 363 | 0 | +0.00% | 0 | +0.00% |
| inputs | 9 | 7 | 7 | 0 | +0.00% | -2 | -22.22% |
| upstreamProofObjects | 49,246,485 | 49,237,412 | 49,297,561 | 60,149 | +0.12% | 51,076 | +0.10% |

## Grassmannian.corollary12

| Measure | Canonical | Previous | New | Δ previous | Δ % | Δ canonical | Δ % |
|---|---:|---:|---:|---:|---:|---:|---:|
| local | 5,680 | 5,604 | 5,452 | -152 | -2.71% | -228 | -4.01% |
| total | 125,456 | 125,375 | 125,334 | -41 | -0.03% | -122 | -0.10% |
| definitions | 796 | 789 | 773 | -16 | -2.03% | -23 | -2.89% |
| theorems | 4,840 | 4,771 | 4,633 | -138 | -2.89% | -207 | -4.28% |
| hyperedges | 11,310 | 11,158 | 10,854 | -304 | -2.72% | -456 | -4.03% |
| statementObjects | 2,581,213 | 2,493,516 | 2,374,879 | -118,637 | -4.76% | -206,334 | -7.99% |
| definitionObjects | 388,407 | 381,817 | 360,600 | -21,217 | -5.56% | -27,807 | -7.16% |
| proofObjects | 14,462,243 | 13,748,691 | 13,096,344 | -652,347 | -4.74% | -1,365,899 | -9.44% |
| maxProofDepth | 386 | 345 | 345 | 0 | +0.00% | -41 | -10.62% |
| maxTypeDepth | 132 | 132 | 132 | 0 | +0.00% | 0 | +0.00% |
| theoremDepth | 42 | 42 | 42 | 0 | +0.00% | 0 | +0.00% |
| projectDepth | 43 | 43 | 43 | 0 | +0.00% | 0 | +0.00% |
| depth | 364 | 364 | 364 | 0 | +0.00% | 0 | +0.00% |
| inputs | 9 | 7 | 7 | 0 | +0.00% | -2 | -22.22% |
| upstreamProofObjects | 49,314,676 | 49,305,603 | 49,365,752 | 60,149 | +0.12% | 51,076 | +0.10% |

## Grassmannian.theorem13

| Measure | Canonical | Previous | New | Δ previous | Δ % | Δ canonical | Δ % |
|---|---:|---:|---:|---:|---:|---:|---:|
| local | 2,734 | 2,673 | 2,582 | -91 | -3.40% | -152 | -5.56% |
| total | 97,012 | 97,102 | 97,684 | 582 | +0.60% | 672 | +0.69% |
| definitions | 341 | 335 | 327 | -8 | -2.39% | -14 | -4.11% |
| theorems | 2,367 | 2,312 | 2,227 | -85 | -3.68% | -140 | -5.91% |
| hyperedges | 5,454 | 5,332 | 5,149 | -183 | -3.43% | -305 | -5.59% |
| statementObjects | 1,310,873 | 1,227,587 | 1,145,934 | -81,653 | -6.65% | -164,939 | -12.58% |
| definitionObjects | 176,285 | 169,866 | 153,326 | -16,540 | -9.74% | -22,959 | -13.02% |
| proofObjects | 6,997,433 | 6,429,363 | 5,966,607 | -462,756 | -7.20% | -1,030,826 | -14.73% |
| maxProofDepth | 345 | 345 | 345 | 0 | +0.00% | 0 | +0.00% |
| maxTypeDepth | 121 | 121 | 121 | 0 | +0.00% | 0 | +0.00% |
| theoremDepth | 34 | 30 | 31 | 1 | +3.33% | -3 | -8.82% |
| projectDepth | 36 | 32 | 33 | 1 | +3.12% | -3 | -8.33% |
| depth | 353 | 348 | 347 | -1 | -0.29% | -6 | -1.70% |
| inputs | 8 | 6 | 6 | 0 | +0.00% | -2 | -25.00% |
| upstreamProofObjects | 28,995,888 | 29,175,284 | 29,568,017 | 392,733 | +1.35% | 572,129 | +1.97% |

## Grassmannian.theorem14

| Measure | Canonical | Previous | New | Δ previous | Δ % | Δ canonical | Δ % |
|---|---:|---:|---:|---:|---:|---:|---:|
| local | 3,558 | 3,545 | 3,483 | -62 | -1.75% | -75 | -2.11% |
| total | 119,952 | 119,935 | 119,932 | -3 | -0.00% | -20 | -0.02% |
| definitions | 540 | 539 | 531 | -8 | -1.48% | -9 | -1.67% |
| theorems | 2,996 | 2,984 | 2,930 | -54 | -1.81% | -66 | -2.20% |
| hyperedges | 7,078 | 7,052 | 6,929 | -123 | -1.74% | -149 | -2.11% |
| statementObjects | 1,493,504 | 1,489,472 | 1,452,398 | -37,074 | -2.49% | -41,106 | -2.75% |
| definitionObjects | 253,211 | 253,040 | 248,363 | -4,677 | -1.85% | -4,848 | -1.91% |
| proofObjects | 8,232,539 | 8,090,337 | 7,900,317 | -190,020 | -2.35% | -332,222 | -4.04% |
| maxProofDepth | 386 | 278 | 278 | 0 | +0.00% | -108 | -27.98% |
| maxTypeDepth | 132 | 132 | 132 | 0 | +0.00% | 0 | +0.00% |
| theoremDepth | 40 | 40 | 40 | 0 | +0.00% | 0 | +0.00% |
| projectDepth | 41 | 41 | 41 | 0 | +0.00% | 0 | +0.00% |
| depth | 362 | 362 | 362 | 0 | +0.00% | 0 | +0.00% |
| inputs | 1 | 1 | 1 | 0 | +0.00% | 0 | +0.00% |
| upstreamProofObjects | 47,026,979 | 47,025,695 | 47,033,081 | 7,386 | +0.02% | 6,102 | +0.01% |

## library

| Measure | Canonical | Previous | New | Δ previous | Δ % | Δ canonical | Δ % |
|---|---:|---:|---:|---:|---:|---:|---:|
| local | 9,123 | 9,199 | 8,765 | -434 | -4.72% | -358 | -3.92% |
| total | 129,553 | 129,637 | 129,236 | -401 | -0.31% | -317 | -0.24% |
| definitions | 2,984 | 3,063 | 2,910 | -153 | -5.00% | -74 | -2.48% |
| theorems | 6,070 | 6,067 | 5,786 | -281 | -4.63% | -284 | -4.68% |
| hyperedges | 18,195 | 18,347 | 17,480 | -867 | -4.73% | -715 | -3.93% |
| statementObjects | 2,922,194 | 2,935,459 | 2,723,975 | -211,484 | -7.20% | -198,219 | -6.78% |
| definitionObjects | 1,040,356 | 1,059,326 | 1,002,026 | -57,300 | -5.41% | -38,330 | -3.68% |
| proofObjects | 15,227,689 | 15,172,188 | 13,892,373 | -1,279,815 | -8.44% | -1,335,316 | -8.77% |
| maxProofDepth | 386 | 345 | 345 | 0 | +0.00% | -41 | -10.62% |
| maxTypeDepth | 132 | 132 | 132 | 0 | +0.00% | 0 | +0.00% |
| theoremDepth | 42 | 42 | 42 | 0 | +0.00% | 0 | +0.00% |
| projectDepth | 43 | 43 | 43 | 0 | +0.00% | 0 | +0.00% |
| depth | 364 | 364 | 364 | 0 | +0.00% | 0 | +0.00% |
| inputs | 9 | 9 | 7 | -2 | -22.22% | -2 | -22.22% |
| upstreamProofObjects | 49,574,080 | 49,573,832 | 49,579,731 | 5,899 | +0.01% | 5,651 | +0.01% |

The union counts each declaration once, the shared row uses the intersection. Depth counts are longest paths after contracting cycles. maxProofDepth is expression depth in theorems, independent of path depth. Each nonempty type, body or inductive prerequisite set contributes one hyperedge. Object counts use the Lean expression DAG per declaration. See the archived graph documentation for the extraction convention.

## Full accounting

Net change in files present in both trees is -1,439 lines. New modules contribute 781. The 25 earlier modules with no current file account for 6,386 lines, including 3,193 already outside the previous core. Adding all these historical modules back as an inventory gives 106,220 lines. That mixed inventory is not a build target. The complete previous library remains buildable at 0980bccf.

Source reductions include replacing obsolete implementations and retiring independent experiments. The current core, proof terms and root closures should be used to assess the mathematical effect. The previous core alone exceeded 100,000 lines.

## All tracked Lean files

The library convention above matches the original baseline. Counting every tracked Lean source also includes validation drivers and standalone experiments. The following is reproduced by full_inventory.py and recorded in full-inventory.json. Independent experiments are counted even when they prove different conclusions or cannot be imported together.

| Scope | Canonical | Previous | New |
|---|---:|---:|---:|
| Library | 106,827 | 106,878 | 99,834 |
| Validation drivers | 176 | 176 | 176 |
| Prior research | 0 | 376 | 376 |
| Structural research including prototypes | 0 | 0 | 1,369 |
| All Lean files | 564 | 579 | 572 |
| All Lean lines | 107,003 | 107,430 | 101,755 |
| All Lean bytes | 5,735,811 | 5,750,096 | 5,413,253 |

The overall reduction including prototypes is 5,675 lines against the previous snapshot, 5.28%. The 100,000 milestone applies to the active library and its core. This broader count remains above it.

## Parallel worktree

The concurrent 591bbff1 source inventory has 99,773 core lines and 99,776 active lines with no separate extensions. This branch has 928 fewer core lines and retains 979 extension lines. Its active total is therefore 58 lines higher after including the entry file. The three primary comparison columns above use only the canonical, previous and independently verified structural snapshots.
