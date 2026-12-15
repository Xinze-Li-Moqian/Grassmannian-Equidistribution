# Acceptance Review: GE-X-morse-FrameExists (v1)

## Provenance and Scope

- **Scope:** Independent acceptance review of `GE-X-morse-FrameExists` (interface version 1) only.
- **Verdict:** **PASS** (unconditional; `conditional_on` is empty).
- **Date:** 2026-12-14
- **Reviewer:** Dispatch `ctx_d517003ade85` (Task `task_52f20be49635`); agent `antigravity`, model Gemini 4 Neon (Medium), effort default, role `reviewer`, stage `acceptance`. Orca session `orca_session_id:bc1c7a47-34c4-4413-8b42-17fb1ebfc2be`. `$ORCA_TERMINAL_HANDLE` is `structworker_cc4262e6-6f6e-4a22-bfe2-0b1509c2079b` (not a `term_...` handle), so the canonical Review log identity is `ctx_d517003ade85`.
- **Independence:** Fresh review session; authored nothing in package `literature` or in `GE-X-morse-FrameExists` (launch contributors recorded for this node: `codex`).
- **Assigning lead:** Lead Task `task_005c2ad35f93` / Dispatch `ctx_92c4adedebae` (coordinator session `orca_session_id:73bc5d81-68ab-461b-aa9c-a789ff14754b`).
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`.
- **Review log / coordinator status:** Left unchanged per Task instructions ("Keep canonical Review log and statuses with the coordinator"). Canonical verdict line for coordinator publication:
  `- 2026-12-14 | reviewer: ctx_d517003ade85 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-frame-acceptance.md`

## Reviewed Candidate and Committed Hashes

Candidate commit: `a739326ac96dc34d0011f8709a6f4b51821dbd88` (Verify scoped integration for GE-X-morse-FrameExists), whose only own change is adding `campaign/reviews/literature-integration-GE-X-morse-FrameExists.json`, generated at parent commit `9f936b750bad48c60f3107a162c9ec135eecc272`.

`git diff a739326ac96dc34d0011f8709a6f4b51821dbd88` against the working tree on `blueprint/nodes/GE-X-morse-FrameExists.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FrameExists.lean`, `formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/FrameExists.lean`, and `campaign/reviews/literature-integration-GE-X-morse-FrameExists.json` is empty.

Computed by `campaign_ops.py receipt-hashes --commit a739326ac96dc34d0011f8709a6f4b51821dbd88 ...`:

```text
commit a739326ac96dc34d0011f8709a6f4b51821dbd88
sha256 a5ff2a20e36dd829475c5031bc8327af4468611abb98ca0665b793b0d8ddefd2  blueprint/nodes/GE-X-morse-FrameExists.md
sha256 6ff2d5ac3dc53406dcd5f50f82cc4ea1028794df2b5b689b48a08979e64a4201  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FrameExists.lean
sha256 96bd9efe7a13bac11990a19cee5da351edc8f7dbc75560768b3cd665098c957e  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/FrameExists.lean
sha256 d4b3db4ef3d19f37d0da9baf8b19043ef66691d47c0e0c961d0e4558288d4ae2  campaign/reviews/literature-integration-GE-X-morse-FrameExists.json
```

Every node and module hash above matches the `file-hashes` section of `campaign/reviews/literature-integration-GE-X-morse-FrameExists.json` byte-for-byte.

Local AFP source snapshot (untracked, repository root):
`shasum -a 256 .lake/logs/lead8-Morse_Gromov_Theorem.thy` = `318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975` (matches the snapshot hash cited in `campaign/reviews/lead-10-morse-statements-wave4-review.md` and `campaign/reviews/lead-10-morse-frame-expansion-review.md`).

## Mechanical Evidence Reused and Checks Executed

Reused from the committed scoped integration manifest `campaign/reviews/literature-integration-GE-X-morse-FrameExists.json` (schema `campaign-integration-manifest/v2`, verdict `PASS`, `conditional_on: {}`) and its log directory `formalization_Yangyang/.lake/logs/integration-literature/20261215T041005Z/`:

- `lean`: `PASS`, `GE-X-morse-FrameExists` is `proved`; `blueprint.out` confirms `"ok": true`, `"lean_state": "proved"`, `"problems": []`, `"axioms": []` (zero non-standard axioms), `"conditional_on": []`.
- `fingerprints`: `PASS`, recorded = live = `n1:000000003b55924d`.
- `importers`: `PASS`, importer `GE-X-morse-ForwardTracking` keeps recorded = live fingerprint `n1:00000000a79ff3b7`.
- `freeze-to-current`: `PASS`, freeze commit `5729f1337e3500a1919ae22920f315c246d3b5b8`; frozen module changes are only `"imports its provider"` and `"body links the provider"`.
- `review-chronology` & `provider-chronology`: `PASS`.
- `import-closure`, `holes`, `quality`, `joint-import`, `config-pins`: all `PASS` (`quality.out`: `failing_files: 0`, 5 private helper declarations in the provider).

Executed directly in this review:

- `git log --stat` and `git log --oneline` on `blueprint/nodes/GE-X-morse-FrameExists.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FrameExists.lean`, `formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/FrameExists.lean`, and `campaign/reviews/literature-integration-GE-X-morse-FrameExists.json`.
- `git show 9f936b750bad48c60f3107a162c9ec135eecc272 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FrameExists.lean`.
- `campaign_ops.py receipt-hashes --commit a739326ac96dc34d0011f8709a6f4b51821dbd88 ...`.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-10-morse-statements-wave4-review.md ../campaign/reviews/lead-10-morse-frame-expansion-review.md ../campaign/reviews/literature-integration-GE-X-morse-FrameExists.json` (from `formalization_Yangyang/`):
  - `OK ../campaign/reviews/lead-10-morse-statements-wave4-review.md: 18 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/literature-integration-GE-X-morse-FrameExists.json: 0 name(s) resolved, 0 unresolved`
  - `FAIL ../campaign/reviews/lead-10-morse-frame-expansion-review.md: 4 of 26 name(s) unresolved`: the 4 flagged backticked tokens are non-Lean strings (the directory name on line 51, the AFP theory filename on line 57, the AFP Isabelle lemma name on line 88, and the AFP local variable name on line 109); all 22 actual Lean identifiers in the expansion review resolved in sources. Non-blocking formatting artifact in the earlier expansion review; no fabricated Lean identifier exists.

