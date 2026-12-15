# Lead 16 Morse Replacement Mesh Acceptance Review

## Provenance and Scope

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / effort `default`, role `reviewer`, stage `acceptance`
- **Session / Task / Dispatch / Terminal:** `orca_session_id:a28db6a4-15d4-474b-85a0-f6f1b674ca76` / `task_f5c1d62ce300` / `ctx_9c9324c6eb63` / `structworker_c33b5403-d027-4272-8f5f-29bbce5c41b5`
- **Independence:** Fresh review session; authored nothing in package `literature` or the reviewed candidate. Recorded node contributor at launch: `codex`.
- **Package / Scope:** `literature` / `acceptance` review of `GE-X-morse-ReplacementMesh` (interface version 1) against Isabelle AFP `Isometries.thy`, `quasi_geodesic_made_lipschitz` (lines 2529–2642), local raw copy `.lake/logs/lead8-Isometries.thy`, and the expanded blueprint route.
- **Assigning lead:** Lead 16, Run `run:run_02786923ea2d` (source Task `task_5a8f425ef6ff`, Dispatch `ctx_570ece379b9a`)
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`
- **Reviewed commits:**
  - Candidate (integration check): `14134dda50e66a05c6c8007d0ff850e2f810e9a3` (`Integration check for GE-X-morse-ReplacementMesh`)
  - Canonical link/status commit: `445d038850d2d18e0082aa0f7989e97280e1a1c2` (`Link GE-X-morse-ReplacementMesh to its provider; sketched, formalized`)
  - Provider commit: `afe0376f98e5231ea7cd718aeee82ab741e0623c` (`Prove the Lipschitz replacement parameter mesh`)
  - Freeze commit: `48987f7f90eba14655f760c2371374dd356e6408` (`Freeze GE-X-morse-ReplacementMesh (review ctx_95a81ff11068)`)
- **Conditional on external stubs:** None (`conditional_on: {}` in the PASS integration manifest).

## Summary Verdict

| Node ID | Lean Declaration | Provider Declaration | Conditional On | Verdict |
| --- | --- | --- | --- | --- |
| `GE-X-morse-ReplacementMesh` | `GrassmannianYangyang.Hyperbolic.existsReplacementMesh` | `GrassmannianYangyang.Library.Hyperbolic.existsReplacementMesh` | none | **PASS** |

## Reviewed Candidate Hashes

Computed via `campaign_ops.py receipt-hashes --commit 14134dda50e66a05c6c8007d0ff850e2f810e9a3 blueprint/nodes/GE-X-morse-ReplacementMesh.md formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementMesh.lean formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ReplacementMesh.lean campaign/reviews/lead-10-morse-mesh-statement-review.md campaign/reviews/literature-integration-GE-X-morse-ReplacementMesh.json`:

```text
commit 14134dda50e66a05c6c8007d0ff850e2f810e9a3
sha256 af2618b6f8c605a47aec8d15ebcc6a4fa450a842f77ca78f728a4ef50388f072  blueprint/nodes/GE-X-morse-ReplacementMesh.md
sha256 0dfbf023bd002648aca8f69440f82154b1d7cb90507f211ede8069571a6a7b7f  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementMesh.lean
sha256 ebd7ade11993cb3e18576862ea17b0509489403d1631c71fdb92651c73d1724a  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ReplacementMesh.lean
sha256 ed1ec8eb3637c96382f21ff2cc2418ee3238da0f3c105ab702c273593661a27a  campaign/reviews/lead-10-morse-mesh-statement-review.md
sha256 6a3fd7e85271ebcca606b153f9d010171cb4c0a82575fec6219dec797cc7fbf9  campaign/reviews/literature-integration-GE-X-morse-ReplacementMesh.json
```

Additional local files read (`shasum -a 256 .lake/logs/lead8-Isometries.thy formalization_Yangyang/.lake/logs/lead-16-replacement-mesh-integration.json`):

```text
f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952  .lake/logs/lead8-Isometries.thy
cf4ab331abf0910ae113cacfac81814ba7481f0fa8a8fa52b4c494cc40ac8fef  formalization_Yangyang/.lake/logs/lead-16-replacement-mesh-integration.json
```

## Mechanical Evidence and Chronology Receipts

1. **Scoped integration manifest (reused, not rebuilt):**
   - `formalization_Yangyang/.lake/logs/lead-16-replacement-mesh-integration.json` (`commit`: `14134dda50e66a05c6c8007d0ff850e2f810e9a3`, `verdict`: `PASS`, `failed`: `[]`, `conditional_on`: `{}`) and `campaign/reviews/literature-integration-GE-X-morse-ReplacementMesh.json` (`commit`: `445d038850d2d18e0082aa0f7989e97280e1a1c2`, `verdict`: `PASS`).
   - All recorded checks pass (`status`, `node-gates`, `lean: proved`, `fingerprints: n1:00000000cb9e745d`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality` with linters enabled and 0 findings, `joint-import`, `holes`, `config-pins`).
   - All file hashes recorded in `file-hashes` match `receipt-hashes` at `14134dda50e66a05c6c8007d0ff850e2f810e9a3`.
