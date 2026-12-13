# Acceptance review: jacobi index definition and lemmas (GE-D2-index, GE-L2.3, GE-L2.4)

## Reviewer provenance

- Reviewer identity (registered): `ctx_e2f8c2e83136` (Dispatch). Orca session `orca_session_id:9254c329-4337-424b-96c0-8a03fd216301`, terminal env handle `structworker_8eef8dde-1646-4bc9-b431-7efb7dd80e5d` (no `term_` handle is set, so the Review log verdict lines use the Dispatch id).
- Agent / model / effort: Antigravity / Gemini 4 Neon (Medium) / default; role reviewer, stage acceptance, package jacobi.
- Task `task_ec8968b4e949`; assigning lead Run `run:run_ddd112c20fc9` (lead Task provenance `task_4932eea95e05`, Dispatch `ctx_ecf3b2e00f26`).
- Independent report copy: intake `dispatch:ctx_6b3063b291d6` (fallback: paper coordinator Run `run:run_cef001381d97`).
- Independence: I authored nothing in the jacobi package and made no proof edits, scratch files, dependency rebuilds or watchers.
- Date: 2026-12-13.

## Reviewed objects and hashes

Candidate commit `3c76677c445012addc806140b1ea8acb55ae1145` on branch `formalize-thm11`, contained in checkout HEAD `ebd1f551fa9448b3f1908b13c72ce43ccb6ade6b`. `git diff --stat 3c76677c445012addc806140b1ea8acb55ae1145` on all ten target/stub node and Lean files below produced empty output, confirming the working tree matches the candidate.

Computed by `campaign_ops.py receipt-hashes --commit 3c76677c445012addc806140b1ea8acb55ae1145 ...`:

| sha256 | path |
| --- | --- |
| 164124683b4125b3ed4edd85509995e5570f56292a967e0ef865d5fe09f95a7a | blueprint/nodes/GE-D2-index.md |
| 73b3547e0d98b35391160026b0e9844efca42e50bceb04eda0d8150fdc0c2a2d | blueprint/nodes/GE-L2.3.md |
| 85fc8d6fc0cd4e4c7e73a3bea2fe276963deceef6dec96796e8bf16c0f938ee0 | blueprint/nodes/GE-L2.4.md |
| 1473417f95f2274524bb8f49727f50a7d7ee29428778b7b517b0b51567b748db | blueprint/nodes/GE-X-morseIndex.md |
| e958827241f46d29f52d57dc2d69978ffe319b65713c201cfb77413a9c1f2ac5 | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean |
| c9656e2e15b31a3b114e1e13833c0d00d1328bf8d9fd84adae5c1325ede9dc21 | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IndexCriterion.lean |
| 3a69767b21dcbf8a332abc5d1f84de31c3dd116e7c16aca3df444a2d5c342a18 | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IndexCriterion.lean |
| a73808ce059992a20755a2ab7a2ca9c757722210eb43ee608ff909b54ddab6a3 | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiSolutions.lean |
| 749903e98636eeb9aee33a2593207122183fec3f49bad7ec891536e5c798d64a | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiSolutions.lean |
| 15d9a948a06d22b70eb3e0cbb2cbf119707a494e9533a584625e0a24c391ce98 | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean |
| 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3 | formalization_Yangyang/lakefile.toml |
| fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44 | formalization_Yangyang/lake-manifest.json |
| b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376 | overleaf/sections/02-preliminaries.tex |
| d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99 | paper/sections/02-preliminaries.tex |
| b00c9f8eeedb2e3715374f7b17c486cb74bcd9f69b66b070468e5f1f79f3c351 | campaign/worker-reports/jacobi-index-transport-stage.md |
| a7b78a717ecb9c3ce88353766037f335ec9e58818a335fc55d9277f370f22076 | campaign/worker-reports/jacobi-positive-solutions-proof.md |

The integration manifest was committed after `3c76677c4450`; computed by `campaign_ops.py receipt-hashes --commit ebd1f551fa9448b3f1908b13c72ce43ccb6ade6b campaign/reviews/jacobi-index-integration.json`:

- `56247b07c0fa08efa981f58210ba379e19719b8c12cbd605305832726930dc6c` `campaign/reviews/jacobi-index-integration.json` (matches the brief).

## Integration manifest: raw verdict FAIL preserved

The manifest `campaign/reviews/jacobi-index-integration.json` (`campaign-integration-manifest/v2`, generated at `2026-12-13T23:11:04+00:00` for commit `3c76677c445012addc806140b1ea8acb55ae1145`) records raw verdict **FAIL**, with `failed: ["config-pins"]`. This review preserves that raw integration verdict `FAIL`.

