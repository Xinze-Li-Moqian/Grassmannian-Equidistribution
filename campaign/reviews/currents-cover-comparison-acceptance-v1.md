# Currents · Cover comparison acceptance review v1

2026-12-13. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_5a44240080ba`, Dispatch `ctx_68b538106d9c`, session `orca_session_id:2bcc9fa8-784e-45ad-95d5-193274ed6a70`, terminal `structworker_1d664c75-f693-4df2-8d92-019a8f231e6a`, assigning lead Run `run:run_9f77944b8d22` (source lead Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdicts

- `GE-S4-coverComparison` (`GrassmannianYangyang.coverComparison`): **PASS** (unconditional; `conditional_on: {}`)

## Candidate and evidence receipts

Candidate commit: `bbdbe906c50be5b29c24e9f0431e7837bf7621be` (`Record scoped integration of lifted metric comparison` on `formalize-thm11`). Working-tree diff against `bbdbe906c50be5b29c24e9f0431e7837bf7621be` was empty for `blueprint/nodes/GE-S4-coverComparison.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CoverComparison.lean`, `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/CoverComparison.lean`, and `campaign/reviews/currents-cover-comparison-integration.json` before appending the acceptance verdict line.

Exact committed blob hashes (computed by `campaign_ops.py receipt-hashes --commit bbdbe906c50be5b29c24e9f0431e7837bf7621be blueprint/nodes/GE-S4-coverComparison.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CoverComparison.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/CoverComparison.lean campaign/reviews/currents-cover-comparison-integration.json campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md campaign/reviews/currents-tracking-and-comparison-expansion.md formalization_Yangyang/lakefile.toml formalization_Yangyang/lake-manifest.json formalization_Yangyang/lean-toolchain`):

```
commit bbdbe906c50be5b29c24e9f0431e7837bf7621be
sha256 c65896fd5f113f9179b3dfd6e041881d8409a23806c0b5367005e10f80cea7d4  blueprint/nodes/GE-S4-coverComparison.md
sha256 04bfe84de9b7f43641a1b7c980eae3229c3fdda2496edf33f4b82fa1253fe21a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CoverComparison.lean
sha256 197654cc5ad4e58e682e578a54215c1d04aa46df08eb119e8c0bee788d44891a  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/CoverComparison.lean
sha256 733bebdc5b1b1f69ddee151781a5d4a4a45b42919f1db61ace0b5bab9bf0278c  campaign/reviews/currents-cover-comparison-integration.json
sha256 0391edfad5f9412280bff8d74e80648f94a84d9de1b587629dbf3cf96c0f1d3c  campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md
sha256 28c88c371c1f2f6dc0680e0234871c0422f6256af366c2a6ef2ab6c6b1b7789c  campaign/reviews/currents-tracking-and-comparison-expansion.md
sha256 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3  formalization_Yangyang/lakefile.toml
sha256 fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
sha256 dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
```

Mechanical name check rerun on cited prior review reports:
- Command: `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md ../campaign/reviews/currents-tracking-and-comparison-expansion.md`
- Output (exit 0):
  - `OK ../campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md: 7 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/currents-tracking-and-comparison-expansion.md: 25 name(s) resolved, 0 unresolved`
  - `OK check-names: 2 file(s), 28 distinct name(s), 28 found in sources, 0 by Lean probe, 0 unresolved`

## Finding-by-finding review

### 1. Unconditional status and dependency closure — PASS

- `campaign/reviews/currents-cover-comparison-integration.json` reports `"conditional_on": {}`, `lean: PASS` (`GE-S4-coverComparison: proved`), and `holes: PASS` (`no sorry, admit or axiom outside frozen stubs`, verified in `formalization_Yangyang/.lake/logs/integration-currents/20261214T044754Z/scan.out`).
- Direct inspection of `Frozen/Paper/CoverComparison.lean` (46 lines) and `Provider/Paper/CoverComparison.lean` (157 lines) confirms zero `sorry`, `admit`, `axiom`, or external stub dependencies. The only project/library imports are audited `GrassmannianYangyang.Frozen.Geometry.SmoothMetric` (`GE-D1-metric`), strict library `GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial`, Mathlib `PathELength`, and TauCeti `Universal` and `Topology`.

### 2. Frozen statement fidelity and consumer alignment — PASS

- `GrassmannianYangyang.coverComparison` (`Frozen/Paper/CoverComparison.lean:21-44`, live fingerprint `n1:000000000d229b04`) matches the node Statement and Conventions, `GE-D1-metric`, and consumers `GE-S4-track` (Step 1, `paper/sections/04-currents.tex:65-71, 78-85`) and `GE-S4-diverge` (Step 1, `paper/sections/04-currents.tex:91-99`):
  - Quantifies over a compact connected Hausdorff second-countable smooth boundaryless surface (`Fact (finrank ℝ B = 2)`), basepoint `o : M`, fixed `h : SmoothMetric B M`, and compact family `K : Set (SmoothMetric B M)` in the scoped chart C∞ topology (open scoped MetricCInfty).
  - Compares both `liftedNorm g x v := Real.sqrt ((g.universalCover o).inner x v v)` on the common tangent bundle `TangentSpace 𝓘(ℝ, B) x` and `liftedDistance g x y := Manifold.riemannianEDist 𝓘(ℝ, B) x y` (with local `RiemannianBundle` `⟨(g.universalCover o).toRiemannianMetric⟩`) on the common `UniversalCover o` using one factor `scale : ℝ` with `1 ≤ scale`.
- Checked Lean edge-case flags (invZero and `Real.sqrt`, noted in `blueprint.err`): `1 ≤ scale` guarantees `scale > 0` (`scale ≠ 0`), so `scale⁻¹` never triggers `0⁻¹ = 0`; `Real.sqrt` is applied only to positive-definite inner products `(g.universalCover o).inner x v v ≥ 0`.
- Freeze-to-current diff (`git diff 3f54cbc5f00cbcd1a5342436f4c3807e292bb077..bbdbe906c50be5b29c24e9f0431e7837bf7621be -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CoverComparison.lean`) confirms `Frozen/Paper/CoverComparison.lean` changed strictly by adding `import GrassmannianYangyang.Provider.Paper.CoverComparison` and replacing `by sorry` with `Provider.coverComparison o h K hK`.

### 3. Provider proof verification against pinned sources — PASS

- **Compact family norm comparison (`private theorem compareTangentNorms`, `Provider/Paper/CoverComparison.lean:20-69`):**
  - Uses `h.sphere_compact` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:92`) to form compact `Q = K ×ˢ univ : Set (SmoothMetric B M × h.Sphere)`.
  - Proves joint continuity of `value (g, z) = Real.sqrt (g.inner z.val.proj z.val.snd z.val.snd)` via `Real.continuous_sqrt.comp (GrassmannianEquidistribution.SmoothMetric.continuous_metric_pairing ⊤ ...)` (verified in pinned `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:27-38`, where `k = ⊤` is the exact scoped chart C∞ topology).
  - Applies `IsCompact.exists_forall_le'` (with `a := 0` and strict positivity `Real.sqrt_pos.mpr (q.1.pos _ _ (h.unit_ne_zero q.2))`, handling empty `K` seamlessly) and `IsCompact.bddAbove_image` to obtain `lo > 0` and `hi`, setting `scale := max 1 (max lo⁻¹ hi) ≥ 1`.
  - Extends from `h.Sphere` to arbitrary `(x, v)` by separating `v = 0` (`simp [hzero]`) and normalizing `w = ‖v‖⁻¹ • v` using `g.fiber_square_smul` (`Radial.lean:43-47`).