2. **Git chronology (`git log --oneline --stat` on node, frozen, and provider files):**
   - `291ce0483`: node and frozen stub created.
   - `82b0e99d0`: statement review (`ctx_95a81ff11068`, PASS) published.
   - `48987f7f9`: node frozen (`n1:00000000cb9e745d`).
   - `bb5ee2b0d`: proof expanded in node file.
   - `afe0376f9`: provider `Library/Hyperbolic/ReplacementMesh.lean` first committed (strictly after freeze).
   - `445d03885`: frozen stub linked to provider and status set to `formalized`.
   - `14134dda5`: integration check manifest committed.
3. **Cited-report name check:**
   - Command: `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-10-morse-mesh-statement-review.md ../blueprint/nodes/GE-X-morse-ReplacementMesh.md`
   - Result:
     - `OK ../blueprint/nodes/GE-X-morse-ReplacementMesh.md: 1 name(s) resolved, 0 unresolved`
     - `FAIL ../campaign/reviews/lead-10-morse-mesh-statement-review.md: 3 of 5 name(s) unresolved: Isometries.thy (line 8); quasi_geodesic_made_lipschitz (line 8); quasi_geodesic_made_lipschitz (line 72); quasi_geodesic_made_lipschitz (line 73); Isometries.thy (line 79); divByZero (line 82)`
   - Assessment: Every Lean declaration name in both files resolved. The 3 tokens flagged in `lead-10-morse-mesh-statement-review.md` are Isabelle AFP source identifiers (`Isometries.thy`, `quasi_geodesic_made_lipschitz`) and the `check_blueprint.py` warning label (`divByZero`), not unresolved Lean declarations. Non-blocking false positive of `--check-names` on non-Lean backticked tokens.

## Per-Node Review: `GE-X-morse-ReplacementMesh` — **PASS**

### 1. Source Correspondence
- Inspected `.lake/logs/lead8-Isometries.thy` lines 2333 and 2529–2642 (`quasi_geodesic_made_lipschitz`, Case 4).
- Case 4 assumes `C > 0`, `lambda ≥ 1`, and `a + 2 * C / lambda < b`. Writing `h = C / lambda` gives the exact Lean hypotheses `(hh : 0 < h)` and `(hab : a + 2 * h < b)`.
- AFP defines `N = floor((b - a) / h) - 2 ≥ 0`, `p_AFP t = a + h * t` for `t ∈ {0..N}`, `b' = (b + p_AFP N) / 2`, and `A = p_AFP ` {0..N} ∪ {b', b}`, then proves `nx` (`next_in A x = x + h` for `x ∈ A \ {b, b', p_AFP N}`, lines 2577–2615) and `gap` (`next_in A x - x ∈ [h, 3h/2]` for `x ∈ A \ {b}`, lines 2632–2641).
- The Lean theorem `existsReplacementMesh` faithfully encodes `A`, `nx`, and `gap` in indexed form (`n = N + 2`, `0 < n`, `p 0 = a`, `p n = b`, `∀ i < n, h ≤ p (i+1) - p i ≤ 3*h/2`, and `∀ i, i+2 < n → p (i+1) - p i = h`).
- The statement omits equality of the two final tail widths (`p (n - 1) - p (n - 2) = p n - p (n - 1)`), while the provider's construction makes them equal (`(b - q N) / 2`). As noted in `## Open issues` and verified against AFP lines 2643–3161 and planned consumers (`GE-X-morse-ReplacementInterpolation`, `GE-X-morse-ContinuousReplacement`), tail equality is never needed downstream.
- `divByZero` note: the only division in the statement is `(3 * h) / 2` (nonzero literal denominator `2`), and in the provider proof the only divisions are `(b - a) / h` (with `hh : 0 < h`) and `/ 2`. Completely safe.

