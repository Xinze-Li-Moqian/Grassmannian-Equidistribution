# Independent Statement Review: currents orientation-cover batch (`GE-S4-pair`, `GE-S4-axes`, `GE-S4-density`)

## Reviewer Provenance

- **Role / Stage:** independent `reviewer`, stage `statement`
- **Package:** `currents`
- **Agent / Model / Effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task:** `task_c1be8f148bbe`
- **Dispatch:** `ctx_cbc90a4da3ad`
- **Terminal / Session handle:** `structworker_19635892-b9a9-4f68-893f-aa02842630ee`
- **Orca session ID:** `orca_session_id:24fbed35-3ae7-43d7-992e-512da6714006`
- **Independence:** Fresh review session; authored no code, blueprint text, or drafts in `currents`.
- **Date:** `2026-12-13`

## Verdicts

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-S4-pair` | `GrassmannianYangyang.orientationCoverIntersection` | **PASS** |
| `GE-S4-axes` | `GrassmannianYangyang.orientationCoverAxisCounting` | **PASS** |
| `GE-S4-density` | `GrassmannianYangyang.orientationCoverCurveDensity` | **PASS** |

## Reviewed Candidate and Checked Receipts

- **Candidate commit:** `1999b23ec2ab0d41d0f8fd70613def2e59ac605a` (`GE-S4-pair, axes, density statement_inputs (a95, currents msg_f936ddcc7d64)`), verified zero diff against working tree for all six target node/Lean files via `git diff 1999b23ec2ab0d41d0f8fd70613def2e59ac605a -- ...`.
- **Main HEAD at review time:** `890720d91231dfcb3964c52c1ec96e9a142f782e`.

Committed blob hashes (computed by `campaign_ops.py receipt-hashes --commit 1999b23ec2ab0d41d0f8fd70613def2e59ac605a ...`):

- `82527a015ae2eb77c5ac0f4c59f1fe9c4d154afbda95b8f1ceabad0020370635` — `blueprint/nodes/GE-S4-pair.md`
- `1f2e61b43279adbb1dffb1e562876e2d00c7066aa5120c9c6ec53a40d07aab80` — `blueprint/nodes/GE-S4-axes.md`
- `16e32f1ebcd46f05bcf8dc544f7670a1dccf848005181a70696ef0515262f840` — `blueprint/nodes/GE-S4-density.md`
- `207d4b9e4971d26f77e7fc225f8b8e0fc533869cfd0d35e91cc17959798eb5e9` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverIntersection.lean`
- `41bbcecd5b2dbf96151be091d3df0c685677d9c0256ea9d15e253a41074108f3` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverAxisCounting.lean`
- `31bafdfa95b602bb35b20ec90da0672c448522720fba6c236cbea1b39be30228` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverCurveDensity.lean`

Saved elaborated statement prints (re-verified via `check_blueprint.py --check-print` on disk; no Lake build executed):

- `OK formalization_Yangyang/.lake/logs/currents-GE-S4-pair-review.log`: 29740 bytes uncompressed, sha256 `d306a6e4bb4c70cdd10a92f7f50c2269253b36e1430212624b98c36f5a9501ff`; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors (matches `currents-GE-S4-pair-print-check.log`, sha256 `7750e6fb1a4738e7bd2eee0821d9f37d16a83a9be2aceadb84919c5f0a812b9f`).
- `OK formalization_Yangyang/.lake/logs/currents-GE-S4-axes-review.log`: 17205 bytes uncompressed, sha256 `0849bd5c1ffbd433c25e133069ffeb280ec80297819a5c39e82f9514190939c3`; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors (matches `currents-GE-S4-axes-print-check.log`, sha256 `049e0905d69e5967353e1039fe9cc9626da378c2454f80c11b3f082ac59cf9fa`).
- `OK formalization_Yangyang/.lake/logs/currents-GE-S4-density-review.log`: 13090 bytes uncompressed, sha256 `5ec81fd272bebdbeb188eb8c73b083cc6929a48e991c5eaf413c109779d25e82`; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors (matches `currents-GE-S4-density-print-check.log`, sha256 `3ffd984fe9125d28035060204be2dd9a61ea920067a01d36b2edcca0ffa6e742`).

Source file hash (`shasum -a 256`):

- `d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8` — `paper/sections/04-currents.tex` (reviewed lines 31–57).

## Shared Mathematical Structure Across All Three Statements

