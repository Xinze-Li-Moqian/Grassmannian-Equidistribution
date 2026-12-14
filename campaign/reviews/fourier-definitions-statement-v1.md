# Statement Review: `fourier-definitions-statement-v1` (`GE-D2-mode`, `GE-D2-wave`)

## Provenance & Candidate

- **Reviewer identity:** `ctx_a87d63136a35` (Antigravity / Gemini 4 Neon (Medium), effort `default`, role `reviewer`, stage `statement`)
- **Task / Dispatch / Session:** `task_046153567aa7` / `ctx_a87d63136a35` / `orca_session_id:80456204-5ba1-4218-a3c2-2590f937adc0` (terminal handle `structworker_01e6f996-90b5-470b-943c-a9a7569a5ea9`)
- **Date:** 2026-12-13
- **Independence:** Authored no part of `fourier` (recorded authors/contributors: `codex`).
- **Candidate commit:** `0ebff977d3e28a5ef0261f1a8c66c63d6b5f31a7` (`Prepare fourier statement candidates for review`)
- **Candidate file hashes** (computed by `campaign_ops.py receipt-hashes --commit 0ebff977d3e28a5ef0261f1a8c66c63d6b5f31a7 blueprint/nodes/GE-D2-mode.md blueprint/nodes/GE-D2-wave.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticWaveFront.lean`):
  - `5ea9f308ebd352472d2e54ae31de45b54c859860b9d24cfe6c7364e7c2975703` `blueprint/nodes/GE-D2-mode.md`
  - `43249185663e06258aacec3376e09899fa124a83ffd8e13f9c91035a1d6c25fd` `blueprint/nodes/GE-D2-wave.md`
  - `b0f6b6290d485a97c4bcf1dba4fb85f156bcadb452173e4d227ad7dd5ce156c3` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean`
  - `370027379c8e5b59aae2b9b87688b58881b1eee50c8ef7eca29bf2d01b02cdcc` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticWaveFront.lean`
- **Working-tree verification:** `git diff 0ebff977d3e28a5ef0261f1a8c66c63d6b5f31a7 -- blueprint/nodes/GE-D2-mode.md blueprint/nodes/GE-D2-wave.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticWaveFront.lean` returned empty output prior to appending review log entries.

## Verdicts Summary

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-D2-mode` | `GrassmannianYangyang.verticalModes` | **PASS** |
| `GE-D2-wave` | `GrassmannianYangyang.analyticWaveFront` | **PASS** |

---

## Node 1: `GE-D2-mode` (`GrassmannianYangyang.verticalModes`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-D2-mode` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`) in statement or body, no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D1-liouville audited`, `GE-D1-flow audited`, `GE-D1-angle audited`, `GE-D1-admissible audited`, `GE-D1-metric audited`, `GE-D1-sphere audited`.
- Downstream consumer check: `1 consumer-use block(s) elaborate downstream`, exercising all four tuple projections `(verticalModes g o u).1`, `.2.1 k f`, `.2.2.1 k f z`, and `z ∈ (verticalModes g o u).2.2.2`.

### Finding-by-finding comparison

1. **Surface, metric, and orientation hypotheses:**
   - Source (`overleaf/sections/02-preliminaries.tex:141-158`, `paper/sections/02-preliminaries.tex:89-104`) and Conventions: closed, connected, smooth oriented surface $(M, g)$ of real dimension $2$.
   - Lean signature: `{B : Type u_1}` finite-dimensional real inner product space with `[Fact (Module.finrank ℝ B = 2)]`; `{M : Type u_2}` with `[TopologicalSpace M]`, `[ChartedSpace B M]`, `[IsManifold (modelWithCornersSelf ℝ B) ∞ M]`, `[CompactSpace M]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[MeasurableSpace M]`, `[BorelSpace M]`, `[ConnectedSpace M]` (which implies `Nonempty M`); `(g : SmoothMetric B M)` and `(o : TauCeti.Manifold.Orientation (modelWithCornersSelf ℝ B) M (Fin 2))`.
   - Exact match with `GE-D1-metric`, `GE-D1-sphere`, and the oriented surface conventions.

2. **Scalar distribution predicate (`.1`: `GrassmannianEquidistribution.Surface.IsDistribution o u`):**
   - Source and Conventions: continuous complex-linear functional on smooth complex test functions $C^\infty(S_g M, \mathbb{C})$ with the $C^\infty$ topology.
   - Definition (`formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:45-55`, `Tests.lean:40-45`): `SmoothTest o f` requires `ContDiffAt ℝ ∞ (f ∘ (c.chart ι).symm) (c.chart ι z)` in every smooth `AngularFrame o ∞`; `TestNull o ψ` requires uniform convergence to $0$ globally and of `iteratedFDeriv ℝ k (ψ n ∘ (c.chart ι).symm)` on every compact `K ⊆ c.target ι` for every `k : ℕ`; `IsDistribution o u` requires additivity and `ℂ`-homogeneity on `SmoothTest o` plus sequential continuity on `TestNull o`. On the compact second-countable manifold $S_g M$, $C^\infty(S_g M, \mathbb{C})$ is Fréchet (metrizable), so sequential continuity at $0$ matches $C^\infty$-continuity.