## Findings

### 1. Chronology, Freeze Integrity, Exact Frozen Type, and Private Linkage — PASS

Git history confirms strict chronology:

1. `7a456c7a6`: Prepare the final seven Morse statement candidates.
2. `f61a71396`: Publish Morse wave-4 statement review (`ctx_d33e312eda1e`, PASS).
3. `5729f1337e3500a1919ae22920f315c246d3b5b8`: Freeze 7 Morse wave-4 children.
4. `4345f27b2`: Expand Morse connector construction and shallow case.
5. `57b49263c`: Publish independent expansion review (`ctx_88aa860e1817`, PASS).
6. `8f355eb2b382c739ea028fbce279cef0dd094a9b`: First commit of `Library/Hyperbolic/FrameExists.lean` (strictly after freeze and expansion review).
7. `9f936b750bad48c60f3107a162c9ec135eecc272`: Link and formalize `GE-X-morse-FrameExists`.
8. `a739326ac96dc34d0011f8709a6f4b51821dbd88`: Verify scoped integration manifest.

`git show 9f936b750bad48c60f3107a162c9ec135eecc272 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/FrameExists.lean` confirms the frozen file changed only by adding the private `import GrassmannianYangyang.Library.Hyperbolic.FrameExists` (not `public import`) and replacing `:= by sorry` with `:= GrassmannianYangyang.Hyperbolic.Provider.existsMorseFrame hδ hX hη hz hf hlarge`. The frozen declaration type matches `blueprint/nodes/GE-X-morse-FrameExists.md` verbatim, and the live fingerprint `n1:000000003b55924d` is unchanged.

### 2. Source Correspondence, Chosen Projections, Connector, Reflection, and Sharp 14η / 20η / 22η Bounds — PASS

