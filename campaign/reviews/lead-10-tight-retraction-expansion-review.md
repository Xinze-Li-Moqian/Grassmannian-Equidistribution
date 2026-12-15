# Lead 10 Tight-Span Retraction Expansion Review

## Provenance and Scope

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / effort `default`, role `reviewer`, stage `expansion`
- **Session / Task / Dispatch / Terminal:** `orca_session_id:e69321d7-0774-4f30-b8cb-ce41d3a8ad9d` / `task_9d8acb9101ad` / `ctx_d255b21a6baa` / `structworker_54bbef29-9646-4dc9-89c6-96e29101e97a`
- **Independence:** Fresh review session; authored nothing in package `literature` or the candidate commit.
- **Package / Scope:** `literature` / `expansion` review of `GE-X-morse-TightRetraction` (natural-language proof expansion against the frozen statement `existsTightRetraction` and frozen input `IsTightFunction`). No Lean proof is in scope.
- **Assigning lead:** Run `run:run_e27c9cc4c701` (source lead continuation Task `task_005c2ad35f93`, Dispatch `ctx_92c4adedebae`)
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`
- **Reviewed candidate commit:** `3b9e16a9b3834324d8d73eb573de6c4a0bd717ea` (`Expand four frozen tight-span lemmas`)

## Summary Verdict

| Node ID | Lean Declaration | Frozen Fingerprint | Scope | Verdict |
| --- | --- | --- | --- | --- |
| `GE-X-morse-TightRetraction` | `GrassmannianYangyang.Hyperbolic.existsTightRetraction` | `n1:00000000da319b4f` | `expansion` | **PASS** |

`GE-X-morse-TightRetraction` **PASSES** independent expansion review.

## Reviewed Candidate Hashes

Computed via `campaign_ops.py receipt-hashes --commit 3b9e16a9b3834324d8d73eb573de6c4a0bd717ea ...`:

```text
commit 3b9e16a9b3834324d8d73eb573de6c4a0bd717ea
sha256 076a9ae558642647636d6ae176930407e723f1f96d801901828c98cda5ddff49  blueprint/nodes/GE-X-morse-TightRetraction.md
sha256 d4ef18ecec0d805da5d678301e8095ad0b352de2c073f2b521cc7b6106f32d17  blueprint/nodes/GE-X-morse-TightFunction.md
sha256 a67a80abe163f8c0d299b6a1ca0e8ee4027e7ba858f18a7c9ace641380b85c30  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightRetraction.lean
sha256 72808953360cf52ad1dedf8f87d0478201fa53f594a18709faa84649ca2cb583  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightFunction.lean
```

Confirmed `git diff 3b9e16a9b3834324d8d73eb573de6c4a0bd717ea` on all four files was empty prior to appending the Review log verdict line.

## Mechanical Verification Receipts

1. **Proof layout check** (`python3 .../check_blueprint.py --proof-layout GE-X-morse-TightRetraction`, exit code `0`):
   - `ok GE-X-morse-TightRetraction: Proof layout as the sketch gate requires`
2. **Frozen input and target statement checks** (checked active `lean`/`lake` process count = `0` first; ran sequentially from `formalization_Yangyang/` with `python3 .../check_blueprint.py --root ../blueprint --no-build --review <ID>`, exit code `0`):
   - `GE-X-morse-TightFunction` (`GrassmannianYangyang.Hyperbolic.IsTightFunction`, `[statement checked]`, zero elisions `⋯`, `1 consumer-use block(s) elaborate downstream`):
     ```lean
     {X : Type u_1} → [MetricSpace.{u_1} X] → (X → ℝ) → Prop
     -- definition body (proof subterms elided) --
     fun {X : Type u_1} [MetricSpace.{u_1} X] (f : X → ℝ) =>
       (∀ (x y : X), LE.le.{0} (Dist.dist.{u_1} x y) (HAdd.hAdd.{0, 0, 0} (f x) (f y))) ∧
         ∀ (x : X), Eq.{1} (⨆ (y : X), HSub.hSub.{0, 0, 0} (Dist.dist.{u_1} x y) (f y)) (f x)
     ```
   - `GE-X-morse-TightRetraction` (`GrassmannianYangyang.Hyperbolic.existsTightRetraction`, `[statement checked]`, zero elisions `⋯`):
     ```lean
     ∀ {X : Type u_1} [inst : MetricSpace.{u_1} X] [Nonempty.{u_1 + 1} X],
       have A := fun (f : X → ℝ) => ∀ (x y : X), LE.le.{0} (Dist.dist.{u_1} x y) (HAdd.hAdd.{0, 0, 0} (f x) (f y));
       ∃ (P : (X → ℝ) → X → ℝ),
         (∀ (f : X → ℝ), A f → GrassmannianYangyang.Hyperbolic.IsTightFunction.{u_1} (P f)) ∧
           (∀ (f : X → ℝ), GrassmannianYangyang.Hyperbolic.IsTightFunction.{u_1} f → Eq.{u_1 + 1} (P f) f) ∧
             ∀ (f g : X → ℝ) (r : ℝ),
               A f →
                 A g →
                   (∀ (x : X), LE.le.{0} (abs.{0} (HSub.hSub.{0, 0, 0} (f x) (g x))) r) →
                     ∀ (x : X), LE.le.{0} (abs.{0} (HSub.hSub.{0, 0, 0} (P f x) (P g x))) r
     ```

## Finding-by-Finding Expansion Review (`GE-X-morse-TightRetraction`)

- **Frozen input alignment (`GE-X-morse-TightFunction`):** The frozen body of `IsTightFunction f` is exact conjunction of pairwise domination `A f` (`∀ x y, dist x y ≤ f x + f y`) and the fixed-dual equation `∀ x, (⨆ y : X, dist x y - f y) = f x`. Every property the proof attributes to `IsTightFunction` is read directly off this Lean body. No other frozen inputs are needed (`proof_inputs: []` is accurate).
- **Step 1 (Dual supremum: finiteness, order reversal, uniform error preservation):**
  - Under `A f` and `[Nonempty X]`, `{dist x y - f y | y : X}` is nonempty and bounded above by `f x` (`dist x y - f y ≤ f x`), establishing `BddAbove` so `f^* x := ⨆ y : X, dist x y - f y` is a genuine finite real supremum satisfying `f^* x ≤ f x`.
  - For admissible `f ≤ g`, termwise comparison `dist x y - g y ≤ dist x y - f y ≤ f^* x` (using `BddAbove` for `f`) and `Nonempty X` give `g^* ≤ f^*`.
  - For admissible `f, g` with `∀ y, |f y - g y| ≤ r`, `dist x y - f y ≤ dist x y - g y + r ≤ g^* x + r` (using `BddAbove` for `g`), hence `f^* x ≤ g^* x + r`; symmetry yields `|f^* x - g^* x| ≤ r`.
  - **Assessment:** Sound and complete; all `ConditionallyCompleteLattice ℝ` side conditions (`Nonempty`, `BddAbove`) are explicitly accounted for.
- **Step 2 (Averaging `B f = (f + f^*) / 2`: admissibility, pointwise decrease, nonnegativity, uniform error):**
  - For admissible `f` and any `x, y : X`, `BddAbove` gives `dist y x - f x ≤ f^* y` (so `dist x y ≤ f x + f^* y` by symmetry of `dist`) and `dist x y - f y ≤ f^* x` (so `dist x y ≤ f^* x + f y`). Averaging yields `dist x y ≤ B f x + B f y`, proving `A (B f)`.
  - `f^* ≤ f` gives `B f ≤ f`.
  - Diagonal admissibility `0 = dist x x ≤ f x + f x` gives `0 ≤ f x` for all `x`.
  - Triangle inequality on `(f - g)/2 + (f^* - g^*)/2` with Step 1's dual bound gives `|B f x - B g x| ≤ r`.
  - **Assessment:** Sound and complete.
- **Step 3 (Decreasing infimum `P f x = ⨅ n : ℕ, (B^[n] f) x`: admissibility and fixed-point inequality):**
  - Induction via Step 2 gives `A (f_n)`, `0 ≤ f_n x` (establishing `BddBelow` for `n ↦ f_n x`, while `ℕ` is nonempty), and `f_{n+1} ≤ f_n` (antitone in `n`).
  - For arbitrary `m, n : ℕ`, admissibility of `f_{max m n}` and monotonicity give `dist x y ≤ f_{max m n} x + f_{max m n} y ≤ f_n x + f_m y`. Taking `⨅ m` and then `⨅ n` separately yields `dist x y ≤ P f x + P f y`, so `A (P f)` holds and Step 1 gives `P(f)^* ≤ P(f)`.
  - Since `BddBelow` gives `P f ≤ f_n`, Step 1's order reversal on admissible `P f` and `f_n` gives `f_n^* ≤ P(f)^*`. Then `P f x ≤ f_{n+1} x = (f_n x + f_n^* x) / 2 ≤ (f_n x + P(f)^* x) / 2`, so `2 * P f x - P(f)^* x ≤ f_n x` for every `n`. Taking `⨅ n` gives `2 * P f x - P(f)^* x ≤ P f x`, hence `P f x ≤ P(f)^* x`.
  - Combining `A (P f)` with `P(f)^* = P(f)` proves `IsTightFunction (P f)`.
  - **Assessment:** Sound, elementary, and directly formalizable in Lean without topology or limit machinery.
- **Step 4 (Single total retraction fixing tight functions and nonexpansive on `A`):**
  - If `IsTightFunction f`, then `f^* = f`, hence `B f = f`, `f_n = f` for all `n`, and `P f x = ⨅ n : ℕ, f x = f x` (`ciInf_const`), so `P f = f`.
  - For admissible `f, g` with `∀ x, |f x - g x| ≤ r`, induction via Step 2 gives `|f_n x - g_n x| ≤ r`, so `P f x - r ≤ f_n x - r ≤ g_n x` for every `n`; taking `⨅ n` yields `P f x - r ≤ P g x`, and symmetry yields `|P f x - P g x| ≤ r`. (Under `[Nonempty X]`, the hypothesis is vacuous when `r < 0` and the algebraic derivation holds unconditionally.)
  - Defining `P f x := ⨅ n : ℕ, (B^[n] f) x` gives a single total function `(X → ℝ) → (X → ℝ)` whose three stated properties hold on admissible/tight inputs, matching the exact frozen type of `existsTightRetraction`.
  - **Assessment:** Sound and complete; a worker can formalize all four steps directly without consulting Lang's paper.

## Open Issues / Gaps

- None. No mathematical errors, missing side conditions, or unrecorded source gaps were found.

## What Was Not Checked

- **No Lean proof or build:** Per scope `expansion`, no provider Lean proof was written or checked (`--lean` / `--deep` / `lake build` were not run).
- **External Lang PDF (`arXiv:1107.5971v2`):** No local PDF copy was present in the repository and it was not downloaded; the mathematical argument and its correspondence to Lang's iterated averaged-dual retraction (Proposition 3.1) were verified from first principles against the frozen `IsTightFunction` and `existsTightRetraction` declarations.
- **Other nodes in commit `3b9e16a9b383`:** Only `GE-X-morse-TightRetraction` was in scope (`GE-X-morse-TightMetric`, `GE-X-morse-TightGeodesic`, and `GE-X-morse-TightFourPoint` were not reviewed).
