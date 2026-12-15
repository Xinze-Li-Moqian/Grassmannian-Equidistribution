# Lead 10 Morse Interpolation Mesh Statement Review

## Provenance and Scope

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / effort `default`, role `reviewer`, stage `statement`
- **Session / Task / Dispatch / Terminal:** `orca_session_id:ef8657f2-0be4-40b4-a54a-73ee33e9bcdc` / `task_eef5f1f167a8` / `ctx_95a81ff11068` / `structworker_6d63e377-6eef-4ac3-9295-8bf2111b8c6b`
- **Independence:** Fresh review session; authored nothing in package `literature` or the candidate commit.
- **Package / Scope:** `literature` / pre-freeze `statement` review of `GE-X-morse-ReplacementMesh` against the indexed adaptation of AFP `Isometries.thy`, `quasi_geodesic_made_lipschitz` (lines 2529–2642).
- **Assigning lead:** Run `run:run_e27c9cc4c701` (source Task `task_246afa2aa004`, Dispatch `ctx_ba3e352a9d6f`)
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`
- **Reviewed candidate commit:** `291ce04837419a6a85d78c303439c3fc7e4e4f11` (`Specify Morse tracking child statements and expand the root proof`)

## Summary Verdict

| Node ID | Lean Declaration | Module | Verdict |
| --- | --- | --- | --- |
| `GE-X-morse-ReplacementMesh` | `GrassmannianYangyang.Hyperbolic.existsReplacementMesh` | `GrassmannianYangyang.Frozen.Hyperbolic.ReplacementMesh` | **PASS** |

## Reviewed Candidate Hashes

Computed via `campaign_ops.py receipt-hashes --commit 291ce04837419a6a85d78c303439c3fc7e4e4f11 blueprint/nodes/GE-X-morse-ReplacementMesh.md formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementMesh.lean`:

```text
commit 291ce04837419a6a85d78c303439c3fc7e4e4f11
sha256 d365d25771ee3fb523f2b5568f88982a60b44c5d94c4aeef0bf39762b26c2d7a  blueprint/nodes/GE-X-morse-ReplacementMesh.md
sha256 6214d888dd69813919a2a6d745280ec8d7d5ae92f8fd8b1855283ca1aaa0fbf6  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementMesh.lean
```

Local AFP source snapshot (`shasum -a 256 .lake/logs/lead8-Isometries.thy`):

```text
f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952  .lake/logs/lead8-Isometries.thy
```

## Mechanical Verification Receipts

1. Active Lean process check before running the checker: `0` active Lean processes.
2. Statement review command:
   ```sh
   cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-X-morse-ReplacementMesh
   ```
   - Exit code: `0`
   - Status header: `# GE-X-morse-ReplacementMesh: GrassmannianYangyang.Hyperbolic.existsReplacementMesh  [statement checked]`
   - Completeness: complete elaborated type with **zero elisions (`⋯`)** and no printer failure or fallback markers.
   - Checker warning flag: `divByZero: x / 0 = 0` (inspected below; harmless).
   - No external review packets or reports are cited in `blueprint/nodes/GE-X-morse-ReplacementMesh.md`.

## Per-Node Review

### `GE-X-morse-ReplacementMesh` — **PASS**

- **Declaration:** `GrassmannianYangyang.Hyperbolic.existsReplacementMesh` in `GrassmannianYangyang.Frozen.Hyperbolic.ReplacementMesh`
- **Elaborated print (complete, zero elisions):**
  ```lean
  ∀ (a b h : ℝ),
    LT.lt.{0} (0 : ℝ) h →
      LT.lt.{0} (HAdd.hAdd.{0, 0, 0} a (HMul.hMul.{0, 0, 0} (2 : ℝ) h)) b →
        ∃ (n : ℕ) (p : ℕ → ℝ),
          LT.lt.{0} (0 : ℕ) n ∧
            Eq.{1} (p (0 : ℕ)) a ∧
              Eq.{1} (p n) b ∧
                (∀ (i : ℕ),
                    LT.lt.{0} i n →
                      LE.le.{0} h (HSub.hSub.{0, 0, 0} (p (HAdd.hAdd.{0, 0, 0} i (1 : ℕ))) (p i)) ∧
                        LE.le.{0} (HSub.hSub.{0, 0, 0} (p (HAdd.hAdd.{0, 0, 0} i (1 : ℕ))) (p i))
                          (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (3 : ℝ) h) (2 : ℝ))) ∧
                  ∀ (i : ℕ),
                    LT.lt.{0} (HAdd.hAdd.{0, 0, 0} i (2 : ℕ)) n →
                      Eq.{1} (HSub.hSub.{0, 0, 0} (p (HAdd.hAdd.{0, 0, 0} i (1 : ℕ))) (p i)) h
  ```

