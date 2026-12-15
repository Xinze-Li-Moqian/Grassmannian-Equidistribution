# Acceptance Review: `GE-X-morse-CylinderSearch` (v1)

## Provenance and Scope

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) / effort `default`, role `reviewer`, stage `acceptance`
- **Review Session / Task / Dispatch / Terminal:** `orca_session_id:e46d459e-9c5f-4034-a9a5-a70fa513639d` / `task_416cfddf03d6` / `ctx_14a7c28835db` / `structworker_5e4e2bb1-b93b-4fe5-b551-83ae54de11e5`
- **Assigning lead:** Lead 24, Run `run:run_1db493951f04` (source Task `task_1f2cda9b66ff`, Dispatch `ctx_3d4a267ba4f3`)
- **Independent copy recipient:** paper coordinator Run `run:run_cef001381d97`
- **Independence:** Fresh review session; authored nothing in package `literature` or the candidate.
- **Review date:** 2026-12-14
- **Target:** `GE-X-morse-CylinderSearch` (interface version 1, package `literature`, status `formalized`)
- **Conditional on external stubs:** None (`conditional_on: {}` in the scoped integration manifest).

## Summary Verdict

| Node ID | Version | Scope | Conditional On | Verdict |
| --- | --- | --- | --- | --- |
| `GE-X-morse-CylinderSearch` | 1 | `acceptance` | none | **PASS** |

## Reviewed Candidate and Evidence Receipts

Candidate commit `a8663322586b476100290aa00562ca4098b7ed47` ("Verify scoped integration for GE-X-morse-CylinderSearch"), verified zero diff against main `HEAD` (`f1b4037fa7c122862ece8a29638d46d8e67bbe09`) and the working tree on all target and manifest files before appending the verdict line:

```text
commit a8663322586b476100290aa00562ca4098b7ed47
sha256 d5ed3bd3bd40124b9434ad3365965958ab444d2cbad017eb3654b1b72711e334  blueprint/nodes/GE-X-morse-CylinderSearch.md
sha256 f1a1f15d3d963bf33829678db0ed4ae4a9d9bbbe4fe4de17836e20d35d4024c9  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/CylinderSearch.lean
sha256 2c04dc0ce0bf0d95f3496b18a98928e535ec5368527ffc86ebe502193ccdd3be  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/CylinderSearch.lean
sha256 fd17410a2606ce1e9ede4b5f10ca55f5d69178d8507b254af370c85b8cf92e17  campaign/reviews/literature-integration-GE-X-morse-CylinderSearch.json
sha256 9f9e484478fcdbd3b255a75550b44dbc02d4b9623034682aeb14766f77a2f405  campaign/reviews/lead-10-morse-statements-wave3-review.md
sha256 4639d577ed84cc2a9fe6fd0e6e3ac053cbd83a7611e96f94859627c9ef8e0d85  campaign/reviews/lead-10-morse-contraction-expansion-review.md
(computed by: campaign_ops.py receipt-hashes --commit a8663322586b476100290aa00562ca4098b7ed47 blueprint/nodes/GE-X-morse-CylinderSearch.md formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/CylinderSearch.lean formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/CylinderSearch.lean campaign/reviews/literature-integration-GE-X-morse-CylinderSearch.json campaign/reviews/lead-10-morse-statements-wave3-review.md campaign/reviews/lead-10-morse-contraction-expansion-review.md)
```

Local AFP source snapshot inspected (`shasum -a 256 .lake/logs/lead8-Morse_Gromov_Theorem.thy`):

```text
318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975  .lake/logs/lead8-Morse_Gromov_Theorem.thy
```

### Mechanical and Chronology Verification

- **Scoped integration manifest:** `campaign/reviews/literature-integration-GE-X-morse-CylinderSearch.json` records `verdict: PASS` at linked commit `942f1b43bfd30393f6c6832980e43d578c755f48`, with `GE-X-morse-CylinderSearch: proved`, `conditional_on: {}`, live fingerprint `n1:00000000fa14ed0a` matching the recorded fingerprint, importer `GE-X-morse-PotentialGain` fingerprint `n1:000000009d4bc2bd` preserved, 0 holes (`sorry`/`admit`/`axiom`), joint-import PASS, and 0 failing files in `quality.out` (only an info note `3 private declaration(s)` on the provider and a non-failing `[frozen]` long-line note on the frozen file). Candidate `a8663322586b476100290aa00562ca4098b7ed47` adds only the integration manifest itself.
- **Branch chronology (`git log --stat`):**
  1. `5f6d1ef80b7e8e4a13fe083571d92c2e2bbfa1a2` — frozen stub prepared.
  2. `0681feb3979d6d21ca3deb8563312f6d95cb1baa` — independent statement review PASS (`ctx_a7e4307ee4ca`).
  3. `abe62537f40c7fef2ef77cc0969f6120861eefdc` — node frozen.
  4. `551a95d4fe1237bba3765102198854be37e9d954` — proof expansion written.
  5. `9a4567ab7e59bd5f6311962933e1e052aa812d19` — independent expansion review PASS (`ctx_2d89ce08c118`).
  6. `314f3c8a3e52f9c7c53dfbb8c127b5f46e379854` — provider `Library/Hyperbolic/CylinderSearch.lean` first added (strictly after freeze and expansion review).
  7. `942f1b43bfd30393f6c6832980e43d578c755f48` — frozen module linked to provider; status updated to `formalized`.
  8. `a8663322586b476100290aa00562ca4098b7ed47` — scoped integration PASS recorded.
