# Statement Review: `special` leaves (`special-leaves-statement-v1`)

## Provenance

- **Date:** 2026-12-14
- **Reviewer:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Role / Stage:** `reviewer` / `statement` (independent; authored nothing in package `special`)
- **Orca Session:** `orca_session_id:bf4d0bfb-12bc-4215-90bc-a0bf0cc2f8f9`
- **Terminal Handle:** `structworker_2376e493-635f-44c3-890c-1fa46e7a6414`
- **Task / Dispatch:** `task_c412c7673b33` / `ctx_b81aa6c7ee1f`
- **Assigning Lead Session:** `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`
- **Independent Copy Targets:** intake `dispatch:ctx_6b3063b291d6`, coordinator `run:run_cef001381d97`

## Candidate Commit and Verified File Hashes

Verified with `campaign_ops.py receipt-hashes --commit 4ac02270ce222e960b8c73b31acf8fcb8316f068 ...`:

- **Candidate commit:** `4ac02270ce222e960b8c73b31acf8fcb8316f068` (`Prepare special statements for review (leaves)`)
- `3450ee59b53e3c68443dca42a622c0a9f43678144fdb7da14f7ff0efcd60ea28`  `blueprint/nodes/GE-S6-quotient.md`
- `015792904efb89f7df59c515151fd04a2a244c39dcfdc226b3e31c182940a122`  `blueprint/nodes/GE-S6-convex.md`
- `a59d7ecef7c8bc09920acdd0714ffb4809cae5191d1d4a79b9a07113708679d1`  `blueprint/nodes/GE-S6-parallel.md`
- `2033b95b62ddc6e4dce632239faede9801238942619cef75912f7d0995920a7e`  `blueprint/nodes/GE-S6-inject.md`
- `1fff17f8bb96b5508d2a956db62e1ba579af6b5b018d03784d7d794ebdf39e82`  `blueprint/nodes/GE-S5-primitive.md`
- `9050cb5ed8240416a3921940f7ab1aa440a0db36026b6f343e101642b09291c8`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StripQuotient.lean`
- `8d169f4be90939ffc501b0e4e2c2fff7600c51fc746bded9bdf9fb7a11e2c53b`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitBlocks.lean`
- `580b7052e43cbcfbd89a15fdc56cb5607e2f24f2505189ca2978cac67ec23349`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ParallelLaw.lean`
- `e73b3fc68f2256f233e1632d2748be41363478e2855fbfb2c1b69cd4a6b7f883`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LoweringInjective.lean`
- `731aa4645b618ec2f6c613401c70a452f4939f31de6537d9a328511356b242d4`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimitiveSymmetrization.lean`

## Summary of Verdicts

| Node | Declaration | `--review --no-build` Check | Verdict |
| --- | --- | --- | --- |
| `GE-S6-quotient` | `GrassmannianYangyang.stripQuotient` | Exit 0, complete print, 0 elisions | **PASS** |
| `GE-S6-convex` | `GrassmannianYangyang.orbitBlocks` | Exit 0, complete print, 0 elisions | **PASS** |
| `GE-S6-parallel` | `GrassmannianYangyang.parallelLaw` | Exit 0, complete print, 0 elisions | **PASS** |
| `GE-S6-inject` | `GrassmannianYangyang.loweringInjective` | Exit 0, complete print, 0 elisions | **PASS** |
| `GE-S5-primitive` | `GrassmannianYangyang.primitiveSymmetrization` | Exit 0, complete print, 0 elisions | **PASS** |

## Mechanical Statement Checks

Ran serially in `formalization_Yangyang/`:

1. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S6-quotient --no-build` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 5 statement inputs (`GE-D4-chi`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`) recorded `audited`. Operator checks: division-by-zero denominator is `2 : ℝ` (nonzero); `Real.sqrt` argument is `(s - r)^2 + (t - u)^2 ≥ 0`.
2. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S6-convex --no-build` — exit 0, `[statement checked]`, 0 elisions (`⋯`), 1 statement input (`GE-D1-flow`) recorded `audited`. Operator check: division-by-zero denominators are `L` (`0 < L`) and `(k : ℝ)` (`3 ≤ k`, nonzero).
3. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S6-parallel --no-build` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 10 statement inputs (`GE-D1-normal`, `GE-D1-admissible`, `GE-D1-angle`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-reverse`, `GE-D1-liouville`, `GE-D4-chi`) recorded `audited`. Operator check: division-by-zero denominator is `2 : ℝ` (nonzero).
4. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S6-inject --no-build` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 5 statement inputs (`GE-D2-mode` `accepted`; `GE-D1-metric`, `GE-D1-sphere`, `GE-D4-chi`, `GE-D1-flow` `audited`). Operator check: division-by-zero denominator is `2 : ℂ` (nonzero).
5. `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S5-primitive --no-build` — exit 0, `[statement checked]`, 0 elisions (`⋯`), all 8 statement inputs (`GE-D1-sym`, `GE-D1-orbit`, `GE-D1-base`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D1-reverse`, `GE-D1-liouville`) recorded `audited`. No operator warnings.

