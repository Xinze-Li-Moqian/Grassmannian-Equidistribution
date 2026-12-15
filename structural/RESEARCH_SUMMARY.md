# Smooth support and structural proof optimization

**Lemma 3.1 now holds in Lean for every smooth metric in the original statement.** Its proof uses only propext, Classical.choice and Quot.sound. Proposition 4.4 obtains its marked orbit on the chosen smooth generic metric by this lemma. There is no preliminary analytic support approximation. A final analytic approximation remains for rigidity, and the four principal results remain conditional on seven external mathematical statements.

[English manuscript proposals](PAPER_SIMPLIFICATIONS.pdf) · [LaTeX](PAPER_SIMPLIFICATIONS.tex) · [Complexity tables](COMPLEXITY_COMPARISON.md) · [Independent review](INDEPENDENT_REVIEW.md) · [Reproduction](reproducibility.md)

## Scope and baseline

The main-workspace manuscript was read in its uncommitted 27-page form. The requested research/manuscript-driven-optimization branch already had active parallel work. To preserve that work, this independent branch research/manuscript-driven-independent starts at the same 0980bccf base. The active implementation is frozen at efad5550. No writes to main, the original research branch, the concurrent branch, or Overleaf were needed. The independent review records the origin of reused modules.

The prior source hashes and an independent traversal of its compiled graph reproduce 106,878 lines, 5,604 local declarations, 13,748,691 proof objects, maximum expression depth 345 and seven external inputs for the four roots. The previous library also carried two admissions outside those roots.

| Measure | Canonical | Previous | New |
|---|---:|---:|---:|
| Active library lines | 106,827 | 106,878 | 99,834 |
| Core lines | 105,179 | 102,124 | 98,845 |
| All tracked Lean including research and drivers | 107,003 | 107,430 | 101,755 |
| Reachable project declarations | 5,680 | 5,604 | 5,452 |
| Reachable project proof objects | 14,462,243 | 13,748,691 | 13,096,344 |
| Maximum proof expression depth | 386 | 345 | 345 |
| Inputs for four results / whole active library | 9 / 9 | 7 / 9 | 7 / 7 |
| Clean build seconds | 335.65 | 388.66 | 630.18 |
| Peak child RSS, MiB | 2,076.67 | 2,045.58 | 2,003.98 |

The new clean build ran concurrently with other Lean work. The measured time increased. No speedup is claimed. Timings for the older builds come from their archived six-thread runs on the same pinned toolchain. The complete [repository census](full-inventory.json) counts even competing prototypes, which are outside the active source tree. [Historical modules](history.json) account for 6,386 lines. Of these, 3,193 were already outside the preceding core. Active source savings of 7,044 lines include both replacements and scope changes. The core saves 3,279 lines. The proof graph, which does not count unused files, saves 652,347 project theorem objects. The number of imported theorem objects increases by 60,149. The 90,000 and 80,000 goals have not been reached.

## Mathematical results

1. **Weak positivity and support.** The active proof replaces Abel limits and fiberwise regularity by a finite Fourier inequality on nonnegative tests. Two test jets and their cyclic minors convert scalar Jacobi transport to an identity on smooth tests. Integrating the square of the divergence defect checks the variable coefficients. [Proof](../formalization/Grassmannian/Paper/Theorem_1_3/Lemma_3_1/Proof.lean) and [minors](../formalization/Grassmannian/Paper/Theorem_1_3/Lemma_3_1/Minors.lean).
2. **A stronger paper argument.** For every nonnegative smooth zero-mass test, Im F(Vψ) ≥ m(ψ). The sharp constant is one. [Lean inequality](sharp/Sharp.lean) and [English proof including optimality](support.tex). The main proof uses the cheaper bound by half the mass. The stronger general singular-support assertion itself remains unproved.
3. **Analyticity.** The active local analytic representative has a smaller proof, but still uses wavefront exclusion. The [direct prototype](phase/README.md) checks real finite jets, compact uniformity, the original angular change of variables, extension by zero, integration over a finite base and positive-frequency summation. Its five modules use 651 lines and 74,333 proof objects. They do not replace the surface proof until the transverse distribution and chart pairing are connected.
4. **Continuation.** A continuous disk function is forced to vanish by exponential damping outside a boundary cap. The degree-one start of the positive series forces the patch constant to vanish. The independent [Schwarz variant](arc-candidates/Schwarz.lean) also compiles. The historical general continuation input is unnecessary here.
5. **Theorem 1.4.** Differentiating one Banach-valued angular potential and sharing an even-moment identity removes 1,101 lines across eight modules. The branch still requires the single-current density and intersection input. [Mathematical argument](currents.tex).

## What the graph establishes

The change primarily reduces the two separate branches. The common intersection still has 651 local declarations and 866,925 theorem objects. Three results use smooth support. Theorem 1.4 does not. The largest reductions in the union come from removing the old gap reconstruction, narrowing the analytic representative argument and replacing the repeated angular estimates. Historical hypotheses that were too strong include general singular-support exclusion and chart continuation. The graph also highlighted the cost of moving a support hit across metrics. The existing preliminary and final approximations served different purposes. Only the final one survives.

No experiment establishes logical indispensability or global minimality. Among these three tested implementations, the structural version is smallest on core and active lines, local theorem objects and local reachability, with tied best depth and root assumptions. The older implementations have shorter measured builds and the previous one reaches fewer upstream proof objects. Including all these coordinates prevents a strict overall dominance claim. The next large opportunities are transverse analytic localization and the current-to-orbit approximation cut.

## Evidence

* [New graph](result/deps.tsv.gz), [root membership](result/membership.tsv.gz), [analysis](result/metrics.json), [proof paths](second/README.md), [kernel record](result/replay.log) and [input audit](EXTERNAL_DEPENDENCY_AUDIT.md).
* [Canonical graph](../research/baseline/deps.tsv.gz) and [previous graph](../research/optimized/deps.tsv.gz).
* [Manuscript mapping](MANUSCRIPT_TO_LEAN.md), [discoveries](MATHEMATICAL_DISCOVERIES.md), [structural accounting](STRUCTURAL_SIMPLIFICATIONS.md), [failed approaches](FAILED_APPROACHES.md) and [remaining obligations](REMAINING_OBLIGATIONS.md).