- **PASS**: `status`, `node-gates`, `lean` (all three `proved`), `fingerprints` (recorded equals live for all three), `consumer-uses` (`GE-D2-index`), `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality` (5 modules, linters enabled, exit 0), `joint-import` (0 unnamed instances), `holes` (no `sorry`, `admit` or `axiom` outside frozen stubs).
- **SKIP**: `integration-baseline` (no separately pinned library), `importers` (no other frozen node imports the 4 changed package modules).
- **FAIL**: `config-pins` only. Its sole finding verbatim is: `"GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages"` (details: `"GrassmannianEquidistribution": null`, `lean_toolchain`: `leanprover/lean4:v4.37.0-rc2`, `config_exit: 0`).
- **Conditional list in manifest**: `GE-L2.3: ["GE-X-morseIndex"]`, `GE-L2.4: ["GE-X-morseIndex"]`; `GE-D2-index` is unconditional.

## Independent verification of the config-pins finding (`msg_e7e7cd83c31f`)

Under coordinator decision `msg_e7e7cd83c31f` (referenced in `campaign/checkpoints/lead-jacobi.md:40-41`), I independently verified the sole `config-pins` finding:

1. **Relative Lake path**: `formalization_Yangyang/lakefile.toml` lines 7–9 declare `[[require]] name = "GrassmannianEquidistribution" path = "../formalization"`. `formalization_Yangyang/lake-manifest.json` lines 4–11 record `{"type": "path", "scope": "", "name": "GrassmannianEquidistribution", "manifestFile": "lake-manifest.json", "inherited": false, "dir": "../formalization", "copy": false, "configFile": "lakefile.toml"}`. Lake never installs path dependencies under `formalization_Yangyang/.lake/packages`, which contains only the 10 pinned git dependencies (`Cli`, `LeanSearchClient`, `Qq`, `TauCeti`, `aesop`, `batteries`, `importGraph`, `mathlib`, `plausible`, `proofwidgets`).
2. **Installed olean path**: Running `lake env printenv LEAN_PATH` from `formalization_Yangyang/` includes `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization/.lake/build/lib/lean` alongside the pinned Mathlib, TauCeti and campaign build directories. `formalization/.lake/build/lib/lean/GrassmannianEquidistribution/Paper/Definitions/Geometry/` contains the compiled oleans (`Index.olean`, `Radial.olean`, `Geodesic.olean`, `SmoothMetric.olean`, etc.).
3. **Tracked strict library source**: `formalization/` is tracked inside the same repository. Both `git status --porcelain -- formalization/` and `git diff --stat 3c76677c445012addc806140b1ea8acb55ae1145 -- formalization/` returned empty output, confirming the tracked strict library source is clean and unchanged from the candidate.

**Conclusion**: The sole `config-pins` finding is confirmed to be the known path-dependency checker defect under coordinator decision `msg_e7e7cd83c31f`. The raw integration verdict `FAIL` is preserved; canonical disposition remains with the coordinator.

## Chronology, external stub check, and name checks

- **Provider and freeze chronology** (`git log --stat`, `git merge-base --is-ancestor`, and `git diff <freeze> 3c76677c4450`):
  - `GE-D2-index`: frozen at `77ec1c943a8872f6777122040dee61404518c8b6`; `Frozen/Paper/NormalIndex.lean` has zero diff from freeze to candidate.
  - `GE-L2.3`: frozen at `139837a5beaa83149d7b7347c2adf139331caf13`; `Provider/Paper/IndexCriterion.lean` was first committed at `a90dc519dd82eef115c15cc8030082fab4645dc7` (strictly after freeze: `git merge-base --is-ancestor` exited 0). Diff of `Frozen/Paper/IndexCriterion.lean` from freeze to candidate only adds `public import GrassmannianYangyang.Provider.Paper.IndexCriterion` and replaces `by sorry` with `Provider.indexCriterion`.
  - `GE-L2.4`: frozen at `139837a5beaa83149d7b7347c2adf139331caf13`; `Provider/Paper/PositiveJacobiSolutions.lean` was first committed at `12b3d398cc2f49aff1e232bab9d3b770bef926ef` (strictly after freeze: `git merge-base --is-ancestor` exited 0). Diff of `Frozen/Paper/PositiveJacobiSolutions.lean` from freeze to candidate only adds `public import GrassmannianYangyang.Provider.Paper.PositiveJacobiSolutions` and replaces `by sorry` with `Provider.positiveJacobiSolutions g z j smooth positive jacobi`.
