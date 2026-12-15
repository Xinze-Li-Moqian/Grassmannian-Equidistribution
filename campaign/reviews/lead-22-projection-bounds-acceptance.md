# Lead 22 ProjectionBounds Acceptance Review

## Provenance and Scope

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) / effort `default`, role `reviewer`, stage `acceptance`
- **Session / Task / Dispatch / Terminal:** `orca_session_id:92fc8c2c-6d6f-476d-977c-ebae47add89a` / `task_233c7df46d20` / `ctx_0a79d2c97d45` / `structworker_a54f667e-0ce2-4d19-973e-ff1097c78ef6`
- **Independence:** Fresh review session; authored nothing in package `literature` or the candidate commit.
- **Package / Scope:** `literature` / independent `acceptance` review of `GE-X-morse-ProjectionBounds` (interface version 1).
- **Reviewed candidate commit:** `8e8cdc771e2c379f591e60429f56c21d2c6bc12c` (`Verify scoped integration for GE-X-morse-ProjectionBounds` on `formalize-thm11`; verified zero diff to the working tree on the target node, frozen module, provider module, and integration manifest).
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`.
- **Canonical Review log & status:** Left untouched per assignment ("The coordinator owns the canonical Review log and status. Write only the immutable review report.").

## Verdict Summary

| Node ID | Interface Version | Frozen Declaration | Provider Declaration | Conditional On | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-X-morse-ProjectionBounds` | 1 | `GrassmannianYangyang.Hyperbolic.projectionBounds` | `GrassmannianYangyang.Library.Hyperbolic.projectionBounds` | none (`{}`) | **PASS** |

**Overall verdict:** **PASS** (unconditional; `conditional_on` is empty in the scoped integration manifest).

## Reviewed Candidate Hashes

Computed by `campaign_ops.py receipt-hashes --commit 8e8cdc771e2c379f591e60429f56c21d2c6bc12c blueprint/nodes/GE-X-morse-ProjectionBounds.md formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ProjectionBounds.lean formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ProjectionBounds.lean campaign/reviews/literature-integration-GE-X-morse-ProjectionBounds.json campaign/reviews/lead-10-morse-statements-wave4-review.md`:

```text
commit 8e8cdc771e2c379f591e60429f56c21d2c6bc12c
sha256 2d8d7cc7ac81a53d9acb9dfdaad0737229adf56aacf1c868f48847c7a3123c83  blueprint/nodes/GE-X-morse-ProjectionBounds.md
sha256 1eda390b13b7afa3b860bb0bdbaba8a2b80599e06876c972ffcd4266aaae4b80  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ProjectionBounds.lean
sha256 9038fcaca07653b31945df780416a9d6e720ac1c7776bd60ffc23bf262eed1c1  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ProjectionBounds.lean
sha256 69a963917dc70ecd3c1e1cb15d24074e0c60b33df1466d2c8523a9ab411c83a5  campaign/reviews/literature-integration-GE-X-morse-ProjectionBounds.json
sha256 62e900fc6526f1b60452d7a8c65d4a3e5ea217bd7506e5b51ff518622e87724a  campaign/reviews/lead-10-morse-statements-wave4-review.md
```

Local source snapshots (`shasum -a 256`):

```text
318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975  .lake/logs/lead8-Morse_Gromov_Theorem.thy
fa8de4ca01ade563a350edb665f8f2c5edc6b34509593eb9326dd163f5428e35  .lake/logs/lead8-morse-source.pdf
```

## Reused Mechanical Evidence

Reused the committed scoped integration manifest `campaign/reviews/literature-integration-GE-X-morse-ProjectionBounds.json` (SHA-256 `69a963917dc70ecd3c1e1cb15d24074e0c60b33df1466d2c8523a9ab411c83a5`, generated at commit `804dbc5e596047342b6181725437d880b08889af` with `file-hashes` matching the exact candidate blobs above):

- `verdict`: `PASS`, `failed`: `[]`, `conditional_on`: `{}`.
- `lean`: `GE-X-morse-ProjectionBounds` is `proved`; `holes`: `PASS` (zero `sorry`, `admit`, or `axiom`).
- `fingerprints`: live `n1:00000000adb520ae` equals recorded `n1:00000000adb520ae`.
- `quality`: `PASS` (`0` failing files; only 1 info note for `private lemma dist_via_projection`); `joint-import`: `PASS`; `import-closure`: `PASS`; `config-pins`: `PASS`.
- No Lean build or `--lean` re-run was required or performed.

## Finding-by-Finding Review of `GE-X-morse-ProjectionBounds`

### 1. Statement and Source Fidelity — **PASS**

