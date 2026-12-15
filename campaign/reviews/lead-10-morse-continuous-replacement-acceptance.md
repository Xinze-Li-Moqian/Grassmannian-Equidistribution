# Acceptance Review: GE-X-morse-ContinuousReplacement (v1)

## Provenance and Scope

- **Scope:** Independent acceptance review of `GE-X-morse-ContinuousReplacement` (interface version 1) only.
- **Verdict:** **PASS** (unconditional; `conditional_on` is empty).
- **Date:** 2026-12-14
- **Reviewer:** Dispatch `ctx_4eeda3e68c7d` (Task `task_789fe850e22f`); agent `antigravity`, model Gemini 4 Neon (Medium), effort default, role `reviewer`, stage `acceptance`. Orca session `orca_session_id:3ed5add4-6fee-447e-88f2-a2ca26947821`. `$ORCA_TERMINAL_HANDLE` is `structworker_5b379efe-a94a-4c3c-8fdd-c0f844f77e5d` (not a `term_…` handle), so the canonical Review log identity is `ctx_4eeda3e68c7d`.
- **Independence:** Fresh review session; authored nothing in package `literature` or in `GE-X-morse-ContinuousReplacement` (launch contributors recorded for this node: `codex`).
- **Assigning lead:** Lead Task `task_005c2ad35f93` / Dispatch `ctx_92c4adedebae` (coordinator session `orca_session_id:73bc5d81-68ab-461b-aa9c-a789ff14754b`).
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`.
- **Review log / coordinator status:** Left unchanged per Task instructions. Canonical verdict line for coordinator publication:
  `- 2026-12-14 | reviewer: ctx_4eeda3e68c7d | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-continuous-replacement-acceptance.md`

## Reviewed Candidate and Committed Hashes

Candidate commit: `040e385e0b355c228cfba84abaaf043edc64d6e1` (`Verify scoped integration for GE-X-morse-ContinuousReplacement`, whose only own change is adding `campaign/reviews/literature-integration-GE-X-morse-ContinuousReplacement.json`, generated at parent commit `b95ecec0870bc8810fded19418404c8a919b0db2`).

`git diff 040e385e0b355c228cfba84abaaf043edc64d6e1` against the working tree on `blueprint/nodes/GE-X-morse-ContinuousReplacement.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ContinuousReplacement.lean`, `formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ContinuousReplacement.lean`, and `campaign/reviews/literature-integration-GE-X-morse-ContinuousReplacement.json` is empty.

Computed by `campaign_ops.py receipt-hashes --commit 040e385e0b355c228cfba84abaaf043edc64d6e1 ...`:

```text
commit 040e385e0b355c228cfba84abaaf043edc64d6e1
sha256 da1ce001945d4e82da5fc6e16fda525640577505e8e105bf5ce6f603c83d86f3  blueprint/nodes/GE-X-morse-ContinuousReplacement.md
sha256 d484e5bba635741be09ff97cd03fd62c2a9c7f15621a7928ce01483b04b54c1e  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ContinuousReplacement.lean
sha256 4ac20835c3eba9c8f49bd69213143f31adb0901a0ad00e6420a9076ab1e15c64  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ContinuousReplacement.lean
sha256 a6fc1a98402adee74ff4bd0953408998f7ecd39dce3fd72e871bac1742ecb1cc  campaign/reviews/literature-integration-GE-X-morse-ContinuousReplacement.json
sha256 9f9e484478fcdbd3b255a75550b44dbc02d4b9623034682aeb14766f77a2f405  campaign/reviews/lead-10-morse-statements-wave3-review.md
```

Every node, module, and statement-review hash above matches the `file-hashes` section of `campaign/reviews/literature-integration-GE-X-morse-ContinuousReplacement.json` byte-for-byte.

Local AFP source snapshot (untracked, repository root):
`shasum -a 256 .lake/logs/lead8-Isometries.thy` = `f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952` (matches the snapshot hash cited in `campaign/reviews/lead-10-morse-statements-wave3-review.md`).

## Mechanical Evidence Reused and Checks Executed

Reused from the committed scoped integration manifest `campaign/reviews/literature-integration-GE-X-morse-ContinuousReplacement.json` (schema `campaign-integration-manifest/v2`, verdict `PASS`, `conditional_on: {}`) and its log directory `formalization_Yangyang/.lake/logs/integration-literature/20261215T035841Z/`:

- `lean`: `PASS`, `GE-X-morse-ContinuousReplacement` is `proved`; `blueprint.out` confirms `"ok": true`, `"lean_state": "proved"`, `"problems": []`, `"axioms": []` (zero non-standard axioms), `"conditional_on": []`.
- `fingerprints`: `PASS`, recorded = live = `n1:000000008fae08e1`.
- `importers`: `PASS`, importer `GE-X-morse-GeodesicTracking` keeps recorded = live fingerprint `n1:000000004b6a39c8`.
- `freeze-to-current`: `PASS`, freeze commit `abe62537f40c7fef2ef77cc0969f6120861eefdc`; frozen module changes are only `"imports its provider"` and `"body links the provider"`.
- `review-chronology` & `provider-chronology`: `PASS`.
- `import-closure`, `holes`, `quality`, `joint-import`, `config-pins`: all `PASS` (`quality.out`: `failing_files: 0`, 2 private declarations in provider).

Executed directly in this review (no Lean invocation needed):

- `git log --stat 040e385e0b355c228cfba84abaaf043edc64d6e1 -- ...` and `git show e988fabdab898c59696066471afa386ad7f0d01d -- formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ContinuousReplacement.lean`.
- `campaign_ops.py receipt-hashes --commit 040e385e0b355c228cfba84abaaf043edc64d6e1 ...`.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-10-morse-statements-wave3-review.md ../campaign/reviews/literature-integration-GE-X-morse-ContinuousReplacement.json` (from `formalization_Yangyang/`):
  `OK check-names: 2 file(s), 33 distinct name(s), 33 found in sources, 0 by Lean probe, 0 unresolved`.