- **Exact external stub conditionality**: Executed `check_blueprint.py --root ../blueprint --no-build --lean GE-D2-index GE-L2.3 GE-L2.4` from `formalization_Yangyang/`:
  - `OK   GE-D2-index: proved`
  - `OK   GE-L2.3: proved, conditional on external stub(s) GE-X-morseIndex (proved modulo cited results frozen as 'by sorry'; not complete)`
  - `OK   GE-L2.4: proved, conditional on external stub(s) GE-X-morseIndex (proved modulo cited results frozen as 'by sorry'; not complete)`
  - `WARN GE-L2.4: reviewer confirms intended Lean meaning of divByZero (see --review GE-L2.4)`
  - Verified `blueprint/nodes/GE-X-morseIndex.md` (`external: true`, status `statement-frozen`, statement review `ctx_3014a426f9a7` PASS) and `Frozen/Paper/MorseIndex.lean` (`GrassmannianYangyang.morseIndex : GrassmannianEquidistribution.External.MorseIndex B M := by sorry`). It faithfully states PSU Def. 3.7.14 and Thm. 3.7.18 pp. 97–100 (strict Dirichlet Morse index on a geodesic segment on a closed connected surface counts interior conjugate times). No other `sorry` is reached.
- **Name check of cited evidence**: Ran `check_blueprint.py --root ../blueprint --no-build --check-names` from `formalization_Yangyang/` on the four cited reports:
  - `campaign/worker-reports/jacobi-index-transport-stage.md`: `OK: 5 name(s) resolved, 0 unresolved`
  - `campaign/worker-reports/jacobi-positive-solutions-proof.md`: `OK: 2 name(s) resolved, 0 unresolved`
  - `campaign/reviews/jacobi-remaining-theorem-statements.md`: `OK: 13 name(s) resolved, 0 unresolved`
  - `campaign/reviews/GE-D2-index-statement.md`: `FAIL: 1 of 10 name(s) unresolved` — the flagged token is the Lake directory name `formalization_Yangyang` backticked on lines 23 and 45 (not a Lean declaration; all 9 actual Lean names resolved). Non-blocking documentation artifact in the earlier statement review.

## Per-node findings and verdicts

### GE-D2-index (`GrassmannianYangyang.normalIndex`) — PASS (unconditional)

- **Source fidelity**: Matches `overleaf/sections/02-preliminaries.tex:70-88` (`eq:index` at line 82) and `paper/sections/02-preliminaries.tex:40-55` (`eq:index` at line 45). The Lean body defines `normalIndex g z b := ∫ t : ℝ, (deriv b t) ^ 2 - g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * b t ^ 2`, which is the exact full-line real normal index form with Gaussian curvature $K_g = \mathrm{scal}_g / 2$ along $\gamma_z(t) = \pi(\varphi_t^g z)$ and no requirement that a normal descend to a closed orbit.
- **API and consumer uses**: Definition only; unchanged since its independent statement review (`ctx_44b5648dadaf`, PASS) and freeze (`77ec1c943a88`). Uses frozen `SmoothMetric`, `UnitSphere`, `geodesicFlow`, and `baseProjection`. Its `consumer-uses` block covers negative variation witnesses, the positive-Jacobi weighted square identity, geodesic-flow translation, and radial persistence, and elaborates downstream (manifest `consumer-uses` PASS).
- **Verdict**: **PASS** (complete, unconditional).

### GE-L2.3 (`GrassmannianYangyang.indexCriterion`) — PASS, conditional on external stub `GE-X-morseIndex` only

- **Source fidelity**: Matches `overleaf/sections/02-preliminaries.tex:90-97` (`lem:index-criterion`) and `paper/sections/02-preliminaries.tex:40-60`. All four source assertions are present with exact quantifiers and topologies (verified in statement review `ctx_8de5ed8c76db` and directly from the frozen module):
  1. Complete-line equivalence: `HasConjugatePoints g (π ∘ φ_t z) ↔ ∃ b ∈ C_c^∞(ℝ), normalIndex g z b < 0`.
  2. Fixed-test persistence: for smooth compactly supported `b` with `normalIndex g z b < 0`, `normalIndex p.1 (radial g p.1 p.2) b < 0` eventually in `𝓝 (g, z)` for `chartC2Topology` on `SmoothMetric B M` times the `UnitSphere g` topology.
  3. Openness and flow invariance of `{z : UnitSphere g | conjugate g z}` for each `g`.
  4. Openness of `𝒞 = {g : SmoothMetric B M | ¬NoConjugatePoints g}` in the $C^\infty$ metric topology (`TauCeti.MetricCInfty` scope).