- **Cited review reports `--check-names`:** Ran `check_blueprint.py --root ../blueprint --no-build --check-names` on both cited review reports (`pgrep -x lean` confirmed 1 Lean process before running):
  - `lead-10-morse-statements-wave3-review.md`: `OK` — 33/33 names resolved, 0 unresolved.
  - `lead-10-morse-contraction-expansion-review.md`: 24/24 Lean names resolved; 4 flagged tokens (lines 77, 109, 140) are backticked Isabelle/AFP theorem names in `lead8-Morse_Gromov_Theorem.thy` rather than Lean declarations (non-blocking false positive).

## Finding-by-Finding Mathematical and API Review

1. **Frozen statement, blueprint, and provider match:**
   - `GrassmannianYangyang.Hyperbolic.morseCylinderSearch` in `Frozen/Hyperbolic/CylinderSearch.lean` (lines 26–40), the displayed Lean statement in `blueprint/nodes/GE-X-morse-CylinderSearch.md` (lines 29–42), and `GrassmannianYangyang.Library.Hyperbolic.morseCylinderSearch` in `Library/Hyperbolic/CylinderSearch.lean` (lines 122–135) match verbatim on all binders, types, hypotheses, and conclusion.
   - The frozen declaration delegates directly to the library provider with no extra wrapper or coercions.

2. **Source fidelity and attribution (AFP case 2.2 and Gouëzel–Shchur):**
   - Matches `.lake/logs/lead8-Morse_Gromov_Theorem.thy`, case 2.2 / local induction in Morse_Gromov_theorem_aux1 (lines 1615–1988), with `deltaG` ↔ `δ`, `delta` ↔ `η` (`δ < η`), `lambda` ↔ `L` (`1 ≤ L`), `C` ↔ `C` (`0 ≤ C`), `[um, ym]` ↔ `Icc u l`, `dm` ↔ `d` (`55 * η + 4 * C ≤ d`), `H` ↔ `G` (`SegmentBetween G g₀ g₁`), `L_param = 18 * η`, `L_param - 4 * η = 14 * η`, and `L_param - 13 * η = 5 * η`.
   - Both `Frozen/Hyperbolic/CylinderSearch.lean` (lines 13–16), `Library/Hyperbolic/CylinderSearch.lean` (lines 20–23), and `blueprint/nodes/GE-X-morse-CylinderSearch.md` explicitly credit Sébastien Gouëzel's AFP theory and Gouëzel–Shchur (arXiv:1810.04579).

3. **Semantic caveats (`divByZero` and `Real.log`):**
   - `ProductBound X δ` (`Hyperbolic.lean:20-23`) provides `0 ≤ δ`, and `hη : δ < η` gives `0 < η`, so the denominator `5 * η` in the exponent is strictly positive (never zero). All other divisions in the statement and proof are by literal `2 : ℝ > 0` or by `d > 0` (from `55 * η + 4 * C ≤ d`, `0 < η`, `0 ≤ C`).
   - `Real.log` is applied exclusively to `(2 : ℝ) > 0`.
   - `G` is nonempty (`g₀ ∈ G` by `SegmentBetween` and `SegmentMap.1`), so `Metric.infDist (f s) G` is the genuine infimum distance.

4. **Both frozen exponential contraction calls:**
   - In `cylinderCrossing` (lines 68–76), the proof dispatches on `hlevel : (V = G ∧ K = 0) ∨ K = 8 * η`:
     - At `k = 0` (`V 0 = G`, `K 0 = 0`), it calls frozen `segmentExpContraction` (`SegmentExpContraction.lean:26-35`) on `Icc s t` with `15 * η / 2 + C / 2 ≤ B`, yielding `5 * η ≤ max (5 * δ) E`.
     - At `k > 0` (`K k = 8 * η`), it calls frozen `quasiconvexExpContraction` (`QuasiconvexExpContraction.lean:26-35`) on `Icc s t` with `15 * η / 2 + K + C / 2 ≤ B`, rewrites `B - K - C / 2 = B - C / 2 - K`, and uses `2 * K + 8 * η = 3 * K` (from `K = 8 * η`) to cancel `3 * K` against `5 * η + 3 * K ≤ dist (q s) (q t)`, again yielding `5 * η ≤ max (5 * δ) E`.