- **Universal-cover pullback (`Provider/Paper/CoverComparison.lean:141-147`):**
  - Rewrites both lifted norms via `Bundle.ContMDiffRiemannianMetric.universalCover_inner` (verified in pinned `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Covering/Universal.lean:83-89`), confirming both `h.universalCover o` and `g.universalCover o` pull back along the same differential `mfderiv I I proj z` so base bounds transport directly upstairs.
- **Intrinsic path infima (`private theorem scaledRiemannianEDist_le`, `Provider/Paper/CoverComparison.lean:73-106`, applied at lines 149-155):**
  - Unfolds `Manifold.riemannianEDist_def` (verified in pinned `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Geometry/Manifold/Riemannian/PathELength.lean:213-215`: `⨅ (γ : Path x y) (_ : CMDiff 1 γ), ∫⁻ x, ‖mfderiv% γ x 1‖ₑ`), confirming the admissible `C¹` path family is independent of the Riemannian bundle metric.
  - Pushes finite positive `ENNReal.ofReal a` and `ENNReal.ofReal b` through `⨅` (`ENNReal.mul_iInf_of_ne` with `≠ 0` and `ENNReal.ofReal_ne_top`) and through `∫⁻` (`lintegral_const_mul'`), equates `‖mfderiv (𝓡∂ 1) 𝓘(ℝ, B) (⇑γ) t 1‖ₑ = ENNReal.ofReal (Real.sqrt (k.inner (γ t) v v))` for each metric `k`, and applies `lintegral_mono` and `iInf_mono`. Both directions follow with `(scale⁻¹, 1)` and `(1, scale)`.

