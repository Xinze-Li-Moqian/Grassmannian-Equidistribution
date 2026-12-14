# Independent Expansion Review: `density-expansion-density-and-approx`

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_fbd791b21a55`
- **Agent / model / effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task / Dispatch / Session / Terminal:** `task_496d2fe51330` / `ctx_fbd791b21a55` / `orca_session_id:10f06360-47ef-467d-b121-31d92476f87b` / `structworker_e7fe67b0-9229-4021-9b49-c9a968c56858`
- **Date:** `2026-12-13`
- **Package / Stage:** `density` / `expansion` (`GE-S3-approx` interface v2; `GE-P3.5` and `GE-S3-sequences` interface v1)
- **Source lead Task / Dispatch / Run:** `task_80c9e7134526` / `ctx_f4d29d705b5e` / `run:run_6736d41a99ff`
- **Independence:** Fresh session; authored nothing in `density` (package contributors recorded as `codex`: `codex/gpt-6.2-sol`, `codex/gpt-6.3-astra`).
- **Candidate commit:** `0f0b3e8ea6299a76b51c848442e0c4324c28177b` (`Expand proposition density, Whitney approximation and saddle sequences`; verified zero diff between `0f0b3e8ea629` and working tree on all 3 target node files prior to appending Review log verdicts).

## Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit 0f0b3e8ea6299a76b51c848442e0c4324c28177b`:

Target node files:
- `bcff8438604a7dd8aff09c13c612afdfaf444b9c0357cd45fa9ecf6d9ecbcc2a`  `blueprint/nodes/GE-P3.5.md`
- `c47ebc043367fad4bc690ee4d3f36054ce9fdab6561eee783e116450280b383d`  `blueprint/nodes/GE-S3-approx.md`
- `ea8cd8df5fbda8b74a77f213d313fc5765385858242d9bcd9308085aa787e6c3`  `blueprint/nodes/GE-S3-sequences.md`

Corresponding frozen Lean target files at `0f0b3e8ea6299a76b51c848442e0c4324c28177b`:
- `b1cbe3207d5756e7c18c5aaa97958af73e98f630d7fd0feab457eb0f117f6df7`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition35.lean`
- `09d658f07dbaef75a0fb7046b871fc992800edfe5e4687c60a76e4ddc49c2c53`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticApproximation.lean`
- `12c15d9911b60ab4ffb1d24e78fec4298600a5bfceb9bf0d41c16cd3efe636f3`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableGraphs.lean`

## Mechanical Checks

1. `check_blueprint.py --proof-layout GE-P3.5 GE-S3-approx GE-S3-sequences`:
   Exited 0 — `ok <ID>: Proof layout as the sketch gate requires` for all 3 nodes.
2. `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-P3.5.md ../blueprint/nodes/GE-S3-approx.md ../blueprint/nodes/GE-S3-sequences.md`:
   Exited 0 — `OK check-names: 3 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
3. `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --review <ID>` for all 3 targets (`GE-P3.5`, `GE-S3-approx`, `GE-S3-sequences`) and all proof inputs (`GE-S3-model`, `GE-S2-closed`, `GE-S3-select`, `GE-S3-hyper`, `GE-L2.12`, `GE-S3-mark`, `GE-S3-open`, `GE-S3-descend`, `GE-X-morseIndex`, `GE-X-whitneyApproximation`):
   Exited 0 — `[statement checked]` for every target and proof input.

## Summary of Verdicts