- **Proof route and API**: `Provider/Paper/IndexCriterion.lean` cleanly implements blueprint Steps 1–3 using only accepted frozen children:
  - Clause 1 directly applies accepted `GE-S2-segment` (`conjugateDirection_iff_negativeIndex`).
  - Clause 2 directly projects accepted `GE-S2-persist` (`(normalIndexPersistence g).1`).
  - Clause 3a pulls the joint `chartC2Topology × UnitSphere g` neighborhood back along the continuous section `w ↦ (g, w)`, simplifies `radial g g w = w` via `GrassmannianEquidistribution.SmoothMetric.radial_self` (checked directly in `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:111-114`, where `radial g r := g.radial r`), and transfers back through `conjugateDirection_iff_negativeIndex`.
  - Clause 3b conjugates flow invariance of negative-test existence (`(normalIndexPersistence g).2.1`) by `conjugateDirection_iff_negativeIndex`.
  - Clause 4 applies `IsClosed.isOpen_compl` to accepted `GE-S2-closed` (`closedNoConjugate`).
- **Conditionality**: Proved modulo `GE-X-morseIndex` only (inherited through `GE-S2-segment` and `GE-S2-closed`). Not complete or audited while `GE-X-morseIndex` remains an external stub.
- **Verdict**: **PASS (conditional on external stub `GE-X-morseIndex` only)**.

### GE-L2.4 (`GrassmannianYangyang.positiveJacobiSolutions`) — PASS, conditional on external stub `GE-X-morseIndex` only

- **Source fidelity**: Matches `overleaf/sections/02-preliminaries.tex:100-109` (`lem:positive-jacobi`) and `paper/sections/02-preliminaries.tex:62-71`. Given `j : ℝ → ℝ` with `ContDiff ℝ 2 j`, `∀ t, 0 < j t`, and `deriv (deriv j) t = -(g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) * j t`, concludes both the weighted square identity `normalIndex g z b = ∫ t, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2` for every `b ∈ C_c^∞(ℝ)` and `¬HasConjugatePoints g (π ∘ φ_t z)`.
- **`divByZero` confirmation**: Confirmed. Although `fun s ↦ b s / j s` uses Lean's total division, the hypothesis `positive : ∀ t : ℝ, 0 < j t` ensures `j s ≠ 0` for all `s`, so `x / 0 = 0` is never reached and the Lean expression matches the mathematical quotient $b/j$.
- **Proof route and API**: `Provider/Paper/PositiveJacobiSolutions.lean` cleanly implements blueprint Steps 1–2 using only accepted frozen children:
  - Conjunct 1 directly applies accepted `GE-S2-square` (`normalIndex_eq_of_positive_jacobi`).
  - Conjunct 2 assumes `HasConjugatePoints`, obtains a smooth compactly supported negative test `b` from accepted `GE-S2-segment` (`conjugateDirection_iff_negativeIndex`), rewrites `normalIndex g z b` using Conjunct 1, and contradicts `normalIndex g z b < 0` with `integral_nonneg` applied to `j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 ≥ 0`.
- **Conditionality**: Proved modulo `GE-X-morseIndex` only (inherited through `GE-S2-segment`). Not complete or audited while `GE-X-morseIndex` remains an external stub.
- **Verdict**: **PASS (conditional on external stub `GE-X-morseIndex` only)**.

## Summary of verdicts

| Node | Verdict | Conditionality |
| --- | --- | --- |
| GE-D2-index | PASS | unconditional |
| GE-L2.3 | PASS | conditional on external stub `GE-X-morseIndex` only |
| GE-L2.4 | PASS | conditional on external stub `GE-X-morseIndex` only |

## Not checked

- I did not recompile Lean modules, rebuild dependencies, or run `remote_verify.py`; I relied on the integration manifest for single-module compilation, quality linters, joint-import, holes, and fingerprint equality, and ran `check_blueprint.py --no-build --lean` and `--check-names` directly.
- I did not re-verify the proofs of already-accepted input nodes (`GE-D1-*`, `GE-D2-radial`, `GE-S2-segment`, `GE-S2-persist`, `GE-S2-closed`, `GE-S2-square`) beyond reading their frozen signatures and `Radial.lean:111-114` for `radial_self`.
- I did not inspect `paper/main.pdf` page images directly; source comparison used `overleaf/sections/02-preliminaries.tex` and `paper/sections/02-preliminaries.tex`, while `source-provenance` in the integration manifest verified `paper/main.pdf` sha256 against the inventory.
- I did not read the raw Orca mail text of `msg_e7e7cd83c31f`; I verified the recorded disposition via `campaign/checkpoints/lead-jacobi.md` and direct inspection of the Lake manifest, `LEAN_PATH`, oleans, and tracked `formalization/` git status.
