# Analytic · GE-S3-positive expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_bc259de083c0`, Dispatch `ctx_ba574b0efbdc`, session `orca_session_id:f8bcc73a-8e74-4e9a-b7c7-bb37f7bb3864`, terminal `structworker_988f4809-801b-455e-8477-21d9651ede31`. Expansion author: `codex / gpt-6.3-astra` (math orchestrator, `ctx_dfc79ede02f1`); package `analytic` contributors recorded in launches: `codex / gpt-6.3-astra`. This reviewer authored nothing in it.

## Per-node verdict

- `GE-S3-positive` (`GrassmannianYangyang.strictPositive`, fingerprint `n1:000000001871d692`): **PASS** (scope: `expansion`)

## Candidate receipt

```
commit 3cbcda5a04852f2465f3c342d218154fac2b6c33
sha256 6c484eb59981bc68e77872ae66f5189d6a6ff70bbd57941f041d39e74520d8f2  blueprint/nodes/GE-S3-positive.md
sha256 eccfa96aca9ea1598feb3fd92e49198375cf18028897441206c872d94a759832  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StrictPositive.lean
(computed by: campaign_ops.py receipt-hashes --commit 3cbcda5a04852f2465f3c342d218154fac2b6c33 blueprint/nodes/GE-S3-positive.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StrictPositive.lean)
```

Working-tree blobs of `blueprint/nodes/GE-S3-positive.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StrictPositive.lean` matched `3cbcda5a04852f2465f3c342d218154fac2b6c33` (`git diff` empty) prior to appending the Review log line.

## Mechanical checks

- Proof layout (`check_blueprint.py --proof-layout GE-S3-positive`):
  ```
  ok GE-S3-positive: Proof layout as the sketch gate requires
  ```
- Name resolution (`check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-positive.md` from `formalization_Yangyang/`):
  ```
  OK ../blueprint/nodes/GE-S3-positive.md: 6 name(s) resolved, 0 unresolved
  OK check-names: 1 file(s), 6 distinct name(s), 6 found in sources, 0 by Lean probe, 0 unresolved
  ```
- Frozen Lean statements inspected via `check_blueprint.py --root ../blueprint --review <ID>` (from `formalization_Yangyang/`, all exited 0 with `[statement checked]`): `GE-S3-positive`, `GE-S3-cone`, `GE-L2.9`, `GE-S2-WF-X`, `GE-L2.5`.

## Source correspondence

- Primary source: `paper/sections/03-conjugate-points.tex:144-151` (and statement at `paper/sections/03-conjugate-points.tex:88-103`, `overleaf/sections/03-conjugate-points.tex:74-90`).
- The source establishes $\xi(X) = 0$ by analytic elliptic regularity for $X$, transports $\mathrm{WF}_A(u)$ by $(\varphi_t^g)^* u = u$ and covariance, sets $j(t) = \xi_t(V) \ge 0$, and rules out $j(t) = 0$ because a zero would be a minimum forcing $j'(t) = 0$, contradicting the non-simultaneous vanishing of a nonzero characteristic Jacobi covector.
- No source gap requires an `Open issues` entry; the expansion unpacks the chart-level density normalization, analytic multiplier invariance, global flow invariance, and ODE analyticity needed to formalize the proof in Lean without reading the paper.

## Step-by-step review

### Step 1: Distinguish the chart pairing from the scalar distribution — PASS
- Correctly constructs `v_c : 𝓓'(Ω c, ℂ)` for any chart `c : AngularFrame o ω` via `v_c(φ) = u (c.source.indicator (φ ∘ c.chart L))`, using linearity from `(verticalModes g o u).1` (`IsDistribution o u`) and compact-support order-2 seminorm control from the positive angular expansion (two angular integrations by parts giving `C B ∑ k⁻²`, as in `GE-S3-cone`). Thus `v_d` is available on every destination chart `d`, and `lawOn c u v` identifies `v = v_c`.
- Correctly identifies the Liouville density `ρ_c(x) = √det(gᵢⱼ(x)) / (2π area_g(M))` (real-analytic and strictly positive on `Ω c`), sets `w_c = ρ_c⁻¹ v_c` as the scalar Euclidean distribution on `Ω c`, and relates invariance of `m_g` under `geodesicFlow g` to `div(ρ_c X_c) = 0`.

### Step 2: Check invariance of analytic directions under a nonvanishing analytic factor — PASS
- Uses `GE-L2.9` part 1 (`analyticRules.1.1`: `(p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ` for `p ∈ Ω`, `ξ ≠ 0`) on the exact chart type `E = WithLp 2 (B × ℝ)`.
- The cutoff-convolution proof is mathematically complete and quantitatively verified: taking `L = N + m + d + 1` with `b_L` supported in a compact ball inside `W` (uniformly bounded through order `m`, `≤ C(CL)^j` through order `L`), Leibniz + analytic derivative bounds give the same estimates for `a b_L`; splitting the Fourier convolution at `|η - ξ| ≤ ε' |ξ|` gives `O(|ξ|^d · (CL)^L |ξ|^{-L}) = O((CL)^L |ξ|^{-N-m-1})` inside, and `|η - ξ| ≳ |η| + |ξ|` outside gives `L` integrations by parts costing `C(CL)^L (|η| + |ξ|)^{-L}` integrated against `C(1 + |η|)^m`, yielding `C'(C'L)^L |ξ|^{m+d-L} = C'(C'L)^L |ξ|^{-N-1}` for `|ξ| ≥ 1` (with `m - L = -N - d - 1 ≤ -d - 2` ensuring uniform integrability). Fixed shifts in `N` absorb into constants, `|ξ| ≤ 1` uses the uniform order-`m` bound, and applying to `a` and `1/a` yields `analyticWaveFront w_c = analyticWaveFront v_c`.