## Node-by-Node Statement Review

### 1. `GE-S6-quotient` (`GrassmannianYangyang.stripQuotient`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S6-quotient.md` and `paper/sections/06-conclusion.tex:48-61`.
  - **Topological disk covering:** Assumes `(p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) (hs : SurjOn p 𝔻 univ)` with `𝔻 = Metric.ball (0 : ℂ) 1`. Since `𝔻` is simply connected, `p|_𝔻` is a universal covering map, directly obtainable by consumers from `GE-S4-hyp` (`GrassmannianYangyang.auxiliaryHyperbolicModel`) via `UniversalCover.proj ∘ e.symm`.
  - **Hypotheses (`hχ`, `ho`, `hf`):** `surfaceEuler B M < 0`, `Orientable IB M`, and the no-focal-points Jacobi condition `j'' + (scalarCurvature / 2) j = 0`, `j(0) = 0`, `j'(0) ≠ 0` `⇒` `∀ t > 0, j(t) j'(t) > 0` (on a 2-manifold, Gaussian curvature `K = scalarCurvature / 2`, matching `AuxiliaryHyperbolicModel.lean`).
  - **Lifted intrinsic distance `d`:** Defined as the `.toReal` of the `ENNReal` infimum of `g.loopLength (p ∘ c)` (`Manifold.pathELength IB (p ∘ c) 0 1`) over continuous `c : ℝ → ℂ` with `range c ⊆ 𝔻`, `c 0 = x`, `c 1 = y`, and `IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1`. Because `p` is a local homeomorphism pulling back the smooth structure and metric `g`, piecewise `C^1` paths in `(𝔻, p^* g)` correspond bijectively to continuous lifts `c` with `p ∘ c` piecewise `C^1` on `M` (and any `[0, 1]`-path extends constantly to `ℝ` without changing length or range), so `d` is the exact lifted intrinsic Riemannian distance on `𝔻`.
  - **Bounded synchronous lifts and Busemann level (`related`):** `lifts v c` records continuous lifts `c : ℝ → 𝔻` of `t ↦ baseProjection g (Φ t v)`; `related v w` requires lifts `c, b` with `∃ C, ∀ t, d (c t) (b t) ≤ C` (synchronously bounded / bi-asymptotic) and `Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)` (forward Busemann level through `c(0)`). Matches GR Definition 4.1 p. 10 and Conventions.
  - **Compact quotient & common flow time:** Provides `X : Type`, `MetricSpace X`, `CompactSpace X`, `ψ : Flow ℝ X`, `q : C(S, X)` with `Function.Surjective q`, `∀ t z, q (Φ t z) = ψ t (q z)` (time-preserving for all `t : ℝ`), and `∀ v w, q v = q w ↔ related v w`. Every compact metric space is separable and hence isometric to a space in `Type 0`, which specializes directly to the universe-polymorphic `X : Type*` in consumers.
  - **GR expansivity:** States `∃ ε > 0, ∀ x y ρ, Continuous ρ → Function.Surjective ρ → ρ 0 = 0 → (∀ t, dist (ψ t x) (ψ (ρ t) y) ≤ ε) → ∃ s, |s| < ε ∧ ψ s x = y`. Because `MetricSpace X` is existentially quantified and `ψ` has no fixed points (proved in `GE-S6-lift`), rescaling `dist` makes this one-`ε` formulation with continuous surjective time changes fixing `0` mathematically equivalent to Bowen–Walters / GR Definition 1.1 expansiveness.
  - **Local product up to orbit:** States `∀ᶠ ε in 𝓝[>] 0, ∃ δ > 0, ∀ x y, dist x y ≤ δ → ∃ z ∈ W, W ⊆ ψ.orbit z` where `W = {z | (∀ t ≥ 0, dist (ψ t z) (ψ t x) ≤ ε) ∧ (∀ t ≤ 0, dist (ψ t z) (ψ t y) ≤ ε)}`. Resolves the open issue in `GE-S6-quotient.md`: uniform continuity of `ψ` on compact `X` makes `W` nonempty (absorbing the small time shift `τ` into `ε`), and expansivity on `2ε ≤ ε_exp` gives `W ⊆ ψ.orbit z` while avoiding the false literal time-shift uniqueness at `x = y`.
  - **Topological mixing:** `∀ U V, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → ∀ᶠ t in atTop, (ψ t '' U ∩ V).Nonempty`. Exact.
  - **Fibres & full interval strip model:** Gives both `(q ⁻¹' {y}).Subsingleton ∨ Nonempty ((↥(q ⁻¹' {y})) ≃ₜ (↥(Icc 0 1)))` and `(q ⁻¹' {y}).Subsingleton ∨ ∃ L > 0, ∃ v c, (∀ s ∈ Icc 0 L, lifts (v s) (c s)) ∧ v '' Icc 0 L = q ⁻¹' {y} ∧ ∀ s r ∈ Icc 0 L, ∀ t u, d (c s t) (c r u) = √((s - r)^2 + (t - u)^2)`. Matches GR Theorem 3.2, Lemmas 3.4–3.5, and `paper/sections/06-conclusion.tex:58-61`.
