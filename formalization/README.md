# Grassmannian

The Lean library for [the manuscript](../overleaf/main.tex) on geodesic flows on closed connected surfaces. It has one Lake target and one root namespace. Import `Grassmannian.Paper.Main` for the four principal results, or `Grassmannian` to include the independent results and examples.

**All four main results remain conditional.** The four proofs together reach seven of the nine [open inputs](Grassmannian/External/). Their statements are independent of all nine. The [research report](../research/PROOF_OPTIMIZATION.md) compares the alternatives. Each row counts distinct admitted theorems reached from the proof.

| Result | Statement | Proof in namespace `Grassmannian` | Inputs |
|---|---|---|---:|
| 1.1 · Equidistribution | [Target11](Grassmannian/Paper/Definitions/Theorem_1_1.lean) | [theorem11](Grassmannian/Paper/Theorem_1_1/Proof.lean) | 7 |
| 1.2 · Smooth closing | [Target12](Grassmannian/Paper/Definitions/Theorem_1_2.lean) | [corollary12](Grassmannian/Paper/Theorem_1_2/Proof.lean) | 7 |
| 1.3 · Generic rigidity | [Target13](Grassmannian/Paper/Definitions/Theorem_1_3.lean) | [theorem13](Grassmannian/Paper/Theorem_1_3/Proof.lean) | 6 |
| 1.4 · Individual equidistribution | [Target14](Grassmannian/Paper/Definitions/Theorem_1_4.lean) | [theorem14](Grassmannian/Paper/Theorem_1_4/Proof.lean) | 1 |

## Read the proofs

[Paper/Main.lean](Grassmannian/Paper/Main.lean) reexports the four proof entries. Start with `Proof.lean` in a result directory and follow its imports to the supporting arguments. The numbering follows [the introduction](../overleaf/sections/01-introduction.tex). The Lean name `corollary12` is retained for Theorem 1.2.

~~~text
1.3  Generic rigidity                ──┐
                                      ├── 1.1  Equidistribution ── 1.2  Closing
1.4  Individual equidistribution     ──┘
~~~

[Definitions](Grassmannian/Paper/Definitions/) fixes the targets and averaging conventions. [Preliminaries](Grassmannian/Paper/Preliminaries/) contains geometric criteria, weak limits and [comparison with the tangent-line statements](Grassmannian/Paper/Preliminaries/StatementEquivalence.lean). The [generic base theorem](Grassmannian/Paper/Preliminaries/GenericBase.lean) supplies both 1.1 and the periodic mark used in 1.3. The two main branches do not import one another.

The common objects used in both the targets and the external statements live with their mathematical definitions. See [smooth metrics and absence of conjugate points](Grassmannian/Geometry/Riemannian/SmoothMetric.lean), [admissible measures](Grassmannian/MeasureTheory/InvariantMeasures/Admissible.lean) and [Liouville probability](Grassmannian/Geometry/Liouville/Probability.lean).

