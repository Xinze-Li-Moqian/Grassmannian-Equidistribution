# Independent Acceptance Review: `density-acceptance-v3`

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_b76606fdbb5e`
- **Agent / model / effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task / Dispatch / Session / Terminal:** `task_c9ee8bab355e` / `ctx_b76606fdbb5e` / `orca_session_id:c54c0602-e5c9-444e-89c7-615d0a0e6175` / `structworker_d70095bf-d07a-4570-8281-3c85ac3c4e94`
- **Date:** `2026-12-13` (UTC `2026-12-14`)
- **Package / Stage:** `density` / `acceptance`
- **Source lead Task / Dispatch / Run:** `task_80c9e7134526` / `ctx_f4d29d705b5e` / `run:run_6736d41a99ff`
- **Independence:** Fresh session; authored nothing in `density` (recorded contributors at launch: `codex`; no prior contributions to `GE-S3-open` or `GE-S3-approx`).
- **Candidate commit:** `64fd16ef9932bd77d48c75243e8b13a41cd95719` (verified zero diff against working tree on the integration manifest and all target node, frozen, and provider files prior to writing this report and appending Review log lines).

## Summary of Verdicts

| Node | Interface v | Frozen Declaration | Fingerprint | Conditional On (External Stubs) | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-S3-open` | 1 | `GrassmannianYangyang.openMarked` | `n1:00000000a43df079` | `GE-X-symplecticReturn` | **PASS** (conditional on `GE-X-symplecticReturn`) |
| `GE-S3-approx` | 2 | `GrassmannianYangyang.analyticApproximation` | `n1:00000000010bf4b6` | `GE-X-whitneyApproximation` | **PASS** (conditional on `GE-X-whitneyApproximation`) |

Both nodes are accepted as **conditional** on their exact listed registered external stubs (`external: true`, frozen as `by sorry`), never as complete or audited while any stub remains.

## Committed Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit 64fd16ef9932bd77d48c75243e8b13a41cd95719`:

- `d3c76ba4ec7517e6ae86521b82bbcb698ddd57499cf817a4b669799532771cf2`  `campaign/reviews/density-third-integration.json`
- `3cf34886e4eb6c6af6ffc99b0e5cfeba4eb6d40175b13926636630456dc13920`  `blueprint/nodes/GE-S3-open.md`
- `6fe1afccd3b89d23da74b59cc9843daf2aaa9b1df8b48f9bade6e78c85e5f468`  `blueprint/nodes/GE-S3-approx.md`
- `065877d884c6f3063b40edeb4cb1a9c24ee5dd3cd898330edca75e392278bbd1`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OpenMarked.lean`
- `b06f5cd77a78b82802db25f9b6efdf51ec7cbd9d947221e752a4bbf569d8dd03`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OpenMarked.lean`
- `e1d42ec44e8c0fe8844ef91b6a1cad52755b233046acd91b85bb471b2ca1a83b`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticApproximation.lean`
- `cf6f1c7845b73f0d6cf92f87ded49a8d5329648fa3eafb0549d95150d3297218`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnalyticApproximation.lean`
- `4a78139105828d8f756777bc59aafca85e9e6561c097b822947d8fe3718ba052`  `blueprint/nodes/GE-X-symplecticReturn.md`
- `27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean`
- `77e5d5f1610ce3aba92350aa434353fca8726102717a8a38a14fd230e9a42aa5`  `blueprint/nodes/GE-X-whitneyApproximation.md`
- `2b802daed3c84aaf6bc90b79d115e2ff1595fa2b3ba6483eec883065ec1ceaf7`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWhitneyApproximation.lean`

## Integration Manifest & Mechanical Checks

1. **Manifest (`campaign/reviews/density-third-integration.json`):**
   - SHA256 `d3c76ba4ec7517e6ae86521b82bbcb698ddd57499cf817a4b669799532771cf2` matches the task receipt and candidate commit `64fd16ef9932bd77d48c75243e8b13a41cd95719`.
   - Every applicable row passed: `status` (PASS), `node-gates` (PASS, exit 0), `lean` (PASS, both `proved`), `fingerprints` (PASS, live = recorded), `importers` (PASS, `GE-P3.5` keeps `n1:00000000be9e3482`), `freeze-to-current` (PASS), `review-chronology` (PASS), `import-closure` (PASS), `provider-chronology` (PASS), `file-hashes` (PASS, every hash matches the candidate commit above), `source-provenance` (PASS, `paper/main.pdf` = `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`), `quality` (PASS, 4 modules, linters=true, exit 0), `joint-import` (PASS, 4 modules, 0 unnamed instances, exit 0), `holes` (PASS, 0 hits outside frozen stubs). Non-applicable rows `integration-baseline` and `consumer-uses` are `SKIP`.
   - The sole failing row is `config-pins`, with the single finding `"GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages"` (the declared `../formalization` Lake path package). Per standing disposition recorded `2026-12-14T03:18:05+00:00` (`msg_13af4a7efd5f`), this sole finding counts as an integration PASS.
2. **`check-names` (independently rerun):**
   `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/density-third-integration.json` exited 0:
   `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
