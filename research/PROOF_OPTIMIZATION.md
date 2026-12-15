# Proof optimization for Grassmannian equidistribution

**Result.** The four unchanged principal theorems now depend jointly on **seven** distinct open mathematical inputs, down from nine. The seven-input proof uses 713,552 fewer local theorem-body expression objects (4.934%) and 76 fewer reachable local declarations (1.338%). Its maximum proof-expression depth drops from 386 to 345. The total source grows by 51 lines and shrinks by 4,330 bytes. The full library retains all nine admitted statements, including the two used only by independent results. All four main theorems remain conditional.

The main mathematical changes are the use of two analytic approximations to obtain a tested periodic mark, an accumulating-zero argument by repeated Rolle, and continuation by a rational multiplier on rotated tests. See the [13-page proposed revision](PAPER_SIMPLIFICATIONS.pdf) and its [LaTeX source](PAPER_SIMPLIFICATIONS.tex). The original manuscript was left untouched.

## Verified systems

| Revision | Files | Source lines | Reachable local declarations | Theorem body objects | Inputs |
|---|---:|---:|---:|---:|---:|
| Main · 3499e9c5 | 562 | 106,827 | 5,680 | 14,462,243 | 9 |
| First alternative · 51b3f235 | 567 | 106,313 | 5,589 | 13,817,862 | 8 |
| Selected · 8ceee42a | 571 | 106,878 | 5,604 | 13,748,691 | 7 |

The first two columns count the entire Grassmannian Lean target. Reachability, term size and inputs in this table refer to the union of the four proofs. At library scale the number of local declarations rises from 9,123 to 9,199 while theorem objects fall from 15,227,689 to 15,172,188. This includes the cost of retaining independently useful mathematics. The observed clean builds took 335.65, 354.89 and 388.66 seconds with overlapping workloads. The measurements do not establish faster compilation.

| Principal result | Entry in Grassmannian | Local closure, main → selected | Inputs, main → selected |
|---|---|---:|---:|
| 1.1 Equidistribution | theorem11 | 5,657 → 5,583 | 9 → 7 |
| 1.2 Closing | corollary12 | 5,680 → 5,604 | 9 → 7 |
| 1.3 Rigidity | theorem13 | 2,734 → 2,673 | 8 → 6 |
| 1.4 Individual equidistribution | theorem14 | 3,558 → 3,545 | 1 → 1 |

All three systems are recoverable on the local branch `research/proof-optimization`. Local main and the read-only origin/main check agreed on `3499e9c5765ed95d7abbf65ac1c83bb6cc02406a` at the start. The original worktree contained unrelated manuscript edits. Research used an isolated worktree. No remote was written.

## Answers to the nine research questions

1. **How much is indispensable?** The smallest observed complete union has 5,589 project declarations, 98.40% of the canonical union. Reachability certifies use under a particular derivation. It supplies no lower bound on what a future mathematical proof must use. Independent examples and stronger results outside the union are still part of the library.
2. **Which statements were too strong?** Smooth support at every metric, a uniform length fraction to get one orbit, primitivity and a perturbation rectangle in the selector, differentiable unstable crossing arcs, axis vanishing as a separate hypothesis, and general continuation for chart distributions all exceeded the actual needs. For currents, full joint continuity appears stronger than needed for the length limit. That observation is still only a partial reduction in Lean.
3. **Which strategies saved most?** Replacing differentiable crossings and saturation by local return and escape arguments, together with Rolle induction, saved 478,086 objects in the first analyticRigidity closure. The centered determinant saved 94,904 in its closure. Angular propagation then saved another 69,171 in the whole union. These are different scopes. They must not be summed as independent effects.
4. **What came from the graph?** Dominators singled out the cost of the prime-mark interface for one downstream use. Reviewing the two consumers of the positive series revealed that the same analytic representative can do both jobs. The expensive single-use ranking identified the Klein formula. The three calls to the stable graph input exposed an unnecessary second construction even though the input count could not reveal this duplication.
5. **Is there a substantially smaller common foundation?** The intersection remains 652 project declarations. The branch split and long geometric chain survive. The two fewer inputs and the shorter analytic proof are substantial local gains. There is no evidence here for a wholesale collapse of the common foundation.
6. **Which inputs remain?** Li–Staffa, generic jets, homoclinics, the stable graph theorem, Whitney embedding and Whitney approximation remain in 1.3. Bonahon remains in 1.4. Every complete implementation tested reaches those seven. None is proved logically unavoidable.
7. **Which proofs are suitable for the paper?** The rational recurrence, continuous germ separation, squared-modulus Rolle induction and centered area formula are self-contained replacements at the indicated steps. The two-approximation argument is useful if the paper only needs the main conclusions. The smooth support theorem has independent value. The quantitative neighborhood result strengthens the selection argument. No claim of priority or of human peer review is made.
8. **Where to search next?** Formalize the compact crossing kernel and its identification with the deck transversal, then separate density from continuity. Attack the unchanged limit-measure cut and the Morse-tracking endpoint estimate. For the analytic side, specialize the jet perturbation input to surfaces or prove approximation of finitely many coefficient jets by Euclidean smoothing. The obstructions are detailed in the external-input audit.
9. **What is Pareto-optimal here?** For the measured static union costs, both alternatives are nondominated. The first minimizes reachable declarations and edges. The second minimizes inputs and theorem objects. Adding whole-library and source costs keeps main on the frontier too, in particular because it uses fewer files. This is a finite comparison. No global minimality is claimed.

## Evidence and reproduction

* [Mathematical arguments](MATHEMATICAL_DISCOVERIES.md), [alternatives](ALTERNATIVE_PROOFS.md) and [unsuccessful approaches](FAILED_APPROACHES.md)
* [Raw and relative costs](COMPLEXITY_COMPARISON.md), [hypergraph methods](DEPENDENCY_HYPERGRAPH.md) and [external statements and uses](EXTERNAL_DEPENDENCIES.md)
* [Independent review](INDEPENDENT_REVIEW.md) and the three exports for [main](baseline/deps.tsv.gz), [eight inputs](eight/deps.tsv.gz) and [seven inputs](optimized/deps.tsv.gz)

From the research worktree root, with the pinned Lake packages and their upstream build cache available, run the following. The script writes current measurements into the three research directories. Use a disposable local worktree to preserve the original timing logs.

```sh
sh research/reproduce.sh "$PWD/formalization/.lake/packages"
```

The package directory must contain the ten Git checkouts named in the manifest. The script verifies pins and tracked modifications, creates a separate empty project tree for each revision via Git archive, links only the upstream packages, runs a clean build and checks each graph. It requires Python 3, Git, tar, the pinned Lean toolchain and pdfLaTeX. To inspect the saved measurements without building Lean, use the commands below. The graph checks read the committed artifacts. The last command verifies the source inventories against the three Git revisions.

```sh
python3 research/analyze.py research/baseline research/eight research/optimized
python3 research/independent.py --compare research/baseline research/eight
python3 research/independent.py --compare research/baseline research/optimized
python3 research/compare.py
python3 research/certify.py
```