All three declarations model the nonorientable orientation-cover descent in `paper/sections/04-currents.tex:31–57`:

1. **Induced based fundamental-group map:** Each statement fixes `x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M`, sets `projection := (orientationCover h).1`, `o := projection x`, and `j := FundamentalGroup.map projection x : FundamentalGroup Cover x →* FundamentalGroup M o`. Since `projection` is the frozen two-sheeted orientation covering map (`GE-D2-cover`), `j` is the canonical injective homomorphism `p_* : π_1(\widehat M, x) → π_1(M, o)`.
2. **Index-two cut:** Each statement quantifies over a deck element `b : FundamentalGroup M o` with `b ∉ range j` and `∀ a : FundamentalGroup M o, a ∈ range j ∨ ∃ γ : FundamentalGroup Cover x, a = b * j γ`. Because `range j` is a subgroup of `FundamentalGroup M o`, these two conditions characterize `range j` as an index-two (hence automatically normal) subgroup with coset representative `b` (a lift of the deck involution `τ` to the universal cover). Quantifying over every such `b` also captures independence of the choice of lift of `τ` (`paper/sections/04-currents.tex:41–42`).
3. **Common endpoint carrier and auxiliary hyperbolic disk:** All three statements use the exact same endpoint-pair carrier `E := {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}` (Vieta coordinates for `(∂∞M̃)² \ Δ / swap`), the Poincaré disk distance identity on `UniversalCover o ≃ₜ disk` (which forces `h` to have constant curvature `-1` and `χ(M) < 0`), and compatible homomorphisms `deck`, `boundary`, `action`, restricting upstairs via `upstairs := action.comp j` (or `upstreamBoundary := boundary.comp j`).
4. **Partial-operation warnings in saved prints:**
   - Division-by-zero (`x / 0 = 0`) and `Real.sqrt` (`√x = 0 for x < 0`): occur only in `‖z - w‖ / √((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))` where `z, w ∈ Metric.ball 0 1`, so `1 - ‖z‖ ^ 2 > 0` and `1 - ‖w‖ ^ 2 > 0`; no division by zero or negative radicand occurs.
   - Zero-inverse (`0⁻¹ = 0`, in `GE-S4-axes`): triggered by `(j γ)⁻¹`, which is group inversion in `FundamentalGroup M o`, not division-with-zero-inverse.

## Finding-by-Finding Comparison

### 1. `GE-S4-pair` (`GrassmannianYangyang.orientationCoverIntersection`) — **PASS**

- **Source & Statement alignment (`paper/sections/04-currents.tex:52–57`, `eq:double-intersection`):**
  - `J : Downstairs → (geodesicCurrents upstairs).1` is defined by `⟨α.val, α.property.1, fun γ ↦ α.property.2 (j γ)⟩`, retaining the exact same Radon measure `α.val` on `E` and restricting invariance along `j`.
  - `(currentIntersection upstairs).2 Dhat (J α) (J β) = 2 * pairing α β` faithfully states `i_{\widehat M}(Jα, Jβ) = 2 i_M(α, β)` for arbitrary Borel fundamental domains `D` downstairs and `Dhat` upstairs (ordered linked pairs, matching `GE-D4-intersection` and `GE-S4-domain`).
  - Finiteness (`pairing α β ≠ ⊤`) and symmetry (`pairing α β = pairing β α`) are stated explicitly for all `α β : Downstairs`.
  - Joint continuity (`Continuous (fun q : Downstairs × Downstairs ↦ pairing q.1 q.2)`) uses the subspace topology on `Downstairs` induced by the frozen vague topology `(geodesicCurrents action).2` and the order topology on `ℝ≥0∞`; together with `pairing α β ≠ ⊤`, this yields joint continuity of the real-valued pairing needed by consumer `GE-S5-current`.
  - Bilinearity over nonnegative real scalars `r : ℝ≥0` is stated cleanly in both arguments on the underlying product measures evaluated at `D.val`.
- **Non-blocking note:** Unlike `GE-S4-axes` and `GE-S4-density`, `GE-S4-pair` does not assume `[ConnectedSpace Cover]` or `[SecondCountableTopology Cover]` as typeclass hypotheses; this makes the statement slightly more general and remains provable because `b ∉ range j` implies nonorientability (hence `ConnectedSpace Cover`) and `CompactSpace M` implies `SecondCountableTopology Cover`.
- **Module & interface check:** Single stub `by sorry`, explicit binder types, imports restricted to Mathlib/TauCeti and `statement_inputs` frozen modules.

