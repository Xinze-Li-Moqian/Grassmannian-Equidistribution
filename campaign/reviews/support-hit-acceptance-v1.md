# Support · GE-S3-hit acceptance review (v1)

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_f876e5500f5d`, Dispatch `ctx_e5da01163826`, Run `run_e20c634ce13c`, session `orca_session_id:6f1182f8-0c75-4bb5-86a7-125082c546a6`, terminal `structworker_3ed52a31-75e0-45e6-8160-dd6ab110db59`. Assigning Lead 4: Codex GPT-6.2 Sol high (Task `task_fe941e125b86`, Dispatch `ctx_58bf1285d338` in paper Run `run_cef001381d97`). Authored nothing in `support` (recorded contributors: `codex`).

## Per-node verdict

- `GE-S3-hit` (`GrassmannianYangyang.conjugateHit`): **PASS** (conditional on external stub `GE-X-morseIndex`; proved modulo cited result frozen as `by sorry`, never complete or audited while `GE-X-morseIndex` remains).

## Candidate receipt

Reviewed immutable candidate commit:
`1303e17a151aee78ebae0588ef634b50c05cf92d`

```
commit 1303e17a151aee78ebae0588ef634b50c05cf92d
sha256 770b280d0ded52c27fd9b5dc34cfbdcb8c50718937eda7f54a683f64100ca19a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateHit.lean
sha256 05e3051c88b066d5db99182bff397f673ff29f89bb315e4b7edf705be4043d09  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateHit.lean
sha256 f6bd7f9092a30bbbcc07bee861891da640f3c89a7fdbea7584cfce7bf396f88a  blueprint/nodes/GE-S3-hit.md
sha256 e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2  formalization_Yangyang/GrassmannianYangyang.lean
sha256 dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
sha256 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3  formalization_Yangyang/lakefile.toml
sha256 fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
sha256 75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3  formalization.json
sha256 14e8b7972e2dc8ed8f5b1ae88c2710da629df7359432f4278306455462b0063b  campaign/reviews/support-first-statement-v1.md
sha256 126b056663aa88749c036ee8c083e645da3cc0276291eb6142e6f355490327a9  campaign/reviews/support-hit-expansion-v1.md
sha256 f091f4607479306da791271a9cb3666821dbf8c9c0c04fe7e332cdcd2b9cd7f5  campaign/reviews/support-hit-sketch.md
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
sha256 4c98ddf6a75d63b63926f43a56547149c9d345bd581cb37511b7b2728b8a1408  formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean
sha256 5dbbdb197b89e05c2f02c1f9b1419b88cc8666a0756148f62d4b6306c924dc0b  formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean
sha256 2ea454a4748b980c4574a5f10101838c9deb7eb14461d29b45d513bb282a2be1  campaign/reviews/support-hit-integration.json
(computed by: campaign_ops.py receipt-hashes --commit 1303e17a151aee78ebae0588ef634b50c05cf92d formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateHit.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateHit.lean blueprint/nodes/GE-S3-hit.md formalization_Yangyang/GrassmannianYangyang.lean formalization_Yangyang/lean-toolchain formalization_Yangyang/lakefile.toml formalization_Yangyang/lake-manifest.json formalization.json campaign/reviews/support-first-statement-v1.md campaign/reviews/support-hit-expansion-v1.md campaign/reviews/support-hit-sketch.md paper/sections/03-conjugate-points.tex formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean campaign/reviews/support-hit-integration.json)
```

Prior to appending the acceptance Review log line, `git diff` against the candidate commit on the node, frozen, provider, and integration manifest files was empty, confirming the working-tree blobs matched the immutable candidate. All 14 blobs recorded in `campaign/reviews/support-hit-integration.json` match the candidate commit identically.

## Finding-by-finding review (`GE-S3-hit`)

### 1. Frozen statement, source fidelity, and chronology

- **Source fidelity.** `paper/sections/03-conjugate-points.tex:74-80` (proof of `cor:negative`) argues by contrapositive that if no closed orbit in the sequence meets the open conjugate-point set, then the length-weighted averages of the symmetrized orbital probabilities are supported in the closed complement, and any weak subsequential limit inherits the same support restriction. `GrassmannianYangyang.conjugateHit` (fingerprint `n1:0000000008adf1ed`) captures this exact contrapositive on an arbitrary closed connected smooth surface `M` (nonorientable allowed), with `avg` defined as the `Finset.range (n + 1)` period-weighted average of `symmetrizedOrbit (reversal g) (γ i)`, `cluster μ` as a `StrictMono` weak subsequential limit of `avg`, and hypothesis `∃ z : S, z ∈ (μ : Measure S).support ∧ HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))`, concluding `∃ n : ℕ, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point))`.
- **Freeze integrity.** Comparing the freeze commit (`0a124b57bc8b386add89e5d57400245f60af2d4a`) to the candidate commit on `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateHit.lean` shows only the two permitted linking edits: adding `import GrassmannianYangyang.Provider.Paper.ConjugateHit` and replacing `by sorry` with `Provider.conjugateHit g μ γ`. The elaborated signature and fingerprint (`n1:0000000008adf1ed`) are unchanged.
- **Chronology.** Verified via `git log --stat` through the candidate commit:
  - Statement candidate prepared at `efb52328b`
  - Independent statement review (`ctx_c12f887f4da6`, PASS) published at `1f0716c6e`
  - Node frozen at `0a124b57b`
  - Proof expansion added at `14ab8f2a5`
  - Independent expansion review (`ctx_df433d640929`, PASS) published at `4a64a74a0`
  - Provider file `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateHit.lean` first committed at `ed2a373f0` (strictly after both the freeze and expansion review)
  - Frozen declaration linked and audited `proof_inputs` (`GE-D1-region`, `GE-D2-radial`) registered at `4b50edede`
  - Scoped integration manifest recorded at `1303e17a1`

### 2. Mathematical proof and Lean implementation audit

Inspected `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateHit.lean` (105 lines total; one 7-line private helper `reflected_normal_index` and the 57-line theorem `conjugateHit`) against `blueprint/nodes/GE-S3-hit.md`, `Frozen/Paper/IndexCriterion.lean`, `Frozen/Paper/NormalIndex.lean`, `WeightedProbability.lean`, and `Orbital.lean`:

- **Subsequence-to-cluster argument (lines 62–63).** From `⟨k, hk, hlim⟩` (`StrictMono k` and `Tendsto (fun n ↦ avg (k n)) atTop (𝓝 μ)`), `hlim.mapClusterPt.of_comp hk.tendsto_atTop` cleanly produces `MapClusterPt μ atTop avg`.
- **Openness and flow invariance of `U` (lines 64–68).** Extracts `⟨hU, hflow⟩ := (GrassmannianYangyang.indexCriterion (B := B) (M := M)).2.2.1 g`, matching the third conjunct of `GE-L2.3` (`IsOpen {z : UnitSphere g | conjugate g z}` and flow invariance `conjugate g (geodesicFlow g t z) ↔ conjugate g z`).
- **Continuous separator and weighted orbital integral (lines 69–93).**
  - Uses Urysohn's lemma (`exists_continuous_zero_one_of_isClosed`) on the compact Hausdorff (hence normal) unit sphere `UnitSphere g` to obtain `f : C(UnitSphere g, ℝ)` vanishing on `Uᶜ`, equal to `1` at `z`, and valued in `[0, 1]`.
  - Proves `0 < ∫ w, f w ∂μ` via `integral_pos_iff_support_of_nonneg` and `Measure.mem_support_iff_forall` at `z ∈ supp μ`.
  - Uses weak continuity of `ν ↦ ∫ w, f w ∂ν` (`ProbabilityMeasure.continuous_iff_forall_continuous_integral` on `BoundedContinuousFunction.mkOfCompact f`) together with `hcluster.frequently` to obtain `n : ℕ` with `0 < ∫ w, f w ∂(avg n)`.
  - Argues by contrapositive (`by_contra! hav`): if neither `geodesicFlow g t (γ j).point` nor `reversal g (geodesicFlow g t (γ j).point)` ever enters `U`, then `f` vanishes identically on both trajectories, so `GrassmannianEquidistribution.integral_symmetrizedOrbit` makes every symmetrized orbital integral `0`, and `GrassmannianEquidistribution.integral_weightedProbability` makes `∫ w, f w ∂(avg n) = 0`, contradicting `hn`. This yields `j : ℕ` and `t : ℝ` with either `geodesicFlow g t (γ j).point ∈ U` or `reversal g (geodesicFlow g t (γ j).point) ∈ U`.
- **Reflection of the negative index test for a reversed traversal (lines 37–45, 96–102).**
  - Private lemma `reflected_normal_index` unfolds `normalIndex`, `reversal`, `geodesicFlow`, `baseProjection`, rewrites with `deriv_comp_neg`, `neg_sq`, `g.flow_reverse`, `g.base_reverse`, and applies `integral_neg_eq_self` on Lebesgue measure `volume` to prove `normalIndex g (reversal g z) (fun t ↦ b (-t)) = normalIndex g z b`.
  - In the reversed branch (`hreverse : reversal g w ∈ U`), `(hc.1 g (reversal g w)).mp hreverse` yields `b ∈ C_c^∞(ℝ)` with `normalIndex g (reversal g w) b < 0`. Applying `reflected_normal_index g (reversal g w) b` and `g.reverse_involutive w` gives `normalIndex g w (fun s ↦ b (-s)) < 0`. Smoothness (`hb.comp contDiff_id.neg`) and compact support (`hbs.comp_homeomorph (Homeomorph.neg ℝ)`) are preserved, so `(hc.1 g w).mpr` puts `w ∈ U`.
- **Flow invariance to the marked point (lines 95, 103).** In both branches, `(hflow (γ j).point t).mp` transfers `geodesicFlow g t (γ j).point ∈ U` to `(γ j).point ∈ U`, yielding `⟨j, ...⟩`.
- **API and code quality.** No unnecessary axioms, no `sorry`, no global instances, no linter warnings on the provider module, and clean alignment with the frozen interface and consumer `GE-C3.2`.

### 3. Audited dependencies through `GE-L2.3`, external stub `GE-X-morseIndex`, and axiom footprint

- **Audited dependencies via `GE-L2.3`.** Verified both audited proof inputs registered in `GE-S3-hit.md`:
  - `GE-D1-region` (`GrassmannianYangyang.NoConjugatePoints`, `status: audited`, `audited_by: 20261214T0359Z-721b81e0`, constitutional, dual statement-reviewed): enters through the 4th conjunct of `GrassmannianYangyang.indexCriterion` (`IsOpen {g : SmoothMetric B M | ¬NoConjugatePoints g}`).
  - `GE-D2-radial` (`GrassmannianYangyang.radial`, `status: audited`, `audited_by: 20261214T0359Z-721b81e0`, constitutional, dual statement-reviewed): enters through the 2nd conjunct of `GrassmannianYangyang.indexCriterion` (`normalIndex p.1 (radial g p.1 p.2) b < 0`).
- **External stub `GE-X-morseIndex`.** Verified `blueprint/nodes/GE-X-morseIndex.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean`: `external: true`, `status: statement-frozen`, fingerprint `n1:00000000a981ca77`, statement-reviewed (`ctx_3014a426f9a7`, PASS). Its frozen statement returns `GrassmannianEquidistribution.External.MorseIndex B M`, faithfully encoding PSU Definition 3.7.14 and Theorem 3.7.18 (pp. 97–100, strict interior Dirichlet Morse index on a 2D closed connected smooth surface in a parallel orthonormal frame). It is the sole external stub in `GE-S3-hit`'s transitive closure (inherited via `GE-L2.3` → `GE-S2-segment` and `GE-S2-closed`).
- **Axiom footprint check.** Executed one Lean process (`lake env lean --stdin` from `formalization_Yangyang`, exit `0`, log `formalization_Yangyang/.lake/logs/support-hit-acceptance-axioms.log`):
  - `'GrassmannianYangyang.conjugateHit' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.Provider.conjugateHit' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.indexCriterion' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.morseIndex' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`
  No nonstandard axioms appear; `sorryAx` is inherited solely from `GE-X-morseIndex` (`GrassmannianYangyang.morseIndex`), consistent with `blueprint.err` (`OK   GE-S3-hit: proved, conditional on external stub(s) GE-X-morseIndex (proved modulo cited results frozen as \`by sorry\`; not complete)`).

