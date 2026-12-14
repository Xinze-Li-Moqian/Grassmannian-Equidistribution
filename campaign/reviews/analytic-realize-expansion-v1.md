# Analytic · GE-S3-realize expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_e3491064f5a6`, Dispatch `ctx_f74f3600ede0`, session `orca_session_id:52881a03-3342-43f5-ad7e-7d1539a2730a`, terminal `structworker_2732dcfe-b828-44e9-95d2-add344ac7876`. Expansion author: `codex / gpt-6.3-astra` (math orchestrator, `ctx_dfc79ede02f1`); package `analytic` contributors recorded in launches: `codex / gpt-6.3-astra`. This reviewer authored nothing in it.

## Per-node verdict

- `GE-S3-realize` (`GrassmannianYangyang.positivePart`, fingerprint `n1:000000009cf83d0a`): **PASS** (scope: `expansion`)

## Candidate receipt

```
commit 0dcf06a48982d9e20831b8790f5ee5cac34d982d
sha256 4137e3bc68e1bcc31aa417971643acee465ebb7b301545529a8149e56692c1b2  blueprint/nodes/GE-S3-realize.md
sha256 4bd3bd18702cb346f892a1502a5b298970a8be2ce09c67eb12169dce091082a6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositivePart.lean
(computed by: campaign_ops.py receipt-hashes --commit 0dcf06a48982d9e20831b8790f5ee5cac34d982d blueprint/nodes/GE-S3-realize.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositivePart.lean)
```

Working-tree blobs of `blueprint/nodes/GE-S3-realize.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositivePart.lean` matched `0dcf06a48982d9e20831b8790f5ee5cac34d982d` (`git diff` empty) prior to appending the Review log line.

## Mechanical checks

- Proof layout (`check_blueprint.py --proof-layout GE-S3-realize`):
  ```
  ok GE-S3-realize: Proof layout as the sketch gate requires
  ```
- Name resolution (`check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-realize.md ../campaign/reviews/analytic-wavefront-statement-v1.md` from `formalization_Yangyang/`):
  ```
  OK ../blueprint/nodes/GE-S3-realize.md: 2 name(s) resolved, 0 unresolved
  OK ../campaign/reviews/analytic-wavefront-statement-v1.md: 8 name(s) resolved, 0 unresolved
  OK check-names: 2 file(s), 10 distinct name(s), 10 found in sources, 0 by Lean probe, 0 unresolved
  ```
- Frozen Lean statements inspected via `check_blueprint.py --root ../blueprint --review <ID>` (from `formalization_Yangyang/`, all exited 0 with `[statement checked]`): `GE-S3-realize`, `GE-L2.6`, `GE-L3.3`, `GE-S2-disint`, `GE-X-liouville`. Underlying frozen/library definition bodies were also checked directly (`VerticalModes.lean`, `AnalyticWaveFront.lean`, `Liouville.lean`, `Admissible.lean`, `AngularFrame.lean`, `AngularChart.lean`, `Polar.lean`, `CircleAction.lean`, `Projection.lean`, `Functional.lean`, `Transport.lean`, `External/Liouville.lean`).

## Source correspondence

- Primary source: `paper/sections/02-preliminaries.tex:106-134` (disintegration `eq:disintegration`, scalar coefficients `a_k(x) = \int e^{-ik\theta} d\mu_x(\theta)` with `|a_k| \le 1`, positive-modes distribution `u = \sum_{k \ge 1} a_k(x) e^{ik\theta}` in `eq:positive-modes`, weak transport `Xu = 0`, and Herglotz relation `F = 1 + 2u` in `eq:herglotz`), `paper/sections/03-conjugate-points.tex:167-170` (beginning of the proof of `prop:analytic`, forming `u` as in `eq:positive-modes` and applying `lem:analytic`), and `overleaf/sections/03-conjugate-points.tex:93`.
- The expansion faithfully tracks the source construction of `u = (F - 1)/2`, its uniform coefficient bound `1`, weak invariance `Xu = 0`, and the application of Lemma 3.3 (`GE-L3.3`) to obtain the analytic wavefront cone bound and local analytic representatives near directions admitting a negative compactly supported index variation. No source gaps require an `Open issues` entry.

## Step-by-step review