## Findings

### 1. Chronology, Freeze Integrity, and Private Provider Link — PASS

Git history at `040e385e0b355c228cfba84abaaf043edc64d6e1`:

- `291ce0483`: node specified
- `5f6d1ef80`: frozen statement stub prepared
- `0681feb39`: independent statement review published (`ctx_a7e4307ee4ca`, PASS)
- `abe62537f`: node frozen (`n1:000000008fae08e1`)
- `7ab7d3528`: proof expanded
- `0884d3aaa`: provider `GrassmannianYangyang.Library.Hyperbolic.ContinuousReplacement` first committed (strictly after freeze)
- `23cf83804`: helper section isolated from frozen theorem universes
- `e988fabda`: frozen module linked and node marked `formalized`
- `040e385e0`: scoped integration manifest committed

Inspecting `git show e988fabdab898c59696066471afa386ad7f0d01d`, the only changes to `Frozen/Hyperbolic/ContinuousReplacement.lean` since the freeze are adding the private `import GrassmannianYangyang.Library.Hyperbolic.ContinuousReplacement` (not `public import`) and replacing `:= by sorry` with `:= GrassmannianYangyang.Hyperbolic.Provider.continuousReplacement hX hf hsep`. The statement signature and fingerprint `n1:000000008fae08e1` are completely preserved.

### 2. Source Fidelity and Statement Constants — PASS

Compared `Frozen/Hyperbolic/ContinuousReplacement.lean` against `.lake/logs/lead8-Isometries.thy` lines 2324–2331 (quasi_geodesic_made_lipschitz):