### 4. API and code quality — PASS

- Exported interface is minimal and documented (`GrassmannianYangyang.coverComparison` and `GrassmannianYangyang.Provider.coverComparison`), with both auxiliary lemmas `private`.
- `quality.out` reports 0 failing files (only 1 info item: 2 private declarations); `joint-import.out` is clean with 0 unnamed instances.
- Upstream candidate note: `scaledRiemannianEDist_le` (monotonicity of `Manifold.riemannianEDist` under pointwise tangent-norm scaling) is clean and general enough for future Mathlib/TauCeti upstreaming.

### 5. Change chronology — PASS

Verified from `git log --format="%H %ai %s" --stat` on the node, frozen, and provider files:
1. `aad71650c8a2865b91e135f28fa11233756e3d88` (22:48:08) — Specify `GE-S4-coverComparison`
2. `a4bff9635077e440f051a739593a3183a4ed68c3` (22:54:44) — State `Frozen/Paper/CoverComparison.lean`
3. `d191e99760817972b7eab547959ba83f37a5d59d` (23:00:16) — Publish independent statement review (`ctx_6270689aa859`, PASS)
4. `3f54cbc5f00cbcd1a5342436f4c3807e292bb077` (23:00:39) — Freeze `GE-S4-coverComparison`
5. `00b27f0b15c78a6160ab4af9e897e383a47b2dfd` (23:02:11) — Expand proof in node
6. `e877d1d08362ad193af8a2f066bba6c6e125e2f7` (23:15:53) — Publish independent expansion review (`ctx_2e8edb3cee52`, PASS)
7. `1f6fd25d44c75236a129c98876cb7295840d0e19` (23:38:30) — Add `Provider/Paper/CoverComparison.lean` (strictly after freeze and expansion review)
8. `93ec612be565da2ca15fe76da50fd4d5b315c0f8` (23:39:54) — Link `Frozen/Paper/CoverComparison.lean` to `Provider.coverComparison`, status `formalized`
9. `bbdbe906c50be5b29c24e9f0431e7837bf7621be` (HEAD) — Record `campaign/reviews/currents-cover-comparison-integration.json`

### 6. Integration manifest and path-package verification — PASS (with standing disposition)

- `campaign/reviews/currents-cover-comparison-integration.json` was generated at `ff4e764af25daf5e5b666035b580da495a8346e4`; the only subsequent commits to `bbdbe906c50be5b29c24e9f0431e7837bf7621be` are `7e71a3047` (unrelated `GE-P4.3` provider) and `bbdbe906c` (recording the manifest itself). Every target, root, pin, config, and evidence file hash in the manifest matches `bbdbe906c50be5b29c24e9f0431e7837bf7621be` verbatim.
- All applicable manifest rows pass (`status`, `node-gates`, `lean`, `fingerprints`, `importers` preserving `GE-S4-track` fingerprint `n1:0000000003eb1283`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`); `integration-baseline` and `consumer-uses` are properly `SKIP`.
- Raw `FAIL` occurs solely on `config-pins` for `"GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages"`. Direct inspection of `formalization_Yangyang/lakefile.toml:7-9` (`path = "../formalization"`), `formalization_Yangyang/lake-manifest.json:4-11` (`"type": "path", "dir": "../formalization", "copy": false`), and `formalization/lakefile.toml:1-24` confirms `../formalization` is a valid local path package pinning identical `mathlib` (`a7bad5ae42e320dcf36ebf887120108d5239c727`) and `TauCeti` (`c7c4564a2d2b8569c6b0b754ab2de02515355909`) revisions, with `config_exit: 0` and all 10 other packages matching. Covered by standing disposition `msg_2d9ec7469a74`.

## What was not checked

- Per task instructions, no Lake build or Lean compilation was executed; compiler, linter, and integration checks were verified from the existing integration manifest and logs under `formalization_Yangyang/.lake/logs/integration-currents/20261214T044754Z/`.
- Full repository build and global axiom audit (`remote_verify.py`) were not run; those belong to milestone verification.
- No status change, acceptance publication, or Git commit was performed.
