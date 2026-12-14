# Independent Expansion Review: currents orientation-cover batch (`GE-S4-density`, `GE-S4-pair`)

## Reviewer Provenance

- **Role / Stage:** independent `reviewer`, stage `expansion`
- **Package:** `currents`
- **Agent / Model / Effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task:** `task_2b2ccce097cc`
- **Dispatch:** `ctx_2a5b18e63140`
- **Terminal / Session handle:** `structworker_35b9f607-91e8-412e-a3f9-e971ca90a051`
- **Orca session ID:** `orca_session_id:9e4e6b68-5b75-427b-9e37-817231539b39`
- **Independence:** Fresh review session; authored no code, blueprint text, or drafts in `currents`.
- **Date:** `2026-12-14`

## Verdicts

| Node | Declaration | Proof Layout | Verdict |
| --- | --- | --- | --- |
| `GE-S4-density` | `GrassmannianYangyang.orientationCoverCurveDensity` | `ok` | **PASS** |
| `GE-S4-pair` | `GrassmannianYangyang.orientationCoverIntersection` | `ok` | **FAIL** |

## Reviewed Candidate and Checked Receipts

- **Candidate commit:** `19be43b21a94b76b6e665351a53410710a03ae9b` (`Accept GE-S4-local after its acceptance review (ctx_ce0f7e7033b1, campaign/reviews/lead-3-local-lift-acceptance.md)`).
- **Working-tree verification:** `git diff 19be43b21a94b76b6e665351a53410710a03ae9b -- blueprint/nodes/GE-S4-density.md blueprint/nodes/GE-S4-pair.md` returned empty (working tree matched candidate blobs prior to appending the Review log lines).
- **Proof-layout check:** `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S4-density GE-S4-pair` exited `0`:
  - `ok GE-S4-density: Proof layout as the sketch gate requires`
  - `ok GE-S4-pair: Proof layout as the sketch gate requires`
- **Frozen statement inspection:** Ran `check_blueprint.py --root ../blueprint --no-build --review <ID>` from `formalization_Yangyang` for `GE-S4-density`, `GE-S4-pair`, `GE-S4-axes`, and `GE-S4-domain` (all exited `0`, `[statement checked]`), and read the frozen Lean definitions `GeodesicCurrent.lean`, `ClosedCurveCurrent.lean`, `CurrentIntersection.lean`, and `OrientationCover.lean`.

Committed blob hashes at `19be43b21a94b76b6e665351a53410710a03ae9b` (computed by `campaign_ops.py receipt-hashes --commit 19be43b21a94b76b6e665351a53410710a03ae9b ...`):

- `52cb9b66b73b751ccd7992822bfb17b53ca576d86029adeb378414866e67ebbc` — `blueprint/nodes/GE-S4-density.md`
- `f06b9e42eb74f5fa04539d975a7eeadee9a16a3107ec86dad4e5d6214ec45197` — `blueprint/nodes/GE-S4-pair.md`
- `e6519873517f4a536ecc764b45a2ca7bed1d33e23b5614c0d0ad4724888bbb68` — `blueprint/nodes/GE-S4-axes.md`
- `d4e0b64ee142c4d8c667244181765d6358e3d0a86c75bd17d0e29a855fd97b3b` — `blueprint/nodes/GE-S4-domain.md`
- `f9b145c855a944f2e396f9aff598bf5a4dce8a49121b331e4aaebfbd7816940e` — `blueprint/nodes/GE-S4-Bonahon.md`
- `31bafdfa95b602bb35b20ec90da0672c448522720fba6c236cbea1b39be30228` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverCurveDensity.lean`
- `207d4b9e4971d26f77e7fc225f8b8e0fc533869cfd0d35e91cc17959798eb5e9` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverIntersection.lean`
- `9c16953cade7955410ea865e00d9bb5b7ef62f1eb4b203ff91c2dd9d3c65ba44` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverAxisCounting.lean`
- `b4c6dad2e7fd32503695a6e1a5c112f9c2e05a8a20b389c5b05a49f94c22ff1b` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean`

Source file hash (`shasum -a 256`):

- `d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8` — `paper/sections/04-currents.tex` (reviewed lines 31–57).

## Finding-by-Finding Analysis

### 1. `GE-S4-density` (`GrassmannianYangyang.orientationCoverCurveDensity`) — **PASS**

- **Source correspondence (`paper/sections/04-currents.tex:31–52`):** All three steps faithfully expand the source argument (upstairs single-curve density via Bonahon Prop. 4.4, sequential extraction in the vague topology on `E`, symmetrization `(w_n/2)(ĉ_n + τ_* ĉ_n) → Jα`, and projection `Jc_n = ĉ_n + τ_* ĉ_n` via `GE-S4-axes`). No reuse-map citations appear (`ml: []`).
- **Step 1 (oriented-cover interpretation on `E`):**
  - The frozen statement `orientationCoverCurveDensity` explicitly includes `[SecondCountableTopology Cover]` and `[ConnectedSpace Cover]`, plus `letI : MeasurableSpace Cover := borel Cover` and `letI : BorelSpace Cover := ⟨rfl⟩`, matching the connected closed oriented hyperbolic surface hypothesis of `GE-S4-Bonahon`.
  - Restricting `α : (geodesicCurrents action).1` to `upstairs := action.comp j` retains the exact same Radon measure `α.val` on `E`.
  - The transverse-chart / partition-of-unity correspondence matches the conventions of `GE-S4-Bonahon` and the frozen definitions `geodesicCurrents` and `closedCurveCurrent`.
