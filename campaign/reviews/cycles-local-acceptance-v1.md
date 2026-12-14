# Cycles · Local acceptance v1 — acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_ffd8beb34972`, Dispatch `ctx_fc38ad9439d7`, session `orca_session_id:0de34589-b9bd-468d-8a3f-538c838d42a3`, terminal `structworker_e262ce8a-79eb-4742-acfa-309992c8184c`, review Run `run:run_e20c634ce13c` (assigning Lead 4: Codex GPT-6.2 Sol high, source Task `task_fe941e125b86`, Dispatch `ctx_58bf1285d338` in paper Run `run:run_cef001381d97`). Authored nothing in `cycles`.

## Per-node verdicts

- `GE-L3-local` (`GrassmannianYangyang.localHyperbolicCycle`): **PASS** (unconditional; `conditional_on: {}`)

## Candidate receipt

```
commit 6e576cbc96841afcf9ecee61b57068eda88ded1f
sha256 a3e17f1d4aad4df00bcc9cecc9213a144b9d411d4c0f481592a1f6c610a72b61  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalHyperbolicCycle.lean
sha256 b48e59eae9746b68b4669415c613af81c2f54f58321a85697274909f09c01eff  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LocalHyperbolicCycle.lean
sha256 46e91bf6a4cf065cb5bd5d50f7766883d92841b12a7685101eae6829d024b0be  blueprint/nodes/GE-L3-local.md
sha256 e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2  formalization_Yangyang/GrassmannianYangyang.lean
sha256 dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
sha256 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3  formalization_Yangyang/lakefile.toml
sha256 fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
sha256 75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3  formalization.json
sha256 b77c5a609fd85a1ab10a246e55b971613714f43e60a3552d992853ce01bad99a  campaign/reviews/cycles-bridges-statement-v1.md
sha256 ac3e5346cffc7e9243352f0401e584d331d3b9fb5edaaeaa4d91e604610f2123  campaign/reviews/cycles-local-expansion-v1.md
sha256 1a12bb14e5703da4b8b625be839451f57ff350cbd6186b9aee940404b87f08fe  campaign/reviews/cycles-local-sketch.md
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
sha256 ff6a7b3fe193b02f7fa08e23c980e17ead4da165763d11678f49a882c6256fad  formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean
sha256 98f84fc4a77a38a0c545847efb3afa1e31837d6cc743d8daa17bcaf4c1f35d4c  campaign/reviews/cycles-local-integration.json
(computed by: campaign_ops.py receipt-hashes --commit 6e576cbc96841afcf9ecee61b57068eda88ded1f formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalHyperbolicCycle.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LocalHyperbolicCycle.lean blueprint/nodes/GE-L3-local.md formalization_Yangyang/GrassmannianYangyang.lean formalization_Yangyang/lean-toolchain formalization_Yangyang/lakefile.toml formalization_Yangyang/lake-manifest.json formalization.json campaign/reviews/cycles-bridges-statement-v1.md campaign/reviews/cycles-local-expansion-v1.md campaign/reviews/cycles-local-sketch.md paper/sections/02-preliminaries.tex formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean campaign/reviews/cycles-local-integration.json)
```

All 13 blobs recorded in `campaign/reviews/cycles-local-integration.json` match the candidate commit byte-for-byte. Prior to appending the `acceptance` Review log line, `git diff 6e576cbc96841afcf9ecee61b57068eda88ded1f -- blueprint/nodes/GE-L3-local.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalHyperbolicCycle.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LocalHyperbolicCycle.lean campaign/reviews/cycles-local-integration.json` was empty.

## Mechanical checks