- **Consumer interface:** Checked against `PeriodicFibreLift.lean` (`GE-S6-lift`), `NullFibres.lean` (`GE-S6-null`), and `QuotientSpecification.lean` (`GE-S6-spec`); all three share the exact `p, hp, hs`, `d, lifts, related`, and `(q, ψ)` interface.
- **Direct inputs & adaptation markings:** All 5 `statement_inputs` are `audited` and imported; `Lean correspondence` is accurately marked `Open`.

### 2. `GE-S6-convex` (`GrassmannianYangyang.orbitBlocks`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S6-convex.md` and `paper/sections/06-conclusion.tex:79-88`. On any compact metric space `X` with `[MeasurableSpace X] [BorelSpace X]`, continuous flow `ψ : Flow ℝ X`, and `ψ`-invariant `ν : ProbabilityMeasure X` (`∀ t, ν.map (ψ t) = ν`), for any finite list `f : Fin n → C(X, ℝ)` and `L > 0`, `ε > 0`, produces `k : ℕ` with `3 ≤ k` and `a : Fin k → X` (equal weights `1/k`, repetitions allowed since `a` is not constrained to be injective) such that `|(∑ j : Fin k, (∫ t in (0:ℝ)..L, f i (ψ t (a j))) / L) / k - ∫ x, f i x ∂ν| < ε` for all `i : Fin n`.
- **Edge cases:** `ν : ProbabilityMeasure X` guarantees `Nonempty X` even for `n = 0`; `0 < L` and `3 ≤ k` ensure nonzero denominators.
- **Consumer interface:** Directly supplies the `k ≥ 3` equal-weight orbit blocks used in `GE-S6-spec` (`QuotientSpecification.lean`) with `ν = (liouville g).map q`.
- **Direct inputs & adaptation markings:** `GE-D1-flow` is `audited` and imported; `Lean correspondence` is accurately marked `Open`.

### 3. `GE-S6-parallel` (`GrassmannianYangyang.parallelLaw`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S6-parallel.md` and `paper/sections/06-conclusion.tex:130-134` (`rem:torus`). Under `(ho : Orientable IB M) (h : surfaceEuler B M = 0) (hk : ∀ x : M, g.scalarCurvature x = 0)` (flat torus), asserts the existence of a continuous unit vector field `v : C(M, S)` (`baseProjection g (v x) = x`) preserved by geodesic transport (`Φ t (v x) = v (baseProjection g (Φ t (v x)))`), and `μ : ProbabilityMeasure S` with `μ ∈ admissible g`, `μ ≠ liouville g`, and `∫ z, f z ∂μ = ∫ x, (f (v x) + f (reversal g (v x))) / 2 ∂(areaProbability g)` for every `f : C(S, ℝ)`.
- **Consumer interface:** Directly implies `GE-R6.2` (`TorusCounterexample.lean`), which has the exact same three hypotheses `(ho, h, hk)` and conclusion `∃ μ, μ ∈ admissible g ∧ μ ≠ liouville g`.
- **Direct inputs & adaptation markings:** All 10 `statement_inputs` are `audited` and imported; `Lean correspondence` is accurately marked `Open`.