- **Step 2 (sequential vague approximation):**
  - `E` is an open subset of the compact image of `S¹ × S¹` in `ℂ × ℂ` under `(a, b) ↦ (a + b, a * b)`, hence locally compact, Hausdorff, and second-countable, admitting a compact exhaustion `K_m` with `K_m ⊆ interior K_{m+1}` and compactly supported continuous cutoffs `χ_m = 1` on `K_m`.
  - Uniform separability of compactly supported continuous tests supported in each `K_m`, combined with uniform compact-set mass bounds from the cutoffs, rigorously extracts a sequence `(w_n, γ_n, up_n)` with `w_n > 0`, `(closedCurveCurrent hhat x upstreamBoundary).1 (γ_n) (up_n)`, and `Tendsto (fun n ↦ ENNReal.ofReal (w_n) • up_n) atTop (𝓝 α.val)` in `(geodesicCurrents action).2 = TopologicalSpace.induced (fun μ (f : E →C_c ℝ) ↦ ∫ x, f x ∂μ) inferInstance` without assuming metrizability of the current cone.
- **Step 3 (symmetrization and projection via `GE-S4-axes`):**
  - **Exact frozen-input match:** `GrassmannianYangyang.orientationCoverAxisCounting` (`GE-S4-axes`) has the exact same typeclasses, binders, `let`-bindings, and hypotheses as `orientationCoverCurveDensity`. Applying it at each `n` to `γ n` and `up n` directly yields `down n : Measure E` satisfying `(closedCurveCurrent h o boundary).1 (j (γ n)) (down n)` and `down n = up n + (up n).map (action b)`.
  - Since `action b : E ≃ₜ E` is a homeomorphism, `f ∘ action b ∈ C_c(E)` for every `f ∈ C_c(E)`, so `(ENNReal.ofReal (w n) • up n).map (action b) → α.val.map (action b) = α.val` vaguely, and averaging with `ENNReal.ofReal (w n / 2) • down n = ENNReal.ofReal (1 / 2) • (μ_n + μ_n.map (action b))` converges vaguely to `α.val`.
- **Non-blocking sketch notes:**
  - In Step 2, specify `0 ≤ χ_m` for the cutoffs and `1 / (n + 1)` when indexing `n : ℕ` from `0`.
  - In Step 3, applying `MeasureTheory.integral_add_measure` to `μ_n` and `μ_n.map (action b)` uses `IsFiniteMeasureOnCompacts` for `up n` (available because `up n` is a closed-curve current / upstairs geodesic current).

---

### 2. `GE-S4-pair` (`GrassmannianYangyang.orientationCoverIntersection`) — **FAIL**

While the proof layout passes `--proof-layout` and the high-level mathematical outline matches `paper/sections/04-currents.tex:52–57` (with no reuse-map citations, `ml: []`), the expansion fails the frozen-input correspondence and sketch-readiness requirements on three substantive points:

1. **Uncovered citations to `GE-S4-domain` (`GrassmannianYangyang.intersectionFundamentalDomain`) [FAIL]:**
   - The frozen statement of `GE-S4-domain` (`IntersectionFundamentalDomain.lean:63–66`) states **only**:
     `Nonempty Domain ∧ ∀ (α β : (geodesicCurrents action).1) (D₁ D₂ : Domain), (currentIntersection action).2 D₁ α β ≠ ⊤ ∧ (currentIntersection action).2 D₁ α β = (currentIntersection action).2 D₂ α β`
     for the *downstairs* group `FundamentalGroup M o` acting via `action`.
   - **Freeness not exported or proved:** Step 2 states *"The two translates `D` and `bD` are disjoint because the action on ordered linked pairs is free"* and uses freeness to show `D ∪ bD` meets each `H`-orbit uniquely (if `z₁ ∈ D` and `b • w₂ ∈ bD` lie in the same `H`-orbit, uniqueness in `D` yields `(b⁻¹ h) • z₁ = z₁`, which requires freeness to rule out). Freeness of the diagonal action on `linked` is an internal step of `GE-S4-domain`'s provider, **not** part of `GE-S4-domain`'s frozen statement, and Step 2 supplies no proof or reduction for it.
   - **Unique crossing not exported:** Step 1 cites `GE-S4-domain` for the unique hyperbolic crossing point (*"At an ordered linked pair the two auxiliary lines have a unique crossing and two distinct tangent directions, as in GE-S4-domain"*), which is likewise internal to `GE-S4-domain`'s provider rather than its frozen statement.
   - **Upstairs transversal independence is a neighbouring case without a supplied reduction:** Steps 1 and 2 invoke `GE-S4-domain` for *upstairs* transversal independence (*"use the comparison of fundamental domains in GE-S4-domain"*; *"Independence of the upstairs transversal then gives the same equality for the supplied upstairs domain"*), i.e., for `upstairs := action.comp j` on `UpstairsDomain`, not `action` on `Domain`. Neither step supplies the reduction to apply `intersectionFundamentalDomain` to `(Cover, hhat, x)` (which requires constructing `e_hat : UniversalCover x ≃ₜ disk` satisfying the Poincaré distance formula for `hhat.universalCover x` and compatibility with `deck.comp j`, plus the missing instances on `Cover` noted below), nor proves upstairs transversal independence directly from countability of `FundamentalGroup Cover x` and freeness of `upstairs` on `linked`.

