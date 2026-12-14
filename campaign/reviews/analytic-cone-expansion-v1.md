# Independent expansion review: analytic-cone-expansion-v1

- Reviewer identity: Dispatch `ctx_48ea9abe7077` (Orca Task `task_ea27aec2edf0`, session `orca_session_id:ff6838b1-a810-4c7f-bd34-dc3a0bb11e00`; `$ORCA_TERMINAL_HANDLE` = `structworker_c962026c-c28d-452b-bd76-7fef995c259f`, not a `term_` handle, so the Dispatch id `ctx_48ea9abe7077` is used in the Review log).
- Provenance: agent `antigravity`, model `Gemini 4 Neon (Medium)`, effort `default`, role `reviewer`, stage `expansion`, pool index `none`. Authors of package `analytic` recorded in launches: `codex` (`ctx_f2436e50323e`, `ctx_621695412063`, `ctx_e7ae844b6193`, `ctx_8faa6c2760cb`; expansion author math orchestrator `codex`, `dispatch:ctx_dfc79ede02f1`). This reviewer authored nothing in the `analytic` package and made no proof or sketch contribution.
- Reviewed candidate: `754524f9cb85998ae0e6547eb311ba3b0ed88c6a` (`orchestrator: expansion GE-S3-cone`) on `formalize-thm11`. Prior to appending this review's verdict line, the working-tree copy of `blueprint/nodes/GE-S3-cone.md` matched `754524f9cb85998ae0e6547eb311ba3b0ed88c6a` byte-for-byte (`sha256 d52a0e71f29e623a0e74c84fc34c5f94d0c0b4fc335d44adaed1839342a4eab0`).
- Scope: `expansion` only for `GE-S3-cone` (`GrassmannianYangyang.cone`, v1, status `statement-frozen`, difficulty `hard`, variant `source`).

## Per-node verdict

- `GE-S3-cone` (`GrassmannianYangyang.cone`): **PASS**

## Candidate blob hashes

Pasted from `campaign_ops.py receipt-hashes --commit 754524f9cb85998ae0e6547eb311ba3b0ed88c6a blueprint/nodes/GE-S3-cone.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Cone.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularCutoffs.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticLocal.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticWaveFront.lean paper/sections/03-conjugate-points.tex overleaf/sections/03-conjugate-points.tex formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/PositiveModes.lean formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Angular.lean`:

```
commit 754524f9cb85998ae0e6547eb311ba3b0ed88c6a
sha256 d52a0e71f29e623a0e74c84fc34c5f94d0c0b4fc335d44adaed1839342a4eab0  blueprint/nodes/GE-S3-cone.md
sha256 6c095d2c2d96ac51ff0435ebc99dbc36d1f5d1faa6184b2e6b0874aeb8541b9e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Cone.lean
sha256 c2300c8fe6bb5cc405200221d005c034c7f3bc4cb9f5cf0dafd64afa539c5c07  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularCutoffs.lean
sha256 a45f6c8bf61df53ded9c6fe14aa663bceaefcd88d211a7f8e1b33374cf8597d9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticLocal.lean
sha256 370027379c8e5b59aae2b9b87688b58881b1eee50c8ef7eca29bf2d01b02cdcc  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticWaveFront.lean
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
sha256 f75aef7e406b953aa35994dd6c8540cd3234420f5243d73cbcee7475eb7536db  overleaf/sections/03-conjugate-points.tex
sha256 e5e8aa68d71a85b29a440f0ec916bde52e0f4c99f1018f9333fb35d19145b425  formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/PositiveModes.lean
sha256 67b72eac0f5dafe20c318fb2c78136a3f654f5031b1d41389989a3772c84f85c  formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Angular.lean
```

## Mechanical checks and files inspected

- Proof layout check (`check_blueprint.py --proof-layout GE-S3-cone`, exit 0):
  - `ok GE-S3-cone: Proof layout as the sketch gate requires`
- Name resolution check (`cd formalization_Yangyang && check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-cone.md`, exit 0):
  - `OK ../blueprint/nodes/GE-S3-cone.md: 4 name(s) resolved, 0 unresolved`
  - `OK check-names: 1 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`
- Elaborated Lean statements inspected via sequential `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --review <ID>` (exit 0 for all five):
  - `GE-S3-cone` (`GrassmannianYangyang.cone`)
  - `GE-S3-cut` (`GrassmannianYangyang.angularCutoffs`)
  - `GE-S2-WF-local` (`GrassmannianYangyang.analyticLocal`)
  - `GE-D2-wave` (`GrassmannianYangyang.analyticWaveFront`, including body `chartAnalyticWaveFrontSet`)
  - `GE-D2-mode` (`GrassmannianYangyang.verticalModes`, including body)
