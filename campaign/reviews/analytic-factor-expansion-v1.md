# Independent Expansion Review: `analytic-factor-expansion-v1`

## Provenance and Scope

- **Package**: `analytic`
- **Stage / Scope**: `expansion` (pre-sketch independent review, required because `GE-S3-factor` has `difficulty: hard`)
- **Reviewer**: `ctx_caea3dee4e50` (`antigravity`, Gemini 4 Neon (Medium), effort `default`; Task `task_bf68755d232c`, Dispatch `ctx_caea3dee4e50`, Orca session `orca_session_id:80ad5313-7473-4bf3-bdf7-3b6f82eaa500`, terminal handle `structworker_204d0001-d167-426d-b4a1-8b20b3f4daf0`)
- **Independence**: Confirmed. Contributors recorded in launches for `analytic` are `codex` (`codex/gpt-6.3-astra`, including expansion author `ctx_dfc79ede02f1`); this reviewer authored nothing in `analytic`.
- **Candidate commit**: `911fd7f357148b5697c897f1364b6915974cc653` (*orchestrator: expansion GE-S3-factor* on `formalize-thm11`). Verified `git diff 911fd7f357148b5697c897f1364b6915974cc653` was empty on both `blueprint/nodes/GE-S3-factor.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean` prior to appending the review log line.
- **Lake directory**: `formalization_Yangyang/`
- **Primary source**: `paper/sections/03-conjugate-points.tex:181-193` (Proposition 3.4 `prop:analytic`, `overleaf/sections/03-conjugate-points.tex:93`; `paper/main.pdf`, sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`).

## Candidate File Hashes

Computed by `campaign_ops.py receipt-hashes --commit 911fd7f357148b5697c897f1364b6915974cc653`:

| File | SHA256 |
| --- | --- |
| `blueprint/nodes/GE-S3-factor.md` | `6792dabe1ba8345c62bad237a40d50e904cbd8d0a28e93de6d3d34748a47ce45` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean` | `b8327105c662185206fddc71344aec246e622b43d324d09665fe824e4d79eb00` |

## Mechanical Checks Executed

All blueprint checks were run from `formalization_Yangyang/` with `--root ../blueprint`:

1. **Proof layout** (`check_blueprint.py --root ../blueprint --proof-layout GE-S3-factor`): exit code `0` — `ok GE-S3-factor: Proof layout as the sketch gate requires`.
2. **Elaborated frozen statement** (`check_blueprint.py --root ../blueprint --review GE-S3-factor`): exit code `0` — `[statement checked]`, zero elisions, no printer fallback markers, statement inputs: `none`.
3. **Cited Lean names** (`check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-factor.md`): exit code `0` — `OK ../blueprint/nodes/GE-S3-factor.md: 2 name(s) resolved, 0 unresolved` (`2 found in sources, 0 by Lean probe, 0 unresolved`).
4. **Strict-library citation commit verification** (`git show 836d63c:...` and `git diff 836d63c`): verified commit `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8` (*Merge remote main with Phase 3 formalization*) matches the working tree on both cited files at the exact line numbers (`TransverseZeros.lean:112` and `GraphCrossings.lean:16`).

## Verdict Summary

| Node | Lean Declaration | Scope | Verdict | Summary |
| --- | --- | --- | --- | --- |
| `GE-S3-factor` | `GrassmannianYangyang.zeroGerm` | `expansion` | **PASS** | Layout and name checks pass; all three proof steps are mathematically sound, faithful to `paper/sections/03-conjugate-points.tex:181-193`, use no unstated proof inputs, and are detailed enough for a Lean sketch; both reuse-map citations are exact and directly applicable. |

---

## Finding-by-Finding Review of `GE-S3-factor`

### Frozen Statement Checked (`--review GE-S3-factor`)

```lean
theorem zeroGerm
    (f : Plane → ℂ) (ha : AnalyticAt ℝ f 0) (hz : ∀ᶠ x in 𝓝 (0:ℝ), f (x,0) = 0)
    (hx : ∃ᶠ x in 𝓝[≠] (0:ℝ), (x,0) ∈ closure {p : Plane | p.2 ≠ 0 ∧ f p = 0}) :
    ∀ᶠ p in 𝓝 (0:Plane), f p = 0
```

- `statement_inputs: []`, `proof_inputs: []`. No frozen inputs are cited or required.

### Step-by-Step Mathematical Verification

1. **Step 1 — Read the accumulation hypothesis on the straight graph**: **PASS**.
   - Correctly observes that `x ↦ (x, 0)` maps `𝓝[≠] (0 : ℝ)` into `𝓝[≠] ((0, 0) : ℝ × ℝ)`, so `hx` is equivalent to the `w = 0` graph-accumulation hypothesis `∃ᶠ y in 𝓝[≠] 0, y.2 = 0 ∧ y ∈ closure {v | v.2 ≠ 0 ∧ f v = 0}`.
   - Correctly notes that transverse zero arcs imply the closure condition (nonzero transverse derivative forces off-axis points approaching `(x, 0)`) and that the proof requires only the closure assertion.

2. **Step 2 — Divide by the first possible power of `y`**: **PASS**.
   - Faithfully expands `paper/sections/03-conjugate-points.tex:181-185` (`Unlabelled-P3-183`).
   - Assuming for contradiction that the germ of `f` at `(0, 0)` is nonzero, `AnalyticAt ℝ f 0` gives an absolutely convergent bivariate real-analytic power series `∑_{i,j≥0} c_{i,j} x^i y^j` with complex coefficients on a small open rectangle around `(0, 0)`, regroupable as `∑_{j≥0} A_j(x) y^j`.
   - From `hz`, `A_0 = 0` as a germ at `0`. Since the germ of `f` is nonzero, not all Taylor coefficients vanish, so there is a least `m` with `A_m` a nonzero germ (necessarily `m ≥ 1`).
   - Shrinking to a smaller open rectangle where the finitely many lower germs `A_0, ..., A_{m-1}` vanish identically and factoring out `y^m` yields an absolutely convergent real-analytic series `B(x, y) = ∑_{k≥0} A_{m+k}(x) y^k` on smaller polydisks (since `∑ |c_{i,m+k}| ρ^{i+k} ≤ ρ^{-m} ∑ |c_{i,j}| ρ^{i+j} < ∞` for `0 < ρ` inside the convergence radius), satisfying `f(x, y) = y^m B(x, y)` and `B(x, 0) = A_m(x)` including at `y = 0`.

3. **Step 3 — Use closure before one-variable uniqueness**: **PASS**.
   - For any `(x, 0)` in the open rectangle `R` that lies in `closure {p | p.2 ≠ 0 ∧ f p = 0}`, openness of `R` implies `(x, 0) ∈ closure {p ∈ R | p.2 ≠ 0 ∧ f p = 0}`.
   - On `{p ∈ R | p.2 ≠ 0 ∧ f p = 0}`, `y^m ≠ 0` forces `B p = 0`; continuity of `B` at `(x, 0)` gives `B(x, 0) = A_m(x) = 0`.
   - Intersecting `hx` with the neighborhood `(-δ', δ') ∈ 𝓝 0` gives `∃ᶠ x in 𝓝[≠] 0, A_m x = 0`.
   - Since `A_m : ℝ → ℂ` is a nonzero real-analytic germ at `0`, factoring out the least nonzero power of `x` yields `A_m(x) = x^k g(x)` with `g` continuous and `g(0) ≠ 0`, hence `A_m(x) ≠ 0` on a punctured neighborhood of `0`, contradicting `∃ᶠ x in 𝓝[≠] 0, A_m x = 0`. Thus `∀ᶠ p in 𝓝 (0 : Plane), f p = 0`.

### Reuse-Map Citations and Sketch Readiness

- `GrassmannianEquidistribution.analytic_constant_at_crossings` (`formalization/GrassmannianEquidistribution/Analysis/Analytic/TransverseZeros.lean:112` at `836d63c`):
  - Exact type: `{f : ℝ × ℝ → ℂ} (c : ℂ) (hf : AnalyticAt ℝ f (0,0)) (h : ∃ᶠ a in 𝓝[≠] (0 : ℝ), (a,0) ∈ closure {p : ℝ × ℝ | p.2 ≠ 0 ∧ f p = c}) : ∀ᶠ p in 𝓝 ((0,0) : ℝ × ℝ), f p = c`.
  - Directly proves `GrassmannianYangyang.zeroGerm` at `c = 0` (`analytic_constant_at_crossings 0 ha hx`), without even using `hz`. Note that `formalization_Yangyang/lakefile.toml` already requires `GrassmannianEquidistribution` at `../formalization`.
- `GrassmannianEquidistribution.analytic_constant_at_graph` (`formalization/GrassmannianEquidistribution/Analysis/Analytic/GraphCrossings.lean:16` at `836d63c`):
  - Exact type: `{f : P → ℂ} {w : ℝ → ℝ} {c : ℂ} (hf : AnalyticAt ℝ f 0) (hw : AnalyticAt ℝ w 0) (h0 : w 0 = 0) (h : ∃ᶠ y in 𝓝[≠] (0 : P), y.2 = w y.1 ∧ y ∈ closure {v : P | v.2 ≠ w v.1 ∧ f v = c}) : ∀ᶠ y in 𝓝 (0 : P), f y = c`.
  - Valid curved-graph generalization whose `w = 0, c = 0` specialization reduces immediately to `analytic_constant_at_crossings`.
- **Non-blocking note for the sketch/provider worker**: Applying `GrassmannianEquidistribution.analytic_constant_at_crossings 0 ha hx` directly is even shorter than routing through `analytic_constant_at_graph` at `w = 0` (which internally calls `analytic_constant_at_crossings`, proved in the strict library via repeated Rolle on real and imaginary parts). Both the direct reuse route and the expanded power-series factorization route are completely specified and ready for formalization without consulting the paper.
- **Open issues**: Empty, which is appropriate; no source gaps or doubts were found.

## What Was Not Checked

- No Lean proof sketch, provider implementation, `lake build` of provider modules, or axiom audit was executed (out of scope for `expansion` review; `GE-S3-factor` is at status `statement-frozen` with `by sorry`).
- The strict-library proof bodies in `TransverseZeros.lean` and `GraphCrossings.lean` were read for type/route correspondence, not re-compiled or axiom-audited.