3. **Two opposite Fourier signs (`.2.1` and `.2.2.1`):**
   - Underlying operator (`formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:41-42`):
     `dualMode o k f z = ∫ θ : AddCircle (2 * π), AddCircle.fourier k θ * f (turn o θ z) ∂AddCircle.haarAddCircle`.
   - Verified from `Moments.lean:27-30` (`fourier_radians`) and `CircleAction.lean:55-63` (`turn_coe`): `AddCircle.fourier k θ = exp (i k θ)`, `turn o θ z = R_θ z` is positive rotation by $\theta$ in the oriented unit fiber, and `AddCircle.haarAddCircle` is the normalized Haar probability $\frac{d\theta}{2\pi}$.
   - By `Projection.lean:51-52` (`dualMode_turn`), `dualMode o k f (turn o s z) = AddCircle.fourier (-k) s * dualMode o k f z = e^{-iks} (dualMode o k f)(z)`.
   - **Smooth projection (`.2.2.1`: `fun k => dualMode o (-k)`):** computes $(2\pi)^{-1} \int_0^{2\pi} e^{-ik\theta} f(R_\theta z)\, d\theta$, which transforms by $e^{+iks}$ under $R_s$ and hence satisfies $V f_k = i k f_k$ ($f_k \in \Omega_k$). In local angular coordinates $f_k(y,\theta_0) = a_k(y) e^{ik\theta_0}$ with $a_k(y) = (2\pi)^{-1}\int_0^{2\pi} f(y,\phi) e^{-ik\phi}\, d\phi$, matching `overleaf/sections/02-preliminaries.tex:148-152` and the Statement.
   - **Distributional mode (`.2.1`: `fun k f => u (dualMode o k f)`):** applies $u$ to `dualMode o k f = f_{-k}` (using the opposite character $e^{+ik\theta}$ on the test $f$), implementing $\langle u_k, \varphi \rangle = \langle u, \varphi_{-k} \rangle$ under the bilinear pairing. Since $V$ acts on distributions by negative transpose and $V(\varphi_{-k}) = -ik\varphi_{-k}$, this yields $V u_k = i k u_k$ and agrees with the smooth projection on smooth functions paired against $m_g$. Matches `overleaf/sections/02-preliminaries.tex:155-156`, Statement, and Conventions.

4. **Liouville reference and singular support (`.2.2.2`: `singularSupport o (↑(liouville g) : Measure (UnitSphere g)) u`):**
   - Uses the audited `GrassmannianYangyang.liouville g` (`GE-D1-liouville`) coerced to `Measure (UnitSphere g)` with the matching Borel `MeasurableSpace` from `GrassmannianEquidistribution.SmoothMetric`.
   - `singularSupport` (`Transport.lean:73-79`) is `{z | ¬∃ U F, IsOpen U ∧ z ∈ U ∧ RepresentsOn o m u F U}`, where `RepresentsOn` requires `F` to be smooth on `U` (`∀ z ∈ U, SmoothAtDirection o F z`) and `u f = ∫ z, F z * f z ∂m` for all smooth tests `f` with `tsupport f ⊆ U`. This is the complement of the largest open locus on which $u$ is represented by a smooth function relative to $m_g$, matching `overleaf/sections/02-preliminaries.tex:242-243` and Statement.

5. **Findings:** None. Statement and definition body match the source, Statement, Conventions, and downstream consumer expectations.

---

## Node 2: `GE-D2-wave` (`GrassmannianYangyang.analyticWaveFront`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-D2-wave` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`) in statement or body, no printer failure or fallback marker.
- Statement inputs (recorded status): `none`.
- Downstream consumer check: `1 consumer-use block(s) elaborate downstream`, verifying `(p, ξ) ∈ analyticWaveFront u ↔ p ∈ Ω ∧ ξ ≠ 0 ∧ ¬ IsAnalyticDirection u p ξ` by `Iff.rfl`.

### Finding-by-finding comparison

