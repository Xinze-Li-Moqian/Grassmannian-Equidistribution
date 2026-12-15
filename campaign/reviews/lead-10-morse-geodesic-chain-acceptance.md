# Acceptance Review: `GE-X-morse-PotentialGain`, `GE-X-morse-ForwardTracking`, `GE-X-morse-ContinuousTracking`, and `GE-X-morse-GeodesicTracking`

## Provenance and Scope

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`, effort `default`), role `reviewer`, stage `acceptance`
- **Review Task / Dispatch:** `task_8ae191a12708` / `ctx_ed832426b875`
- **Orca session / terminal handle:** `orca_session_id:e1a91444-8c7f-4cdc-ad17-ea3f247f1989` / `structworker_3f5c747d-acb5-4119-850f-1e6e5c5c7597`
- **Assigning lead:** Lead 10, continuation Task `task_005c2ad35f93`, Dispatch `ctx_92c4adedebae`
- **Independent copy recipient:** paper coordinator Run `run:run_cef001381d97`
- **Independence:** Fresh review session; authored nothing in package `literature` or any of the four target nodes.
- **Review date:** 2026-12-14
- **Candidate commit:** `f043798081c7750a917d5daaf5430ab75cd6df54` (on `formalize-thm11`; verified zero diff between `f043798081c7750a917d5daaf5430ab75cd6df54` and the current working tree on all four target node files, eight frozen/provider Lean files, and four scoped integration manifests).
- **Scope note:** Reviews only the four individual nodes below at the immutable candidate; root acceptance (`GE-X-morseTracking`) is outside this review. Per the Task instructions, canonical review log edits and status updates in `blueprint/nodes/` are left to the coordinator.

## Summary Verdicts

| Node ID | Frozen Declaration | Fingerprint | Conditional On | Verdict |
| --- | --- | --- | --- | --- |
| `GE-X-morse-PotentialGain` | `GrassmannianYangyang.Hyperbolic.morsePotentialGain` | `n1:000000009d4bc2bd` | none (unconditional) | **PASS** |
| `GE-X-morse-ForwardTracking` | `GrassmannianYangyang.Hyperbolic.continuousForwardTracking` | `n1:00000000a79ff3b7` | none (unconditional) | **PASS** |
| `GE-X-morse-ContinuousTracking` | `GrassmannianYangyang.Hyperbolic.continuousMorseTracking` | `n1:00000000456fc246` | none (unconditional) | **PASS** |
| `GE-X-morse-GeodesicTracking` | `GrassmannianYangyang.Hyperbolic.geodesicMorseTracking` | `n1:000000004b6a39c8` | none (unconditional) | **PASS** |

All four nodes **PASS** independent acceptance review unconditionally.

Recommended canonical review log lines (for coordinator publication):
- `blueprint/nodes/GE-X-morse-PotentialGain.md`:
  `- 2026-12-14 | reviewer: ctx_ed832426b875 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-geodesic-chain-acceptance.md`
- `blueprint/nodes/GE-X-morse-ForwardTracking.md`:
  `- 2026-12-14 | reviewer: ctx_ed832426b875 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-geodesic-chain-acceptance.md`
- `blueprint/nodes/GE-X-morse-ContinuousTracking.md`:
  `- 2026-12-14 | reviewer: ctx_ed832426b875 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-geodesic-chain-acceptance.md`
- `blueprint/nodes/GE-X-morse-GeodesicTracking.md`:
  `- 2026-12-14 | reviewer: ctx_ed832426b875 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-geodesic-chain-acceptance.md`

## Reviewed Candidate Hashes

Computed by `campaign_ops.py receipt-hashes --commit f043798081c7750a917d5daaf5430ab75cd6df54 ...`:

```text
commit f043798081c7750a917d5daaf5430ab75cd6df54
sha256 115a86f6312777ce60ef966835d372f51d521d695cf7b45e07276dfe8734903b  blueprint/nodes/GE-X-morse-PotentialGain.md
sha256 1f2195406ffc808098ca7748cb5309c80adcf92ce47366e9cb5edc9699524955  blueprint/nodes/GE-X-morse-ForwardTracking.md
sha256 225bd9e056dbc720b7842d041241f721e7d0e14cc929fbe650cf7ac02fb75d2c  blueprint/nodes/GE-X-morse-ContinuousTracking.md
sha256 0d98ace1879b0a026a58498d6b7b311ffa89c66f8fde92227cd2fcac5b05aa2a  blueprint/nodes/GE-X-morse-GeodesicTracking.md
sha256 93663babad39b5f2b54f330856b327b18be8c9444f4f6adbe3c9f354f89df4ce  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/PotentialGain.lean
sha256 58add8eae3613be14ebd99289f35e8085382b329f3d8115ce0e9b0ae717cf28d  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/PotentialGain.lean
sha256 68c87dcb95a5524039deb1658d72b3b7431314de1d81ae579f521eb88f45632e  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ForwardTracking.lean
sha256 848a9b68cadcf631b4980a1fc9621ff7796522297560baab3e99480bf77981a5  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ForwardTracking.lean
sha256 a27d3b0490301913670344450136ea5635fe8d52f3866868cacef755fa9232b6  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ContinuousTracking.lean
sha256 0db52ba92af876b0042cd9b9ae9d3318547f30496d1df524f11456b375766910  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ContinuousTracking.lean
sha256 810f2de4fe8fe121376c13cc985978f0a895cac7526fe5f26b09e7ec40b9ca2f  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/GeodesicTracking.lean
sha256 3524edec1769d4e8461acb801679ccf74e154476b822a2317382b547606bf908  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/GeodesicTracking.lean
sha256 a4cde48f4bacc568cf6131015304fe29562a793065042f077e13c684c43d6eec  campaign/reviews/literature-integration-GE-X-morse-PotentialGain.json
sha256 b43f18aa6df73b6c22ad286a5855f3bdbad6ad36a932974037e8b8caf9086c6d  campaign/reviews/literature-integration-GE-X-morse-ForwardTracking.json
sha256 32a68dea1914c4e336ae5310bbee0db33631f58f243134d46ff807ee620c8193  campaign/reviews/literature-integration-GE-X-morse-ContinuousTracking.json
sha256 7fee4b0995e07ba1743a5f64c6b22a1fdb37c0a326c90dde10e7869b2d68e073  campaign/reviews/literature-integration-GE-X-morse-GeodesicTracking.json
```

All twelve node and Lean file hashes match the `file-hashes` entries recorded inside the four committed scoped integration manifests.

## Mechanical and History Verification

1. **Scoped integration manifests (reused committed evidence):**
   - `campaign/reviews/literature-integration-GE-X-morse-PotentialGain.json` (at `f1b4037fa7c122862ece8a29638d46d8e67bbe09`): `verdict: PASS`, `conditional_on: {}`, `lean: proved`, fingerprint `n1:000000009d4bc2bd` (recorded = live), `holes: PASS`, `joint-import: PASS`, `quality: PASS` (log `formalization_Yangyang/.lake/logs/integration-literature/20261215T042234Z/quality.out`).
   - `campaign/reviews/literature-integration-GE-X-morse-ForwardTracking.json` (at `6247c29149e1e0142fca0fca560d11061ba3ce0a`): `verdict: PASS`, `conditional_on: {}`, `lean: proved`, fingerprint `n1:00000000a79ff3b7` (recorded = live), `holes: PASS`, `joint-import: PASS`, `quality: PASS` (log `formalization_Yangyang/.lake/logs/integration-literature/20261215T042321Z/quality.out`).
   - `campaign/reviews/literature-integration-GE-X-morse-ContinuousTracking.json` (at `e89f0288e3f2218589e457959854e589157d7239`): `verdict: PASS`, `conditional_on: {}`, `lean: proved`, fingerprint `n1:00000000456fc246` (recorded = live), `holes: PASS`, `joint-import: PASS`, `quality: PASS` (log `formalization_Yangyang/.lake/logs/integration-literature/20261215T042407Z/quality.out`).
   - `campaign/reviews/literature-integration-GE-X-morse-GeodesicTracking.json` (at `caf23daefe78fdf558f40babec85dbdfd4feefae`): `verdict: PASS`, `conditional_on: {}`, `lean: proved`, fingerprint `n1:000000004b6a39c8` (recorded = live), `holes: PASS`, `joint-import: PASS`, `quality: PASS` (log `formalization_Yangyang/.lake/logs/integration-literature/20261215T042503Z/quality.out`).
2. **Standard-only axioms check (executed directly via `lake env lean --stdin` from `formalization_Yangyang/` after waiting until active Lean/Lake process count `< 2`):**
   - `'GrassmannianYangyang.Hyperbolic.morsePotentialGain' depends on axioms: [propext, Classical.choice, Quot.sound]`
   - `'GrassmannianYangyang.Hyperbolic.continuousForwardTracking' depends on axioms: [propext, Classical.choice, Quot.sound]`
   - `'GrassmannianYangyang.Hyperbolic.continuousMorseTracking' depends on axioms: [propext, Classical.choice, Quot.sound]`
   - `'GrassmannianYangyang.Hyperbolic.geodesicMorseTracking' depends on axioms: [propext, Classical.choice, Quot.sound]`
   - Zero `sorryAx` and zero custom axioms on all four declarations.
3. **Provider and freeze chronology (`git log --oneline --stat f043798081c7750a917d5daaf5430ab75cd6df54`):**
   - `GE-X-morse-PotentialGain`: statement review `f61a71396` (`ctx_d33e312eda1e`) -> freeze `5729f1337` -> expansion `09fc58501` -> expansion review `22e894e0c` (`ctx_fa5506dea4e3`) -> provider added `5e519a828` -> sketch registered `d4886a05b` -> linked/formalized `f1b4037fa`.
   - `GE-X-morse-ForwardTracking`: statement review `0681feb39` (`ctx_a7e4307ee4ca`) -> freeze `abe62537f` -> expansion `09fc58501` -> expansion review `22e894e0c` (`ctx_fa5506dea4e3`) -> provider added `70a4ff5ea` -> sketch registered `db8ebc406` -> linked/formalized `6247c2914`.
   - `GE-X-morse-ContinuousTracking`: statement review `0681feb39` (`ctx_a7e4307ee4ca`) -> freeze `abe62537f` -> expansion `7ab7d3528` -> provider added `4d5603f8f` -> sketch registered `026e57d0f` -> linked/formalized `68af1f336`.
   - `GE-X-morse-GeodesicTracking`: statement review `0681feb39` (`ctx_a7e4307ee4ca`) -> freeze `abe62537f` -> expansion `60f18a762` -> provider added `35ffc8892` -> sketch registered `6b9c5c854` -> linked/formalized `caf23daef`.
   - No provider predates its node's freeze; every frozen module changed after freeze only in its link commit to import and delegate directly to its provider.
4. **Cited prior review reports (`check_blueprint.py --root ../blueprint --no-build --check-names`):**
   - `campaign/reviews/lead-10-morse-statements-wave3-review.md`: `OK` (`33 name(s) resolved, 0 unresolved`).
   - `campaign/reviews/lead-10-morse-statements-wave4-review.md`: `OK` (`18 name(s) resolved, 0 unresolved`).
   - `campaign/reviews/lead-10-morse-induction-expansion-review.md`: 22/23 names resolved; the single flagged token `Morse_Gromov_theorem_aux1` (line 80) is the Isabelle AFP lemma name formatted in backticks, not an unresolved Lean declaration.

---

## Node 1: `GE-X-morse-PotentialGain` — **PASS** (unconditional)

### Source Correspondence and Frozen Signature
- **AFP source:** `.lake/logs/lead8-Morse_Gromov_Theorem.thy`, `Morse_Gromov_theorem_aux1`, cases 2.1 and 2.2, local `A`/`B`/`C` (lines 1544–1924, 2295–2308).
- **Frozen signature (`Frozen/Hyperbolic/PotentialGain.lean:26–35`):** Preserves the exact frozen interface and fingerprint `n1:000000009d4bc2bd`: universe-polymorphic `{X : Type*} [MetricSpace X]`, hypotheses `ProductBound X δ`, `HasSegments X`, `δ < η`, `QuasiGeodesicOn u v L C f`, `ContinuousOn f (Icc u v)`, `MorseFrame η u l z r v f p H m`, concluding either `Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v - u)` or `∃ s t, s ∈ Icc u z ∧ t ∈ Icc z v ∧ t - s + η / (4 * L) ≤ v - u ∧ Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η ∧ morsePotential η L C (t - s) + 22 * η ≤ morsePotential η L C (v - u)`.
- **Semantic caveats:** `ProductBound` (`0 ≤ δ`) and `δ < η` give `0 < η`; `QuasiGeodesicOn` gives `1 ≤ L` (`0 < L`) and `0 ≤ C`; `Real.log` is applied only to `2 > 0`. No division-by-zero or domain distortion.

### Proof Route and Lean Implementation (`Library/Hyperbolic/PotentialGain.lean`)
- **Outer minima and near case (lines 160–181):** Minimizes the continuous map `i ↦ Metric.infDist (f i) H` on the nonempty compact intervals `Icc u l` and `Icc r v`, obtaining minimizers `x ∈ Icc u l` and `y ∈ Icc r v`. If `max (infDist (f x) H) (infDist (f y) H) ≤ 55 * η + 4 * C`, applies `morseNearCase` directly (`Or.inl`).
- **Deep case and reflection (lines 172–195):** When `55 * η + 4 * C ≤ max`, the left-dominant branch calls `orientedGain` on `[u, l]` with `y` fixed on the right. The right-dominant branch reflects via `reflectQuasi` (`i ↦ f (-i)` and `i ↦ p (-i)` on `[-v, -u]`), mapping `[-v, -r]` to `[r, v]`, `hright` to `hgap`, and `hcross` via `dist_comm`; the returned witness `t ∈ Icc (-v) (-r)` converts cleanly to `(x, -t)` with `(-x) - t = (-t) - x` and `(-u) - (-v) = v - u`, preserving orientation, span, product comparison `hprod x (-t) hx ht'`, and potential drop.
- **Cylinder separation and potential drop (`separation`, `potentialDrop`, `orientedGain`, lines 30–137):** Invokes `morseCylinderSearch` on `[u, l]` at depth `d`. Uses the lower quasi-geodesic inequality, `hdepth`, `hy`, and `hcross` to bound `(y - s) / L ≤ 4 * (2 ^ k * d) + 20 * η + C`. Verifies `C / 2 + Q ≤ (22 / 25) * (2 ^ k * d - 55 * η)` for both `k = 0` (`Q = 0`) and `k ≥ 1` (`Q = 8 * η`, `2 ^ k ≥ 2`), absorbing `exp (log 2 / 2)` and the projection/quasi-geodesic errors into `5 * η ≤ 4 * L * exp (-(459 / 50) * log 2) * h * exp (-K * w)`. Since both exponentials are `≤ 1`, obtains `η / (4 * L) ≤ h` (tighter and cleaner than AFP's numerical approximation `4 * exp (log 2 / 2) ≤ 20`). Using `1 + K * h ≤ exp (K * h)` and `M * K = (22 / 5) * (4 * L * E)` yields `morsePotential η L C (w - h) + 22 * η ≤ morsePotential η L C T`.
- **Permitted direct edges:** Imports and uses only declared statement/proof inputs (`NearCase`, `CylinderSearch`, and `Frame`/`Potential`/`Quasi`/`Hyperbolic`/`Geodesic`).

---

## Node 2: `GE-X-morse-ForwardTracking` — **PASS** (unconditional)

### Source Correspondence and Frozen Signature
- **AFP source:** `.lake/logs/lead8-Morse_Gromov_Theorem.thy`, `Morse_Gromov_theorem_aux1`, local `Main` and final `91 * delta` estimate (lines 1193–1267, 2313–2331).
- **Frozen signature (`Frozen/Hyperbolic/ForwardTracking.lean:26–31`):** Preserves the exact frozen interface and fingerprint `n1:00000000a79ff3b7`: concludes `Metric.infDist (f z) (c '' Icc 0 (dist (f a) (f b))) ≤ L ^ 2 * (11 * C / 2 + 91 * η)` for `δ < η`, `QuasiGeodesicOn a b L C f`, `ContinuousOn f (Icc a b)`, `SegmentMap c (f a) (f b)`, and `z ∈ Icc a b`.

### Proof Route and Lean Implementation (`Library/Hyperbolic/ForwardTracking.lean`)
- **Rational exponential certificate (`potentialCoefficient`, lines 31–60):** Proves `3200 * Real.exp (-(459 / 50 : ℝ) * Real.log 2) / Real.log 2 ≤ 8`, replacing Isabelle's `approximation 14` (AFP line 2328) with a self-contained rational proof: uses `Real.log_two_gt_d9` (`693 / 1000 ≤ log 2`), splits `(459 / 50) * log 2 = 9 * log 2 + (9 / 50) * log 2` (`exp (9 * log 2) = 512`), applies `Real.quadratic_le_exp_of_nonneg` at `x = 6237 / 50000 ≤ (9 / 50) * log 2`, and checks `400 ≤ (693 / 1000) * (512 * (1 + x + x ^ 2 / 2))` by `norm_num`.
- **Forward induction (`hmain`, lines 91–119):** Inducts on `n : ℕ` for `u ∈ Icc a z`, `v ∈ Icc z b`, `v - u ≤ n * q` (`q = η / (4 * L) > 0`). Base `n = 0` forces `u = z = v` and `gromovProduct (f z) (f z) (f z) = 0 ≤ 18 * η ≤ morsePotential η L C 0`. Step `succ n` handles `gromovProduct ≤ 18 * η` via `hsmall`, and otherwise restricts `QuasiGeodesicOn` and `ContinuousOn` to `Icc u v`, applies `existsMorseFrame` and `morsePotentialGain`, and closes the shortened pair `(s, t)` (`t - s ≤ n * q`) via the induction hypothesis.
- **Final `91 * η` estimate (lines 120–135):** Chooses `n ≥ (b - a) / q` via `exists_nat_ge`, bounds `M * (1 - exp (-K * (b - a))) ≤ M ≤ 8 * L ^ 2 * η`, and converts the Gromov product bound to `infDist` via `(triangleSideBounds (z := f z) hδ hc).2.1.2`, with `2 * δ < 2 * η` canceling the reserved `- 2 * η` term in `morsePotential` to produce `L ^ 2 * (11 * C / 2 + 91 * η)`.
- **Permitted direct edges:** Imports and uses only declared statement/proof inputs (`FrameExists`, `PotentialGain`, `TriangleSide`, and transitively `Frame`, `Potential`).

---

## Node 3: `GE-X-morse-ContinuousTracking` — **PASS** (unconditional)

### Source Correspondence and Frozen Signature
- **AFP source:** `.lake/logs/lead8-Morse_Gromov_Theorem.thy`, `Morse_Gromov_theorem_aux2` (lines 2345–2463). (The degenerate `b < a` case in Isabelle is excluded by `QuasiGeodesicOn`, which requires `a ≤ b`.)
- **Frozen signature (`Frozen/Hyperbolic/ContinuousTracking.lean:26–32`):** Preserves the exact frozen interface and fingerprint `n1:00000000456fc246`: concludes `Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ L ^ 2 * (11 * C / 2 + 92 * δ)`, valid at `δ = 0`.

### Proof Route and Lean Implementation (`Library/Hyperbolic/ContinuousTracking.lean`)
- **Continuous `η → δ` limit (`hnear`, lines 36–51):** Sets `D = L ^ 2 * (11 * C / 2 + 91 * δ) ≥ 0`. If `r = infDist (f t) _ > D`, chooses `η = δ + (r - D) / (182 * L ^ 2) > δ`, applies `continuousForwardTracking`, and simplifies `L ^ 2 * (11 * C / 2 + 91 * η) = (D + r) / 2 < r` for a contradiction. Works cleanly for all `δ ≥ 0`, including `δ = 0`.
- **Reverse estimate and Hausdorff assembly (lines 52–62):** Invokes `continuousReverseTracking hδ hD hf.1 hcont hc hnear` to obtain `infDist x (f '' Icc a b) ≤ D + δ` on the segment. Since `1 ≤ L ^ 2` and `0 ≤ δ`, both one-sided bounds are `≤ D + L ^ 2 * δ = L ^ 2 * (11 * C / 2 + 92 * δ)`, assembled via `Metric.hausdorffDist_le_of_infDist`.
- **Permitted direct edges:** Imports and uses only `ForwardTracking` and `ReverseTracking`.

---

## Node 4: `GE-X-morse-GeodesicTracking` — **PASS** (unconditional)

### Source Correspondence and Frozen Signature
- **AFP source:** `.lake/logs/lead8-Morse_Gromov_Theorem.thy`, `Morse_Gromov_theorem` (lines 2471–2550), matching the exact final constant `92 * L ^ 2 * (C + δ)`.
- **Frozen signature (`Frozen/Hyperbolic/GeodesicTracking.lean:26–30`):** Preserves the exact frozen interface and fingerprint `n1:000000004b6a39c8`: concludes `Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92 * L ^ 2 * (C + δ)` for an arbitrary (noncontinuous) `QuasiGeodesicOn a b L C f` and supplied `SegmentMap c (f a) (f b)`.

### Proof Route and Lean Implementation (`Library/Hyperbolic/GeodesicTracking.lean`)
- **Short branch (`dist (f a) (f b) ≤ 2 * C`, `shortEndpointTracking`, lines 21–53, 79–80):** Deduces `b - a ≤ 3 * L * C` from the lower quasi-geodesic bound at `a, b`, bounds every `dist (f t) (c 0) = dist (f t) (f a) ≤ 4 * L ^ 2 * C` and every `dist (c t) (f a) = t ≤ 2 * C ≤ 4 * L ^ 2 * C`, and applies `Metric.hausdorffDist_le_of_mem_dist` to get `4 * L ^ 2 * C ≤ 92 * L ^ 2 * (C + δ)`.
- **Interpolation branch (`2 * C < dist (f a) (f b)`, lines 81–93):** Invokes `continuousReplacement` to obtain continuous `g` on `Icc a b` with `g a = f a`, `g b = f b`, `QuasiGeodesicOn a b L (4 * C) g`, and `hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2 * C`. Applies `continuousMorseTracking` with the unchanged `SegmentMap c (g a) (g b)` to get `hausdorffDist (g '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ L ^ 2 * (22 * C + 92 * δ)`. Proves finiteness of `Metric.hausdorffEDist` between the nonempty compact image `g '' Icc a b` and the nonempty bounded segment image (`segmentImage_bounded`, lines 55–65), then applies `Metric.hausdorffDist_triangle'` to obtain `2 * C + L ^ 2 * (22 * C + 92 * δ) ≤ L ^ 2 * (24 * C + 92 * δ) ≤ 92 * L ^ 2 * (C + δ)`.
- **Permitted direct edges:** Imports and uses only `ContinuousReplacement` and `ContinuousTracking`.

## What Was Not Checked

- No full `lake build` or remote milestone verification (`remote_verify.py`) was run; per-file mechanical integration, lint, fingerprint, and hole checks were reused from the four committed scoped manifests after verifying matching candidate hashes and running fresh `#print axioms` checks.
- Upstream AFP GitHub mirror was not fetched over the network; source correspondence was checked directly against the local project snapshot `.lake/logs/lead8-Morse_Gromov_Theorem.thy`.
- Root node `GE-X-morseTracking` is outside the scope of this review.
