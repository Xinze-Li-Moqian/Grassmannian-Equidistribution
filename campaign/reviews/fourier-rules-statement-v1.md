# Statement Review: `fourier-rules-statement-v1` (`GE-L2.9`, `GE-L2.7`, `GE-S2-Fourier`, `GE-S2-gap`)

## Provenance & Candidate

- **Reviewer identity:** `ctx_250e214686f5` (Antigravity / Gemini 4 Neon (Medium), effort `default`, role `reviewer`, stage `statement`)
- **Task / Dispatch / Session:** `task_547c313d83a9` / `ctx_250e214686f5` / `orca_session_id:12d160fc-c63f-4496-a00a-65c57ca46b77` (terminal handle `structworker_18da1f72-60df-4f99-a44b-c60357b83ede`)
- **Date:** 2026-12-13
- **Independence:** Authored no part of `fourier` (recorded authors/contributors: `codex`).
- **Candidate commit:** `c1c8370b8874ab1f02bfc048db9b26c1215e01c4` (`Prepare fourier statement candidates for review`)
- **Candidate file hashes** (computed by `campaign_ops.py receipt-hashes --commit c1c8370b8874ab1f02bfc048db9b26c1215e01c4 blueprint/nodes/GE-L2.7.md blueprint/nodes/GE-L2.9.md blueprint/nodes/GE-S2-Fourier.md blueprint/nodes/GE-S2-gap.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AbelMeans.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRules.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Gap.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean`):
  - `12f58a6dc8786a9c19b953ff935035f7b9af31f535466a45f6cea029e46317eb` `blueprint/nodes/GE-L2.7.md`
  - `c63438025e319e803e4c89ec35716a0ba30a5edac625b7d175d0bd59d7109a34` `blueprint/nodes/GE-L2.9.md`
  - `33341051fcb7cf6ec250dd5c56fc3c47071199833357c0a3ccc48bbf000d3d86` `blueprint/nodes/GE-S2-Fourier.md`
  - `9ebe06994692459d453daed3725a661675a9b1776c73c63cd3c27364a1986b6a` `blueprint/nodes/GE-S2-gap.md`
  - `658fbbd388eae68b02aaa7118482b4f235feb15a8fb0e178aab4a8c0e162fcea` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AbelMeans.lean`
  - `a8bfead0cb8de30f16afee8b3139bec87dccf08314783e7b4ea9c8c34c4ff1c6` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRules.lean`
  - `30e42cd8627372c700cbd3337b1f7319597b03352e221737fd44624da1d6fdae` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Gap.lean`
  - `1086cc3c566aba42355920eeb4c48381855d7850195e471aac8e7b3c0e48a1d5` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean`
- **Working-tree verification:** `git diff c1c8370b8874ab1f02bfc048db9b26c1215e01c4 -- ...` on all 8 candidate files returned empty output prior to appending review log entries.

## Verdicts Summary

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-L2.9` | `GrassmannianYangyang.analyticRules` | **PASS** |
| `GE-L2.7` | `GrassmannianYangyang.abelMeans` | **PASS** |
| `GE-S2-Fourier` | `GrassmannianYangyang.transportModes` | **PASS** |
| `GE-S2-gap` | `GrassmannianYangyang.gap` | **PASS** |

---

## Node 1: `GE-L2.9` (`GrassmannianYangyang.analyticRules`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-L2.9` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker, no division-by-zero or truncation warnings.
- Statement inputs (recorded status): `GE-D2-wave statement-frozen`.
- Conditional notice: proof will be conditional on external stubs `GE-X-swCriterion`, `GE-X-swOperator`.

### Finding-by-finding comparison

1. **Chart domain and distribution hypotheses:**
   - Source (`overleaf/sections/02-preliminaries.tex:260-284`, `paper/sections/02-preliminaries.tex:249-258`) and Conventions: distribution $u$ in a real-analytic chart $\Omega \subseteq E$ on a finite-dimensional real Euclidean space $E$.
   - Lean signature: `{E : Type u_1}` with `[NormedAddCommGroup E]`, `[InnerProductSpace ℝ E]`, `[FiniteDimensional ℝ E]`, `{Ω : Opens E}`, `(u : Distribution Ω ℂ ⊤)`, `[MeasurableSpace E]`, `[BorelSpace E]` (the last two required by the Lebesgue integral in `HasAnalyticRepresentative`). Exact match with `GE-D2-wave`, `GE-S2-WF-local`, and `GE-S2-WF-map`.

2. **Clause 1 — Local bounded-sequence criterion (SW Prop. B.2):**
   - Lean: `∀ p ξ : E, p ∈ Ω → ξ ≠ 0 → ((p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ)`.
   - Matches `overleaf/sections/02-preliminaries.tex:262-272`, Statement, `GE-D2-wave`, and `GE-S2-WF-local`.

