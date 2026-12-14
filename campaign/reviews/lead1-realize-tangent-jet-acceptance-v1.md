# Acceptance Review: `GE-S1-jet` v1 (`lead1-realize-tangent-jet-acceptance-v1`)

## Provenance

- **Date:** 2026-12-14
- **Reviewer:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Role / Stage:** `reviewer` / `acceptance` (independent; authored nothing in package `closing`)
- **Orca Session:** `orca_session_id:f10b288d-4c7e-454f-8b97-51d9750397c8`
- **Terminal Handle:** `structworker_7e342f4c-fb71-4bd9-9b41-f152885f6162`
- **Task / Dispatch:** `task_48618ef790c4` / `ctx_42331684259a`
- **Assigning Lead (Task parent):** Lead 1 (`orca_session_id:a4fb1517-6231-45ec-8c24-76de1d77194f`; source Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`, Run `run_9f77944b8d22`)
- **Independent Copy Targets:** intake `dispatch:ctx_6b3063b291d6` (fallback: paper coordinator `run:run_cef001381d97`)

## Verdict Summary

| Node | Declaration | Status / Conditionality | Verdict |
| --- | --- | --- | --- |
| `GE-S1-jet` (v1) | `GrassmannianYangyang.realizeTangentJet` | Unconditional (`conditional_on: {}`, standard axioms only) | **PASS** |

## Reviewed Candidate Commit and Verified File Hashes

Verified with `campaign_ops.py receipt-hashes --commit 863d5968e959212892436ce902b28bba990b5bad ...`:

- **Candidate commit:** `863d5968e959212892436ce902b28bba990b5bad` (`Publish GE-S1-jet scoped integration pass`)
- **Diff from candidate to current `HEAD` (`ca604fc192e4625b392c6609c0ab17e487fc0aff`) on all reviewed files:** empty.
- `9fa5b1586fb017291fca573519ce262a6df1e73ec46324fece2a874350231540`  `blueprint/nodes/GE-S1-jet.md`
- `24d0e25f8d5deed46ed51c93334d0b80e372611f56a7a19ea1ca5771603254ec`  `blueprint/nodes/GE-D1-metric.md`
- `c5d68bffca15374e6ba70fda1cbbfcae3683717447d175308567e44dc12ef039`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/RealizeTangentJet.lean`
- `12353ebba611f7a48487e18a45437ec271c20207242a977d8f2601b2add84e2d`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/RealizeTangentJet.lean`
- `5abc75f76275e1716ffe7287aca9d9fdd9dd459c135133558647ae81ab2d5ec5`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean`
- `22987bfe93dd212328b52fa019f3668b70ae9af97af9f407e1b706564add4734`  `audit/CLOSING_LEMMA.md`
- `f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40`  `overleaf/sections/01-introduction.tex`
- `61e26c5224d6e25d583156411a940c978278030c26fac239e098a8f02d0e6776`  `campaign/reviews/lead1-realize-tangent-jet-link-v1.md`
- `542b2f8ce2d7680299d3c14119c4a801afcbcfb2cc4f66d381f619a25794fc42`  `campaign/reviews/lead1-realize-tangent-jet-integration.json`
- `45a2c17f17bcc777b2103a5ab9fa73cc52242bd029759f48befce3d66de45f17`  `campaign/reviews/closing-helpers-statement-v1.md`

## Reused Mechanical Evidence and Checks Run

- **Scoped integration manifest** (`campaign/reviews/lead1-realize-tangent-jet-integration.json`, generated at `53b1d79a9e97a97829b98b340fe3a273a48e34da`, `verdict: PASS`, `conditional_on: {}`):
  - `node-gates` / `lean`: `OK GE-S1-jet: proved` (`formalization_Yangyang/.lake/logs/integration-closing/20261214T160219Z/blueprint.err`).
  - `fingerprints`: live and recorded both equal `n1:000000004eb918db`.
  - `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality` (0 failing files), `joint-import` (0 clashes, 0 unnamed instances), `holes` (0 hits), `config-pins`: all `PASS`.
- **Frozen contract and axiom closure** (`formalization_Yangyang/.lake/logs/lead1-jet-contract.log`, generated from `formalization_Yangyang/.lake/logs/Lead1JetContract.lean` matching `Frozen/Paper/RealizeTangentJet.lean` verbatim):
  - `'GrassmannianYangyang.realizeTangentJet' depends on axioms: [propext, Classical.choice, Quot.sound]`.
  - No `sorryAx`, custom axioms, or external stubs.
- **Name resolution check** (run from `formalization_Yangyang/` via `check_blueprint.py --root ../blueprint --check-names`):
  - `OK ../campaign/reviews/lead1-realize-tangent-jet-link-v1.md: 4 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/lead1-realize-tangent-jet-integration.json: 0 name(s) resolved, 0 unresolved`
  - `OK ../blueprint/nodes/GE-S1-jet.md: 2 name(s) resolved, 0 unresolved`
  - `OK check-names: 3 file(s), 6 distinct name(s), 6 found in sources, 0 by Lean probe, 0 unresolved`
- **Git chronology check** (`git log --oneline --stat` on node, frozen, and provider files):
  - Independent statement review `eaf600b69` (`ctx_f507c956cec4`, PASS) precedes freeze `2d3ed7d59`.
  - Expansion `637ebe6cb` precedes initial provider commit `89c5b93e0`, interface alignment `7515d20d0`, and linkage `76e1f2f1e`. No provider or helper predates the freeze.

## Finding-by-Finding Mathematical and Code Review (`GE-S1-jet`)

### 1. Source Fidelity and Statement Interface — PASS

- **Source passage (`audit/CLOSING_LEMMA.md:55-75`, supporting `overleaf/sections/01-introduction.tex:49`):** Given $(x,v) \in TM$ with $v \neq 0$ and $(x_j, v_j) \to (x,v)$, constructs smooth diffeomorphisms $\Phi_j \to \mathrm{id}_M$ with $D\Phi_j(x,v) = (x_j, v_j)$ for sufficiently large $j$, each fixing the complement of a single compact subset of a chart at $x$.
- **Frozen theorem (`GrassmannianYangyang.realizeTangentJet`):** Preserves all standing surface hypotheses (`B` a 2-dimensional real inner product space, `M` a compact, connected, Hausdorff, second-countable smooth manifold with Borel $\sigma$-algebra, no orientability hypothesis). Takes `z : TM`, `hz : z.snd ≠ 0`, `w : ℕ → TM`, `hw : Tendsto w atTop (𝓝 z)` and produces `F : ℕ → Diff` and `K : Set M` satisfying:
  1. `IsCompact K ∧ K ⊆ (chartAt B z.proj).source` (common compact support in the preferred chart at `z.proj`);
  2. `∀ n : ℕ, EqOn (F n) id Kᶜ` (support bound holds for every index `n`, not merely a tail);
  3. For every `x : M` and compact `K' ⊆ (chartAt B x).target`, eventual chart inclusion `∀ᶠ n in atTop, MapsTo (F n) ((chartAt B x).symm '' K') (chartAt B x).source` and uniform convergence `∀ k : ℕ, TendstoUniformlyOn (fun n ↦ iteratedFDeriv ℝ k ((chartAt B x) ∘ F n ∘ (chartAt B x).symm)) (iteratedFDeriv ℝ k (id : B → B)) atTop K'`;
  4. Eventual exact tangent-map realization `∀ᶠ n in atTop, tangentMap IB IB (F n) z = w n`.
- **Input & consumer compatibility:** Input `GE-D1-metric` (`GrassmannianYangyang.SmoothMetric`) is audited; `g` is unused in the jet construction and omitted from the elaborated type. The output matches the exact premises consumed by `GE-C1.2` Step 2 and `GE-S1-pullback`.

### 2. Parameter Cutoff and Global Diffeomorphism Construction — PASS

- `smallModelMotion` (lines 115–159 of `Provider/Paper/RealizeTangentJet.lean`): Given smooth `A : E → (E × E →L[ℝ] E)` with global Lipschitz constant `K`, sets `b := 1 / (2 * (K + 1))` so `K * b < 1`, and applies a smooth bump `χ : ContDiffBump (0 : E × E)` (inner radius `b / 2`, outer radius `b`) to form `κ d := χ d • d`.
- Because `‖κ d‖ ≤ b` for all `d : E × E`, `x ↦ A x (κ d)` has Lipschitz constant `K * ‖κ d‖₊ < 1` for every parameter `d`, yielding a globally defined smooth diffeomorphism `τ d` via `LipschitzWith.idAddDiffeomorph` with `τ d x = x + A x (κ d)`.
- Joint smoothness in `(d, x)` follows immediately from smoothness of `A` and `χ`; `A x = 0 → τ d x = x` preserves spatial support globally; `τ 0 = id`; and on `closedBall 0 (b / 2)` we have `χ d = 1`, so `τ d x = x + A x d` identically on a neighborhood of `0`.
- `supportedModelMotion` (lines 173–206) constructs `l : E →L[ℝ] ℝ` with `l v = 1` via Hahn–Banach (`exists_dual_vector`), pairs it with a spatial bump `ρ : ContDiffBump c` supported in `closedBall c r` and identically `1` on `closedBall c (r / 2)`, obtains global Lipschitzness of `A` from `ContDiff.lipschitzWith_of_hasCompactSupport`, and verifies `τ d c = c + d.1` and `fderiv ℝ (τ d) c v = v + d.2` near `d = 0` via `affineJet`.
- No gaps, hidden tail exclusions, or index-dependent support shrinkage.

### 3. Chart Extension, Common Compact Support, and Exact Tangent Jet Realization — PASS

- `realizeTangentJetGeneral` (lines 247–297) chooses one closed ball `L := closedBall (e z.proj) r ⊆ interior e.target` for `e := extChartAt IB z.proj`, extends `τ p` by the identity outside `L` via `Diffeomorph.chartExtend`, and sets `K := e.symm '' L`.
- `K` is compact and contained in `(chartAt B z.proj).source` (`extChartAt_source`), and `EqOn (Φ (d n)) id Kᶜ` holds for all `n : ℕ` by `Diffeomorph.chartExtend_eq_self`.
- `tangentMap_supportedExtension` (lines 211–245) proves `Φ x = y` and `e ∘ Φ =ᶠ[𝓝 x] τ ∘ e`, differentiates via `mfderiv_comp`, and cancels the invertible `mfderiv IB IB e y` (`isInvertible_mfderiv_extChartAt hy`) to obtain `tangentMap IB IB Φ ⟨x, v⟩ = ⟨y, w⟩` along the tail where `d n` is in the small-parameter neighborhood and `(w n).proj ∈ e.source`.

### 4. Eventual Chart Inclusion and Uniform Convergence of All Chart Derivatives — PASS

- `Diffeomorph.contMDiff_chartExtend` gives joint smoothness `ContMDiff ((IP).prod IB) IB ∞ (fun q ↦ Φ q.1 q.2)` of the extended family, with `Φ 0 = id`.
- `chartSliceSmooth` (lines 39–55) shows local joint `ContDiffAt ℝ ∞` of `G u := (chartAt B x) (Φ u.1 ((chartAt B x).symm u.2))` wherever `u.2 ∈ e.target` and `Φ u.1 (e.symm u.2) ∈ e.source`.
- `continuousAt_sliceDeriv` (lines 28–36) identifies `iteratedFDeriv ℝ k (fun y ↦ G (u.1, y)) u.2` with the restriction of the joint `iteratedFDeriv ℝ k G u` along `ContinuousLinearMap.inr ℝ (B × B) B` (`iteratedFDeriv_prod_right`), proving joint continuity of the slice derivative `D u` at `(0, y)` for every `y ∈ K`.
- `smoothChartLimit` (lines 58–104) applies compactness of `K` (`IsCompact.eventually_forall_of_forall_eventually`) twice:
  1. From local openness of `e.source` and `Φ 0 = id`, obtains eventual `MapsTo (Φ (d n)) (e.symm '' K) e.source`.
  2. From continuity of `u ↦ dist (D (0, u.2)) (D u)` at `(0, y)` (vanishing at `(0, y)`), obtains eventual `∀ y ∈ K, dist (D (0, y)) (D (d n, y)) < ε`, and identifies `D (0, y) = iteratedFDeriv ℝ k id y` since `t ↦ G (0, t)` agrees with `id` on the open neighborhood `e.target` of `y`.
- This is a cleaner and strictly equivalent route to the outline's transition-map chain-rule estimate, and matches the `Lean correspondence` section of `blueprint/nodes/GE-S1-jet.md` accurately.

### 5. API, Structure, and Code Quality — PASS

- The public provider `GrassmannianYangyang.Provider.realizeTangentJet` matches the frozen surface binders verbatim and delegates cleanly to `realizeTangentJetGeneral` (which does not require `Fact (finrank ℝ B = 2)`, `CompactSpace M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`, or `ConnectedSpace M`).
- `set_option linter.unusedSectionVars false` is scoped only to the 12-line public wrapper.
- `jetOperatorNormedSpace` is `private local`, so no global instance is leaked.
- All 8 private helpers are concise, well-factored, and free of warnings.

## Scope Not Checked

- No Lake builds or remote verification runs (`remote_verify.py`) were executed in this review; mechanical compilation, linter, fingerprint, and axiom-closure checks were reused from `campaign/reviews/lead1-realize-tangent-jet-integration.json` and `formalization_Yangyang/.lake/logs/lead1-jet-contract.log`.
- No files in `formalization/`, `formalization_Yangyang/`, or other nodes of package `closing` were modified.
