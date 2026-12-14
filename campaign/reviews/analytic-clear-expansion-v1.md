# Analytic · GE-S3-clear expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_3664d566ce90`, Dispatch `ctx_95130f41ac62`, session `orca_session_id:fda376f8-ddc5-4752-98aa-4dfb45e38dd9`, terminal `structworker_1b512962-968f-428e-8b35-83c9708a6401`. Expansion author: `codex / gpt-6.3-astra` (math orchestrator, `ctx_dfc79ede02f1`); package `analytic` contributors recorded in launches: `codex / gpt-6.3-astra`. This reviewer authored nothing in it.

## Per-node verdict

- `GE-S3-clear` (`GrassmannianYangyang.clear`, fingerprint `n1:00000000733f7087`): **PASS** (scope: `expansion`)

## Candidate receipt

```
commit a012ba6272cff003b37f0fc732cddecd999456ef
sha256 4ed46128b98fb4ef01d7d8a9edf81e5a144b5d5fc397dbbc9012925aed85b899  blueprint/nodes/GE-S3-clear.md
sha256 7bb74d455fe37d331187969e4165b1c7f6e33c316646eaaee2edbeb8b3203e49  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Clear.lean
(computed by: campaign_ops.py receipt-hashes --commit a012ba6272cff003b37f0fc732cddecd999456ef blueprint/nodes/GE-S3-clear.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Clear.lean)
```

Working-tree blobs of `blueprint/nodes/GE-S3-clear.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Clear.lean` matched `a012ba6272cff003b37f0fc732cddecd999456ef` (`git diff` empty) prior to appending the Review log line.

## Mechanical checks

- Proof layout (`check_blueprint.py --proof-layout GE-S3-clear`):
  ```
  ok GE-S3-clear: Proof layout as the sketch gate requires
  ```
- Name resolution (`check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-clear.md` from `formalization_Yangyang/`):
  ```
  OK ../blueprint/nodes/GE-S3-clear.md: 6 name(s) resolved, 0 unresolved
  OK check-names: 1 file(s), 6 distinct name(s), 6 found in sources, 0 by Lean probe, 0 unresolved
  ```
- Frozen Lean statements inspected via `check_blueprint.py --root ../blueprint --review <ID>` (from `formalization_Yangyang/`, all exited 0 with `[statement checked]`): `GE-S3-clear`, `GE-S3-positive`, `GE-S2-square`, `GE-S2-WF-local`, `GE-L2.5`.

## Source correspondence

- Primary source: `paper/sections/03-conjugate-points.tex:153-156` (statement at `paper/sections/03-conjugate-points.tex:101-102` and `overleaf/sections/03-conjugate-points.tex:74`).
- The source argues that over a direction admitting a negative compactly supported index variation, a positive global Jacobi solution contradicts the positive-Jacobi square identity, excluding every covector in the analytic wavefront fiber; closedness and conicity (packaged in `GE-S2-WF-local`) then give local analyticity on a neighborhood.
- No source gap requires an `Open issues` entry; the expansion supplies the exact chart-distribution construction, the `GE-L2.5` coordinate/functional reduction, and the Euclidean-to-Liouville measure conversion needed for a Lean sketch without reading the paper.

## Step-by-step review

### Step 1: Construct the chart distribution at z — PASS
- Existence of `c : AngularFrame o ω` with `z ∈ c.source` follows from `AngularFrame.exists_centered o z` (`AngularFrame.lean:118`), giving `p = c.chart L z ∈ Ω c = ⟨c.target L, c.open_target L⟩`.
- Pulling back a real test `φ : 𝓓(Ω c, ℝ)` along `c.chart L` and extending by zero outside `c.source` yields a `SmoothTest o` function with `tsupport ⊆ c.source`, since `tsupport φ ⊆ c.target L` is compact.
- Real linearity follows from `(verticalModes g o u).1` (`IsDistribution o u`). Continuity on each fixed compact support `K ⊆ Ω c` follows from the positive mode expansion in `Expansion u none`: the base projection of `K` is compact inside `c.U`, giving a uniform a.e. bound `‖a_k(x)‖ ≤ C` on `K_base`, and integrating `e^{i(k+1)θ} φ(x, θ)` twice by parts in `θ` against the angle-independent Liouville probability measure yields a summable `C (k+1)⁻²` times the order-2 seminorm on `K`.
- By `Distribution.complexPairing` (`ComplexPairing.lean:84-85`) and `ℂ`-linearity of `u`, the resulting `v : 𝓓'(Ω c, ℂ)` satisfies `lawOn c u v` (`∀ φ : 𝓓(Ω c, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))`).