### 2. `GE-S4-axes` (`GrassmannianYangyang.orientationCoverAxisCounting`) — **PASS**

- **Source & Statement alignment (`paper/sections/04-currents.tex:31–51`):**
  - Given `γ : FundamentalGroup Cover x` and an upstairs closed-curve current `(closedCurveCurrent hhat x upstreamBoundary).1 γ up`, the theorem produces a downstairs closed-curve current `down` for `j γ` satisfying `down = up + up.map (action b)` (i.e. `Jc = ĉ + τ_*ĉ` on the common carrier `E`, for any lift `b ∉ range j` of `τ`).
  - The cyclic stabilizer and axis-counting conclusions match `paper/sections/04-currents.tex:43–51`:
    - `root ≠ 1`, `0 < m`, `root ^ m = j γ ∨ root ^ m = (j γ)⁻¹`;
    - `∀ δ : FundamentalGroup M o, action δ z = z ↔ ∃ n : ℤ, root ^ n = δ` (exact cyclic stabilizer of the axis `z ∈ E` in `π_1(M, o)`, uniquely identifying `z` as the axis of `j γ`);
    - Two-sided case (`root ∈ range j`): `Disjoint orbit (action b '' orbit)`, where `orbit := range fun η ↦ action (j η) z`, so the downstairs axis orbit splits into two disjoint upstairs orbits;
    - One-sided case (`root ∉ range j`): `Even m ∧ up.map (action b) = up`, capturing both the even traversal multiplicity of a closed lift of a one-sided primitive and equality of the two summands `up` and `τ_* up` (which also forces `action b '' orbit = orbit`, a single orbit).
  - Local `letI : MeasurableSpace Cover := borel Cover` and `letI : BorelSpace Cover := ⟨rfl⟩` match the orientation-cover Borel instances (`GE-D2-cover`) and supply the instances required by `closedCurveCurrent hhat x upstreamBoundary`.
- **Module & interface check:** Single stub `by sorry`, explicit binder types, imports restricted to Mathlib/TauCeti and `statement_inputs` frozen modules.

### 3. `GE-S4-density` (`GrassmannianYangyang.orientationCoverCurveDensity`) — **PASS**

- **Source & Statement alignment (`paper/sections/04-currents.tex:31–52`, `Unlabelled-P4-37`):**
  - For every downstairs current `α : (geodesicCurrents action).1`, the theorem yields sequences `w : ℕ → ℝ`, `γ : ℕ → FundamentalGroup Cover x`, and `up down : ℕ → Measure E` such that:
    - `∀ n, 0 < w n` (positive weights);
    - `∀ n, (closedCurveCurrent hhat x upstreamBoundary).1 (γ n) (up n)` and `Tendsto (fun n ↦ ENNReal.ofReal (w n) • up n) atTop (𝓝 α.val)` (upstairs single-curve approximation `w_n ĉ_n → Jα`);
    - `∀ n, (closedCurveCurrent h o boundary).1 (j (γ n)) (down n)` and `∀ n, down n = up n + (up n).map (action b)` (projected individual closed curves downstairs);
    - `Tendsto (fun n ↦ ENNReal.ofReal (w n / 2) • down n) atTop (𝓝 α.val)` (downstairs single-curve approximation `(w_n / 2) c_n → α`).
  - Both limits use the frozen vague topology `(geodesicCurrents action).2` on `Measure E`, which is independent of the group action and identical upstairs and downstairs.
  - Matches consumer `GE-S5-current` (`FixedCurveCurrentSequence.lean`) for the nonorientable branch (positive weights `w n / 2`, nontrivial individual classes `j (γ n)`, and vague convergence on `Measure E`).
- **Module & interface check:** Single stub `by sorry`, explicit binder types, imports restricted to Mathlib/TauCeti and `statement_inputs` frozen modules.

## What Was Not Checked

- No Lake build or Lean compilation was executed (per task instructions, using the saved `-review.log` and `-print-check.log` artifacts, with `--check-print` re-verified on disk).
- No proofs, sketches, provider implementations, or axiom closures were reviewed (out of scope for `statement` review; all three declarations are `by sorry` stubs).
- No independent check of `GE-S4-Bonahon` (external stub) or downstream proof files was performed beyond checking statement-level compatibility with consumer `GE-S5-current`.