3. **Statement elaboration (`--review`, independently rerun):**
   `check_blueprint.py --root ../blueprint --review GE-S3-open` and `--review GE-S3-approx` both exited 0 with `[statement checked]`, zero elisions (`⋯`), all statement inputs `audited`, and the exact external-stub conditionality reported.
4. **Git chronology (independently verified via `git log --stat` up to `64fd16ef9932`):**
   - `GE-S3-open`: statement candidate `7774237f5` → statement review `776aafe4e` (`ctx_139ee486ebd4`) → freeze `e9a433923` → expansion `50a2de2e5` → expansion review `b6898eb2c` (`ctx_a8e9ef54f790`) → provider first added `0212c3d4b` → frozen link & formalized `47eef1d43`. Provider strictly postdates freeze and expansion review.
   - `GE-S3-approx` (v2): v2 candidate `ecdbe6482` → v2 statement review `544058875` (`ctx_87d623925ef0`) → v2 freeze `332162d1f` → expansion `0f0b3e8ea` → expansion review `969a9bb87` (`ctx_fbd791b21a55`) → provider first added `0b50982ad` → frozen link & formalized `47eef1d43`. Provider strictly postdates v2 freeze and expansion review.

## Finding-by-Finding Node Review

### 1. `GE-S3-open` — `GrassmannianYangyang.openMarked` — **PASS (conditional on `GE-X-symplecticReturn`)**

- **Source correspondence (`paper/sections/03-conjugate-points.tex:267-304`):**
  The source proves that the marked hyperbolic orbit, strict negative index test, and off-orbit transverse homoclinic intersection on the designated oriented surface ($M$ if orientable, the connected orientation double cover with pullback metric otherwise) persist under sufficiently small $C^2$ perturbations downstairs, and uses this openness in the smooth topology inside Proposition 3.5 (`GE-P3.5`). `GE-S3-open` (variant `project`) states smooth openness downstairs of the locus admitting such a smooth compactly supported test $b$ and marked witness on the designated oriented surface, while `GE-S3-C2` (`accepted`) captures the stronger chart-$C^2$ persistence. This matches `paper/sections/03-conjugate-points.tex:267-304`, the node Statement and Conventions, and the consumer `GE-P3.5` Step 3 exactly.
- **Frozen link & provider proof (`Frozen/Paper/OpenMarked.lean`, `Provider/Paper/OpenMarked.lean`):**
  - `Frozen/Paper/OpenMarked.lean` privately imports `Provider/Paper/OpenMarked.lean` and sets the proof body to `Provider.openMarked`, leaving the frozen type signature untouched (`n1:00000000a43df079`).
  - `Provider/Paper/OpenMarked.lean` (60 lines, no `sorry`/`admit`/axioms) proves openness via `isOpen_iff_mem_nhds.mpr`: given `h` in the locus with witness `b` (`ContDiff ℝ ∞ b`, `HasCompactSupport b`) and marked orbit `a` in either the orientable (`Or.inl`) or nonorientable (`Or.inr`) alternative, it applies `GrassmannianYangyang.persistence h b hb hc` (`GE-S3-C2`, `accepted`) with `V = Set.univ ∈ 𝓝 (a.point, a.period)` and transfers the eventual chart-$C^2$ neighborhood to the smooth neighborhood via `nhds_mono (antitone_chartCkTopology (by simp))`, repackaging the nearby marked orbit with the same test `b`.
  - Every frozen input is used at the exact case stated (`persistence` supplies both orientable and nonorientable conjuncts with downstairs `chartCkTopology 2` filter; `orientationCover` exposes the prescribed pullback metric at `.2.2.1`). No package-internal unreviewed frozen children are introduced.