5. **First-crossing threshold and strict exclusion of small branches:**
   - In `cylinderCrossing` (lines 51–54), the threshold `9 * η + 4 * K` is verified to lie in `Icc (4 * η + 2 * K) (dist (q u) (q t))` using `0 < η`, `0 ≤ K` (`hV.1`), and `hgap : 14 * η + 7 * K ≤ dist (q u) (q t)`, matching `projectionFirstCrossing` (`ProjectionFirstCrossing.lean:24-30`).
   - In the exit branch (`cylinderCrossing`, line 77), `hη : δ < η` strictly excludes the small branch `5 * δ` from `5 * η ≤ max (5 * δ) E` via `(le_max_iff.mp hmax).resolve_left (by linarith only [hη])`.
   - In the no-exit step (`advanceCylinderGap`, line 117), `5 * η + 2 * K ≤ dist (cₓ r) (cᵧ r)` and `hη : δ < η` strictly exclude the small branch `5 * δ + 2 * K` of `projectionBounds` (`ProjectionBounds.lean:29-30`) via `(le_max_iff.mp hbound).resolve_left (by linarith only [hgap, hη])`.

6. **Same radial segment across successive radii:**
   - `morseCylinderSearch` (lines 143–146) fixes one segment map `c z` from `p z` to `f z` per parameter `z : ℝ` via `Classical.choose (hX (p z) (f z))`, and defines `q k z := c z (r k)` for every level `k`.
   - `projectionAtRadius` (lines 83–92) applies `thickProjection` (`ThickProjection.lean:22-26`) at `D = r k`, `E = dist (p z) (f z)` to show `IsProjection (V k) (f z) (q k z)` and `B k ≤ Metric.infDist (f z) (V k)`.
   - `advanceCylinderGap` (lines 96–118) applies `thickProjection` along the *same* radial segments `c u` and `c w` at `D = r k`, `E = r k + B k = r (k + 1)` to show `IsProjection (V k) (q (k + 1) z) (q k z)` and `dist (q (k + 1) z) (q k z) = B k` for `z ∈ {u, w}`.

7. **Prefix growth and termination:**
   - In `morseCylinderSearch` (lines 169–219), assuming no exit witness exists (`by_contra hexit`), induction on `k : ℕ` maintains `t ∈ Icc u l` with `∀ z ∈ Icc u t, 2 * B k - d ≤ Metric.infDist (f z) G` and `14 * η + 7 * K k ≤ dist (q k u) (q k t)`.
   - Base case `k = 0` uses `t = l`, `hfar`, `hgap`, `r 0 = 0`, `V 0 = G`, `q 0 = p`.
   - Inductive step uses `cylinderCrossing` on `Icc u t`; the exit branch contradicts `hexit` (identifying `((2 : ℝ) ^ (k + 2) - 1) * d = 4 * B k - d`), while the no-exit branch produces `w ∈ Icc u t ⊆ Icc u l` with depth `> 4 * B k - d = 2 * B (k + 1) - d` on `Icc u w` and new gap `≥ 70 * η ≥ 14 * η + 7 * K (k + 1)` from `advanceCylinderGap` (`2 * B k - 5 * η - 2 * K k ≥ 110 * η - 5 * η - 16 * η = 89 * η ≥ 70 * η`).
   - Termination applies `pow_unbounded_of_one_lt` to `(Metric.infDist (f u) G + d) / d` with `1 < (2 : ℝ)`, obtaining `k` with `Metric.infDist (f u) G + d < B k`, contradicting `2 * B k - d ≤ Metric.infDist (f u) G` at `z = u` (since `d ≤ B k` and `0 < d`).

8. **Frozen input fidelity and API quality:**
   - All 12 declared statement and proof inputs (`ProductBound`, `HasSegments`, `SegmentBetween`, `IsProjection`, `SegmentMap`, `IsQuasiconvex`, `quasiconvexThickening`, `thickProjection`, `projectionBounds`, `projectionFirstCrossing`, `segmentExpContraction`, `quasiconvexExpContraction`) were read directly in their frozen Lean files and match every call site and unfolded field (`ProductBound.1`, `IsQuasiconvex.1`, `IsProjection.2`, `SegmentMap.1`, `SegmentMap.2.1`).
   - `Library/Hyperbolic/CylinderSearch.lean` is concise (221 lines), well-structured into 3 focused `private` helpers and 1 documented public theorem, follows Mathlib naming/argument conventions, and exports only the target theorem.

## What Was Not Checked

- Did not re-run a full `lake build`, `integration_check.py`, or `--deep` axiom audit; reused the committed scoped integration PASS (`campaign/reviews/literature-integration-GE-X-morse-CylinderSearch.json`) and its logs at `formalization_Yangyang/.lake/logs/integration-literature/20261215T042128Z/`.
- Did not inspect the proof bodies of imported frozen dependencies (only their frozen statements/definitions).
- Used the local AFP snapshot `.lake/logs/lead8-Morse_Gromov_Theorem.thy` rather than fetching the upstream GitHub mirror over the network.