3. **Clause 2 — Analytic regularity from empty wavefront fiber:**
   - Lean: `∀ p : E, p ∈ Ω → (∀ ξ : E, (p, ξ) ∉ analyticWaveFront u) → HasAnalyticRepresentative u p`.
   - `HasAnalyticRepresentative u p` (`SingularSupport.lean:31-33`) asserts an open neighborhood `V ⊆ Ω` of `p` and `f : E → ℂ` with `AnalyticOnNhd ℝ f V` representing `u` on all `φ : 𝓓(Ω, ℝ)` with `tsupport φ ⊆ V`. Pointwise analyticity near every $p$ in an open set implies analyticity on the open set (by uniqueness of continuous representatives). Matches `overleaf/sections/02-preliminaries.tex:274-275` and `GE-S2-WF-local`.

4. **Clause 3 — Covariance under real-analytic diffeomorphisms:**
   - Lean: for open `U ≤ Ω`, `Ω' : Opens E`, `w : 𝓓'(Ω', ℂ)`, smooth `e : OpenPartialHomeomorph E E` with `U ⊆ e.source`, `MapsTo e U Ω'`, `(restrictCLM u : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he hi hs hm w`, and `p ∈ U` with `AnalyticAt ℝ e p` and `AnalyticAt ℝ e.symm (e p)`:
     `((p, ξ) ∈ analyticWaveFront u ↔ (e p, ((fderiv ℝ e.symm (e p))†) ξ) ∈ analyticWaveFront w)`.
   - Since $u|_U = e^* w$ and $(D_p e)^{-1} = D_{e(p)} e^{-1}$, setting $\xi = (D_p e)^* \eta$ gives $\eta = ((D_p e)^*)^{-1} \xi = (D_{e(p)} e^{-1})^* \xi = (\mathrm{fderiv}\,\mathbb{R}\,e.\mathrm{symm}\,(e\,p))^\dagger \xi$. Thus this equivalence is exact covector pullback $\mathrm{WF}_A(e^* w) = \{(p, (D_p e)^* \eta) : (e(p), \eta) \in \mathrm{WF}_A(w)\}$. Matches `overleaf/sections/02-preliminaries.tex:275-280`, `GE-S2-WF-map`, and consumer `GE-S3-positive`.

5. **Clause 4 — General finite-order homogeneous linear differential operator with analytic coefficients:**
   - Lean: for any order `m : ℕ`, finite sum length `n : ℕ`, analytic coefficients `a : Fin n → E → ℂ` (`AnalyticOnNhd ℝ (a i) Ω`), and direction lists `v : Fin n → List E` with `(v i).length ≤ m`:
     if for every `φ : 𝓓(Ω, ℂ)` there exists `ψ : Fin n → 𝓓(Ω, ℂ)` with `⇑(ψ i) = (v i).foldl (fun f d x ↦ -fderiv ℝ f x d) (fun x ↦ a i x * φ x)` and `∑ i, u.complexPairing (ψ i) = 0`, then for every `(p, ξ) ∈ analyticWaveFront u`,
     `∑ i, (if (v i).length = m then a i p * ((v i).map (fun d ↦ Complex.I * (⟪ξ, d⟫ : ℂ))).prod else 0) = 0`.
   - Under distributional transpose, `(-D_{d_k}) ⋯ (-D_{d_1})(a_i φ)` pairs with `u` as `⟨a_i D_{d_1} ⋯ D_{d_k} u, φ⟩`, representing an arbitrary finite-order linear differential operator $P = \sum_{i=1}^n a_i D_{v_i}$ with real-analytic coefficients on $\Omega$.
   - The principal symbol $\sigma_m(P)(p, \xi) = \sum_{|v_i|=m} a_i(p) \prod_{d \in v_i} (i \langle \xi, d \rangle)$ matches the standard principal symbol under the negative Fourier phase convention and vanishes on $\mathrm{WF}_A(u)$ whenever $Pu = 0$ (consistent with `GE-X-swOperator` at $w = 0$). Edge cases ($m = 0$, $n = 0$, all $|v_i| < m$, $p \notin \Omega$) are all sound.

6. **Findings:** None.

---

## Node 2: `GE-L2.7` (`GrassmannianYangyang.abelMeans`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-L2.7` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D2-mode statement-frozen`, `GE-D1-admissible audited`, `GE-D1-metric audited`, `GE-D1-sphere audited`, `GE-D1-liouville audited`.

### Finding-by-finding comparison

1. **Surface, admissible measure, and series hypotheses:**
   - Closed, connected, smooth oriented 2-manifold `(M, g, o)`, `μ : ProbabilityMeasure S`, `h : μ ∈ admissible g`, and `F : D` satisfying `Series (pairing μ.toMeasure) F`:
     `IsDistribution o F` and `pairing (liouville g) f + 2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f → F f` as `n → ∞` for every smooth test `f`.
   - Exact match with $F = 1 + 2 \sum_{k \ge 1} \mu_k$ in $\mathcal{D}'(S_g M)$ (`overleaf/sections/02-preliminaries.tex:222-224`).