| Node | Interface | Frozen Target | `--proof-layout` | `--check-names` | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-P3.5` | v1 | `GrassmannianYangyang.proposition35` | PASS | OK (0/0) | **PASS** |
| `GE-S3-approx` | v2 | `GrassmannianYangyang.analyticApproximation` | PASS | OK (0/0) | **PASS** |
| `GE-S3-sequences` | v1 | `GrassmannianYangyang.stableGraphs` | PASS | OK (0/0) | **PASS** |

## Finding-by-Finding Node Review

### 1. `GE-P3.5` — `GrassmannianYangyang.proposition35` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:203-206, 208-329`; `overleaf/sections/03-conjugate-points.tex:112-115`.
- **Frozen target & inputs checked:** `Proposition35.lean`, `AnalyticModel.lean` (`GE-S3-model`), `ClosedNoConjugate.lean` (`GE-S2-closed`), `SelectPrimeMark.lean` (`GE-S3-select`), `NearbyHyperbolic.lean` (`GE-S3-hyper`), `Lemma212.lean` (`GE-L2.12`), `OrientedMark.lean` (`GE-S3-mark`), `OpenMarked.lean` (`GE-S3-open`), `AnalyticApproximation.lean` (`GE-S3-approx` v2), `DescendUniqueness.lean` (`GE-S3-descend`), `MorseIndex.lean` (`GE-X-morseIndex`), and `formalization/.../Paper/Section03/Proposition_3_5/{Proof.lean,TransferIndex.lean}`.
- **Assessment (analytic-atlas transport and density assembly):**
  - Step 1 invokes `GE-S3-model` (`analyticModel`) to obtain the compatible real-analytic manifold $N$ in the same universe `v`, smooth diffeomorphism $\Phi : M \simeq_m^\infty N$, and analytic embedding $\iota : N \to \mathrm{EuclideanSpace}\,\mathbb{R}\,(\mathrm{Fin}\,n)$ with injective tangent derivative. Transport of compactness, Hausdorffness, second countability, and connectedness along $\Phi$, together with the Borel measurable structure on $N$, supplies every typeclass required by downstream frozen theorems on $N$. The smooth metric pullback homeomorphism preserves unit speed, conjugates flow and reversal, preserves `normalIndex` via scalar curvature pullback, and preserves `NoConjugatePoints` in both directions via the Morse index characterization (`GE-X-morseIndex`) on both $M$ and $N$, identifying the conjugate loci.
  - Step 2 starts from any nonempty relatively open $W$ in the conjugate locus on $N$, uses `GE-S2-closed` (`closedNoConjugate`) so that the subtype image of $W$ is open in `SmoothMetric B N`, and chains `GE-S3-select` (`selectPrimeMark`), `GE-S3-hyper` (`nearbyHyperbolic`), `GE-L2.12` (`lemma212`), and `GE-S3-mark` (`orientedMark`) with exact signature, bundle, regularity, and side-condition matches to produce $g_0 \in W$ together with a smooth compactly supported strict test $b$ and designated oriented hyperbolic transverse-homoclinic witness.
  - Step 3 applies `GE-S3-open` (`openMarked`) to intersect the smooth-open marked locus containing $g_0$ with the ambient image of $W$, extracts a finite-order `chartCkTopology r` neighborhood ($r \ge 2$) from the basic open sets of the smooth all-orders chart topology, and applies `GE-S3-approx` v2 (`analyticApproximation`) using the exact analytic atlas and embedding $(n, \iota)$ from Step 1 to obtain an analytic metric $k$ in that intersection.
  - Step 4 applies `GE-S3-descend` (`descendUniqueness`) at $k$ using the witness unpacked from membership in the marked open locus, yielding `admissible k = {liouville k}`, and transfers density back to $M$ via the metric pullback homeomorphism (whose tangent lift is a probability-space isomorphism preserving flow/reversal invariance, normalized area marginal, and Liouville measure).
  - `## Open issues` accurately records the `[note]` on applying smooth genericity before analytic approximation and the `[filled]` note confirming that `GE-S3-approx` v2 receives the Step 1 embedding on the same analytic atlas. No blocking issues.