2. **Missing derivation of `ConnectedSpace Cover` and `SecondCountableTopology Cover` (and compactness/Borel instances on `Cover`) [FAIL]:**
   - Unlike `GE-S4-density` and `GE-S4-axes`, the frozen statement `orientationCoverIntersection` (`OrientationCoverIntersection.lean:24–30`) does **not** assume `[ConnectedSpace Cover]` or `[SecondCountableTopology Cover]`.
   - Step 1 applies `GE-S4-Bonahon` (which requires a connected closed oriented hyperbolic surface) and `GE-S4-domain` upstairs to `Cover` without deriving `ConnectedSpace Cover` (provable from `b ∉ range j` and the two-sheeted covering `projection`: a disconnected 2-sheeted cover has each sheet homeomorphic to `M`, forcing `j` to be surjective) or `SecondCountableTopology Cover` / `CompactSpace Cover`.

3. **Missing verification that `bD ⊆ linked` (and index-2 / `SFinite` details in Steps 2–3) [FAIL]:**
   - To witness `D ∪ bD : UpstairsDomain`, one must show `bD ⊆ linked`, i.e., that `Prod.map (action b) (action b)` preserves the determinant-sign linking predicate in `currentIntersection`. Because `b ∉ range j` is orientation-reversing on the disk/circle, this requires verifying that `deck b` (an anti-Möbius / hyperbolic isometry of the Poincaré disk extending to `boundary b`) preserves cyclic separation (both determinants flip sign or the chord crossing is preserved). Step 2 omits this check entirely.
   - Step 2 should also explicitly record `b² ∈ range j` (index-2 normality of `H = range j`, so that `z = (b * j γ) • q ∈ D` gives `b • z = (b² * j γ) • q ∈ bD` in the `H`-orbit of `q`) and `SFinite` of `.Regular` measures on σ-compact `E` for `Measure.map_prod_map`.
   - In Step 3, when transferring bilinearity from upstairs via `J`, note explicitly that `Downstairs` is closed under `+` and `(r : ℝ≥0∞) •` for `r : ℝ≥0` (preserving `.Regular` and `action`-invariance), or alternatively note that bilinearity of `(α.val.prod β.val) D.val` follows directly from `Measure.add_prod`, `Measure.prod_add`, `Measure.smul_prod`, `Measure.prod_smul` using `SFinite`.

### Required Revisions for `GE-S4-pair`

1. In Step 1, derive `ConnectedSpace Cover` (from `b ∉ range j` and the 2-sheeted covering `GE-D2-cover`), `CompactSpace Cover`, and `SecondCountableTopology Cover`, and either construct the lifted universal-cover isometry `UniversalCover x ≃ₜ disk` needed to apply `GE-S4-domain` upstairs or prove upstairs transversal independence directly from countability of `FundamentalGroup Cover x` (via injectivity of `j`) and freeness of `upstairs` on `linked`.
2. In Steps 1–2, supply (or cite a frozen helper exporting) the proofs of: (a) freeness of the diagonal `action` on `linked` (via the unique crossing point in Klein/Poincaré coordinates and freeness of the deck action on `UniversalCover o`), and (b) `action b`-invariance of `linked` (so `bD ⊆ linked`).
3. In Step 2, include `b² ∈ range j` for the `H`-orbit representative in `bD` and `SFinite` for `Measure.map_prod_map`; in Step 3, state closure of `Downstairs` under `+` and `(r : ℝ≥0∞) •` (or use `Measure.add_prod` / `Measure.smul_prod` directly).

## What Was Not Checked

- **External stub `GE-S4-Bonahon`:** `GE-S4-Bonahon` is currently `status: statement-specified` (`external: true`) with no frozen Lean declaration yet; therefore exact Lean signature matching against `GE-S4-Bonahon` could not be checked and will need verification once `GE-S4-Bonahon` is frozen.
- **No Lake build or proof compilation:** No `lake build`, sketch compilation, or provider proof experiments were run (out of scope for expansion review).
- **No `check-names` run on external reports:** Neither `GE-S4-density.md` nor `GE-S4-pair.md` cites external review reports or evidence packets in its Proof section.