### 4. Verification of every row of `campaign/reviews/support-hit-integration.json`

Raw verdict: **PASS** (17 checks: 14 PASS, 3 SKIP, 0 FAIL). Every row verified:

1. `integration-baseline` — **SKIP** (no separately pinned library).
2. `status` — **PASS** (`GE-S3-hit` formalized, conditional on `GE-X-morseIndex`; 8 other `support` nodes listed in `not_covered`).
3. `node-gates` — **PASS** (`check_blueprint.py --lean GE-S3-hit --json`, exit 0; log `blueprint.err` confirms `OK   GE-S3-hit: proved, conditional on external stub(s) GE-X-morseIndex`).
4. `lean` — **PASS** (`GE-S3-hit: proved`).
5. `fingerprints` — **PASS** (`recorded` = `live` = `n1:0000000008adf1ed`).
6. `consumer-uses` — **SKIP** (theorem node, no definition/consumer-uses block).
7. `importers` — **SKIP** (no other frozen node currently imports `Frozen/Paper/ConjugateHit` or `Provider/Paper/ConjugateHit`).
8. `freeze-to-current` — **PASS** (freeze commit `0a124b57bc8b386add89e5d57400245f60af2d4a`; only permitted provider import and body link).
9. `review-chronology` — **PASS** (`ctx_c12f887f4da6` statement review precedes freeze; `ctx_df433d640929` expansion review precedes proof).
10. `import-closure` — **PASS** (frozen module imports only upstream, statement inputs, and provider; no cycle; not yet imported by root `GrassmannianYangyang.lean`, expected before milestone integration).
11. `provider-chronology` — **PASS** (provider first added at `ed2a373f0ad9754a0518c889977856da8dd60204`, after freeze `0a124b57bc8b386add89e5d57400245f60af2d4a`).
12. `file-hashes` — **PASS** (note: manifest start commit `284166a8885babc708076690649f6b5c81db6f0a` and `file-hashes` commit `99b399711b0dc8b098b59e5ec56b75e551e0e5ba` differ due to concurrent repository work during the integration run; independently verified all 14 recorded blobs match immutable candidate commit `1303e17a151aee78ebae0588ef634b50c05cf92d` bit-for-bit).
13. `source-provenance` — **PASS** (`paper/main.pdf` sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4` matches `blueprint/inventory.json`).
14. `quality` — **PASS** (exit 0, `failing_files: 0`; 1 non-blocking `[frozen]` `linter.style.longLine` note at `Frozen/Paper/ConjugateHit.lean:44:1`, 0 issues on `Provider/Paper/ConjugateHit.lean`).
15. `joint-import` — **PASS** (exit 0, 0 unnamed instances, 0 name clashes).
16. `holes` — **PASS** (exit 0, `hits: []`).
17. `config-pins` — **PASS** (exit 0; `leanprover/lean4:v4.37.0-rc2`, `TauCeti` `c7c4564a...`, `mathlib` `a7bad5ae...`, and all transitive packages verified with 0 unverified packages).

### 5. `check-names` on cited evidence

Ran `check_blueprint.py --root ../blueprint --check-names` from `formalization_Yangyang` on the node and cited review/sketch files:
- `OK ../blueprint/nodes/GE-S3-hit.md: 3 name(s) resolved, 0 unresolved`
- `OK ../campaign/reviews/support-first-statement-v1.md: 12 name(s) resolved, 0 unresolved`
- `OK ../campaign/reviews/support-hit-sketch.md: 4 name(s) resolved, 0 unresolved`
- `FAIL ../campaign/reviews/support-hit-expansion-v1.md: 3 of 26 name(s) unresolved: formalization_Yangyang (line 21); HasCompactSupport (line 51); integral_neg_eq_self (line 51)`
  (Non-blocking observation: `formalization_Yangyang` is a directory name in backticks on line 21 of the prior expansion report, while `HasCompactSupport` and `integral_neg_eq_self` are standard Mathlib identifiers actively used in `Provider/Paper/ConjugateHit.lean`; their Lean probe failed only because of an unrelated concurrent edit/error `import TauCeti.Analysis.Calculus.TangentCon` in the generated `ReportNames.lean`.)

No blocking defects found.

## What was not checked

- Full Lake build and milestone `remote_verify.py` axiom audit were not run (outside bounded per-node acceptance scope; `integration_check.py` ran with `build: false`).
- No commits, blueprint status updates, or edits outside this report and the single acceptance Review log line in `blueprint/nodes/GE-S3-hit.md` were made.
- Other `support` package nodes (`GE-C3.2`, `GE-L3.1`, `GE-S3-J`, `GE-S3-cluster`, `GE-S3-cover`, `GE-S3-gap`, `GE-S3-regular`, `GE-S3-sign`) were not assigned or reviewed here.