- Source passages and library files inspected directly:
  - `paper/sections/03-conjugate-points.tex:90-157` (specifically lines 105–142 and `eq:cutoff`) and `overleaf/sections/03-conjugate-points.tex:74-90`.
  - Input node files `blueprint/nodes/GE-S3-cut.md`, `blueprint/nodes/GE-S2-WF-local.md`, `blueprint/nodes/GE-D2-wave.md`, `blueprint/nodes/GE-D2-mode.md`.
  - Frozen Lean modules `Cone.lean`, `AngularCutoffs.lean`, `AnalyticLocal.lean`, `AnalyticWaveFront.lean`, `Liouville.lean`, `Area.lean`.
  - Strict library files at commit `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8` (`PositiveModes.lean:76`, `Analytic/Angular.lean:23`) and supporting definitions (`Angular.lean`, `Analytic/Basic.lean`, `CutoffDistribution.lean`, `FourierConvention.lean`, `AngularChart.lean`, `Ambient.lean`, `Cutoff.lean`, `Expansion.lean`).

## Finding-by-finding review for `GE-S3-cone` — PASS

### Target frozen statement

`GrassmannianYangyang.cone` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Cone.lean:41-67`) assumes `Expansion u none`, an analytic oriented angular frame `c : AngularFrame o ω`, a chart distribution `v : 𝓓'(Ω c, ℂ)` with `lawOn c u v`, and `p ∈ Ω c` (where `Ω c = ⟨c.target L, c.open_target L⟩`, `E = WithLp 2 (B × ℝ)`, `L = (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm`). It concludes:
1. `∀ ξ : E, ⟪ξ, L (0, 1)⟫ < 0 → (p, ξ) ∉ analyticWaveFront v`, and
2. for every `δ > 0`, common compact `K ⊆ Ω c`, `W ∈ 𝓝 p`, `χ : ℕ → 𝓓(Ω c, ℂ)`, and `C > 0` such that for all `n ≥ 1`: `tsupport (χ n) ⊆ K`, `EqOn (χ n) (fun _ ↦ 1) W`, uniform order-2 seminorm bound `‖v.complexPairing ψ‖ ≤ C * b` for `ψ = χ n * f` whenever `∀ j ≤ 2, ∀ x ∈ K, ‖iteratedFDeriv ℝ j f x‖ ≤ b` (`0 ≤ b`), and conic Fourier bound `‖cutoffFourier v (χ n) ξ‖ ≤ C * (C * n) ^ n / (1 + ‖ξ‖) ^ n` whenever `⟪ξ, L (0, 1)⟫ ≤ -δ * ‖ξ‖`.

### Step 1: Choose common supports and a uniform coefficient bound — OK

- Works in `L`-coordinates on the open set `c.target L`, choosing a compact product box `K ⊆ Ω c` around `p`, a fixed smooth base plateau `b`, and angular plateaux `ψ_n` from `GE-S3-cut` (`GrassmannianYangyang.angularCutoffs`) inside the open angular interval.
- Exact match to `GE-S3-cut`: `angularCutoffs` takes an open `J : Set ℝ` and `x ∈ J` and produces `[a, b] ⊆ J`, `C > 0`, and `ψ : ℕ → ℝ → ℝ` with `∀ᶠ t in 𝓝 x, ∀ n, ψ n t = 1` and, for `n ≥ 1`, `ContDiff ℝ ∞ (ψ n)`, `tsupport (ψ n) ⊆ [a, b]`, uniform `C²` bounds (`j ≤ 2`), and `|iteratedDeriv (n + 2) (ψ n) t| ≤ C * (C * n) ^ n`. Forming `χ_n = b ψ_n` (cast to `ℂ`) gives `tsupport (χ_n) ⊆ K` and `EqOn (χ_n) 1 W` on a common open product neighborhood `W ∋ p` for all `n ≥ 1`.
- Base projection of `K` transported via `(chartAt B c.center).symm` is compact inside `c.U`, so `Expansion u none` gives a uniform `area g`-a.e. coefficient bound `‖a k x‖ ≤ M`. The smooth positive chart density `ρ = √det(g_{ij}) / (2π A_g)` converts the `liouville g` integral into a Euclidean `dx dθ` integral without adding any extra density to `v`, matching `lawOn c u v` and `Conventions`.

### Step 2: Control the order of every localized distribution — OK

- For `f : 𝓓(Ω c, ℂ)` with `‖iteratedFDeriv ℝ j f x‖ ≤ B` on `K` for `j ≤ 2`, the product `χ_n f` has `tsupport ⊆ K ⊆ Ω c`, so its pullback `c.source.indicator ((χ_n f) ∘ c.chart L)` is a smooth test supported in `c.source`.
- Applying `lawOn` and `Expansion` expresses `v.complexPairing (χ_n f)` as the limit of finite mode sums with mode `k ≥ 1` carrying `a_{k-1}` and `exp(i k θ)` (matching `(k + 1 : ℝ)` in `Cone.lean:51`).
- Integrating twice by parts in `θ` for each base point `x` uses compact support in `[a, b]`, the uniform `C²` bounds on `ψ_n` from `GE-S3-cut`, and `‖L (0, 1)‖ = 1` in `WithLp 2 (B × ℝ)` to bound `|∂_θ² (ψ_n f)|` by a fixed multiple of `B` without differentiating `a_{k-1}`. Integrating `|b ρ a_{k-1}|` over the compact base gives a termwise `C B / k²` bound; summing `∑_{k ≥ 1} k⁻²` and passing to the limit yields `C' B` independent of `n`.