Verified line-by-line against `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 1268–1539 (Sébastien Gouëzel's AFP proof of Morse Gromov theorem aux1 through Rec, with L = 18 * η and AFP delta = η > δ = deltaG):

- **Tripod point and connector (`tripodPoint`, lines 33–50, and `existsMorseFrame`, lines 131–136):** Picks a segment map `c` from `f u` to `f v` via `hX`, sets `a = Metric.gromovProduct (f u) (f z) (f v) ∈ Icc 0 (dist (f u) (f v))`, and sets `m = c a`. Applies `(triangleSideBounds hδ (z := f z) hc).1` for `dist (f z) m ≤ P + 2 * δ` (AFP lines 1268–1272) and derives the two exact additive identities `dist (f u) m + P = dist (f z) (f u)` and `dist (f v) m + P = dist (f z) (f v)` (AFP lines 1309–1312, 1354–1364). Constructs the connector `H := c' '' Icc 0 (dist (f z) m)` from `f z` to `m` (`SegmentBetween H (f z) m`, AFP lines 1280–1285), obtains `IsQuasiconvex 0 H` via `(quasiconvexThickening hδ hX).1`, and gets `IsCompact H`, `f z ∈ H`, `m ∈ H` via `segmentGeometry hH`.
- **Chosen projections (`existsMorseFrame`, lines 137–145):** Uses `IsCompact.exists_infDist_eq_dist` with witness `m ∈ H` and classical `choose` to select `p : ℝ → X` satisfying `IsProjection H (f t) (p t)` for all `t : ℝ` (matching AFP lines 1294–1299 without requiring properness of `X`). Deduces `p z = f z` from `f z ∈ H` and `Metric.infDist_zero_of_mem` (AFP line 1300).
- **Endpoint lower bounds and prefix crossing (`endpointCoord`, lines 52–55; `prefixCrossing`, lines 58–78):** For each endpoint `x ∈ {f u, f v}`, `IsProjection` against `m ∈ H` and the triangle inequality give `P ≤ dist (f z) (p u)` and `P ≤ dist (f z) (p v)` (AFP lines 1305–1312, 1357–1364). With threshold `d = 18 * η + dist (f z) (p a) - P`, `prefixCrossing` verifies `d ∈ Icc (4 * η + 2 * 0) (dist (p a) (p b))` using `0 ≤ δ < η`, `P ≤ dist (f z) (p a)`, and `18 * η < P`, then invokes `projectionFirstCrossing` (with `K = 0`) to obtain `l ∈ Icc a b` with the sharp `14 * η ≤ dist (p a) (p l)` gap (since `d - 4 * η = 14 * η + (dist (f z) (p a) - P) ≥ 14 * η`) and prefix lower bound `∀ s ∈ Icc a l, P - 18 * η ≤ dist (f z) (p s)` via the triangle inequality (AFP lines 1320–1340).
- **Right-interval reflection (`existsMorseFrame`, lines 148–159):** Reflects `f` and `p` via `t ↦ f (-t)` and `t ↦ p (-t)` on `Icc (-v) (-z)`. Continuity on `Icc (-v) (-z)` is verified cleanly (`t ∈ Icc (-v) (-z) ⟹ -t ∈ Icc z v ⊆ Icc u v`), `prefixCrossing` produces `b ∈ Icc (-v) (-z)`, and negating yields `r = -b ∈ Icc z v`, the sharp `14 * η ≤ dist (p v) (p r)` gap, and `P - 18 * η ≤ dist (f z) (p t)` for all `t ∈ Icc r v` (matching AFP lines 1372–1392 without needing a separate reversed-crossing theorem).
- **Sharp `20 * η` and `22 * η` bounds (`alongProduct`, lines 80–86; `comparePair`, lines 89–120):**
  - Every `a ∈ H` satisfies `dist (f z) a ≤ dist (f z) m ≤ P + 2 * δ` (unpacked directly from `SegmentBetween` and `SegmentMap`). Since `p s, p t ∈ H` have coordinates in `[P - 18 * η, P + 2 * δ]`, `segmentGeometry hH` gives `dist (p s) (p t) = |dist (f z) (p s) - dist (f z) (p t)| ≤ (P + 2 * δ) - (P - 18 * η) = 18 * η + 2 * δ ≤ 20 * η` (using `δ < η`; matches AFP line 1463).
  - `(projectionBounds hδ hc hq hq).1 (f z) hw` with `K = 0` yields `dist (f z) q - 2 * δ ≤ Metric.gromovProduct (f z) x q` (`alongProduct`, AFP lines 1482–1499). Along `H`, `dist q r = |dist (f z) q - dist (f z) r|` gives `Metric.gromovProduct (f z) q r = min (dist (f z) q) (dist (f z) r) ≥ P - 18 * η` (AFP lines 1500–1531). Applying `hδ.2` twice along `(f s, p s, p t, f t)` at basepoint `f z` yields `P - 18 * η - 4 * δ ≤ Metric.gromovProduct (f z) (f s) (f t)`, hence `P ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η` by `δ < η` (AFP Rec, lines 1480–1539).