### 4. `GE-S6-inject` (`GrassmannianYangyang.loweringInjective`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S6-inject.md` and `paper/sections/06-conclusion.tex:115-123`.
  - **No curvature restriction:** Assumes only `(h : surfaceEuler B M = 2)` (closed connected orientable 2-manifold of genus 0, i.e., `S²`) and `(o : TauCeti.Manifold.Orientation IB M (Fin 2))`, with no positive curvature hypothesis, matching the paper's explicit remark (`paper/sections/06-conclusion.tex:123`).
  - **Distributional lowering sign under the bilinear Fourier dual convention:** Verified from `Transport.lean` and `Projection.lean`:
    - `V = verticalDerivative o`, `X = flowDerivative`, and `X_⊥ = horizontalDerivative o = V X - X V = [V, X]`, satisfying `[V, X_⊥] = -X`.
    - Under `dualMode o k f z = ∫ θ, e^{i k θ} f (turn o θ z) d𝕙`, `dualMode o k f` has fibre degree `-k`. For a distribution `w` satisfying `HasMode o w k w` (`∀ f, SmoothTest o f → w (dualMode o k f) = w f`), a representing smooth function `F` under the bilinear pairing `⟨F, f⟩ = ∫ F f dm_g` satisfies `V F = +i k F`.
    - Computing `V ((X + i X_⊥) F) = i (k - 1) (X + i X_⊥) F` shows that `η_- = (X + i X_⊥) / 2` lowers degree from `k` to `k - 1` (in isothermal coordinates, `∂_{\bar z}`, whose kernel for `k ≥ 1` consists of holomorphic `k`-differentials, trivial on `S²`).
    - Since `X` and `X_⊥` preserve `m_g`, their transposes under the bilinear pairing `∫ F f dm_g` (without complex conjugation) are `X^T = -X` and `X_⊥^T = -X_⊥`, so `⟨η_- F, f⟩ = -⟨F, (X + i X_⊥) f / 2⟩`. Thus `η_- w = 0` in distributions is identically `∀ f, SmoothTest o f → w (fun z ↦ (flowDerivative f z + Complex.I * horizontalDerivative o f z) / 2) = 0`. Notice also that `η_-` maps test degree `1 - k` to `-k`, pairing cleanly with `w` of degree `k`.
    - The conclusion `∀ f, SmoothTest o f → w f = 0` is distributional vanishing of `w` for every `k ≥ 1`.
- **Consumer interface:** Supplies the `S²` injectivity step for `GE-S6-sphere` (`SphereUniqueness.lean`, which covers `0 < surfaceEuler B M`, i.e., `S²` directly and `ℝP²` via the orientation cover).
- **Direct inputs & adaptation markings:** All 5 `statement_inputs` are `accepted`/`audited` and imported; `Lean correspondence` is accurately marked `Open`.

### 5. `GE-S5-primitive` (`GrassmannianYangyang.primitiveSymmetrization`) — PASS

- **Source & Statement correspondence:** Matches `blueprint/nodes/GE-S5-primitive.md` and `paper/sections/05-selection.tex:218-224`.
  - **Generality:** Stated for any closed connected smooth 2-manifold `M` (no orientability or Euler characteristic restriction), any `g : SmoothMetric B M`, and any `a : MarkedOrbit g` (which already carries `period > 0` and nonstationarity from `GE-D1-orbit`).
  - **Three conclusions:**
    1. `symmetrizedOrbit (reversal g) a = symmetrizedOrbit (reversal g) a.primitive` (passing to the primitive representative preserves the symmetrized orbit law),
    2. `Measure.MutuallySingular (symmetrizedOrbit (reversal g) a : Measure S) (liouville g : Measure S)` (any fixed periodic trajectory gives a law mutually singular with respect to Liouville `m_g`),
    3. `∀ b : MarkedOrbit g, b.point ∈ Φ.orbit a.point ∨ b.point ∈ Φ.orbit (reversal g a.point) → symmetrizedOrbit (reversal g) b = symmetrizedOrbit (reversal g) a` (time shifts, reversal, and arbitrary period iterates preserve the symmetrized probability).
- **Direct inputs & adaptation markings:** All 8 `statement_inputs` are `audited` and imported. Checked the two `Adapt` citations (`GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` at `Orbit.lean:70` and `GrassmannianEquidistribution.integral_symmetrizedOrbit` at `Orbital.lean:75`); both are verified and accurately marked `Partial. The cited declarations cover ingredients only.`

## Scope Not Checked

- This is a **statement review only**. No proofs, proof sketches, full builds, axiom closures (`--lean` / `--deep`), or edits to `formalization/` or `formalization_Yangyang/` were performed.
- The external PDFs of GR (`arXiv:1703.07455v2`) and BLP (`arXiv:2301.07391v3`) are not present in the local repository; external citation correspondence was checked against the paper's TeX source, the node Conventions/Open issues, and mathematical first principles (note none of the 5 target nodes is marked `external: true`).