### Step 3: Factor the Fourier test and estimate the angular transform — OK

- Matches `cutoffFourier_eq` (`FourierConvention.lean:30`): `cutoffFourier v (χ_n) ξ = v.complexPairing (z ↦ χ_n z * exp (-i ⟪z, ξ⟫))`.
- Splitting `z = L (x, θ) = L (x, 0) + θ • L (0, 1)` separates the base integral (uniformly bounded in `L¹` since `|exp(-i ⟪L (x, 0), ξ⟫)| = 1`) from the angular Fourier integral of `ψ_n` at `τ = ⟪ξ, L (0, 1)⟫ - k`, with Fubini justified by compact support and the `L^∞` coefficient bound.
- For `|τ| ≥ 1`, `n + 2` integrations by parts with `|ψ_n^{(n+2)}| ≤ C_0 (C_0 n)^n` and fixed support length `b - a` give `C (C n)^n |τ|^{-(n+2)}`, upgraded to `(1 + |τ|)^{-(n+2)}` at cost `2^{n+2}`. For `|τ| < 1`, the uniform `L¹` bound (from `j = 0`) is absorbed into the same enlarged constant `C` (with `C ≥ 1` and `n ≥ 1`).

### Step 4: Sum uniformly on the closed negative cone — OK

- On `⟪ξ, L (0, 1)⟫ ≤ -δ ‖ξ‖` (`δ > 0`), `|τ| = k - ⟪ξ, L (0, 1)⟫ ≥ δ ‖ξ‖ + k`, so `1 + |τ| ≥ min(1, δ) (1 + ‖ξ‖)` and `1 + |τ| ≥ k`.
- Splitting `(1 + |τ|)^{n+2} = (1 + |τ|)^n (1 + |τ|)^2` yields `min(1, δ)^{-n} (1 + ‖ξ‖)^{-n} k^{-2}`. Summing over `k ≥ 1`, passing to the expansion limit, and enlarging one positive `C` to dominate both Steps 2 and 4 yields the exact second conjunct of `Cone.lean` (including `ξ = 0`).

### Step 5: Exclude each strictly negative direction — OK

- For `⟪ξ, L (0, 1)⟫ < 0`, automatically `ξ ≠ 0`, and choosing `0 < δ < -⟪ξ, L (0, 1)⟫ / ‖ξ‖` gives an open, dilation-invariant cone `Γ = {η | ⟪η, L (0, 1)⟫ < -δ ‖η‖}` containing `ξ` on which Steps 1–4 apply.
- Using `χ'_n v` with index `1` duplicated at `0` (`χ'_0 = χ_1`, `χ'_n = χ_n` for `n ≥ 1`) correctly addresses the fact that `GE-S3-cut` and the second conjunct of `GE-S3-cone` quantify only over `1 ≤ n`, while `IsAnalyticDirection` requires `UniformlySupported` and agreement on `W` for all `n : ℕ`.
- Taking an outer cutoff identically `1` on a neighborhood of `K` leaves `cutoffFourier (χ'_n v)` equal to `cutoffFourier v (χ_n)` for `n ≥ 1`, and multiplying by `‖η‖^n ≤ (1 + ‖η‖)^n` yields `‖η‖^n * ‖cutoffFourier (χ'_n v) χ_out η‖ ≤ C * (C * n)^n ≤ C * (C * (n + 1))^n`.
- Exact match to `GE-S2-WF-local` (`GrassmannianYangyang.analyticLocal`, first conjunct): for `p ∈ Ω c` and `ξ ≠ 0`, `IsAnalyticDirection v p ξ` yields `(p, ξ) ∉ analyticWaveFront v`.

### Source correspondence and reuse map — OK

- Faithful to `paper/sections/03-conjugate-points.tex:105-142` (`eq:cutoff`) and `overleaf/sections/03-conjugate-points.tex:74-90`.
- Both cited strict-library declarations exist at the exact recorded commit `836d63c` and line numbers (`PositiveModes.lean:76` and `Analytic/Angular.lean:23`) and are apt reuse references; the Outline accurately states that their estimates are rewritten in the chart pairing of `GE-S3-cone`.
- `proof_inputs: [GE-S3-cut, GE-S2-WF-local]` is complete and exact. No source gaps require an `Open issues` entry. The expansion is detailed enough for a Lean worker to sketch and formalize `GrassmannianYangyang.cone` without consulting the paper.

## What was not checked

- No Lake build, Lean proof/sketch compilation, `lake update`, or cache fetch was run.
- No files outside `campaign/reviews/analytic-cone-expansion-v1.md` and the single appended Review log line in `blueprint/nodes/GE-S3-cone.md` were modified; no Git commit was made.