- **Source comparison (`.lake/logs/lead8-Isometries.thy`, `quasi_geodesic_made_lipschitz`, lines 2333 and 2529–2642):**
  - **Hypotheses:** Case 4 of `quasi_geodesic_made_lipschitz` (line 2333, lines 2534–2536) assumes `C > 0`, `lambda ≥ 1`, and `a + 2 * C / lambda < b`. Parameterizing by `h = C / lambda` yields `0 < h` and `a + 2 * h < b`, which are the exact hypotheses `(hh : 0 < h)` and `(hab : a + 2*h < b)`.
  - **Construction and witness validity:** In AFP lines 2539–2565, `N = floor((b - a) / h) - 2 ≥ 0`, `p_AFP t = a + h * t` for `t ∈ {0..N}`, `b - p_AFP N ∈ [2h, 3h)` (line 2555), `b' = (b + p_AFP N) / 2` (line 2559), and `A = p_AFP ` {0..N} ∪ {b', b}` (line 2565). Indexing `A` by `k ∈ {0, …, n}` with `n = N + 2 = ⌊(b - a) / h⌋₊ ≥ 2` gives `0 < n`, `p 0 = a`, `p n = b`, exact cell width `h` for `0 ≤ i < N` (i.e. `i + 2 < n`), and tail widths `b' - p N = b - b' = (b - p N) / 2 ∈ [h, 3h/2]` for `i ∈ {N, N + 1}`. Thus the statement is mathematically true and faithfully captures the AFP mesh.
  - **Conclusions vs. AFP `gap` and `nx`:**
    - `0 < n`, `p 0 = a`, `p n = b`: exact indexed counterpart of `A ⊆ {a..b}`, `a ∈ A`, `b ∈ A`, `a < b` (lines 2567–2575). (Moreover `2 ≤ n` is automatically implied by `a + 2*h < b` and the `3*h/2` upper width bound.)
    - `∀ i : ℕ, i < n → h ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3*h/2`: exact indexed counterpart of `gap` (lines 2632–2641), `next_in A x - x ∈ {C/lambda .. 3/2 * C/lambda}` for `x ∈ A - {b}`.
    - `∀ i : ℕ, i+2 < n → p (i+1) - p i = h`: exact indexed counterpart of `nx` (lines 2577–2615), `next_in A x = x + C/lambda` for `x ∈ A \ {b, b', p N}`.
  - **Non-blocking observation on tail equality:** The node prose mentions "two equal tail cells", whereas the Lean statement omits `p (n - 1) - p (n - 2) = p n - p (n - 1)` and retains only the `[h, 3*h/2]` width bounds on all cells. Inspection of AFP `Isometries.thy` lines 2643–3161 confirms that equality of the two tail widths is never used after line 2642 (only `gap` and `nx` are used), and the planned downstream nodes (`GE-X-morse-ReplacementInterpolation`, `GE-X-morse-ReplacementUpper`, `GE-X-morse-ReplacementLower`) require exactly the stated conjuncts.

- **Lean-specific operation and type checks:**
  - **`divByZero`:** The only division in the elaborated term is `HDiv.hDiv (HMul.hMul (3 : ℝ) h) (2 : ℝ)`, whose denominator is the nonzero literal `(2 : ℝ)`. Safe.
  - **Natural number arithmetic:** No `Nat` subtraction appears anywhere in the statement; the early-cell condition is written `i + 2 < n` rather than `i < n - 2`, avoiding truncated subtraction hazards.
  - **Types and coercions:** `a b h : ℝ`, `n i : ℕ`, `p : ℕ → ℝ`; all comparisons and arithmetic match the intended real/natural types with no unintended coercions.

- **Node match:** The Lean declaration in `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementMesh.lean` matches the code block in `blueprint/nodes/GE-X-morse-ReplacementMesh.md` verbatim.

## What Was Not Checked

- **No proof verdict or build audit:** Per scope `statement`, no proof, `--lean`, `--deep`, or full `lake build` check was performed.
- **Downstream consumer elaboration:** No `consumer-uses` block is present in `GE-X-morse-ReplacementMesh.md` (its planned consumers are not yet frozen); compatibility with `GE-X-morse-ReplacementInterpolation`, `GE-X-morse-ReplacementUpper`, `GE-X-morse-ReplacementLower`, and `GE-X-morse-ContinuousReplacement` was verified by inspecting their blueprint node statements.
