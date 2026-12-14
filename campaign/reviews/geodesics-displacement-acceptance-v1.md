# Geodesics · GE-S5-displacement acceptance v1 — acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_bafefca6251d`, Dispatch `ctx_3db148c2cfd3`, session `orca_session_id:93cd13df-4a1c-4d48-acc9-5ef0047bb6c8`, terminal `structworker_547d1ec1-e594-4cbf-b81c-0c18ad42fff8`, Run `run_458a0e90ef7b` (assigning Lead 6 coordinator session `orca_session_id:43a6e245-df21-45c5-b6f8-31a56193f778`, Lead 6 provenance Task `task_0ea9d6c105ee` / Dispatch `ctx_e7f43c5d0ffd`). Authored nothing in `geodesics`.

## Per-node verdict

- `GE-S5-displacement` (`GrassmannianYangyang.displacement`): **PASS** (unconditional; no external stubs, `conditional_on: {}`)

## Candidate receipt

```
commit 4ecff1f459ce0726374eb7a5d59e162ba99f5235
sha256 7fccc156f382aa9915fa5dbedbb1b8c7018e6820c3b79aa8decca0db5b1502c8  blueprint/nodes/GE-S5-displacement.md
sha256 93ebeebc8cdaf54597bb170e91e03de14befed8559bef12de82b715d8dc91efe  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean
sha256 b388e61fc7c8007c8714e6edc8eb614362242246b7288e34e6fac796955109f8  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Displacement.lean
sha256 77b5b3f17156979e0910e60bd635a193f3a4a4b29e6fccced4c3d24574942207  campaign/reviews/geodesics-GE-S5-displacement-integration-v1.json
sha256 463a78e9cf317672611786ac6c88cc5fb70e6463e19ce67f69e9f0365627b4cc  campaign/reviews/geodesics-displacement-expansion-v1.md
sha256 f2c95035e4e74504caa9b0f33271a26c3b0611d5c6d364cdb0913e08ab777b28  campaign/reviews/geodesics-bridges-statement-v1.md
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
sha256 3cbf104c3bcaf19294e985dc256755f9912beb04d3ae0a30113e24fbc9ec013e  formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean
(computed by: campaign_ops.py receipt-hashes --commit 4ecff1f459ce0726374eb7a5d59e162ba99f5235 blueprint/nodes/GE-S5-displacement.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Displacement.lean campaign/reviews/geodesics-GE-S5-displacement-integration-v1.json campaign/reviews/geodesics-displacement-expansion-v1.md campaign/reviews/geodesics-bridges-statement-v1.md paper/sections/05-selection.tex formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean)
```

Working-tree blobs of `blueprint/nodes/GE-S5-displacement.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean`, `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Displacement.lean`, and `campaign/reviews/geodesics-GE-S5-displacement-integration-v1.json` matched commit `4ecff1f459ce0726374eb7a5d59e162ba99f5235` prior to appending the single `acceptance` line (`git diff 4ecff1f459ce0726374eb7a5d59e162ba99f5235 -- ...` was empty).

Reused mechanical evidence (no Lake build run):

- Scoped integration manifest `campaign/reviews/geodesics-GE-S5-displacement-integration-v1.json` (verdict `PASS`, schema `campaign-integration-manifest/v2`, run at link commit `40122b7556d05d17fe58ae2ab2614f14cea45eaa` with identical file hashes to `4ecff1f459ce0726374eb7a5d59e162ba99f5235`): all applicable rows pass (`status`: `formalized`, `node-gates`, `lean`: `proved`, `fingerprints`: `n1:000000004f50637d`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`: 0 failing files / 0 findings, `joint-import`: 0 unnamed instances, `holes`: 0 hits, `config-pins`; `integration-baseline`, `consumer-uses`, and `importers` appropriately `SKIP`).
- Linked axioms log `.lake/logs/geodesics-GE-S5-displacement-linked-axioms.log` (sha256 `491a110dda896dd0c740bce44239a7dd104dc6e47440d6b7c4919eecb9d8d181`):
  `'GrassmannianYangyang.displacement' depends on axioms: [propext, Classical.choice, Quot.sound]`
- Name check (`check_blueprint.py --root ../blueprint --check-names` from formalization_Yangyang/):
  - `OK ../blueprint/nodes/GE-S5-displacement.md: 6 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/geodesics-bridges-statement-v1.md: 14 name(s) resolved, 0 unresolved`
  - `../campaign/reviews/geodesics-displacement-expansion-v1.md`: all 8 Lean identifiers resolved; the single flagged token on line 22 was the directory name formalization_Yangyang (non-Lean path token).

## Finding-by-finding review

### GE-S5-displacement (`GrassmannianYangyang.displacement`) — PASS

Reviewed `blueprint/nodes/GE-S5-displacement.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean`, and `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Displacement.lean` against the source passage (`paper/sections/05-selection.tex:18-24`, `overleaf/sections/05-selection.tex:6`), the statement inputs (`GE-D1-region.md`, `GE-D5-class.md`), the consumer and sibling nodes (`GE-L5.1.md`, `Frozen/Paper/MinimizingPeriod.lean`, `GE-S5-axis.md`), and the strict library reference (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean`).