### 2. `GE-S3-approx` (interface v2) — `GrassmannianYangyang.analyticApproximation` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:306-322`.
- **Frozen target & inputs checked:** `AnalyticApproximation.lean` (v2), `ExternalWhitneyApproximation.lean` (`GE-X-whitneyApproximation`), `OrientationCover.lean` (`GE-D2-cover`), `SmoothMetric.lean` (`GE-D1-metric`), `formalization/.../Paper/Definitions/Geometry/{AnalyticMetric.lean,OrientationLift.lean}`, `formalization/.../Paper/External/Whitney.lean`, `formalization/.../Geometry/Manifold/Riemannian/AnalyticDensity.lean`.
- **Assessment (Whitney chart estimates to coefficient-neighborhood bridge on the prescribed embedding):**
  - Step 1 sets $H = \mathrm{EuclideanSpace}\,\mathbb{R}\,(\mathrm{Fin}\,n)$, $E$ to the finite-dimensional space of symmetric bilinear forms on $H$, and chooses a linear equivalence $E \simeq \mathrm{EuclideanSpace}\,\mathbb{R}\,(\mathrm{Fin}\,d_E)$. It supplies the prescribed analytic embedding $\iota$ from the v2 statement on the source and the identity analytic embedding on the Euclidean target. On the compact source, finitely many recentered analytic charts with closed balls in their chart targets whose smaller concentric open balls cover $M$ satisfy the source chart, covering, and local-finiteness hypotheses (with finite index type $I : \mathrm{Type}$). On the target, integer-lattice translations of the identity chart with fixed radius strictly exceeding the maximum distance to a nearest lattice point satisfy the target chart, covering, and local-finiteness hypotheses (with index type $J : \mathrm{Type}$).
  - Step 2 bridges the frozen `externalWhitneyApproximation` conclusion to any finite-order neighborhood of coefficient maps cleanly and without gaps: because the target charts $B_k$ are translations, their translation constants cancel at order $0$ and vanish in derivatives of order $1 \le d \le r$, making the chart difference independent of the pointwise target chart index $k$. Expanding unit inputs in `stdOrthonormalBasis ℝ B` converts the basis-input bound on $d$-linear forms into an operator-norm bound with factor $(\dim B)^d$ (and $1$ at $d = 0$) uniformly on the smaller concentric balls (which lie strictly inside the open balls where `externalWhitneyApproximation` applies). For any compact test set in a test chart, intersecting with the compact images of those smaller concentric closed balls gives a finite closed refinement on which transition maps have bounded derivatives through order $r$; the iterated chain rule applied to the vector-space difference $F - f$ plus the operator norm of the inverse linear equivalence reduces the test-chart bound to a positive constant tolerance $\eta$. The finite-order-lift argument then yields density of analytic coefficient maps in the smooth topology.
  - Step 3 uses injectivity of $d\iota_x$ to establish pointwise surjectivity of the pullback bundle map $T_x : E \to \operatorname{Sym}^2(T_x^* M)$, analyticity of $T$ from the analytic embedding $\iota$, continuity and surjectivity on smooth sections via local right inverses and a smooth partition of unity on compact $M$, and openness of the positive metric cone under the smooth topology embedding into symmetric sections, giving smooth density of analytic metrics.
  - Step 4 uses antitonicity of `chartCkTopology` (so the smooth topology is finer than `chartCkTopology r`, making any `chartCkTopology r` neighborhood of $g$ a smooth neighborhood) to obtain an analytic metric $k \in U$, and pulls analyticity back along the analytic local diffeomorphism `orientationCover` projection (`IsAnalytic.lift`) to obtain `(orientationCover k).2.2.1.IsAnalytic`.
  - No gaps or mismatches with the frozen v2 statement or `externalWhitneyApproximation`.