- **Frozen theorem:** `GrassmannianYangyang.Hyperbolic.projectionBounds` in `GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds` matches the blueprint statement verbatim:
  - Conjunct 1 (`∀ q : X, q ∈ G → dist x px + dist px q ≤ dist x q + 4 * δ + 2 * K`) matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 139–142 (dist_along_quasiconvex).
  - Conjunct 2 (`dist px py ≤ dist x y + 4 * δ + 2 * K`) matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 209–212 (proj_along_quasiconvex_contraction').
  - Conjunct 3 (`dist px py ≤ max (5 * δ + 2 * K) (dist x y - dist x px - dist y py + 10 * δ + 4 * K)`) matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy` lines 177–180 (proj_along_quasiconvex_contraction, up to `dist_comm`) and Gouëzel–Shchur arXiv:1810.04579 (`.lake/logs/lead8-morse-source.pdf`, Lemma 2.4, p. 6).
- **Hypotheses and definitions:** Verified directly against the frozen input definitions (`GrassmannianYangyang.Hyperbolic.ProductBound`, `GrassmannianYangyang.Hyperbolic.IsQuasiconvex`, `GrassmannianYangyang.Hyperbolic.IsProjection`, `GrassmannianYangyang.Hyperbolic.SegmentBetween`, `GrassmannianYangyang.Hyperbolic.SegmentMap`). Ambient geodesicity is rightly omitted because `IsQuasiconvex K G` provides the witness geodesic segment between any two points of `G`, and `IsProjection G x px` / `IsProjection G y py` witness `px, py ∈ G` for an arbitrary set `G`.
- **Prior statement review:** `campaign/reviews/lead-10-morse-statements-wave4-review.md` (`ctx_d33e312eda1e`, PASS) precedes the freeze and matches the frozen signature.

### 2. Explicit Center and Arbitrary-Set `infDist` Transfer (`dist_via_projection`) — **PASS**

- In `GrassmannianYangyang.Library.Hyperbolic.ProjectionBounds` (lines 27–42), `hG.2 p q hp.1 hq` unpacks `H = c '' Icc 0 (dist p q)` with `hc : SegmentMap c p q` and `hnear : ∀ z ∈ c '' Icc 0 (dist p q), Metric.infDist z G ≤ K`.
- The explicit center `m := c (Metric.gromovProduct p x q)` lies on `H` because `0 ≤ Metric.gromovProduct p x q ≤ dist p q` (`Metric.gromovProduct_nonneg` and `Metric.gromovProduct_le_dist_right`, using Mathlib's basepoint-first convention `Metric.gromovProduct p x q = (dist p x + dist p q - dist x q) / 2`).
- Applying `GrassmannianYangyang.Hyperbolic.triangleSideBounds` (`GE-X-morse-TriangleSide`) with `z := x` and `hc : SegmentMap c p q` directly yields `dist x m ≤ Metric.gromovProduct x p q + 2 * δ` without needing compactness/nearest-point attainment on `H` (improving on AFP lines 148–152 while preserving the exact estimate).
- Arbitrary-set `infDist` transfer: `hp.2` rewrites `dist x p = Metric.infDist x G`, and `Metric.infDist_le_infDist_add_dist` yields `Metric.infDist x G ≤ Metric.infDist m G + dist x m` for any `G : Set X` (with `G` nonempty via `hp.1 : p ∈ G`, and no closedness or compactness assumption on `G`, replacing AFP's `ε`-approximation in lines 153–167).
- Expanding `Metric.gromovProduct x p q = (dist x p + dist x q - dist p q) / 2` (`Metric.gromovProduct_eq`) and combining with `hnear m hm : Metric.infDist m G ≤ K` gives `2 * dist x p ≤ 2 * K + dist x p + dist x q - dist p q + 4 * δ`, i.e., `dist x p + dist p q ≤ dist x q + 4 * δ + 2 * K`.

### 3. Both Depth-Order Cases (Additive Projection Bound) — **PASS**

- Lines 57–59 split via `le_total (dist y py) (dist x px)`:
  - When `dist y py ≤ dist x px`: `hxy` (`dist x px + dist px py ≤ dist x py + 4 * δ + 2 * K`) plus `dist_triangle x y py` (`dist x py ≤ dist x y + dist y py`) cancels `dist x px` against `dist y py` to give `dist px py ≤ dist x y + 4 * δ + 2 * K`.
  - When `dist x px ≤ dist y py`: `hyx` (`dist y py + dist px py ≤ dist y px + 4 * δ + 2 * K`, after `dist_comm py px`) plus `dist_triangle y x px` and `dist_comm y x` cancels `dist y py` against `dist x px` to give the same bound.
- Exact match to AFP lines 209–227 (proj_along_quasiconvex_contraction').

### 4. Four-Point Permutation `(x, y, py, px)` and Maximum-Branch Errors — **PASS**

- Lines 60–62 apply `GrassmannianYangyang.Hyperbolic.productBound_iff_fourPoint` (`GE-X-morse-FourPoint`) with `hδ.1 : 0 ≤ δ` to the ordered quadruple `(x, y, py, px)`, producing:
  `dist x py + dist y px ≤ max (dist x y + dist px py) (dist x px + dist y py) + 2 * δ` (after `dist_comm py px`).
- Adding `hxy` and `hyx` gives `dist x px + dist y py + 2 * dist px py ≤ dist x py + dist y px + 8 * δ + 4 * K`, so combining with `hfour` adds `2 * δ` to yield total error `10 * δ + 4 * K`.
- Splitting via `le_total (dist x y + dist px py) (dist x px + dist y py)`:
  - **First branch** (`dist x y + dist px py ≤ dist x px + dist y py`, `max_eq_right`): cancels `dist x px + dist y py`, leaving `2 * dist px py ≤ 10 * δ + 4 * K`, hence `dist px py ≤ 5 * δ + 2 * K` (matching `le_max_left`).
  - **Second branch** (`dist x px + dist y py ≤ dist x y + dist px py`, `max_eq_left`): cancels one `dist px py` and subtracts `dist x px + dist y py`, leaving `dist px py ≤ dist x y - dist x px - dist y py + 10 * δ + 4 * K` (matching `le_max_right`).
- Both constants (`5 * δ + 2 * K` and `10 * δ + 4 * K`) match AFP lines 177–205 and Gouëzel–Shchur Lemma 2.4 exactly.

### 5. Chronology, Freeze Integrity, Blueprint, and API — **PASS**

- **Git chronology (`git log --stat`):**
  - `291ce04837419a6a85d78c303439c3fc7e4e4f11` (2026-12-14 21:40 -0500): node specified.
  - `7a456c7a693d84f274becd6431204e025124daf9` (2026-12-14 22:15 -0500): frozen stub prepared.
  - `f61a71396663037250dcb7ddfb5b6fa5b8c8903d` (2026-12-14 22:21 -0500): wave-4 statement review published (`ctx_d33e312eda1e`, PASS).
  - `5729f1337e3500a1919ae22920f315c246d3b5b8` (2026-12-14 22:25 -0500): node frozen (`statement-frozen`).
  - `8fb4209f102a3656b4a3795e7ea57c077c815902` (2026-12-14 22:38 -0500): blueprint proof expanded.
  - `c3713fbb989cffa673c0e42b039c5b3523bc4ea6` (2026-12-14 22:51 -0500): provider `Library/Hyperbolic/ProjectionBounds.lean` first committed — strictly after the freeze.
  - `b3dce5578e672bfc4002b1506bc0180cd48c9a32` (2026-12-14 22:55 -0500): provider linked into `Frozen/Hyperbolic/ProjectionBounds.lean` and node marked `formalized`.
  - `8e8cdc771e2c379f591e60429f56c21d2c6bc12c`: scoped integration manifest committed.
- **Freeze-to-current diff:** `git diff 5729f1337e3500a1919ae22920f315c246d3b5b8..8e8cdc771e2c379f591e60429f56c21d2c6bc12c -- formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ProjectionBounds.lean` adds only `import GrassmannianYangyang.Library.Hyperbolic.ProjectionBounds` and replaces `:= by sorry` with `:= GrassmannianYangyang.Library.Hyperbolic.projectionBounds hδ hG hx hy`.
- **Blueprint & API:** `blueprint/nodes/GE-X-morse-ProjectionBounds.md` accurately documents all three steps and their Lean correspondence. The provider is 73 lines, uses minimal imports, explicit `linarith only [...]` calls, and a single focused `private lemma dist_via_projection`. No API or decomposition issues found.

## What Was Not Checked

- Did not re-run `lake build`, `check_blueprint.py --lean`, or full-project/remote axiom audits (`remote_verify.py`); reused the validated scoped integration manifest `campaign/reviews/literature-integration-GE-X-morse-ProjectionBounds.json` (`69a963917dc70ecd3c1e1cb15d24074e0c60b33df1466d2c8523a9ab411c83a5`).
- Did not re-verify the proofs of the already-accepted input nodes (`GE-X-morse-FourPoint`, `GE-X-morse-TriangleSide`) beyond inspecting their frozen statements and definitions.