### Step 1: Extract exactly the positive modes — PASS
- Applies the second clause of `GE-L2.6` (`GrassmannianYangyang.positiveModes g o`) to `h : μ ∈ admissible g` to obtain `Low (pairing μ.toMeasure)`, then applies the first clause of `GE-L2.6` to obtain `F : D` with `Series (pairing μ.toMeasure) F` and `WeakFirstIntegral o F`.
- Defines `u f := (F f - pairing (liouville g) f) / 2`.
- `IsDistribution o (pairing (liouville g))` holds by `pairing_distribution` (`Functional.lean:92`) using linearity and dominated convergence from the uniform order-zero bound on compact `UnitSphere g`; `IsDistribution o u` follows from `IsDistribution o F` by subtraction and scalar multiplication (`IsDistribution.sub`, `IsDistribution.const_mul`).
- Unfolding `verticalModes g o (pairing μ.toMeasure)` (`VerticalModes.lean:34`) gives `(verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f = ∫ z, dualMode o ((k : ℤ) + 1) f z ∂μ.toMeasure`. Subtracting `pairing (liouville g) f` and dividing by `2` in `Series` yields `Part μ u` exactly.

### Step 2: Check weak transport of the difference — PASS
- Applies `GE-X-liouville` (`GrassmannianYangyang.externalLiouville B M`) with `⟨o⟩ : Nonempty (Orientation 𝓘(ℝ, B) M (Fin 2))` (all ambient typeclasses including `[ConnectedSpace M]` match `ExternalLiouville.lean` exactly).
- Normalization by `(2 * π * (area g).real univ)⁻¹` (`integral_liouville_normalized` / `liouville_admissible_oriented` in `External/Liouville.lean`) gives flow invariance of `liouville g` on real continuous tests, and applying it to `re ∘ f` and `im ∘ f` for `SmoothTest o f` makes `t ↦ ∫ z, f (geodesicFlow g t z) ∂(liouville g)` constant in `t`.
- Differentiating at `t = 0` under the integral is justified by compactness of `[-1, 1] × UnitSphere g` and smoothness of `(t, z) ↦ f (geodesicFlow g t z)`, yielding `pairing (liouville g) (flowDerivative f) = 0`. Combining with `WeakFirstIntegral o F` from Step 1 gives `u (flowDerivative f) = (0 - 0) / 2 = 0`, i.e., `WeakFirstIntegral o u`.

### Step 3: Choose the bounded coefficients in each frame — PASS
- Applies `GE-S2-disint` (`GrassmannianYangyang.disintegrationAdmissible g h`, with `[Nonempty M]` from `[ConnectedSpace M]`) to obtain a Markov kernel `κ : Kernel M (UnitSphere g)` with `(areaProbability g).bind κ = μ` and fiber concentration `∀ᵐ z ∂(κ x), baseProjection g z = x` for `area g`-a.e. `x`.
- For any `c : AngularFrame o ω`, the complex frame coordinate `w(z) = ⟨⟪c.s 0 (π z), z.snd⟫, ⟪c.s 1 (π z), z.snd⟫⟩` on `π⁻¹(c.U)` extended by `0` outside is Borel measurable (continuous on open `π⁻¹(c.U)`) and satisfies `‖w z‖ ≤ 1` everywhere (unit norm on `π⁻¹(c.U)` by `c.ortho`, `0` outside).
- Setting `a k x := ∫ z, (conj (w z)) ^ (k + 1) ∂(κ x)` gives a measurable function `a k : M → ℂ` by kernel integral measurability, and since `κ x` is a probability measure for every `x`, `‖a k x‖ ≤ 1` simultaneously for all `k : ℕ` and all `x : M`. Choosing `C = 1` on every compact `K ⊆ c.U` satisfies `∀ b, some 1 = some b → C ≤ b` and the simultaneous `area g`-a.e. bound.

