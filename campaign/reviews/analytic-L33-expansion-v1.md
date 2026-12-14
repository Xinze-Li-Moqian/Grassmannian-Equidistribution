# Analytic · GE-L3.3 expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_ec01ac51e8ad`, Dispatch `ctx_e56e0a2df639`, session `orca_session_id:ad584b8f-b0e7-47ed-8a71-b6626f2c834b`, terminal `structworker_209881ef-fef2-4c67-a543-2e4f9b6b47d8`. Expansion author: `codex / gpt-6.3-astra` (math orchestrator, `ctx_dfc79ede02f1`); package `analytic` contributors recorded in launches: `codex / gpt-6.3-astra`. This reviewer authored nothing in it.

## Per-node verdict

- `GE-L3.3` (`GrassmannianYangyang.analyticBound`, fingerprint `n1:00000000fad7723f`): **PASS** (scope: `expansion`)

## Candidate receipt

```
commit a54c88c55945518e22f20d5f87291780bb0ea3ef
sha256 4e8f9610640e7cfc4f0145160361cb450493b80186bd1cfc8f5812260f3ee94b  blueprint/nodes/GE-L3.3.md
sha256 fff2e305cd182c1229e157511a0aea439cef798ea0e8e3c35340e340705e2422  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticBound.lean
(computed by: campaign_ops.py receipt-hashes --commit a54c88c55945518e22f20d5f87291780bb0ea3ef blueprint/nodes/GE-L3.3.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticBound.lean)
```

Working-tree blobs of `blueprint/nodes/GE-L3.3.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticBound.lean` matched `a54c88c55945518e22f20d5f87291780bb0ea3ef` (`git diff` empty) prior to appending the Review log line.

## Mechanical checks

- Proof layout (`check_blueprint.py --proof-layout GE-L3.3`):
  ```
  ok GE-L3.3: Proof layout as the sketch gate requires
  ```
- Name resolution (`check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-L3.3.md ../campaign/reviews/analytic-wavefront-statement-v1.md` from `formalization_Yangyang/`):
  ```
  OK ../blueprint/nodes/GE-L3.3.md: 3 name(s) resolved, 0 unresolved
  OK ../campaign/reviews/analytic-wavefront-statement-v1.md: 8 name(s) resolved, 0 unresolved
  OK check-names: 2 file(s), 10 distinct name(s), 10 found in sources, 0 by Lean probe, 0 unresolved
  ```
- Frozen Lean statements inspected via `check_blueprint.py --root ../blueprint --review <ID>` (from `formalization_Yangyang/`, all exited 0 with `[statement checked]`): `GE-L3.3`, `GE-S3-positive`, `GE-S3-clear`.

## Source correspondence

- Primary source: `paper/sections/03-conjugate-points.tex:88-103` (statement of Lemma 3.3, `lem:analytic`, `eq:wavefront`), `paper/sections/03-conjugate-points.tex:105-151` (proof of the one-sided wavefront bound and transported positivity), `paper/sections/03-conjugate-points.tex:153-156` (proof of local analyticity near directions admitting a negative compactly supported index variation), and `overleaf/sections/03-conjugate-points.tex:74-90`.
- The source splits Lemma 3.3 cleanly into the two clauses formalized by `GE-S3-positive` and `GE-S3-clear`. No source gap requires an `Open issues` entry; the existing `[note]` entry is informational and accurate.

## Step-by-step review

Direct byte-for-byte comparison of the elaborated `--review` outputs of `GE-L3.3` (`GrassmannianYangyang.analyticBound`), `GE-S3-positive` (`GrassmannianYangyang.strictPositive`), and `GE-S3-clear` (`GrassmannianYangyang.clear`) confirms that the binders, typeclass instances, local `letI` instances (`R`, `RA`), and local definitions (`Expansion`, `Ω`, `lawOn`, `Pos`, `RegularOn`) are identical across parent and children.

### Step 1: Use a single expansion hypothesis — PASS
- Introduces `H : Expansion u none` once under the shared ambient parameters (`B`, `M`, analytic manifold structure, `g`, `o`, `ha`, `u`).
- Accurately records the exact fields of `Expansion u none`: `(verticalModes g o u).1`, `WeakFirstIntegral o u`, measurable coefficients `a : ℕ → M → ℂ` with `a k` paired with frequency `k + 1`, simultaneous a.e. bound `‖a n x‖ ≤ C` on compact `K ⊆ c.U` (with `bound = none` vacuous on `none = some b`), convergence of partial sums on `SmoothTest o f` with `tsupport f ⊆ c.source`, and shared Euclidean-product identification `L = ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)`.
- Matches `Expansion u Option.none` in both `GE-S3-positive` and `GE-S3-clear` identically.

### Step 2: Keep the transported part of the cone bound — PASS
- Applies `GE-S3-positive` (`GrassmannianYangyang.strictPositive g o ha u H`) to obtain `Pos u` directly.
- Accurately matches the Lean statement of `GE-S3-positive`: quantifies over every `c : AngularFrame o ω` and `v : 𝓓'(Ω c, ℂ)` with `lawOn c u v` (the pushforward pairing extending `φ ∘ c.chart L` by zero, with Liouville density already included in `u`), and at each `z ∈ c.source`, `(c.chart L z, ξ) ∈ analyticWaveFront v` yields annihilation of `deriv (fun t ↦ c.chart L (geodesicFlow g t z)) 0`, strict positivity on `L (0, 1)`, and strict positivity of `⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y))) (d.chart L (geodesicFlow g t z)) (L (0, 1))⟫` for every `t : ℝ` and `d : AngularFrame o ω` with `geodesicFlow g t z ∈ d.source`.
- Retaining all three conjuncts gives `Pos u` identically with no reduction gap.

### Step 3: Extract the analytic representative for each negative test — PASS
- Applies `GE-S3-clear` (`GrassmannianYangyang.clear g o ha u H`) to the same `H`, `z : UnitSphere g`, `b : ℝ → ℝ`, `ContDiff ℝ ∞ b`, `HasCompactSupport b`, and `normalIndex g z b < 0`.
- Returns open `V` containing `z` and `f : UnitSphere g → ℂ` satisfying `RegularOn u V f` (`RepresentsOn o (liouville g) u f V` and `AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L w)` for every `c : AngularFrame o ω` and `w ∈ V ∩ c.source`), identical to the second conjunct of `GE-L3.3`.
- Pairing this universally quantified implication with `Pos u` from Step 2 closes `GrassmannianYangyang.analyticBound` directly and is detailed enough for an immediate Lean sketch without reading the paper.

## Reuse-map citations (`Lean correspondence`)

- `GrassmannianEquidistribution.lemma33` (`formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Analytic.lean:38` at `836d63c`): **apt** (verified at exact commit and line). The correspondence note accurately states that `lemma33` is phrased for a global `ScalarDistribution E SM` and omits positivity after arbitrary cotangent transport, whereas `GrassmannianYangyang.analyticBound` pairs `strictPositive` and `clear` under `Expansion u none` using chart pairings `lawOn` and retaining the full transported inequality.

## What was not checked

- Scope is `expansion` only; no Lean sketch, proof compilation, full build, or axiom audit was performed, and `AnalyticBound.lean` was not re-reviewed as a statement (already passed in `campaign/reviews/analytic-wavefront-statement-v1.md`).
- Conditional status unchanged: `GE-L3.3` remains conditional on external stubs `GE-X-swCriterion`, `GE-X-swOperator`.