- **Axiom footprint:** Executed a single Lean process from `formalization_Yangyang/` (`lake env lean .lake/logs/cycles-local-acceptance-axioms.lean > .lake/logs/cycles-local-acceptance-axioms.log 2>&1`, exit 0):
  - `'GrassmannianYangyang.localHyperbolicCycle' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.Provider.localHyperbolicCycle' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - No `sorryAx`, custom axioms, or external stubs (`conditional_on: {}`).
- **Name resolution:** Executed `check_blueprint.py --root ../blueprint --check-names` from `formalization_Yangyang/` on the node and cited review/sketch files (exit 0):
  - `OK ../blueprint/nodes/GE-L3-local.md: 2 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/cycles-bridges-statement-v1.md: 6 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/cycles-local-expansion-v1.md: 9 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/cycles-local-sketch.md: 5 name(s) resolved, 0 unresolved`
  - `OK check-names: 4 file(s), 17 distinct name(s), 17 found in sources, 0 by Lean probe, 0 unresolved`
- **Integration manifest (`campaign/reviews/cycles-local-integration.json`):** Verified all 17 check rows at raw verdict `PASS` (`failed: []`, `conditional_on: {}`):
  - `integration-baseline`: SKIP (no separately pinned library)
  - `status`: PASS (`GE-L3-local: formalized`)
  - `node-gates`: PASS (with the division-by-zero confirmation note addressed below)
  - `lean`: PASS (`GE-L3-local: proved`)
  - `fingerprints`: PASS (recorded and live both `n1:00000000bd02de50`)
  - `consumer-uses`: SKIP (no definition and no consumer-uses block)
  - `importers`: PASS (`GE-S3-hyper` preserves `n1:000000005d4b43e4`)
  - `freeze-to-current`: PASS (only provider import and provider link)
  - `review-chronology`: PASS
  - `import-closure`: PASS (no cycles; frozen module imports only `GenericJets`, `HasMultiplier`, `Multipliers`, and its provider)
  - `provider-chronology`: PASS (provider first added after freeze)
  - `file-hashes`: PASS (all 13 recorded blobs match candidate)
  - `source-provenance`: PASS (`paper/main.pdf` matches inventory source SHA256)
  - `quality`: PASS (2 modules, linters included, 0 failing files in `quality.out`)
  - `joint-import`: PASS (2 modules import together without clashes; 0 unnamed instances)
  - `holes`: PASS (0 sorry/admit/axiom hits outside frozen stubs)
  - `config-pins`: PASS (`leanprover/lean4:v4.37.0-rc2`, all 10 remote packages pinned and clean, local `GrassmannianEquidistribution` path dependency, `config_exit: 0`)

## Chronology verification

Checked `git log --oneline` on the node, frozen module, provider module, and review files:

- Statement review published (`ctx_7b1d96c37203`, `campaign/reviews/cycles-bridges-statement-v1.md`, PASS):
  `92ee14efab80ec47918b99d586a7f4b35e91d8e2`
- Freeze commit:
  `9f28301d7dffc2d20aac608648158a7155068854`
- Hard expansion written:
  `2b349dbbdb97e45594879cda165dde3a968874d1`
- Hard expansion review published (`ctx_2615565a1713`, `campaign/reviews/cycles-local-expansion-v1.md`, PASS):
  `2f4f81bf01c92d6eeb1644095cc39199659c56ed`
- Provider first committed (`GrassmannianYangyang/Provider/Paper/LocalHyperbolicCycle.lean`):
  `f66c8261e472f43523a0aab4e8320c715ac9a3b9`
- Candidate integration commit:
  `6e576cbc96841afcf9ecee61b57068eda88ded1f`

Both the independent statement review and the independent hard expansion review were published as PASS strictly before the provider was first committed.

## Finding-by-finding review

### GE-L3-local (`GrassmannianYangyang.localHyperbolicCycle`) — PASS

- **Unchanged frozen signature and division-by-zero notice:** `git diff` on `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalHyperbolicCycle.lean` from the freeze commit to the candidate shows only the addition of `import GrassmannianYangyang.Provider.Paper.LocalHyperbolicCycle` and replacement of `:= by sorry` with `:= Provider.localHyperbolicCycle F a b D hd hz hb ha hj hs`. The frozen statement and fingerprint (`n1:00000000bd02de50`) are unchanged. The division-by-zero notice in `node-gates` comes solely from `b*‖z‖^2/2` in the frozen cubic phase `Complex.exp (Complex.I * (a + b*‖z‖^2/2 : ℝ)) * z`, where the denominator is the nonzero numeral `2`; this is intended and benign.
- **Source fidelity (`overleaf/sections/03-conjugate-points.tex:101-109`; `paper/sections/02-preliminaries.tex:168-171, 173-247`):** The frozen theorem accurately encodes `lem:hyperbolic-cycles` in the cubic Birkhoff normal-form chart supplied by `GE-D2-jet` (`GrassmannianYangyang.GenericJets`, `n1:0000000046e56692:00000000e7438777`) and the return-multiplier nondegeneracy convention of `GE-D2-return` (`GrassmannianYangyang.HasMultiplier`, `n1:00000000bc0b32ab:0000000036b867fa`). Every hypothesis (open `D` containing `0`, nonzero twist `b ≠ 0`, irrational rotation `ha`, vanishing real 3-jet `hj` of the remainder, `C^∞` smoothness and unit determinant `hs` on `D`, and nondegeneracy `((fderiv ℝ (F^[n]) x) - 1).det ≠ 0` on every closing cycle staying in `D`) matches the source lemma and consumer `GE-S3-hyper` (`GrassmannianYangyang.nearbyHyperbolic`, `n1:000000005d4b43e4`).
- **Exact `GE-S3-trace` assumptions and closing predicate:** `GrassmannianYangyang.Provider.localHyperbolicCycle` invokes the accepted proof input `GE-S3-trace` (`GrassmannianYangyang.positiveTrace`, `n1:000000004aa55092`) with the exact tuple `(F, a, b, D, hd, hz, hb, ha, hj, hs, hnon)`. The local `closes` predicate (`0 < n ∧ F^[n] x = x ∧ ∀ j : ℕ, j < n → F^[j] x ∈ D`) is definitionally identical between `localHyperbolicCycle` and `positiveTrace`, preserving positive period, closure, all prefixes remaining inside `D`, and the full nondegeneracy hypothesis.
- **Eventual shrinking radius for all prefixes:** Given `U ∈ 𝓝 (0 : ℂ)`, the provider extracts `ε > 0` with `Metric.ball (0 : ℂ) ε ⊆ U` via `Metric.mem_nhds_iff.mp hU`, establishes `Tendsto (fun q : ℕ ↦ C / √(q : ℝ)) atTop (𝓝 0)` via `(tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop).const_div_atTop C`, and intersects the eventual `positiveTrace` witnesses with `C / √(q : ℝ) < ε`. For every `j < q`, `‖F^[j] x‖ ≤ C / √q < ε` places `F^[j] x ∈ Metric.ball (0 : ℂ) ε ⊆ U`, confining the entire cycle to `U` while keeping `x ≠ 0` and `closes q x`.
- **Absolute-trace endpoint and hyperbolicity:** From `htrace : 2 < LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap`, `htrace.trans_le (le_abs_self _)` immediately yields `2 < |LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap|`, matching the frozen endpoint. Combined with `det = 1` along `closes q x`, `|tr| > 2` certifies hyperbolicity (distinct real reciprocal multipliers off the unit circle), which descends to the least period.
- **API and code quality:** The provider (`47` lines) is concise, readable, linter-clean, and free of helper bloat, unnamed instances, or extra axioms.

No blocking or non-blocking defects found.

## What was not checked

- Did not re-run a full Lake build, remote verification (`remote_verify.py`), or full `integration_check.py` (reused the validated mechanical results in `campaign/reviews/cycles-local-integration.json` per acceptance-review rules, while independently checking axioms, `check-names`, diffs, chronology, and all 13 blob hashes).
- Did not re-audit the internal proof of the already-accepted dependency `GE-S3-trace` (`GrassmannianYangyang.positiveTrace`).
- Did not create any Git commit or modify node status/fingerprints (left for canonical publication by the coordinator).