2. **Radial Herglotz formula (`Abel.1`):**
   - For any probability measure `ν : Measure Θ` (`[IsProbabilityMeasure ν]`), `0 < r < 1`, and `θ : Θ`:
     `∫ φ, radialHerglotz r (θ - φ) ∂ν = 1 + 2 * ∑' k : ℕ, ((r : ℂ) * angularVector θ) ^ (k + 1) * angularMoment ν (k + 1)`.
   - Checked underlying definitions: `radialHerglotz r (θ - φ) = (1 + r e^{i(θ-φ)}) / (1 - r e^{i(θ-φ)})` (`Herglotz.lean:30-31`), `angularVector θ = e^{iθ}`, and `angularMoment ν (k+1) = ∫ φ, e^{-i(k+1)φ} ∂ν(φ)` (`Moments.lean:24-25`). Holding for all angular probabilities `ν` covers in particular the conditional laws `μ_y` for almost every `y` in any local oriented orthonormal frame (`overleaf/sections/02-preliminaries.tex:225-231`).

3. **Distributional convergence of radial Abel means (`Abel.2`):**
   - For every `SmoothTest o f`, `functionPairing (liouville g) (fun z ↦ 1 + 2 * ∑' k : ℕ, (r : ℂ)^(k+1) * g.modeDensity o μ (k+1) z) f → F f` along `𝓝[<] 1`.
   - Checked `modeDensity` (`ModeDensity.lean:35-37, 57-60`): `g.modeDensity o μ (k+1) z = ∫ w, angleCharacter o (k+1) (w, z) ∂fiberKernel g.base μ (g.base z)` has rotation weight `+(k+1)`, equaling $a_{k+1}(y) e^{i(k+1)\theta}$ in any local oriented orthonormal frame. Thus the integrand is $F_r(y, \theta)$ globally, and its pairing against `liouville g` converges to $F$ in $\mathcal{D}'(S_g M)$ as $r \uparrow 1$ (`overleaf/sections/02-preliminaries.tex:232`).

4. **Uniform convergence of kernel and all angular derivatives off the pole:**
   - Identical to `GE-S2-gap`: `∀ J K : Set Θ, IsOpen J → IsCompact K → K ⊆ J → ∀ n : ℕ, TendstoUniformlyOn (fun r p ↦ angularHerglotzDerivative n r (p.1 - p.2)) (fun p ↦ angularHerglotzDerivative n 1 (p.1 - p.2)) (𝓝[<] 1) (K ×ˢ Jᶜ)`.
   - Matches `overleaf/sections/02-preliminaries.tex:233-237`, `paper/sections/03-conjugate-points.tex:32-39`, and consumer `GE-S3-gap` (`GapIdentity.lean`).

5. **Findings:** None.

---

## Node 3: `GE-S2-Fourier` (`GrassmannianYangyang.transportModes`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S2-Fourier` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker.
- Checker warning for division-by-zero (`x / 0 = 0`): inspected; the sole division in the statement is `/ (2 : ℂ)`, which has nonzero constant denominator `2`.
- Statement inputs (recorded status): `GE-D2-mode statement-frozen`, `GE-D1-flow audited`, `GE-D1-metric audited`, `GE-D1-sphere audited`.
- Conditional notice: proof will be conditional on external stubs `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`.

### Finding-by-finding comparison

1. **Operators and sign conventions:**
   - `verticalDerivative o` ($V$), `flowDerivative` ($X$), `horizontalDerivative o f z = V(Xf)(z) - X(Vf)(z)` ($H = [V, X]$), and `η s f z = (X f z - s * i * H f z) / 2`, so `η 1 = η_+ = (X - iH)/2` and `η (-1) = η_- = (X + iH)/2`. Exact match with Conventions (`overleaf/sections/02-preliminaries.tex:157`).
   - Since $X, V, H$ preserve Liouville measure $m_g$, the complex bilinear transpose of $\eta_s$ on distributions is $-\eta_s$, so for `mode k = (verticalModes g o u).2.1 k` ($u_k$), `fun f ↦ -mode k (η s f)` is $\eta_s u_k$.