### 3. `GE-S3-sequences` — `GrassmannianYangyang.stableGraphs` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:276-298`.
- **Frozen target & inputs checked:** `StableGraphs.lean`, `HasMultiplier.lean` (`GE-D2-return`), `formalization/.../Dynamics/Flow/Saddle.lean` (`DiagonalSaddle`, `trappedStable`).
- **Assessment (uniform $c_0$ contraction and derivative estimates for arbitrary sequences):**
  - Step 1 inverts the linear saddle operator $Lx = (x_0^s, (x_{j+1} - A x_j)_{j \ge 0})$ on $c_0(\mathbb{N}, \mathbb{R} \times \mathbb{R})$ with $A = \mathrm{diag}(\alpha, \beta)$ ($0 < |\alpha| < 1 < |\beta|$ from `DiagonalSaddle F`) using the explicit forward/backward geometric series formulas $x_j^s = \alpha^j u + \sum_{k < j} \alpha^{j-1-k} f_k^s$ and $x_j^u = -\sum_{k \ge j} \beta^{j-1-k} f_k^u$. Cancellation of successive terms, $c_0$ membership via finite-prefix/tail estimates, finite inverse norm $C$, and uniqueness (homogeneous unstable solutions grow) are all verified and exact.
  - Step 2 shrinks the closed max-norm square `closedBall 0 R` inside `interior U` so that $\|DF(y) - A\| \le \varepsilon/2$ with $C\varepsilon < 1/2$, uses uniform derivative convergence `hc'` to obtain $\|DG_n(y) - A\| \le \varepsilon$ on `closedBall 0 R` for all sufficiently large $n$, defines $N_G(y) = G(y) - Ay$ (fixing $0$ by `hF`/`hG`, $\varepsilon$-Lipschitz on the convex square, preserving $c_0$), and verifies that $K_{G,u}(x) = L^{-1}(u, (N_G(x_j))_j)$ is a $q = C\varepsilon$-contraction mapping `closedBall 0 R` in $c_0$ strictly into the open ball `ball 0 R` for $|u| < r$ when $Cr < (1-q)R$. Banach's fixed-point theorem yields a unique fixed point $X_G(u)$ with $\|X_G(u)\|_\infty < R$.
  - Step 3 defines $w_G(u) = (X_G(u)_0)^u$ and establishes both directions of `p ∈ trappedStable G R ↔ p.2 = w_G p.1` for $\|p\| < r$ directly from the fixed-point recurrence and uniqueness in the closed $R$-ball of $c_0$, matching `trappedStable` in `Saddle.lean` verbatim.
  - Step 4 proves $C^1$ regularity of the Nemytskii map $x \mapsto (N_G(x_j))_j$ on the open sequence ball `ball 0 R` via uniform continuity of $DN_G$ on the compact square and the segment-integral remainder estimate, applies the implicit function theorem with the Neumann-series inverse bound $\|(I - D_x K_{G,u})^{-1}\| \le (1-q)^{-1}$ to obtain $X'_G(u) = (I - D_x K_{G,u})^{-1} L^{-1}(1,0)$ and `ContDiffOn ℝ 1 w_G (Ioo (-r) r)`, proves the uniform $C^0$ estimate $\sup_{|u|<r}\|X_{G_i}(u) - X_F(u)\|_\infty \le C(1-q)^{-1}\sup_{\|y\|\le R}\|G_i(y) - F(y)\|$ (with the linear $-Ay$ terms canceling), and derives uniform $C^1$ convergence via uniform continuity of $DF$, `hc'`, and the resolvent identity $A_i^{-1} - A^{-1} = A_i^{-1}(A - A_i)A^{-1}$. Setting $a_n = w_F$ for the finitely many early indices where the contraction bound does not yet hold supplies `∀ n, ContDiffOn ℝ 1 (a n) (Ioo (-r) r)` while preserving both uniform limits and the eventual `trappedStable` equivalence (`∀ᶠ n in atTop`).
  - `## Open issues` accurately records the `[filled]` note that no differentiability in the sequence index is needed. No gaps or mismatches.

## What Was Not Checked

- No Lean builds, provider edits, or proof implementations were executed (shared checkout; scope is `expansion` review only).
- Proof bodies of upstream frozen dependencies (`GE-S3-model`, `GE-S3-select`, `GE-S3-hyper`, `GE-S3-mark`, `GE-S3-open`, `GE-S3-descend`, `GE-L2.12`, `GE-S2-closed`, external stubs) were not audited; only their frozen signatures and definitions were verified against their usage in the three target expansions.
