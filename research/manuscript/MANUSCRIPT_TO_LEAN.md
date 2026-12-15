# From the manuscript to Lean

The reference is the uncommitted 27-page main-workspace paper. Its projection theorem is numbered 2.7 after the editorial change. The older snapshot checked out on the research branch has different preliminary numbering. Source labels and mathematical statements take precedence over numbers.

| Manuscript | Lean entry under Grassmannian | Level of agreement |
|---|---|---|
| Theorem 1.1 | theorem11, Target11 | Generic smooth metrics, cumulative length weighting, symmetrization, Liouville probability. The term indexed by n includes n+1 trajectories. |
| Theorem 1.2 | corollary12, Target12 | Fixed prescribed tangent vector, smooth metric convergence and positive periods. The declaration retains its old name. |
| Theorem 1.3 | theorem13, Target13 | On the relative conjugate locus, uniqueness and the implication for every sequence hold on the same residual set. |
| Theorem 1.4 | theorem14, Target14 | Relative genericity in the interior without conjugate points. Convergence of individual symmetrized orbital probabilities and distinct images. |
| Surface equidistribution | Surfaces.externalLiStaffa, Surfaces.genericBase | Smooth tests suffice by approximation. The existence statement is still admitted. The current paper cites both Li–Staffa and Liu–Liu. |
| Jacobi geometry | Fundamental.three_times, Fundamental.positive_dependence, Surfaces.scalar_of_negative | The proof keeps the verified Morse index bridge to the intrinsic definition, then uses scalar initial data. |
| Lemma 3.1 | Surfaces.supportInclusion | All smooth metrics on the original surfaces. The angular estimate uses finite Fourier sums. The pointwise Herglotz formula is unnecessary here. |
| Corollary 3.2 | Surfaces.conjugate_fraction, Surfaces.conjugateMember | The original existence statement follows from a stronger quantitative result. |
| Lemma 4.1 | Surfaces.clear | Analytic representatives via a scalar cone estimate, characteristic restriction and transport of wavefront covectors. Three-time negativity excludes a singular covector. |
| Proposition 4.2 | Surfaces.analyticRigidity | Local constancy by homoclinic crossings and Rolle. Angular propagation by disk uniqueness. |
| Proposition 4.4 | Surfaces.denseRigidity | Select the prime orbit using smooth support. Impose analyticity after the marked configuration is open. |
| Sections 5 and 6 | Paper/Theorem_1_4 | The established currents and variational arguments are unchanged. Bonahon remains an input. |

Targets live in [Paper/Definitions](../../formalization/Grassmannian/Paper/Definitions/). [Statements.lean](../../formalization/tools/Statements.lean) checks equivalence to the historical formulations. [The independent review](INDEPENDENT_REVIEW.md) compares these targets with the paper, including the two orientations and the distinction between individual orbits and averages.

The proof fragments [A](A.tex), [B](B.tex) and [C](C.tex) are separate proposals. To preview them together run

    python3 research/manuscript/preview.py /path/to/live/overleaf /new/output/directory

The script copies TeX files to a fresh directory, removes the unused radial lemma in that copy, retains the historical attribution and runs latexmk. It requires the live section text. The three substitutions are independent of the editorial change introducing Theorem 2.7.