- **External stub audit (`GE-X-symplecticReturn`):**
  - `GE-S3-open` depends transitively (via accepted `GE-S3-C2`) on exactly one external stub: `GE-X-symplecticReturn` (`external: true`, `GrassmannianYangyang.externalSymplecticReturn`).
  - Audited `blueprint/nodes/GE-X-symplecticReturn.md` and `Frozen/Paper/ExternalSymplecticReturn.lean`: the stub faithfully encodes Contreras (*Annals of Mathematics* 172, 2010, §2, pp. 766–767) — a $C^\infty$ local transverse hypersurface $\sigma : U \subseteq \ker\lambda_\theta \to S_g M$ matching the Levi-Civita horizontal-vertical splitting at $0$, a local return diffeomorphism $(P, Q)$ with differentiable hitting time $\delta$ near the period, symplectic preservation of $\omega = d\lambda$ by $D_0 P$, and the normal Jacobi-field identity $D_0 P(J(0), D_t J(0)) = (J(a), D_t J(a))$ — with no bundled project `FlowCoordinates`.
- **API & clarity:** Minimal, clean, zero unused declarations, directly usable by `GE-P3.5`. No findings.

### 2. `GE-S3-approx` (v2) — `GrassmannianYangyang.analyticApproximation` — **PASS (conditional on `GE-X-whitneyApproximation`)**

- **Source correspondence (`paper/sections/03-conjugate-points.tex:306-322`, including `Unlabelled-P3-314`):**
  The source takes a compatible analytic structure and analytic embedding $\iota : M \hookrightarrow \mathbb{R}^N$ (supplied by `GE-S3-model` in `GE-P3.5`), expresses the smooth metric via symmetric Euclidean coefficients $g_0 = \sum_{j,k} a_{jk}\, d\iota_j \otimes d\iota_k$, approximates the coefficients in $C^r$ ($r \ge 2$ finite) by real-analytic functions via Whitney (§8, Theorem 2(a),(d)), retains positive definiteness and membership in the chosen $C^r$ neighborhood, and notes that the pullback to the orientation cover is analytic in the lifted analytic atlas. The v2 frozen statement `GrassmannianYangyang.analyticApproximation` matches all hypotheses (`[IsManifold IB ω M]`, `(n, ι, hι)` analytic embedding with injective tangent derivative, `2 ≤ r`, `U ∈ @nhds G (chartCkTopology r) g`) and conclusion (`∃ k : G, k ∈ U ∧ k.IsAnalytic ∧ (orientationCover k).2.2.1.IsAnalytic`) faithfully.
