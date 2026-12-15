# Manuscript-driven optimization

The branch is `research/manuscript-driven-optimization`, based on `0980bccf`. The Lean implementation is `591bbff1`. The verifier update at `bd672d09` separately accounts for the stable graph used in the homoclinic step. The audit update at `f4d349cd` makes the graph script imports explicit. All 538 active Lean library files have identical bytes at these three revisions. No collaborator branch or published manuscript is needed to build the library.

## Main conclusions

* **Smooth support is proved.** The old proof for analytic metrics and the nearby-support detour are absent. Theorem 1.3 reaches smooth support through conjugateMember and selectPrimeMark. The nonorientable case uses the orientation double cover. The former admitted singular-support principle is unnecessary. The more general principle itself was not proved.
* **The same three times exclude an analytic singularity.** The characteristic restriction gives a nontrivial transported scalar Jacobi field, the cone estimate makes it nonnegative, and positive dependence gives the contradiction. The formalization retains the verified analytic wavefront library. The direct flow-box argument is incomplete as a Lean alternative.
* **Angular continuation uses a finite product.** Rotate a zero arc to cover the circle. The maximum principle applied to the product and isolation of zeros prove the disk uniqueness statement. Evaluation at zero and saturation finish the argument.
* **The four public results remain conditional.** Seven distinct admissions remain. The old main paths already avoided the other two. The main advance is an unconditional proof of the smooth support lemma inside a smaller active library.

## Navigation

| Question | Evidence |
|---|---|
| How do the targets and the manuscript correspond? | [Manuscript map](MANUSCRIPT_TO_LEAN.md) |
| Which proofs changed? | [Findings](MATHEMATICAL_DISCOVERIES.md) and [structural changes](STRUCTURAL_SIMPLIFICATIONS.md) |
| What was actually checked for each route? | [Support](A.md), [analyticity](B.md), [rotation](C.md), [limits](FAILED_APPROACHES.md) |
| How much changed? | [Comparison](COMPLEXITY_COMPARISON.md), [retired files](archive.tsv), [compiled graph](final/deps.tsv.gz) |
| What is still assumed? | [Input audit](EXTERNAL_DEPENDENCY_AUDIT.md) and [open statements](REMAINING_OBLIGATIONS.md) |
| Can the verification be repeated? | [Review](INDEPENDENT_REVIEW.md), [build and replay script](reproduce.sh), [type and graph comparisons](compare.py) |
| Which passages could go in the paper? | [Test-function proof](A.tex), [real-variable phase estimate](B.tex), [rotation proof](C.tex) |

Run from the research worktree root with a package cache containing the pinned revisions.

    sh research/manuscript/reproduce.sh "$PWD/formalization/.lake/packages"

The cache may contain upstream oleans. Both project builds start with no project oleans. The script creates fresh directories, measures all three builds and checks the optimized result again in a separate clone. A clean run can require substantial disk space and time. See the independent review for the proof and audit boundaries.