### Step 2: Recover a positive Jacobi solution from any singular covector — PASS
- Assuming `(p, ξ) ∈ analyticWaveFront v`, `GE-S3-positive` (`GrassmannianYangyang.strictPositive`) applies on the exact `Expansion u none`, `Ω c`, `lawOn c u v`, `AngularFrame o ω`, and `E = WithLp 2 (B × ℝ)` types, yielding `0 < ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y))) (d.chart L (geodesicFlow g t z)) (L (0, 1))⟫` for every `t : ℝ` and every `d : AngularFrame o ω` covering `geodesicFlow g t z`.
- Choosing `d_t := AngularFrame.atPoint o (geodesicFlow g t z)` and downgrading `c` and `d_t` from `AngularFrame o ω` to `AngularFrame o ∞` gives smooth frames with identical `.source` and `.chart` for `GE-L2.5` (`GrassmannianYangyang.jacobiCotangentTransport`), which requires no regularity of `t ↦ d_t`.
- Setting `ξ' : (B × ℝ) →L[ℝ] ℝ := (innerSL ℝ ξ).comp L.toContinuousLinearMap` (i.e., `w ↦ ⟪ξ, L w⟫`) and using `c.chart L = L ∘ c.chart e` (where `e = ContinuousLinearEquiv.refl ℝ (B × ℝ)`) and `(d.chart L).symm = (d.chart e).symm ∘ L.symm`, the chain rule identifies `GE-L2.5`'s `j ξ' t = pairing ξ' t (0, 1)` identically with the strictly positive pairing from `GE-S3-positive`.
- `GE-L2.5` concludes `ContDiff ℝ 2 (j ξ')` and `deriv (deriv (j ξ')) t = -gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj * j ξ' t`, where `gaussianCurvature` is definitionally `scalarCurvature / 2` (`Intrinsic.lean:63-66`) and `(orbit t).val.proj = baseProjection g (geodesicFlow g t z)`.

### Step 3: Eliminate the whole fiber — PASS
- Every hypothesis of `GE-S2-square` (`GrassmannianYangyang.normalIndex_eq_of_positive_jacobi`) matches verbatim (`ContDiff ℝ 2 j`, `∀ t, 0 < j t`, `deriv (deriv j) t = -(g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) * j t`, `ContDiff ℝ ∞ b`, `HasCompactSupport b`), giving `normalIndex g z b = ∫ t, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 ≥ 0`, contradicting `normalIndex g z b < 0`.
- Thus `∀ ξ : E, (p, ξ) ∉ analyticWaveFront v` (with `ξ = 0` also excluded by the punctured definition of `analyticWaveFront`).
- Applying the second clause of `GE-S2-WF-local` (`(GrassmannianYangyang.analyticLocal v).2 p hp hno`, with `borelize E`) directly supplies `HasAnalyticRepresentative v p`: an open `O ⊆ Ω c` with `p ∈ O` and `H : E → ℂ` with `AnalyticOnNhd ℝ H O` and `∀ φ : 𝓓(Ω c, ℝ), tsupport φ ⊆ O → v φ = ∫ x, φ x • H x`.

### Step 4: Convert the measure and check every chart — PASS
- In `c.chart L` coordinates on `E = WithLp 2 (B × ℝ)` (with Lebesgue measure `dx dθ` normalized by the inner product on `B`), `liouville g` (`areaProbability g` mixed with normalized angular Haar measure `dθ / (2π)`) has density `ρ(x) = √det(gᵢⱼ(x)) / (2π area_g(M))`, which is real-analytic (`ha : g.IsAnalytic`, `[IsManifold 𝓘(ℝ, B) ω M]`) and strictly positive (`g.area_ne_zero`).
- Setting `V := c.source ∩ (c.chart L) ⁻¹' O` (open, `z ∈ V`) and `f := V.indicator (fun w ↦ H (c.chart L w) / (ρ (c.chart L w) : ℂ))`, any `SmoothTest o` test `φ` with `tsupport φ ⊆ V` has compact `tsupport φ` (by `g.sphere_compact`), so its chart expression extends by zero to `ψ : 𝓓(Ω c, ℂ)` with `tsupport ψ ⊆ O`.
- Applying `lawOn c u v`, splitting `ψ` into real and imaginary parts, using the representative identity for `H`, and changing variables via `ρ` gives `u φ = ∫ w, f w * φ w ∂(liouville g).toMeasure`.
- For any `d : AngularFrame o ω` and `w ∈ V ∩ d.source`, `f ∘ (d.chart L).symm` agrees near `d.chart L w` with `(H / ρ) ∘ ((d.chart L).symm.trans (c.chart L))`, which is `AnalyticAt ℝ` by `AngularFrame.analytic_change d L c` (`AngularChart.lean:126`).
- In particular `f ∘ (c.chart L).symm` is `ContDiffAt ℝ ∞` at `c.chart L w` for every `w ∈ V`, which by `SmoothAtDirection.of_chart` (`Tests.lean:47`, downgrading `c` to `AngularFrame o ∞`) gives `∀ w ∈ V, SmoothAtDirection o f w`. Together with the integral identity and analyticity in all analytic frames, both clauses of `RegularOn u V f` hold.

## Reuse-map citations (`Lean correspondence`)

- `GrassmannianEquidistribution.Microlocal.OrbitCharts.no_waveFront_of_negative_index` (`formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:76` at `836d63c`): **apt** (exact line; excludes the wavefront fiber from a negative index test).
- `GrassmannianEquidistribution.Microlocal.FlowAtlas.analytic_of_negative_index` (`formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:47` at `836d63c`): **apt** (exact line; atlas wrapper returning `HasAnalyticRepresentative`).
- `GrassmannianEquidistribution.Microlocal.OrbitCharts.analytic_of_negative_index` (`formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:86` at `836d63c`): **apt** (exact line; converts empty wavefront fiber to `HasAnalyticRepresentative`).
- The correspondence note accurately highlights that the reused theorems give an analytic representative relative to Euclidean volume and that Step 4 converts it to the Liouville representative required by `RegularOn`.

## What was not checked

- Scope is `expansion` only; no Lean sketch, proof compilation, full build, or axiom audit was performed, and `Clear.lean` was not re-reviewed as a statement (already passed in `campaign/reviews/analytic-wavefront-statement-v1.md`).
- Conditional status unchanged: `GE-S3-clear` remains conditional on external stubs `GE-X-swCriterion`, `GE-X-swOperator`.