1. **Domain, genuine distributions, and punctured cotangent bundle:**
   - Lean signature: `{E : Type u_1} → [NormedAddCommGroup E] → [InnerProductSpace ℝ E] → {Ω : Opens E} → Distribution Ω ℂ ⊤ → Set (E × E)` (elaborates without needing `[FiniteDimensional ℝ E]` in the definition itself, while compatible with finite-dimensional real chart spaces in consumers).
   - Operates on genuine complex-valued distributions `u : 𝓓'(Ω, ℂ)` (`Distribution Ω ℂ ⊤`).
   - Body (`AnalyticWaveFront.lean:15-16`, `Basic.lean:67-68`): `chartAnalyticWaveFrontSet u = {q | q.1 ∈ Ω ∧ q.2 ≠ 0 ∧ ¬ IsAnalyticDirection u q.1 q.2}`. Restricts to chart points `q.1 ∈ Ω` and nonzero covectors `q.2 ≠ 0` (identifying $E^* \cong E$ via the real inner product), matching Statement and Conventions ("Define $\mathrm{WF}_A$ only on $\xi \neq 0$ by failure of the stated estimate").

2. **Local agreement, compact support, and uniform order (`UniformlySupported v K`):**
   - `IsAnalyticDirection` (`Basic.lean:57-64`) requires open `W ≤ Ω` with `p ∈ W`, compact `K : Compacts E`, sequence `v : ℕ → 𝓓'(Ω, ℂ)`, and agreement `∀ n, (Distribution.restrictCLM (v n) : 𝓓'(W, ℂ)) = Distribution.restrictCLM u`. Indexing over `n : ℕ` versus `N ≥ 1` is equivalent for the existential (one may set `v 0 := u_1`).
   - `UniformlySupported v K` (`Basic.lean:30-34`) requires `(K : Set E) ⊆ Ω`, common compact support `∀ n, Distribution.dsupport (v n) ⊆ K`, and a single finite order `m : ℕ` and constant `C ≥ 0` such that `‖(v n).complexPairing f‖ ≤ C * B` whenever `∀ i ≤ m, ∀ z ∈ K, ‖iteratedFDeriv ℝ i f z‖ ≤ B` for `f : 𝓓(Ω, ℂ)`.
   - Checked against Conventions ("common compact support $K$ inside the chart and one finite order and constant bounding the sequence on tests by the corresponding supremum seminorm on a fixed compact neighborhood of $K$"): because `K : Compacts E` is existentially quantified and `dsupport (v n) ⊆ K` is an inclusion, taking the seminorm on `K` is mathematically equivalent to taking it on a compact neighborhood of `K` (enlarge `K` to the compact neighborhood in one direction; monotonicity of supremum in the other). Furthermore, pairing against `f : 𝓓(Ω, ℂ)` is equivalent to pairing against $C^\infty(\Omega)$ via multiplication by the plateau cutoff `χ` identically $1$ near `K`.

3. **Cutoff and negative Fourier phase convention:**
   - Cutoff `χ : 𝓓(Ω, ℂ)` satisfies `∀ᶠ x in 𝓝ˢ (K : Set E), χ x = 1` (identically $1$ on an open neighborhood of `K`). By `Basic.lean:45-48` (`cutoffFourier_independent`), `cutoffFourier (v N) χ η` does not depend on the choice of such `χ`.
   - `cutoffFourier` (`FourierConvention.lean:26-39`) sets `T.localFourier φ ((2 * Real.pi)⁻¹ • ξ)`, and `cutoffFourier_eq` verifies `cutoffFourier T φ ξ = T.complexPairing ψ` where `ψ x = φ x * Complex.exp (-Complex.I * ⟪x, ξ⟫)`. This is the exact negative angular-frequency Fourier phase $e^{-i \langle x, \eta \rangle}$, matching `overleaf/sections/02-preliminaries.tex:257-258`, SW Proposition B.2 (up to a constant factor $(2\pi)^{-d/2}$ absorbed into $C$), Statement, and Conventions.

4. **Open cone and SW Proposition B.2 decay bound:**
   - Cone: `∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧ (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ)`.
   - Estimate: `∃ C : ℝ, 0 < C ∧ ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ, ‖η‖ ^ N * ‖cutoffFourier (v N) χ η‖ ≤ C * (C * (N + 1)) ^ N`.
   - Exact match with `overleaf/sections/02-preliminaries.tex:260-273`, `paper/sections/02-preliminaries.tex:249-258`, Statement, and consumer `GE-S2-WF-map` / `ChangeOfVariables.lean`.

5. **Findings:** None. Statement and definition body match the source, Statement, Conventions, and downstream consumers.

---

## Scope & What Was Not Checked

- This is a `statement`-stage review only; no proof bodies, axiom closures (`--deep`), or full Lake builds were run or audited.
- External literature equivalence (`GE-X-swCriterion`, comparing this SW Proposition B.2 chart definition with Hörmander's analytic wavefront) is tracked in its own node and was not reviewed here.