- `HasSegments X` (from `GE-X-morse-Geodesic`, body `∀ x y : X, ∃ c : ℝ → X, SegmentMap c x y`) matches the AFP geodesic space locale.
- `QuasiGeodesicOn a b L C f` (from `GE-X-morse-Quasi`, body `a ≤ b ∧ 1 ≤ L ∧ 0 ≤ C ∧ ∀ s t ∈ Icc a b, |s - t| / L - C ≤ dist (f s) (f t) ∧ dist (f s) (f t) ≤ L * |s - t| + C`) matches `lambda C-quasi_isometry_on {a..b} c` together with `a ≤ b` (eliminating AFP's empty-interval case `b < a`; the degenerate `a = b` case forces `C = 0` via `hsep`).
- `hsep : 2 * C ≤ dist (f a) (f b)` matches `dist (c a) (c b) ≥ 2 * C` verbatim.
- All seven conclusions match verbatim:
  - `ContinuousOn g (Icc a b)`, `g a = f a`, `g b = f b`;
  - pointwise bound `∀ t ∈ Icc a b, dist (f t) (g t) ≤ 4 * C`;
  - replacement quasi-geodesic `QuasiGeodesicOn a b L (4 * C) g`;
  - Lipschitz constant `LipschitzOnWith (Real.toNNReal (2 * L)) g (Icc a b)` (exact without truncation because `1 ≤ L` implies `0 < 2 * L`);
  - sharp Hausdorff image bound `Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2 * C`, kept distinct from the `4 * C` pointwise error.

### 3. Proof Route: `C = 0`, Short-Interval, and Mesh Branches — PASS

Checked every line of `Library/Hyperbolic/ContinuousReplacement.lean` against AFP Isometries.thy lines 2333–2530 and the four accepted proof inputs:

- **`C = 0` branch (lines 95–103):** Splits `hf.2.2.1.eq_or_lt`. When `C = 0`, takes `g = f`. The upper quasi-geodesic inequality gives `dist (f s) (f t) ≤ L * |s - t| ≤ 2 * L * |s - t|`, yielding `LipschitzOnWith (Real.toNNReal (2 * L)) f (Icc a b)` and `ContinuousOn f (Icc a b)`. Pointwise error is `0`, `QuasiGeodesicOn a b L 0 f` is `hf`, and `Metric.hausdorffDist_self_zero` gives `0 ≤ 0`. Matches AFP case 1 (lines 2338–2351).
- **Short-interval branch (`C > 0` and `b - a ≤ 2 * (C / L)`, lines 105–130, `shortImages`, `shortQuasi`):**
  - Combines `hsep : 2 * C ≤ dist (f a) (f b)` with the upper quasi-geodesic bound at `a, b` to get `C ≤ L * (b - a)`, hence `0 < C / L ≤ b - a`. In particular `0 < b - a`, justifying `existsReplacementInterpolation` on the single cell `n = 1`, `p = fun i => if i = 0 then a else b`.
  - Slope bound `dist (f a) (f b) / (b - a) ≤ 2 * L` follows from `dist (f a) (f b) ≤ L * (b - a) + C ≤ 2 * L * (b - a)` with `0 < b - a`, giving `2 * L`-Lipschitz speed and `ContinuousOn g (Icc a b)`.
  - `shortImages` selects the nearer endpoint `u ∈ {a, b}` with `|t - u| ≤ C / L`, where `g u = f u` lies in both images and satisfies `dist (f t) (f u) ≤ L * (C / L) + C = 2 * C` and `dist (g t) (g u) ≤ 2 * L * (C / L) = 2 * C`. Triangle inequality gives the `4 * C` pointwise error; `Metric.hausdorffDist_le_of_mem_dist` gives the sharp `2 * C` Hausdorff distance. Matches AFP lines 2407–2490.
  - `shortQuasi` uses `|s - t| ≤ b - a ≤ 2 * (C / L)` (`L * |s - t| ≤ 2 * C`) to obtain `|s - t| / L - 4 * C ≤ 0 ≤ dist (g s) (g t)` and `dist (g s) (g t) ≤ 2 * L * |s - t| ≤ L * |s - t| + 2 * C ≤ L * |s - t| + 4 * C`. Matches AFP lines 2491–2518.
  - *Minor non-blocking prose note:* Blueprint Step 1 states that the one-cell upper bound has error at most `C` using `|t - s| ≤ b - a`, whereas `shortQuasi` (following AFP lines 2497–2505) derives the upper bound with `+ 2 * C ≤ + 4 * C` from the `2 * L` speed bound. Both are mathematically valid and yield the required `4 * C` additive constant.
- **Mesh branch (`C > 0` and `b - a > 2 * (C / L)`, lines 131–139):**
  - Invokes `existsReplacementMesh` with `h = C / L > 0` and `a + 2 * (C / L) < b`, then `existsReplacementInterpolation` with `0 < C / L ≤ p (i + 1) - p i`.
  - Invokes `replacementUpper` to obtain `2 * L`-Lipschitz continuity, upper quasi-geodesic bound `L * |s - t| + 3 * C`, pointwise bound `4 * C`, and sharp Hausdorff bound `2 * C`.
  - Invokes `replacementLower` (supplying `he` and `hlip`) for the lower bound `|s - t| / L - 4 * C ≤ dist (g s) (g t)`.
  - Assembles `ContinuousOn g (Icc a b)` via `hlip.continuousOn`, endpoint equalities via `ha ▸ hk 0 (Nat.zero_le _)` and `hb ▸ hk n le_rfl`, and `QuasiGeodesicOn a b L (4 * C) g` using `3 * C ≤ 4 * C`. Every input hypothesis matches the frozen signature of the four accepted inputs.

### 4. Permitted Inputs, Imports, Axioms, and API Quality — PASS

- Statement inputs (`GE-X-morse-Geodesic`, `GE-X-morse-Quasi`) are `statement-frozen` v1; proof inputs (`GE-X-morse-ReplacementInterpolation`, `GE-X-morse-ReplacementLower`, `GE-X-morse-ReplacementMesh`, `GE-X-morse-ReplacementUpper`) are all `accepted` v1.
- Frozen module imports only its statement inputs, Mathlib `HausdorffDistance`/`Lipschitz`, and privately its provider. Provider imports only the frozen modules of its statement/proof inputs, `HausdorffDistance`/`Lipschitz`, and `Mathlib.Tactic.Linarith`.
- `blueprint.out` confirms `"axioms": []` (standard Lean axioms only) and `"conditional_on": []`.
- Provider is clean and concise (141 lines), with two private helpers isolated in an anonymous section so their universe variables do not pollute `continuousReplacement`.

## Per-Node Verdict

| Node | Version | Verdict | Conditional On |
| --- | --- | --- | --- |
| `GE-X-morse-ContinuousReplacement` | 1 | **PASS** | none (`conditional_on` empty) |

## What Was Not Checked

- No local Lean compile, full Lake build, or standalone axiom probe was executed; proof status (`proved`), live fingerprint (`n1:000000008fae08e1`), importer fingerprint, zero non-standard axioms, holes, and linters are taken from the committed scoped integration manifest `campaign/reviews/literature-integration-GE-X-morse-ContinuousReplacement.json` and its log `formalization_Yangyang/.lake/logs/integration-literature/20261215T035841Z/blueprint.out`.
- Milestone whole-project `remote_verify.py` build and axiom audit remains for the coordinator's milestone cadence.
- Checked source fidelity against the local AFP snapshot `.lake/logs/lead8-Isometries.thy` rather than fetching the AFP GitHub mirror or arXiv:1810.04579 PDF over the network.
