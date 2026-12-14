# Geodesics · GE-S5-displacement expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_91881b73a4e1`, Dispatch `ctx_50ef878602fe`, session `orca_session_id:715f3021-4cbf-49ce-9d85-19b53d7018e5`, terminal `structworker_508ef3e4-9908-40eb-acb9-6d0e9e0cb014`, Run `run_458a0e90ef7b` (assigning lead coordinator session `orca_session_id:43a6e245-df21-45c5-b6f8-31a56193f778`, Lead 6 provenance Task `task_0ea9d6c105ee` / Dispatch `ctx_e7f43c5d0ffd`). Authored nothing in `geodesics`.

## Per-node verdict

- `GE-S5-displacement` (`GrassmannianYangyang.displacement`): **PASS**

## Candidate receipt

```
commit 8513e6c0af6a5067a6907b0c0b8d86006826bd35
sha256 4feeb3b469bbf86ced437f5fa353309161a3f316dac7f995f4ad3e2f294528ee  blueprint/nodes/GE-S5-displacement.md
sha256 5cf23438e0f24ba29140b667306395c03150c485bfade4e17787588a1d1d4a92  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean
sha256 3cbf104c3bcaf19294e985dc256755f9912beb04d3ae0a30113e24fbc9ec013e  formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
(computed by: campaign_ops.py receipt-hashes --commit 8513e6c0af6a5067a6907b0c0b8d86006826bd35 blueprint/nodes/GE-S5-displacement.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean paper/sections/05-selection.tex)
```

Working-tree blobs of `blueprint/nodes/GE-S5-displacement.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean` matched commit `8513e6c0af6a5067a6907b0c0b8d86006826bd35` prior to appending the Review log line (`git diff 8513e6c0af6a5067a6907b0c0b8d86006826bd35 -- ...` was empty).

Mechanical checks run from `formalization_Yangyang` (no Lake build):

- `check_blueprint.py --root ../blueprint --proof-layout GE-S5-displacement`:
  `ok GE-S5-displacement: Proof layout as the sketch gate requires`
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-displacement.md`:
  `OK ../blueprint/nodes/GE-S5-displacement.md: 5 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 5 distinct name(s), 5 found in sources, 0 by Lean probe, 0 unresolved`

## Finding-by-finding review

### GE-S5-displacement (`GrassmannianYangyang.displacement`) — PASS

Reviewed `blueprint/nodes/GE-S5-displacement.md` against `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean`, `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean` (lines 30–46 and 93–114), `paper/sections/05-selection.tex:18-24`, the statement inputs (`GE-D1-region.md`, `GE-D5-class.md`), and the consumer/sibling nodes (`GE-L5.1.md`, `GE-S5-axis.md`).

1. **Frozen type and dependency structure.**
   - `GrassmannianYangyang.displacement` (`Displacement.lean:12–15`) is a pure metric-space theorem for `d : Y ≃ᵢ Y`, `x y : Y`, `T L : ℝ`, with hypotheses `hx : ∀ n : ℕ, dist x (d^[n] x) = n*T` and `hy : dist y (d y) ≤ L`, concluding `(∀ n : ℕ, n*T ≤ 2*dist x y + n*L) ∧ T ≤ L`.
   - `proof_inputs: []` (set by intake at `62b0e75e8`) is accurate: the axis distance law is abstracted as `hx`, and the geometric instantiation `GE-L5.1` declares `proof_inputs: [GE-S5-displacement, GE-S5-axis]` directly.

2. **Step 1 — Iterated displacement induction including `n = 0`.**
   - Base case `n = 0`: `d^[0] y = y`, so `dist y (d^[0] y) = dist y y = 0 = (0 : ℕ) * L`. Valid without any extra sign hypothesis on `L`.
   - Successor step `n + 1`: `Function.iterate_succ_apply` gives `d^[n + 1] y = d^[n] (d y)`. The triangle inequality with midpoint `d^[n] y` yields `dist y (d^[n + 1] y) ≤ dist y (d^[n] y) + dist (d^[n] y) (d^[n] (d y))`.
   - Every iterate `d^[n]` is an isometry by induction from the identity and composition of isometries (matching `d.isometry.iterate n`), so `dist (d^[n] y) (d^[n] (d y)) = dist y (d y) ≤ L`. Combining with the induction hypothesis `dist y (d^[n] y) ≤ n * L` and the natural cast `(n + 1 : ℕ) = (n : ℝ) + 1` gives `dist y (d^[n + 1] y) ≤ (n + 1) * L`.
   - Cleanly adapts `Axis.lean:34–40` from `MulAction G Y` (`pow_succ, mul_smul`) to `d : Y ≃ᵢ Y` iterates and the upper-bound parameter `L`.

3. **Step 2 — Connector estimate for all `n : ℕ`.**
   - Applies `dist_triangle4 x y (d^[n] y) (d^[n] x)` to obtain `dist x (d^[n] x) ≤ dist x y + dist y (d^[n] y) + dist (d^[n] y) (d^[n] x)`.
   - Rewrites the left-hand side via `hx n` to `n * T`, bounds the middle term by `n * L` via Step 1, and uses isometry of `d^[n]` plus `dist_comm` to rewrite `dist (d^[n] y) (d^[n] x) = dist y x = dist x y`.
   - Collecting terms yields `n * T ≤ 2 * dist x y + n * L` for all `n : ℕ` (including `n = 0`), directly proving the first conjunct of `GrassmannianYangyang.displacement` and matching `paper/sections/05-selection.tex:18–22` and `Axis.lean:44–46`.

4. **Step 3 — Archimedean contradiction for `T ≤ L`.**
   - Assumes `L < T`, sets `a = T - L > 0` and `D = 2 * dist x y`, and applies `exists_nat_gt` to `D / a` to obtain `n : ℕ` with `D / a < n`.
   - Multiplying by `a > 0` (`div_lt_iff₀`) yields `D < n * a = n * T - n * L`, contradicting Step 2 (`n * T - n * L ≤ D`).
   - Proves the second conjunct `T ≤ L` without dividing by `n` or requiring `n > 0`, faithfully adapting `Axis.lean:41–46` and formalizing the limiting step of `paper/sections/05-selection.tex:23–24`.

5. **Lean correspondence and Open issues.**
   - Lean correspondence accurately contrasts `GrassmannianEquidistribution.displacement_le_of_axis` (`Axis.lean:30–46`, group action with exact displacement `dist y (d • y)`) and `GrassmannianEquidistribution.period_le_displacement` (`Axis.lean:93–114`, geometric axis wrapper) with the frozen `GrassmannianYangyang.displacement` (isometric equivalence, parameter `L`, two-conjunct conclusion, geometric instantiation in `GE-L5.1`).
   - Open issues properly marks `[filled]` for making the `n = 0` iteration case and the positive-denominator Archimedean step explicit.

No defects found.

## What was not checked

- Did not run any Lake build, `check_blueprint.py --review` Lean probe, `lake update`, or `cache get` (per task instructions: review using pinned sources without a Lake build).
- Did not inspect Mathlib internal proofs of `Function.iterate_succ_apply`, `dist_triangle4`, or `exists_nat_gt`.
- Did not create a Git commit or modify any file other than this report and the single `expansion` line appended to the Review log of `blueprint/nodes/GE-S5-displacement.md`.