### 2. Proof Validity, Expanded Route Correspondence, and `n = 2` Edge Case
- Read `formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ReplacementMesh.lean` (lines 1–67) and `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementMesh.lean` (lines 1–24) in full.
- **Route match:** The provider follows the blueprint's Steps 1–2 directly:
  - Step 1: `n := ⌊(b - a) / h⌋₊`, `ratio_gt : 2 < (b - a) / h`, `hn : 2 ≤ n`, `N := n - 2`, `hN : N + 2 = n`, `hN_cast : (n : ℝ) = (N : ℝ) + 2`, floor bounds `floor_le` and `lt_floor_succ`, scaled by `hh : 0 < h` to yield `half_tail : h ≤ (b - q N) / 2 ∧ (b - q N) / 2 ≤ 3 * h / 2` with `q i := a + i * h`.
  - Step 2: `p i := if i ≤ N then q i else if i = N + 1 then (q N + b) / 2 else b`, `early_width`, `midpoint`, `endpoint`, and case split on `i < N` vs `i = N ∨ i = N + 1`.
- **Edge case `n = 2` (when `2 * h < b - a < 3 * h`):**
  - `hn : 2 ≤ 2` holds, `N = 2 - 2 = 0`, `hN : 0 + 2 = 2` (no `Nat` underflow before casting).
  - `0 < n` (`0 < 2`), `p 0 = q 0 = a`, `p 1 = (q 0 + b) / 2 = (a + b) / 2`, `p 2 = b`.
  - For `i < 2`: `i < 0` is false; `i = 0` gives `p 1 - p 0 = (b - a) / 2 ∈ [h, 3h/2]`; `i = 1` gives `p 2 - p 1 = (b - a) / 2 ∈ [h, 3h/2]`.
  - Early-cell condition `∀ i, i + 2 < 2 → ...` is vacuously true (`omega` closes `i < 0`).
- **Frozen link:** `Frozen/Hyperbolic/ReplacementMesh.lean` delegates in one line to `GrassmannianYangyang.Library.Hyperbolic.existsReplacementMesh a b h hh hab`, with no type drift or extra imports.

### 3. Library API and Code Quality
- **Layering and interface:** Clean `layer: library` placement (`GrassmannianYangyang.Library.Hyperbolic.ReplacementMesh`), single exported theorem with clear docstring, minimal imports (`Mathlib.Basic.Real.Basic`, `Mathlib.Algebra.Order.Archimedean.Real.Basic`, `Mathlib.Tactic.Linarith`), 67 lines total.
- **Clarity and style:** Short, direct, readable proof using `linarith only [...]`, `omega`, `ring`, `simp only [...]` (and terminal `simp [p, ...]`). Zero linter or quality warnings; zero `sorry`, `admit`, `axiom`, or `set_option`.
- **Consumer fit:** Provides `0 < n`, `p 0 = a`, `p n = b`, and positive cell widths `h ≤ p (i+1) - p i` (hence `0 < p (i+1) - p i` with `hh : 0 < h`), matching `GE-X-morse-ReplacementInterpolation` cleanly.

## What Was Not Checked

- **No local Lean rebuild or global audit:** Per assignment instructions, the PASS scoped integration manifest (`formalization_Yangyang/.lake/logs/lead-16-replacement-mesh-integration.json`) and its logs were reused without rerunning `lake build`, `integration_check.py`, or `remote_verify.py`.
- **Full-project root import / axiom closure:** `import-closure` notes that neither `ReplacementMesh` module is yet imported by the root `GrassmannianYangyang.lean`; global build and axiom audit belong to milestone verification (`remote_verify.py`).