- **Frozen link & provider proof (`Frozen/Paper/AnalyticApproximation.lean`, `Provider/Paper/AnalyticApproximation.lean`):**
  - `Frozen/Paper/AnalyticApproximation.lean` privately imports `Provider/Paper/AnalyticApproximation.lean` and links `Provider.analyticApproximation g n ι hι r hr U hu`, preserving the frozen v2 signature (`n1:00000000010bf4b6`).
  - `Provider/Paper/AnalyticApproximation.lean` (286 lines, all helper lemmas `private`, no `sorry`/`admit`/axioms) implements a clean, mathematically sound route:
    1. Constructs recentered analytic charts `shifted x c` (`shifted_mem`) with closed balls in their targets (`radius_exists`) and a finite open cover of compact `M` (`cover_exists`).
    2. Proves that evaluation on `stdOrthonormalBasis ℝ B` is topologically inducing on `B [×d]→L[ℝ] H n` (`basis_inducing`) and that translation target charts cancel in differences of iterated derivatives of all orders $d \ge 0$ (`translate_difference`).
    3. `approximate_tests` combines the finite source cover `u ∪ s` (automatically locally finite) with Mathlib's locally finite translated ball cover of `H n` (`exists_locallyFinite_iUnion_eq_ball_radius_lt`) and applies `externalWhitneyApproximation` with constant tolerance `ε > 0` to approximate any $C^r$ map $M \to H_n$ by an analytic map uniformly on basis derivatives through order `r` across all test balls in `s`.
    4. `compact_convergence` and `euclidean_approximation` use the directed net indexed by `Finset (Center B M) × Set.Ioi (0 : ℝ)` with filter `atTop ×ˢ atBot` to prove convergence in the weak Whitney $C^r$ topology (`tendsto_manifoldWeakWhitney_iff_chartIteratedFDeriv`), yielding density of analytic maps in every finite order $C^r$.
    5. `coefficient_density` transfers finite-order density to any finite-dimensional real space `E` via `ContinuousLinearEquiv.ofFinrankEq` and `continuous_postcomp_manifoldWeakWhitney`, then lifts to $C^\infty$ density via upstream `GrassmannianEquidistribution.dense_analytic_of_finite_order` (verified in `formalization/.../FiniteOrder.lean`, no `sorry`).
    6. `analyticApproximation` transfers smooth coefficient density to smooth density of analytic positive metrics via upstream `GrassmannianEquidistribution.dense_analytic_metrics hι.2.1 hι.2.2` (verified in `formalization/.../AnalyticDensity.lean`, using `symmetricBilinearMapsComp`, `analytic_symmetric_pullback`, `symmetric_pullback_surjective`, and `isOpenEmbedding_toSymmetricSection_chartCInfty`, matching `Unlabelled-P3-314`, no `sorry`), transfers `U` from `chartCkTopology r` to `𝓝 g` via `antitone_chartCkTopology le_top`, extracts an analytic metric `k ∈ U`, and proves `(orientationCover k).2.2.1.IsAnalytic` via upstream `SmoothMetric.IsAnalytic.lift ha` (verified in `formalization/.../AnalyticMetric.lean`, pulling back along `OrientationCover.contMDiff_proj`, no `sorry`).
- **External stub audit (`GE-X-whitneyApproximation`):**
  - `GE-S3-approx` depends on exactly one external stub: `GE-X-whitneyApproximation` (`external: true`, `GrassmannianYangyang.externalWhitneyApproximation`).
  - Audited `blueprint/nodes/GE-X-whitneyApproximation.md` and `Frozen/Paper/ExternalWhitneyApproximation.lean`: faithfully states Whitney (*Annals of Mathematics* 37, 1936, §8, Theorem 2(a),(d), p. 654) for real-analytic embedded manifolds $M \subset \mathbb{R}^a$ and $N \subset \mathbb{R}^b$ equipped with admissible locally finite analytic coordinate systems and any positive continuous tolerance $\eta : M \to (0, \infty)$, controlling all partial derivatives through finite order $r \ge 0$ including order zero.
- **API & clarity:** Clean, self-contained, properly encapsulated (`private` helpers), exact fit for `GE-P3.5` Step 3. No findings.

## What Was Not Checked

- Full `lake build` and `--deep` global axiom closure (`remote_verify.py` milestone audit) — out of scope for per-package acceptance review; mechanical Lean verification (`--lean`, `quality_report --linters`, `joint-import`, `holes`, `importers`) was validated in `campaign/reviews/density-third-integration.json` and reused without repetition except for independent `--review` and `--check-names` reruns.
- Proof bodies of already-accepted or audited upstream nodes (`GE-S3-C2`, `GE-D1-*`, `GE-D2-*`) beyond verifying their frozen statements/definitions and the directly imported `formalization/GrassmannianEquidistribution/` helper lemmas (`FiniteOrder.lean`, `AnalyticDensity.lean`, `AnalyticMetric.lean`).