2. **Conjunct 1 — Degree-shift property ($\eta_\pm : \Omega_k \to \Omega_{k \pm 1}$):**
   - Lean: `∀ k s : ℤ, s = 1 ∨ s = -1 → HasMode o (fun f ↦ -mode k (η s f)) (k + s) (fun f ↦ -mode k (η s f))`.
   - Since `HasMode o w m v` means `∀ f, SmoothTest o f → w (dualMode o m f) = v f`, i.e., $w_m = v$, this states $(\eta_\pm u_k)_{k \pm 1} = \eta_\pm u_k$, i.e. $\eta_\pm u_k \in \Omega_{k \pm 1}$. Signs verified: `dualMode o (k + s) f = f_{-(k+s)}`, $\eta_s(f_{-(k+s)}) \in \Omega_{-k}$ equals $(\eta_s f)_{-k}$, so $-\langle u_k, \eta_s(f_{-(k+s)}) \rangle = -\langle u_k, \eta_s f \rangle$.

3. **Conjunct 2 — Mode decomposition of $X u$ ($(Xu)_k = \eta_+ u_{k-1} + \eta_- u_{k+1}$):**
   - Lean: `∀ (k : ℤ) (f : S → ℂ), SmoothTest o f → u (flowDerivative (dualMode o k f)) = mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f)`.
   - Left-hand side is $\langle u, X(f_{-k}) \rangle = -\langle Xu, f_{-k} \rangle = -\langle (Xu)_k, f \rangle$. Right-hand side is $\langle u_{k-1}, \eta_+ f \rangle + \langle u_{k+1}, \eta_- f \rangle = -\langle \eta_+ u_{k-1} + \eta_- u_{k+1}, f \rangle$. Cancelling the common transpose sign $-1$ yields $(Xu)_k = \eta_+ u_{k-1} + \eta_- u_{k+1}$ for every $k \in \mathbb{Z}$, matching `overleaf/sections/02-preliminaries.tex:162`.

4. **Conjunct 3 — Transport equation equivalence:**
   - Lean: `WeakFirstIntegral o u ↔ ∀ (k : ℤ) (f : S → ℂ), SmoothTest o f → mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f) = 0`.
   - `WeakFirstIntegral o u` (`Transport.lean:64-65`) is `∀ f, SmoothTest o f → u (flowDerivative f) = 0` ($Xu = 0$). Exact match with `paper/sections/02-preliminaries.tex:96-97` (`eq:fourier`), Statement, and consumers `GE-S2-Szego` (`Szego.lean`) and `GE-S6-sphere`.

5. **Findings:** None.

---

## Node 4: `GE-S2-gap` (`GrassmannianYangyang.gap`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S2-gap` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D2-mode statement-frozen`.

### Finding-by-finding comparison

1. **Statement and derivative definition:**
   - Lean: `∀ J K : Set (AddCircle (2 * Real.pi)), IsOpen J → IsCompact K → K ⊆ J → ∀ n : ℕ, TendstoUniformlyOn (fun r p ↦ angularHerglotzDerivative n r (p.1 - p.2)) (fun p ↦ angularHerglotzDerivative n 1 (p.1 - p.2)) (𝓝[<] 1) (K ×ˢ Jᶜ)`.
   - Checked `angularHerglotzDerivative n r t` (`Boundary.lean:80-81, 87-94`): defined as `iteratedDeriv n (fun s : ℝ ↦ radialHerglotz r (t + (s : Θ))) 0`, proven equal to `differentiatedKernel n (r * angularVector t)` away from `r * angularVector t = 1`, where `differentiatedKernel 0 z = (1+z)/(1-z)` and `differentiatedKernel (n+1) z = z * I * deriv (differentiatedKernel n) z` = $(iz\partial_z)^n K$.
   - Domain `K ×ˢ Jᶜ` with `IsOpen J`, `IsCompact K`, `K ⊆ J` captures $J' \times (\text{circle} \setminus J)$ for any compact subset (in particular any compact subarc) $J' \Subset J$. Filter `𝓝[<] 1` is $r \uparrow 1$.
   - No spurious surface/metric parameters are included in the elaborated type. Matches `paper/sections/03-conjugate-points.tex:32-39`, `overleaf/sections/02-preliminaries.tex:233-237`, Statement, Conventions, and consumer `GE-L2.7`.

2. **Findings:** None.

---

## Scope & What Was Not Checked

- This is a `statement`-stage review only; no proof bodies, axiom closures (`--deep`), or full Lake builds were run or audited.
- External cited results (`GE-X-swCriterion`, `GE-X-swOperator`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`) are tracked and reviewed in their own nodes and were not reviewed here.
- Note on cross-Run incremental delivery: incremental verdicts were delivered to intake `dispatch:ctx_6b3063b291d6` (`msg_ca86d807fe2e`, `msg_25006d29b545`, `msg_02437ae90d59`, plus `GE-L2.9`); direct cross-Run `--to run:run_cef001381d97` from active Dispatch `ctx_250e214686f5` was refused by Orca (`dispatch_run_mismatch: Dispatch ctx_250e214686f5 belongs to Run run_539726ab26c3, not run_cef001381d97`, request ID `507683b3-4e39-4028-9b6b-5fda9c9319eb`).