1. **Source correspondence, abstract isometry input, and both output conjuncts.**
   - `GrassmannianYangyang.displacement` faithfully captures `paper/sections/05-selection.tex:18-24` (inventory items `I-S5-displacement` and `Unlabelled-P5-20`) as a `generalized` pure metric-space statement: for any `{Y : Type*} [MetricSpace Y]`, any isometric equivalence `d : Y ≃ᵢ Y`, points `x y : Y`, and reals `T L : ℝ`, assuming `hx : ∀ n : ℕ, dist x (d^[n] x) = n * T` and `hy : dist y (d y) ≤ L`, it concludes `(∀ n : ℕ, n * T ≤ 2 * dist x y + n * L) ∧ T ≤ L`.
   - The abstract isometry input `d : Y ≃ᵢ Y` imposes no orientability, primitivity, or Euler-characteristic restriction, matching the source remark ("The argument includes iterates and orientation-reversing deck transformations").
   - Both output conjuncts match the source and blueprint: the first conjunct gives the finite-iterate connector estimate `n * T ≤ 2 * dist x y + n * L` for every `n : ℕ` (including `n = 0` as well as all `n > 0`, matching `Unlabelled-P5-20`), and the second conjunct gives the asymptotic lower bound `T ≤ L` (`T ≤ B`).
   - `proof_inputs: []` is accurate: the axis distance law is abstracted as `hx`, while consumer `GE-L5.1` declares `proof_inputs: [GE-S5-displacement, GE-S5-axis]` and supplies the deck isometry and axis distance law at geometric instantiation.
   - Frozen module `Frozen/Paper/Displacement.lean` was modified from its frozen stub (`8ee03ea75c33ccc2ffebe38242373a3f851152ab`) only in the permitted way at `40122b7556d05d17fe58ae2ab2614f14cea45eaa`: importing `GrassmannianYangyang.Provider.Paper.Displacement` and delegating the proof body to `GrassmannianYangyang.Provider.displacement d x y T L hx hy`, preserving fingerprint `n1:000000004f50637d`.

2. **Adaptation of the original period estimate and provider proof route.**
   - Compared with `GrassmannianEquidistribution.displacement_le_of_axis` (`Axis.lean:30-46`, which assumes a group action `MulAction G Y` of isometries and returns only `T ≤ dist y (d • y)`) and `GrassmannianEquidistribution.period_le_displacement` (`Axis.lean:93-114`, the geometric wrapper), `Provider.displacement` cleanly adapts the proof to iterates `d^[n]` of an arbitrary `d : Y ≃ᵢ Y`, an explicit length upper bound `L` (`hy : dist y (d y) ≤ L`), and the two-conjunct conclusion.
   - Local `have` step iterDist (`Provider/Paper/Displacement.lean:16-19`) proves `dist (d^[n] a) (d^[n] b) = dist a b` by induction using `Function.iterate_succ_apply'` and `d.dist_eq`.
   - Local `have` step competitorBound (`lines 20-30`) proves `dist y (d^[n] y) ≤ n * L` by induction on `n` (base case `n = 0` by `simp`, successor step by `Function.iterate_succ_apply`, `dist_triangle`, iterated isometry, and `add_le_add ih hy`).
   - Local `have` step finiteBound (`lines 31-38`) derives `n * T ≤ 2 * dist x y + n * L` for all `n : ℕ` via `(hx n).symm`, `dist_triangle4`, iterated isometry, `dist_comm y x`, the competitor bound, and `two_mul` / `add_right_comm`.
   - The asymptotic bound `T ≤ L` (`lines 39-43`) proceeds by contradiction (`le_of_not_gt fun h ↦ ...`): `exists_nat_gt (2 * dist x y / (T - L))` produces `n : ℕ` with `2 * dist x y < n * T - n * L` via `div_lt_iff₀ (sub_pos.mpr h)` and `mul_sub`, contradicting the `n`-th finite bound via `sub_le_iff_le_add`. This cleanly avoids dividing by `n` and requires no auxiliary positivity assumptions on `T` or `L`.

3. **API and code quality.**
   - `Provider/Paper/Displacement.lean` is 45 lines total, well-documented, uses precise Mathlib imports (`Mathlib.Topology.MetricSpace.Isometry`, `Mathlib.Topology.Algebra.Order.Archimedean`), follows Mathlib argument conventions (`{Y : Type*} [MetricSpace Y]`), declares no unnamed instances or option overrides, and keeps the frozen paper-layer module completely thin (19 lines).

4. **Chronology and external-stub status.**
   - Verified via `git log --stat`:
     - `d559ac0e8`: statement candidate prepared (`Frozen/Paper/Displacement.lean` with `by sorry`).
     - `87fb2a9fd`: independent statement review PASS (`ctx_a222261f9c01`, `campaign/reviews/geodesics-bridges-statement-v1.md`).
     - `8ee03ea75`: `GE-S5-displacement` frozen.
     - `62b0e75e8`: `proof_inputs` updated to `[]` (abstract `hx`), `GE-L5.1` `proof_inputs += GE-S5-axis`.
     - `8513e6c0a`: proof expanded.
     - `220549e28`: independent expansion review PASS (`ctx_50ef878602fe`, `campaign/reviews/geodesics-displacement-expansion-v1.md`).
     - `5e80a968e`: `Provider/Paper/Displacement.lean` first committed (strictly after freeze and expansion review).
     - `40122b755`: frozen declaration linked to provider; status `formalized`.
     - `4ecff1f45`: scoped integration PASS manifest recorded (`campaign/reviews/geodesics-GE-S5-displacement-integration-v1.json`).
   - No external stubs (`conditional_on: {}`); standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).

No defects found.

## What was not checked

- Did not run any Lake build, `remote_verify.py`, `lake update`, or `cache get` (per task instructions: reuse existing mechanical evidence and pinned source without a Lake build).
- Did not inspect Mathlib internal proofs of `Function.iterate_succ_apply`, `Function.iterate_succ_apply'`, `dist_triangle`, `dist_triangle4`, `exists_nat_gt`, or `div_lt_iff₀`.
- Did not create a Git commit or modify any file other than this report and the single `acceptance` line appended to the Review log of `blueprint/nodes/GE-S5-displacement.md`.