### Step 3: Pass from weak invariance to scalar transport — PASS
- From `WeakFirstIntegral o u` (`∀ g, SmoothTest o g → u (flowDerivative g) = 0`) and `AngularFrame.hasDerivAt_orbit`, derives `v_c(X_c f) = 0` for all `f ∈ 𝓓(Ω c, ℂ)`.
- Uses `div(ρ_c X_c) = 0` to obtain `div(f X_c) / ρ_c = X_c(f / ρ_c)`, hence `w_c(div(f X_c)) = v_c(X_c(f / ρ_c)) = 0`, which is `SolvesAnalyticTransport w_c (c.X L)` (matching `AnalyticTransport.lean:22-26`).
- Applies `GE-S2-WF-X` (`GrassmannianYangyang.characteristic`) on the exact type `E` to `w_c` and `c.X L` at `(c.chart L z, ξ) ∈ analyticWaveFront w_c`, yielding `⟪c.X L (c.chart L z), ξ⟫ = 0`, i.e., `⟪ξ, deriv (fun t ↦ c.chart L (geodesicFlow g t z)) 0⟫ = 0`.
- Differentiating `t ↦ u(f ∘ φ_t)` via `IsDistribution o u` (sequential continuity on `TestNull o`) and `WeakFirstIntegral o u` establishes global invariance `u(f ∘ φ_t) = u(f)` for all `t ∈ ℝ`.

### Step 4: Transport to each angular chart along the orbit — PASS
- Local analytic ODE dependence composed over `[0, t]` gives analyticity of `e = d ∘ φ_t ∘ c⁻¹` at `c(z)` and `e.symm = c ∘ φ_{-t} ∘ d⁻¹` at `d(φ_t z)`.
- Global invariance of `u` together with `ρ_c = (ρ_d ∘ e) |det De|` gives `(restrictCLM w_c : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he hi hs hm w_d` on a neighborhood `U ≤ Ω c` of `c(z)`.
- Applies `GE-L2.9` part 2 (`analyticRules.2.1`) on the exact type `E` (with `borelize E`) to deduce `(d.chart L (φ_t z), ((fderiv ℝ e.symm (d.chart L (φ_t z)))†) ξ) ∈ analyticWaveFront w_d = analyticWaveFront v_d`.
- Applies `GE-S3-cone` (`GrassmannianYangyang.cone`) to `(d, v_d)` on the exact type `E` and `AngularFrame o ω`, giving `0 ≤ ⟪((fderiv ℝ e.symm p)†) ξ, L (0, 1)⟫ = ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y))) p (L (0, 1))⟫`, independent of the oriented frame `d`.

### Step 5: Turn the weak inequality into strict positivity — PASS
- Covers the orbit by oriented analytic angular charts (`AngularFrame.atPoint o (orbit t)`), giving `j(t) ≥ 0` on all of `ℝ`.
- Applies `GE-L2.5` (`GrassmannianYangyang.jacobiCotangentTransport`) to deduce differentiability (`ContDiff ℝ 2`) and `∀ t, j(t) = 0 → deriv j t ≠ 0` (using `ξ ≠ 0` from `analyticWaveFront` and `ξ(X_z) = 0` from Step 3). Since a zero of a nonnegative differentiable function on `ℝ` is a global minimum with zero derivative, `j(t) > 0` for all `t ∈ ℝ`.
- Specializing `t = 0` and `d = c` yields `0 < ⟪ξ, L (0, 1)⟫`.
- **Non-blocking sketch note on `GE-L2.5`:** `GrassmannianYangyang.jacobiCotangentTransport` is stated with `e = ContinuousLinearEquiv.refl ℝ (B × ℝ)`, `AngularFrame o ∞`, and `ξ : (B × ℝ) →L[ℝ] ℝ`, whereas `strictPositive` uses `L : (B × ℝ) ≃L[ℝ] E`, `AngularFrame o ω`, and `ξ : E`. The reduction is mechanical: downgrade the `ω` frames to `∞` frames and set `ξ' := (innerSL ℝ ξ).comp L.toContinuousLinearMap`, using `c.chart L = L ∘ c.chart e` and `L (0, 1)` to match `j ξ' t` identically.

## Reuse-map citations (`Lean correspondence`)

- `GrassmannianEquidistribution.Microlocal.MotionAtlas.analytic_time_maps` (`formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:64` at `836d63c`): **apt** (exact line and role for Step 4 analytic time-map propagation).
- `GrassmannianEquidistribution.Microlocal.FlowAtlas.waveFront_bound` (`formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticAtlas.lean:42` at `836d63c`): **apt** (exact line; note it covers the `t = 0` conclusion).
- `GrassmannianEquidistribution.Microlocal.OrbitCharts.waveFront_bound` (`formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/AnalyticOrbit.lean:70` at `836d63c`): **apt** (exact line; non-blocking note: `OrbitCharts.positive` at `AnalyticOrbit.lean:61` in the same file is the direct counterpart for the `∀ t` strict positivity clause).

## What was not checked

- Scope is `expansion` only; no Lean sketch, proof compilation, full build, or axiom audit was performed, and `StrictPositive.lean` was not re-reviewed as a statement (already passed in `campaign/reviews/analytic-wavefront-statement-v1.md`).
- Conditional status unchanged: `GE-S3-positive` remains conditional on external stubs `GE-X-swCriterion`, `GE-X-swOperator`.
