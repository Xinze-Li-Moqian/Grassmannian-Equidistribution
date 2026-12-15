# Acceptance Review: `GE-X-morse-SegmentExpContraction` and `GE-X-morse-QuasiconvexExpContraction`

## Provenance and Scope

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`, effort `default`), role `reviewer`, stage `acceptance`
- **Review Task / Dispatch:** `task_849c366171ac` / `ctx_cd119bdcbf91`
- **Orca session / terminal handle:** `orca_session_id:c17817d2-d4f9-4d5b-a6d5-3a43c64f0782` / `structworker_67f4b3d6-1800-4365-a1dd-a91cb251ce75`
- **Assigning lead:** Lead 10, continuation Task `task_005c2ad35f93`, Dispatch `ctx_92c4adedebae`
- **Independent copy recipient:** paper coordinator Run `run:run_cef001381d97`
- **Independence:** Fresh review session; authored nothing in package `literature` or either target node.
- **Review date:** 2026-12-14
- **Candidate commit:** `72e199cd053db055b4d0acce4e7cb30853a931c3` (on `formalize-thm11`; verified zero diff to HEAD `942f1b43bfd30393f6c6832980e43d578c755f48` and working tree on all target nodes, frozen/provider Lean files, and integration manifests prior to appending review log lines).

## Summary Verdicts

| Node ID | Frozen Declaration | Fingerprint | Conditional On | Verdict |
| --- | --- | --- | --- | --- |
| `GE-X-morse-SegmentExpContraction` | `GrassmannianYangyang.Hyperbolic.segmentExpContraction` | `n1:0000000097dc49ed` | none (unconditional) | **PASS** |
| `GE-X-morse-QuasiconvexExpContraction` | `GrassmannianYangyang.Hyperbolic.quasiconvexExpContraction` | `n1:000000006d0838de` | none (unconditional) | **PASS** |

Both nodes **PASS** independent acceptance review unconditionally.

## Reviewed Candidate Hashes

Computed by `campaign_ops.py receipt-hashes --commit 72e199cd053db055b4d0acce4e7cb30853a931c3 ...`:

```text
commit 72e199cd053db055b4d0acce4e7cb30853a931c3
sha256 1584c4f716dcc57b7d0855840efe43b1c8b9ff579b62c134c79af51036781898  blueprint/nodes/GE-X-morse-SegmentExpContraction.md
sha256 efad17590bdc0008cdc3eb2b5141246ca1013ef686c46397973ddf1a159afda7  blueprint/nodes/GE-X-morse-QuasiconvexExpContraction.md
sha256 b039dde8652e0eae1f01b4ce19b84032c5914e236ceea43822a220956aada568  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentExpContraction.lean
sha256 8104f6561a61d662718f6e022e58561de631f6bc6ab622234dbc0af21a27d29f  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/SegmentExpContraction.lean
sha256 c1a8aee5772928f538683002c3f00552f194963db44f456571cb9b42772323f2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/QuasiconvexExpContraction.lean
sha256 2af57c57ff5f6481a3464f1463d4f765650a283fc867c4737144e771daec50c6  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/QuasiconvexExpContraction.lean
sha256 8a93c3554dd9a71a888b8851341ca919b94418f949912be98af10a3571c8e297  campaign/reviews/literature-integration-GE-X-morse-SegmentExpContraction.json
sha256 3c781b7a3f4fd078291862c61df7d421eaf2d7f853858d25a6be638aea6f5308  campaign/reviews/literature-integration-GE-X-morse-QuasiconvexExpContraction.json
```

All six node/Lean file hashes match the `file-hashes` entries recorded in the two committed scoped integration manifests (`campaign/reviews/literature-integration-GE-X-morse-SegmentExpContraction.json` and `campaign/reviews/literature-integration-GE-X-morse-QuasiconvexExpContraction.json`).

## Mechanical and History Verification

1. **Scoped integration manifests (reused committed evidence):**
   - `campaign/reviews/literature-integration-GE-X-morse-SegmentExpContraction.json`: `verdict: PASS`, `conditional_on: {}`, `lean: proved`, `fingerprints: n1:0000000097dc49ed` (recorded = live), `holes: PASS`, `joint-import: PASS`, `quality: PASS` (`failing_files: 0`, log `formalization_Yangyang/.lake/logs/integration-literature/20261215T041916Z/quality.out`).
   - `campaign/reviews/literature-integration-GE-X-morse-QuasiconvexExpContraction.json`: `verdict: PASS`, `conditional_on: {}`, `lean: proved`, `fingerprints: n1:000000006d0838de` (recorded = live), `holes: PASS`, `joint-import: PASS`, `quality: PASS` (`failing_files: 0`, log `formalization_Yangyang/.lake/logs/integration-literature/20261215T041955Z/quality.out`).
2. **Standard-only axioms check (executed directly via `lake env lean --stdin` from `formalization_Yangyang/` after checking active Lean process count `< 2`):**
   - `'GrassmannianYangyang.Hyperbolic.segmentExpContraction' depends on axioms: [propext, Classical.choice, Quot.sound]`
   - `'GrassmannianYangyang.Hyperbolic.quasiconvexExpContraction' depends on axioms: [propext, Classical.choice, Quot.sound]`
   - Zero `sorryAx` and zero custom axioms on either declaration.
3. **Provider and freeze chronology (`git log --oneline --stat`):**
   - `GE-X-morse-SegmentExpContraction`: statement review `0681feb39` (`ctx_a7e4307ee4ca`) -> freeze `abe62537f` -> expansion `551a95d4f` -> expansion review `9a4567ab7` (`ctx_2d89ce08c118`) -> provider first added `16f0cd4b6` -> linked/formalized `7d2bd53e4`.
   - `GE-X-morse-QuasiconvexExpContraction`: statement review `f61a71396` (`ctx_d33e312eda1e`) -> freeze `5729f1337` -> expansion `8fb4209f1` -> provider first added `16f0cd4b6` -> linked/formalized `bda252e41`.
   - Neither provider predates its node's freeze; both frozen modules changed after freeze only to import and delegate to their providers.
4. **Cited prior review reports (`check_blueprint.py --root ../blueprint --no-build --check-names`):**
   - `campaign/reviews/lead-10-morse-statements-wave3-review.md`: `OK` (`33 name(s) resolved, 0 unresolved`).
   - `campaign/reviews/lead-10-morse-statements-wave4-review.md`: `OK` (`18 name(s) resolved, 0 unresolved`).
   - `campaign/reviews/lead-10-morse-contraction-expansion-review.md`: all 24 Lean names resolved; the 4 tokens flagged by `--check-names` (`geodesic_projection_exp_contracting_aux`, `geodesic_projection_exp_contracting`, `Morse_Gromov_theorem_aux1`, `Ind_k`) are Isabelle AFP lemma names formatted in backticks in section headings, not unresolved Lean declarations.

---

## Node 1: `GE-X-morse-SegmentExpContraction` — **PASS** (unconditional)

### Source Correspondence and Frozen Signature
- **AFP source:** `.lake/logs/lead8-Morse_Gromov_Theorem.thy`, lines 629–641 (`geodesic_projection_exp_contracting`).
- **Frozen signature (`GrassmannianYangyang/Frozen/Hyperbolic/SegmentExpContraction.lean:26–36`):** Matches the node statement and AFP lemma 1-to-1: universe-polymorphic `{X : Type*} [MetricSpace X]`, hypotheses `ProductBound X δ`, `HasSegments X`, `δ < η`, `a ≤ b`, `0 ≤ L`, `0 ≤ C`, `15 * η / 2 + C / 2 ≤ D`, `SegmentBetween G g₀ g₁`, `IsProjection G (f a) pa`, `IsProjection G (f b) pb`, interval-local upper quasi-geodesic estimate `hf`, and lower `Metric.infDist` bound `hfar`; conclusion `dist pa pb ≤ max (5 * δ) (4 * Real.exp (Real.log 2 / 2) * L * (b - a) * Real.exp (-(D - C / 2) * Real.log 2 / (5 * η)))`.
- **Semantic caveats (`divByZero`, `Real.log`):** `0 ≤ δ` (`ProductBound`) and `δ < η` imply `5 * η > 0`; literal `2 > 0`; `Real.log` is applied solely to `(2 : ℝ) > 0`. No total-function edge-case distortion.

### Proof Route and Lean Implementation (`Library/Hyperbolic/SegmentExpContraction.lean`)
- **Uniform partition (`sampleProjections`, lines 33–86):** For any `H > 0` with `L * (b - a) ≤ 10 * η * H`, samples `t i = a + (b - a) * i / H ∈ Icc a b` (`t 0 = a`, `t H = b`), extracts nearest points on the compact nonempty segment `G` via `hG.exists_infDist_eq_dist ⟨pa, hpa.1⟩`, and overrides indices `0` and `H` with `pa` and `pb` (well-defined even when `a = b` because `H > 0` ensures `0 ≠ H`). Adjacent step lengths satisfy `dist (g i) (g (i + 1)) ≤ 10 * η + C` and depths satisfy `D ≤ dist (p i) (g i)`.
- **Exact dyadic threshold (lines 149–162):** Sets `T = L * (b - a)`, `A = T / (10 * η)`, `R = (D - C / 2) / (5 * η) ≥ 3 / 2`, `k = ⌊R - 3 / 2⌋₊`, and `m = 2 ^ k > 0`. Derives `5 * η * k + 15 * η / 2 + C / 2 ≤ D` (`hdepth`, matching `dyadicContraction`'s exact threshold) and `R - 5 / 2 ≤ k`.
- **Short branch (`A ≤ m`, lines 164–172):** Takes `H = m = 2 ^ k` and applies `dyadicContraction` once to obtain `dist pa pb ≤ 5 * δ ≤ max (5 * δ) _`, retaining the sharp `5 * δ` branch.
- **Long branch (`m < A`, lines 173–220):** Since `1 ≤ m < A`, `exists_nat_pow_near` yields `2 ^ n ≤ A < 2 ^ (n + 1)`. Sets `N = n + 1` and `B = 2 ^ (N - k)` (`k ≤ N`, `m * B = 2 ^ N`, `A ≤ m * B ≤ 2 * A`). `contractBlocks` (lines 89–115) applies `dyadicContraction` to each of the `B` consecutive `m`-link blocks and sums via `dist_le_range_sum_of_dist_le` to obtain `dist pa pb ≤ B * (5 * δ) ≤ B * (5 * η) ≤ T / m`. `inversePowerBound` (lines 118–133) converts `R - 5 / 2 ≤ k` into `1 / (2 : ℝ) ^ k ≤ 4 * Real.exp (Real.log 2 / 2) * Real.exp (-(D - C / 2) * Real.log 2 / (5 * η))`, producing the exact second `max` branch.
- **Frozen inputs used:** `dyadicContraction` (`DyadicContraction.lean`) and `segmentGeometry` (`SegmentGeometry.lean`), both cited in `proof_inputs` and used with exact matching hypotheses.

---

## Node 2: `GE-X-morse-QuasiconvexExpContraction` — **PASS** (unconditional)

### Source Correspondence and Frozen Signature
- **AFP source:** `.lake/logs/lead8-Morse_Gromov_Theorem.thy`, lines 960–973 (`quasiconvex_projection_exp_contracting`).
- **Frozen signature (`GrassmannianYangyang/Frozen/Hyperbolic/QuasiconvexExpContraction.lean:26–36`):** Matches the node statement and AFP lemma 1-to-1: universe-polymorphic `{X : Type*} [MetricSpace X]`, hypotheses `ProductBound X δ`, `HasSegments X`, `δ < η`, `a ≤ b`, `0 ≤ L`, `0 ≤ C`, `15 * η / 2 + K + C / 2 ≤ D`, `IsQuasiconvex K G`, `IsProjection G (f a) pa`, `IsProjection G (f b) pb`, `hf`, `hfar`; conclusion `dist pa pb ≤ 2 * K + 8 * η + max (5 * δ) (4 * Real.exp (Real.log 2 / 2) * L * (b - a) * Real.exp (-(D - K - C / 2) * Real.log 2 / (5 * η)))`.
- **Semantic caveats (`divByZero`, `Real.log`):** Same as above (`5 * η > 0`, `2 > 0`, `Real.log` applied only to `(2 : ℝ) > 0`).

### Proof Route and Lean Implementation (`Library/Hyperbolic/QuasiconvexExpContraction.lean`)
- **Witness segment and `0`-quasiconvexity (lines 38–45):** Extracts `H` from `hG.2 pa pb hpa.1 hpb.1` with `SegmentBetween H pa pb` and `∀ z ∈ H, Metric.infDist z G ≤ K`. Applies `segmentGeometry hH` to obtain compactness, endpoint membership `pa, pb ∈ H`, nonemptiness, and subsegments, establishing `IsQuasiconvex 0 H` cleanly without importing `quasiconvexThickening`.
- **Depth transfer (lines 46–50):** Uses `Metric.infDist_le_infDist_add_dist` with `hfar` and `hclose` to deduce `D - K ≤ Metric.infDist (f t) H` for all `t ∈ Icc a b`, meeting the `15 * η / 2 + C / 2 ≤ D - K` threshold of `segmentExpContraction`.
- **Two endpoint errors (lines 51–61, 65–67):** Picks nearest points `qa, qb ∈ H` of `f a, f b` via `hcompact.exists_infDist_eq_dist`. Helper `hproj` invokes `(projectionBounds hδ hconv hq hq).1 p hpH` (at `K = 0`, giving `dist x q + dist q p ≤ dist x p + 4 * δ`) together with `dist x p = infDist x G ≤ infDist q G + dist x q ≤ K + dist x q` and `δ < η` to obtain `dist pa qa ≤ K + 4 * η` and `dist qb pb ≤ K + 4 * η`.
- **Final bound (lines 62–68):** Applies `segmentExpContraction` on `H` at depth `D - K` with projections `qa, qb`, then combines with the two endpoint errors via `dist_triangle4 pa qa qb pb` to place `2 * K + 8 * η` outside the `max`.
- **Frozen inputs used:** `segmentExpContraction`, `projectionBounds`, `segmentGeometry`, and `SegmentBetween`, all matching `proof_inputs` and their exact frozen statements.

## What Was Not Checked

- No full `lake build` or remote milestone verification (`remote_verify.py`) was run; per-file mechanical integration, lint, fingerprint, and hole checks were reused from the committed scoped manifests after verifying matching candidate hashes and running fresh `#print axioms` checks.
- Upstream AFP GitHub mirror was not fetched over the network; source correspondence was checked directly against the local project snapshot `.lake/logs/lead8-Morse_Gromov_Theorem.thy`.