### Step 4: Identify the test pairings mode by mode — PASS
- Let `f : UnitSphere g → ℂ` satisfy `SmoothTest o f` and `tsupport f ⊆ c.source`, and let `l = (k : ℤ) + 1`.
- Disintegrating `∫ z, dualMode o l f z ∂μ.toMeasure` against `(areaProbability g).bind κ = μ` (non-blocking note for sketcher: `GE-S2-disint` states its explicit integral equality for `ℝ`-valued functions while providing `(areaProbability g).bind κ = μ`, so the `ℂ`-valued disintegration follows either by `Measure.integral_bind` or by splitting `re`/`im`).
- For `x ∉ c.U`, `turn o τ z ∉ c.source` whenever `π z = x`, so `f (turn o τ z) = 0` and both sides vanish.
- For `x ∈ c.U`, writing `z = turn o φ (z_0 x)` relative to `c.s 0 x` (so `w(z) = exp(i φ)` by `c.ortho`, `c.pos`, and `Polar.direction_add_congr`), translation invariance `θ = φ + τ` of Haar measure `𝕙` on `AddCircle (2 * π)` turns `dualMode o l f z` into `exp(-i l φ) * ∫ θ, exp(i l θ) * f (turn o θ (z_0 x)) ∂𝕙 = (conj (w z)) ^ (k + 1) * ∫ θ, exp(i l θ) * f (turn o θ (z_0 x)) ∂𝕙`.
- Integrating over `z` against `κ x` yields `a k x * ∫ θ, exp(i l θ) * f (turn o θ (z_0 x)) ∂𝕙`. By `map_turn_haar`, `AngularFrame.decode_read`, and `Polar.direction_polarAngle`, on `c.source` the chart angle `angleCoord L (c.chart L z')` agrees modulo `2π` with `θ`, while outside `c.source` the test `f` vanishes (`tsupport f ⊆ c.source`). Integrating over `x` against `areaProbability g` recovers `∫ z, a k (baseProjection g z) * Complex.exp (Complex.I * ((k + 1 : ℝ) * angleCoord L (c.chart L z))) * f z ∂(liouville g).toMeasure`.
- Summing over `k ∈ Finset.range n` and passing to the limit via `Part μ u` from Step 1 establishes `Expansion u (some 1)`.

### Step 5: Retain both analytic conclusions — PASS
- Byte-for-byte comparison of the `--review` outputs of `GE-S3-realize` (`PositivePart.lean`) and `GE-L3.3` (`AnalyticBound.lean`) confirms that `Expansion`, `RegularOn`, `Ω`, `lawOn`, `Pos`, and the final local analyticity clause are identical (modulo `bound = some 1` vs `bound = none`).
- Passing the same coefficients `a` and constant `C = 1` from `Expansion u (some 1)` to `Expansion u none` is immediate (`none = some b` is vacuous).
- Applying `GE-L3.3` (`GrassmannianYangyang.analyticBound g o ha u`) yields `Pos u` and the local analytic representative clause `∀ z b, ContDiff ℝ ∞ b → HasCompactSupport b → normalIndex g z b < 0 → ∃ V f, IsOpen V ∧ z ∈ V ∧ RegularOn u V f`. Pairing these with `Part μ u` and `Expansion u (some 1)` closes `GrassmannianYangyang.positivePart`.
- The concluding remark on translating a negative test along an orbit and gluing overlapping local representatives accurately explains how the informal statement's neighborhood-of-orbit regularity follows from the pointwise-in-`z` frozen conclusion.

## Reuse-map citations (`Lean correspondence`)

- `GrassmannianEquidistribution.Surface.positiveAngularSpectrum_of_weakLimit` (`formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/PositiveSeries.lean:34` at `836d63c`): **apt** (verified at exact commit and line). Extracts local angular chart coefficients from bounded equivariant mode densities and establishes weak-limit chart convergence; here adapted to the undoubled Liouville-relative scalar coefficients with bound `1`.
- `GrassmannianEquidistribution.SmoothMetric.analytic_admissible` (`formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Admissible.lean:48` at `836d63c`): **apt** (verified at exact commit and line). The strict-library counterpart assembling `positive_admissible`, `liouville_admissible_oriented`, `modeDensity`/`pairing_modeDensity`, and `lemma33`; here adapted to the undoubled positive series `u = (F - P)/2` with Liouville-relative scalar tests and the full transported cone bound `Pos u`.

## What was not checked

- Scope is `expansion` only; no Lean sketch, proof compilation, full build, or axiom audit was performed, and `PositivePart.lean` was not re-reviewed as a statement (already passed in `campaign/reviews/analytic-wavefront-statement-v1.md`).
- Conditional status unchanged: `GE-S3-realize` remains conditional on external stubs `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`, `GE-X-swCriterion`, `GE-X-swOperator`.