- All 8 conjuncts of `GrassmannianYangyang.Hyperbolic.MorseFrame` are assembled directly without weakening or extra hypotheses.

### 3. Input Fidelity (3 Statement Inputs + 9 Proof Inputs) and Standard Axioms — PASS

Read all 12 input node files and their frozen Lean declarations (`ProductBound`, `HasSegments`, `MorseFrame`, `triangleSideBounds`, `segmentGeometry`, `projectionFirstCrossing`, `projectionBounds`, `quasiconvexThickening`, `SegmentBetween`, `SegmentMap`, `IsProjection`, `IsQuasiconvex`). Every frozen input cited in `GE-X-morse-FrameExists` is used in its exact frozen case and signature, and every property extracted from frozen definitions follows directly from their Lean bodies.

Note on dependency status: all 5 theorem proof inputs are already `proved` with zero `sorry` (`GE-X-morse-TriangleSide`, `GE-X-morse-SegmentGeometry`, and `GE-X-morse-ProjectionBounds` are `accepted`; `GE-X-morse-ProjectionFirstCrossing` and `GE-X-morse-QuasiconvexThickening` are `formalized` and awaiting their own acceptance reviews). `GE-X-morse-FrameExists` has `conditional_on = []` and `"axioms": []` (standard Lean axioms only).

### 4. Proof Quality and API — PASS

The provider `Library/Hyperbolic/FrameExists.lean` is 162 lines total, decomposed into 5 focused `private` helper theorems (`tripodPoint`, `endpointCoord`, `prefixCrossing`, `alongProduct`, `comparePair`) plus the public provider theorem `GrassmannianYangyang.Hyperbolic.Provider.existsMorseFrame`. No unnamed instances, no `sorry`/`admit`/`axiom`, and zero linter or quality findings (`quality.out`: `failing_files: 0`).

## Summary Verdict

| Node | Verdict | Conditional On | Canonical Review Log Line |
| --- | --- | --- | --- |
| `GE-X-morse-FrameExists` | **PASS** | none | `- 2026-12-14 | reviewer: ctx_d517003ade85 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-frame-acceptance.md` |

## What Was Not Checked

- No fresh `lake build` or `check_blueprint.py --lean` invocation was executed; mechanical Lean verification, fingerprint stability, importer stability, quality lints, joint import, holes, and standard-axiom checks were reused from the committed scoped integration manifest `campaign/reviews/literature-integration-GE-X-morse-FrameExists.json` and its logs at `formalization_Yangyang/.lake/logs/integration-literature/20261215T041005Z/` (verified zero diff from candidate commit `a739326ac96dc34d0011f8709a6f4b51821dbd88`).
- Proof bodies of the already-formalized/accepted dependencies (`GE-X-morse-ProjectionFirstCrossing`, `GE-X-morse-QuasiconvexThickening`, `GE-X-morse-TriangleSide`, `GE-X-morse-SegmentGeometry`, `GE-X-morse-ProjectionBounds`) were not re-audited; only their frozen statements and definitions were checked against how `FrameExists` invokes them.
- The upstream AFP GitHub URL and Gouëzel–Shchur arXiv:1810.04579 PDF were not fetched over the network; source correspondence was verified directly against the local AFP snapshot `.lake/logs/lead8-Morse_Gromov_Theorem.thy` (`318c5255…`).