| Branch | Result | Start here |
|---|---|---|
| 1.3 | Lemma 3.1 | [Support inclusion](Grassmannian/Paper/Theorem_1_3/Lemma_3_1/Proof.lean) and the [Jacobi obstruction](Grassmannian/Paper/Theorem_1_3/Lemma_3_1/JacobiObstruction.lean) |
| | Corollary 3.2 | [Orbital indicator](Grassmannian/Paper/Theorem_1_3/Corollary_3_2/OrbitalIndicator.lean), [uniform lower bound](Grassmannian/Paper/Theorem_1_3/Corollary_3_2/LengthFraction.lean) and [existence](Grassmannian/Paper/Theorem_1_3/Corollary_3_2/Proof.lean) |
| | Lemma 4.1 | [Analytic regularity at conjugate directions](Grassmannian/Paper/Theorem_1_3/Lemma_4_1/Proof.lean) |
| | Proposition 4.2 | [Rigidity near a hyperbolic orbit](Grassmannian/Paper/Theorem_1_3/Proposition_4_2/Proof.lean) |
| | Lemma 4.3 | [Hyperbolic cycles near an elliptic fixed point](Grassmannian/Paper/Theorem_1_3/Lemma_4_3/Proof.lean) |
| | Proposition 4.4 | [Density of metrics with uniqueness](Grassmannian/Paper/Theorem_1_3/Proposition_4_4/Proof.lean) |
| 1.4 | Lemma 5.1 | [Existence](Grassmannian/Paper/Theorem_1_4/Lemma_5_1/Proof.lean) and [minimality](Grassmannian/Paper/Theorem_1_4/Lemma_5_1/MinimizingPeriod.lean) |
| | Lemma 5.2 | [Length bound](Grassmannian/Paper/Theorem_1_4/Lemma_5_2/Proof.lean) |
| | Proposition 5.3 | [Rigidity of the limit measure](Grassmannian/Paper/Theorem_1_4/Proposition_5_3/Proof.lean) and [continuity of the current](Grassmannian/Paper/Theorem_1_4/Proposition_5_3/EndpointCurrentContinuity.lean) |
| | Lemma 6.1 | [Uniqueness](Grassmannian/Paper/Theorem_1_4/Lemma_6_1/Orbit.lean), [weak persistence](Grassmannian/Paper/Theorem_1_4/Lemma_6_1/Proof.lean) and [marked-length variation](Grassmannian/Paper/Theorem_1_4/Lemma_6_1/MarkedLength.lean) |
| | Proposition 6.2 | [Diagonal limit](Grassmannian/Paper/Theorem_1_4/Proposition_6_2/DiagonalMeasureLimit.lean) and [selection for nearby metrics](Grassmannian/Paper/Theorem_1_4/Proposition_6_2/Proof.lean) |

A numbered directory identifies the mathematical role of its files. Lean sometimes proves the result by a different route. For the four principal proofs the [analytic support lemma](Grassmannian/Paper/Theorem_1_3/Lemma_3_1/AnalyticSupport.lean) and [nearby selection](Grassmannian/Paper/Theorem_1_3/Proposition_4_4/GenericMetrics/SupportedMark.lean) replace smooth support. The [angular moment proof](Grassmannian/Analysis/Fourier/ArcMoments.lean) enables [global propagation](Grassmannian/Paper/Theorem_1_3/Proposition_4_2/Propagate.lean). The independent smooth version of 3.1 still uses [singular support](Grassmannian/External/SingularSupport.lean). The [three-time identity](Grassmannian/Geometry/Jacobi/ThreeTimes.lean) and [weak obstruction](Grassmannian/Geometry/Jacobi/Transport.lean) are available independently.

## Add a result

Reusable lemmas belong in [Analysis](Grassmannian/Analysis/), [Dynamics](Grassmannian/Dynamics/), [Geometry](Grassmannian/Geometry/), [MeasureTheory](Grassmannian/MeasureTheory/) or [Topology](Grassmannian/Topology/). These folders import neither `External` nor `Paper`. Each external statement uses only this infrastructure and upstream packages. Shared manuscript arguments belong under `Paper/Preliminaries`. A calculation particular to one theorem goes next to the result it serves. Independent applications live in [Examples](Grassmannian/Paper/Examples/).

The [obligation guide](../archive/lean/OBLIGATIONS.md) links each open statement to its first applications and suggests a proof strategy. [Bonahon](Grassmannian/External/Bonahon.lean) is the sole remaining input for 1.4. The [dependency map](../archive/lean/DEPENDENCIES.md) explains the reductions.

## Build and verify

Run from `formalization/` with elan and Python 3 installed. The first command obtains the Mathlib cache for a fresh checkout.

~~~sh
lake exe cache get
lake build
python3 tools/verify.py --no-build
~~~

For a focused build, run `lake build Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Proof`. Use `python3 tools/verify.py --sources-only` for a quick check of import directions, cycles, reachability and admissions. The full verifier also checks the historical statement equivalences and the compiled proof dependencies, including private declarations. Pass `--out /tmp/grass-audit` to save the graph and logs. When an input is discharged, revise the expected sets in [verify.py](tools/verify.py) after inspecting the new closure.
